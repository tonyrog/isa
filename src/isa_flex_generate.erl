%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Generate the modules for a machine with prefixes, like x86, or with
%%%    shared_modes = 1; like arm64.
%%%
%%%    The other generators make one instruction for each variant of a mode.
%%%    That would be about ten thousand for x86_64, so here
%%%
%%%    - a prefix gives values to fields, that are 0 without it. They can be
%%%      used everywhere, and are in the term when they are not 0:
%%%      {mov,[{prefix,[{opsize,1}]},..]}. A prefix that does not matter for the
%%%      instruction after it is an instruction, {es,[]}, as in objdump
%%%    - a mode is a function in the generated code. Its value in the term is
%%%      {Mode,{Field1,..,Ext}} where Ext has the fields in the when clause that
%%%      is used. A mode may have other modes in it, and parameters: fields with
%%%      the same name where it is used
%%%
%%%    `next' is the address of the next instruction.
%%%
%%%    What is made here is #insn{} also for the variants of the modes.
%%% @end

-module(isa_flex_generate).

-export([insns/2, dis/1, asm/1, sim/1, fields/1]).

-include("../include/isa.hrl").

%%
%% From opcode to instructions
%%

insns(#opcode{line=Line,pattern=Pattern,constraint=Constraint,body=Body}, I) ->
    Wheres = [Constraint || Constraint =/= []] ++ [E || {where,_,E} <- Body],
    {Bits,Modes} = bits(Pattern, I),
    First = fun([E|_]) -> E; ([]) -> undefined end,
    X = #insn { line = Line, bits = Bits, modes = Modes,
		stmts = values(Body),
		bind = [{Pos,isa:bound(E)} ||
			   {operand_binding,_,{Pos,_},E} <- Body],
		fmt = First([F || {fmt,F} <- Body]),
		cycles = First([E || {property,_,"cycles",E} <- Body]),
		sem = First([S || #sem{body=S} <- Body]) },
    [Y || {Name,Known} <- names(Body, Bits, I),
	  Y <- build(X#insn{name=Name}, Wheres, Known, [], I)].

values(Body) ->
    [S || S <- Body, element(1,S) =:= local orelse
	      element(1,S) =:= operand andalso tuple_size(S) =:= 5].

names(Body, Bits, I) ->
    case [N || {name,_,N} <- Body] of
	[{lookup,Table,{var,F}}] when is_map_key(Table, I#isa.tables) ->
	    {_,_,Size,_} = lists:keyfind(F, 2, Bits),
	    [{Name,#{ F => V }} ||
		{V,Name} <- lists:sort(maps:to_list(maps:get(Table, I#isa.tables))),
		is_list(Name), V < 1 bsl Size];
	[Name] when is_list(Name) -> [{Name,#{}}];
	_ -> throw({skip,name})
    end.

%% The fields in a mode are in the pattern, and {ext,"m.ext",Mode,Refs} is what
%% the mode has more
bits(Pattern, I) ->
    {Bits,Modes} =
	lists:foldl(
	  fun({mode,Name,Inst0}, {Bs,Ms}) ->
		  Inst = case Inst0 of undefined -> Name; _ -> Inst0 end,
		  case I#isa.modes of
		      #{ Name := M=#mode{pattern=P} } ->
			  {[{ext,Inst++".ext",Name,[]} |
			    lists:reverse([bit(F, Inst++".", I) || F <- P], Bs)],
			   [{Inst,M}|Ms]};
		      _ -> throw({skip,{undefined_mode,Name}})
		  end;
	     (F, {Bs,Ms}) -> {[bit(F, "", I)|Bs], Ms}
	  end, {[],[]}, Pattern),
    %% a mode with nothing more is only fields, and is looked at last
    {Empty,Bits1} = lists:partition(
		      fun({ext,_,Mode,_}) -> no_extra(maps:get(Mode, I#isa.modes));
			 (_) -> false
		      end, lists:reverse(Bits)),
    {Bits1 ++ Empty, lists:reverse(Modes)}.

no_extra(#mode{body=Body}) ->
    isa_whens(Body) =/= [] andalso
	lists:all(fun({'when',_,_,Extra,_}) -> Extra =:= undefined orelse Extra =:= [] end,
		  isa_whens(Body)).

isa_whens(Body) -> [S || S <- Body, element(1, S) =:= 'when'].

%% The constants are in the scope, where a field goes before a constant
macros(E, I) -> isa:expand(E, I#isa{consts = #{}}).

%% Then one of the conditions must be true for the instruction
one_of(#insn{modes=Modes}, Scope, I) ->
    [lists:foldr(fun({'when',_,C,_,_}, Acc) ->
			 op('||', [isa:inline(macros(C, I),
					      maps:get(Inst, Scope#scope.modes)),Acc])
		 end, num(0), isa_whens(Body)) ||
	{Inst,M=#mode{body=Body}} <- Modes, no_extra(M)].

bit({mode,_,_}, _, _) -> throw({skip,mode_first_in_mode});
bit({{num,V,_,_},Size,Opts}, _, I) -> {fixed,V,isa:num(Size),isa:opts(Opts, I)};
bit({F,Size,Opts}, Pre, I) -> {var,Pre++F,isa:num(Size),isa:opts(Opts, I)}.

%% The variants of a mode, the first with a condition that is true is used
variants(#mode{line=Line,name=Name,params=Ps,pattern=P,body=Body}, I) ->
    {Whens,Common} = lists:partition(fun(S) -> element(1,S) =:= 'when' end, Body),
    Params = Ps ++ [F || {F,_,_} <- P, is_list(F)],
    {Vs,_} = lists:mapfoldl(
	       fun({'when',L,Cond,Extra,Stmts}, Before) ->
		       {{L,[Cond|Before],
			 case Extra of undefined -> []; _ -> Extra end, Stmts},
			[#op{op='!',line=L,args=[Cond]}|Before]}
	       end, [], case Whens of
			    [] -> [{'when',Line,{num,1,10,"1"},[],[]}];
			    _ -> Whens
			end),
    [X || {L,Conds,Extra,Stmts} <- Vs,
	  {Bits,Modes} <- [bits(Extra, I)],
	  X <- build(#insn{ line=L, name=Name, bits=Bits, modes=Modes,
			    stmts=values(Common++Stmts),
			    fmt=case [F || {fmt,F} <- Stmts++Common] of
				    [F|_] -> F;
				    [] -> undefined
				end }, Conds, #{}, Params, I)].

%% One or no instruction. The fields that must have a value when the
%% condition is true are known
build(X, Conds, Known0, Params, I) ->
    And = lists:foldr(fun(A, B) -> op('&&', [A,B]) end, num(1), Conds),
    {Cond,Known1} = know(And, X, Params, Known0, I),
    case Cond of
	{num,0,_,_} -> [];
	_ ->
	    Known = case Params of
			[] -> maps:merge(Known1, not_used(X, Cond, Known1, I));
			_ -> Known1
		    end,
	    Scope = scope(X, Params, Known, I),
	    X1 = X#insn { scope = Scope, known = Known,
			  derived = derived(Cond),
			  guards = [code(Cond) || element(1, Cond) =/= num],
			  bits = [fix(B, X, Scope, Known) || B <- X#insn.bits] },
	    {Template,Args} = template(X1, Params, I),
	    [X1#insn { template = Template, args = Args,
		       size = lists:sum([N || {_,_,N,_} <- X1#insn.bits,
					      is_integer(N)]) }]
    end.

know(And, X, Params, Known, I) ->
    Scope = scope(X, Params, Known, I),
    Cond = truth(simp(lists:foldl(fun(C, Acc) -> op('&&', [Acc,C]) end,
				  isa:inline(macros(And, I), Scope),
				  one_of(X, Scope, I)))),
    case maps:merge(Known, known(Cond, flags(I))) of
	Known -> {Cond, Known};
	More -> know(And, X, Params, More, I)
    end.

fix({var,V,Size,Opts}, _, _, Known) when is_map_key(V, Known) ->
    {fixed,maps:get(V, Known) band ((1 bsl Size)-1),Size,Opts};
fix({ext,V,Mode,_}, X, Scope, _) ->
    Inst = lists:sublist(V, length(V)-4),
    {_,#mode{params=Ps,pattern=P}} = lists:keyfind(Inst, 1, X#insn.modes),
    #{ Inst := #scope{fields=Fs} } = Scope#scope.modes,
    {ext,V,Mode,[maps:get(F, Fs) || F <- Ps ++ [G || {G,_,_} <- P, is_list(G)]]};
fix(B, _, _, _) -> B.

scope(#insn{bits=Bits,modes=Modes,stmts=Stmts,bind=Bind}, Params, Known, I) ->
    Value = fun(F) -> maps:get(F, Known, F) end,
    Prefix = #{ F => Value(F) || F <- fields(I) },
    Own = maps:merge(maps:merge(Prefix, literals(Stmts)), #{ F => Value(F) ||
				  F <- Params ++ [V || {var,V,_,_} <- Bits,
						       not lists:member($., V)] }),
    Consts = maps:without(maps:keys(Own), I#isa.consts),
    #scope { fields = Own,
	     defs = maps:merge(maps:merge(Consts, isa:defs(Stmts)),
			       #{ atom_to_list(P) => E || {P,E} <- Bind }),
	     modes =
		 #{ Inst => #scope{ fields =
				       maps:merge(
					 maps:merge(Prefix,
						    #{ P => param(P, Own) || P <- Ps }),
					 #{ F => Value(Inst++"."++F) ||
					     {F,_,_} <- Pattern, is_list(F) }),
				   defs = Consts } ||
		     {Inst,#mode{params=Ps,pattern=Pattern}} <- Modes } }.

%% u8 size = 4; can be the parameter to a mode
literals(Stmts) -> #{ F => N || {local,_,F,{num,N,_,_}} <- Stmts }.

param(P, Own) when is_map_key(P, Own) -> maps:get(P, Own);
param(P, _) -> throw({skip,{undefined_parameter,P}}).

%%
%% Prefixes
%%

%% {Name,[{Field,Value}],[{Field,Size}],Pattern}
prefixes(I) ->
    [{proplists:get_value(name, B, "prefix"),
      [{F,isa:num(V)} || {F,V} <- B, is_list(F), F =/= "last", F =/= "any"],
      [{F,isa:num(Size)} || {F,Size,_} <- P, is_list(F)],
      [bit(F, "", I) || F <- P]} || #prefix{pattern=P,body=B} <- I#isa.prefixes].

fields(I) ->
    lists:foldl(fun(F, Fs) ->
			case lists:member(F, Fs) of
			    true -> Fs;
			    false -> Fs ++ [F]
			end
		end, [], [F || {_,Set,Vars,_} <- prefixes(I),
			       {F,_} <- Set ++ Vars]).

%% The fields of a prefix with any = 1 (lock) do not matter for any
%% instruction, but are a part of it
any(I) ->
    [F || #prefix{body=B} <- I#isa.prefixes, lists:keymember("any", 1, B),
	  {F,_} <- B, is_list(F), F =/= "any"].

%% The fields that are only 0 or 1
flags(I) ->
    Max = lists:foldl(
	    fun({F,V}, M) -> maps:update_with(F, fun(V1) -> max(V, V1) end, V, M) end,
	    #{}, [FV || {_,Set,Vars,_} <- prefixes(I),
			FV <- Set ++ [{F,(1 bsl N)-1} || {F,N} <- Vars]]),
    [F || {F,1} <- maps:to_list(Max)].

%% Values for the prefixes that are not looked at: then they are 0. Those that
%% are set by the same prefix (rex) are together
not_used(X, Cond, Known, I) ->
    Used = maps:keys(Known) ++ any(I) ++
	ids([Cond,X#insn.stmts,X#insn.bind,X#insn.sem,X#insn.cycles,
	     [{id,F} || {arg,A} <- isa_asm:scan_template(fmt(X)),
			F <- case A of {_,_,F1} -> [F1]; _ -> [A] end],
	     [{mode,M#mode.name,none} || {_,M} <- X#insn.modes]], I),
    #{ F => 0 || {_,Set,Vars,_} <- prefixes(I),
		 Fs <- [[F || {F,_} <- Set ++ Vars]],
		 not lists:any(fun(F) -> lists:member(F, Used) end, Fs),
		 F <- Fs }.

%% All names in a term, and in what they are
ids(T, I) -> maps:keys(ids(T, I, #{})).

ids({id,N}, I, Acc) when is_map_key(N, Acc) -> _ = I, Acc;
ids({id,N}, I, Acc) when is_list(N) ->
    ids([maps:get(N, M, []) || M <- [I#isa.consts,I#isa.macros]], I,
	Acc#{ N => true });
ids({mode,N,_}, I, Acc) when is_list(N), not is_map_key({mode,N}, Acc) ->
    ids(maps:get(N, I#isa.modes, []), I, Acc#{ {mode,N} => true });
ids(T, I, Acc) when is_tuple(T) -> ids(tuple_to_list(T), I, Acc);
ids([H|T], I, Acc) -> ids(T, I, ids(H, I, Acc));
ids(_, _, Acc) -> Acc.

fmt(#insn{fmt=undefined}) -> "";
fmt(#insn{fmt=F}) -> F.

%%
%% Conditions. truth/1 has only comparisons, && and ||, or is a number
%%

num(N) -> {num,N,10,integer_to_list(N)}.

op(Op, Args) -> #op{ op = Op, line = 0, args = Args }.

simp(E=#op{op='?',args=[C,A,B]}) ->
    case truth(simp(C)) of
	{num,0,_,_} -> simp(B);
	{num,_,_,_} -> simp(A);
	C1 -> E#op{args=[C1,simp(A),simp(B)]}
    end;
simp(#op{op='&&',args=[A,B]}) -> both(truth(simp(A)), truth(simp(B)));
simp(#op{op='||',args=[A,B]}) -> either(truth(simp(A)), truth(simp(B)));
simp(#op{op='!',args=[A]}) -> no(truth(simp(A)));
simp(E=#op{op=cast,args=[T,A]}) -> value(E#op{args=[T,simp(A)]});
simp(E=#op{args=As}) ->
    lift(E, [simp(A) || A <- As], []);
simp(E) -> E.

%% (c ? 1 : 2) == 1 is c ? 1 == 1 : 2 == 1
lift(E, [#op{op='?',args=[C,A,B]}|As], Done) ->
    With = fun(V) -> E#op{args=lists:reverse(Done, [V|As])} end,
    simp(op('?', [C,With(A),With(B)]));
lift(E, [A|As], Done) -> lift(E, As, [A|Done]);
lift(E, [], Done) -> value(E#op{args=lists:reverse(Done)}).

value(E) ->
    try num(isa_sem:eval(E, #{})) catch throw:undefined -> E end.

truth(N={num,0,_,_}) -> N;
truth({num,_,_,_}) -> num(1);
truth(#op{op='?',args=[C,A,B]}) ->
    either(both(C, truth(A)), both(no(C), truth(B)));
truth(E=#op{op=Op}) when Op =:= '=='; Op =:= '!='; Op =:= '<'; Op =:= '>';
			 Op =:= '<='; Op =:= '>='; Op =:= '&&'; Op =:= '||' -> E;
truth(E) -> op('!=', [E,num(0)]).

both(N={num,0,_,_}, _) -> N;
both(_, N={num,0,_,_}) -> N;
both({num,_,_,_}, B) -> B;
both(A, {num,_,_,_}) -> A;
both(A, A) -> A;
both(A, B) -> op('&&', [A,B]).

either({num,0,_,_}, B) -> B;
either(A, {num,0,_,_}) -> A;
either(N={num,_,_,_}, _) -> N;
either(_, N={num,_,_,_}) -> N;
either(A, B) -> op('||', [A,B]).

no({num,0,_,_}) -> num(1);
no({num,_,_,_}) -> num(0);
no(#op{op='&&',args=[A,B]}) -> either(no(A), no(B));
no(#op{op='||',args=[A,B]}) -> both(no(A), no(B));
no(E=#op{op=Op}) ->
    E#op{op=maps:get(Op, #{ '==' => '!=', '!=' => '==', '<' => '>=',
			    '>=' => '<', '>' => '<=', '<=' => '>' })}.

known(#op{op='&&',args=[A,B]}, Flags) ->
    maps:merge(known(A, Flags), known(B, Flags));
known(#op{op='==',args=[{id,F},{num,N,_,_}]}, _) -> #{ F => N };
known(#op{op='!=',args=[{id,F},{num,0,_,_}]}, Flags) ->
    case lists:member(F, Flags) of
	true -> #{ F => 1 };
	false -> #{}
    end;
known(_, _) -> #{}.

%% n == sf: the assembler has n when it has sf
derived(#op{op='&&',args=[A,B]}) -> derived(A) ++ derived(B);
derived(#op{op='==',args=[{id,F},E]}) ->
    case sum(E) of
	{N,Ws=[_|_]} -> [{F,{sum,N,Ws}}] ++ [{G,{sum,0,[{F,1}]}} || {G,1} <- Ws, N =:= 0,
								    length(Ws) =:= 1];
	_ -> []
    end;
derived(_) -> [].

sum({num,N,_,_}) -> {N,[]};
sum({id,F}) -> {0,[{F,1}]};
sum(#op{op=cast,args=[_,E]}) -> sum(E);
sum(#op{op=Op,args=[A,B]}) when Op =:= '+'; Op =:= '-'; Op =:= '*' ->
    case {Op,sum(A),sum(B)} of
	{_,error,_} -> error;
	{_,_,error} -> error;
	{'+',{N,Ws},{M,Vs}} -> {N+M,Ws++Vs};
	{'-',{N,Ws},{M,Vs}} -> {N-M,Ws++[{V,-W} || {V,W} <- Vs]};
	{'*',{N,[]},{M,Vs}} -> {N*M,[{V,N*W} || {V,W} <- Vs]};
	{'*',{N,Ws},{M,[]}} -> {N*M,[{V,M*W} || {V,W} <- Ws]};
	_ -> error
    end;
sum(_) -> error.

code({num,N,_,_}) -> integer_to_list(N);
code({id,F}) -> isa:var(F);
code(#op{op=Op,args=[A,B]}) ->
    Ops = #{ '&&' => " andalso ", '||' => " orelse ", '==' => "=:=",
	     '!=' => "=/=", '<' => "<", '>' => ">", '<=' => "=<", '>=' => ">=",
	     '&' => " band ", '|' => " bor ", '+' => "+", '-' => "-",
	     '*' => "*" },
    case Ops of
	#{ Op := Text } -> ["(",code(A),Text,code(B),")"];
	_ -> throw({skip,{where,Op}})
    end;
code(_) -> throw({skip,where}).

%%
%% How it is written, and the term
%%
%% {arg,{field,F,Size,signed|any}}
%% {arg,{name,Calc,Table}}       Calc as in isa_asm_generate:calc/4
%% {arg,{calc,...}}
%% {arg,{mode,Mode,Refs,F}}      Refs are fields or numbers
%%

template(X=#insn{fmt=Fmt,scope=Scope,bits=Bits}, Params, I) ->
    Sized = [B || B={var,_,_,_} <- Bits] ++
	[{var,F,own_size(F, X, I),{little,own_sign(F, X, I)}} || F <- Params ++ fields(I),
						not is_map_key(F, X#insn.known)],
    Y = X#insn{ bits = Sized },
    Parts = case Fmt of
		undefined -> [];
		_ -> [tokens(isa_asm:scan_template(P), P, Y, Scope, I) ||
			 P <- isa:split(Fmt)]
	    end,
    %% the , is lost in split
    Template = lists:append(lists:join([$,], [T || {T,_} <- Parts])),
    Free = free(X),
    {Args,Done} =
	lists:foldl(
	  fun({lit,_}=A, {As,D}) -> {[A|As],D};
	     ({tag,T,Fs}, {As,D}) ->
		  New = [F || F <- Fs, is_list(F), lists:member(F, Free)],
		  case New -- D of
		      [] when New =/= []; Fs =:= [] -> {As,D};
		      [] -> {As,D};
		      _ -> {[{tag,T,[case F of
					 _ when is_integer(F) -> {const,F};
					 _ -> F
				     end || F <- Fs, is_integer(F) orelse
						lists:member(F, Free)]}|As],
			    D ++ New}
		  end
	  end, {[],[]}, lists:append([A || {_,A} <- Parts])),
    {Template, lists:reverse(Args, [{tag,isa:last(F),[F]} || F <- Free -- Done])}.

free(#insn{bits=Bits}) ->
    [V || {var,V,_,_} <- Bits] ++ [V || {ext,V,_,_} <- Bits].

own_size(F, #insn{name=Name}, #isa{modes=Modes}=I) ->
    case [isa:num(N) || #mode{pattern=P} <- [maps:get(Name, Modes, #mode{pattern=[]})],
			{G,N,_} <- P, G =:= F] of
	[N|_] -> N;
	[] -> size(F, I)
    end.

own_sign(F, #insn{name=Name}, #isa{modes=Modes}) ->
    case [S || #mode{pattern=P} <- [maps:get(Name, Modes, #mode{pattern=[]})],
	       {G,_,Opts} <- P, G =:= F, S <- [signed], lists:member(S, Opts)] of
	[signed] -> signed;
	[] -> unsigned
    end.

%% A parameter has the size it has where it is a field
size(F, I) ->
    case [isa:num(N) || {_,_,Vars,_} <- prefixes(I), {G,N} <- Vars, G =:= F] ++
	[N || {G,N} <- maps:to_list(I#isa.sizes), G =:= F] of
	[N|_] -> N;
	[] ->
	    Max = lists:max([0|[V || {_,Set,_,_} <- prefixes(I),
				     {G,V} <- Set, G =:= F]]),
	    length(integer_to_list(Max, 2))
    end.

tokens(Tokens, Part, X, Scope, I) ->
    case [T || T={arg,_} <- Tokens] of
	[] -> {Tokens, [{lit,string:trim(Part)}]};
	_ ->
	    {Ts,As} = lists:unzip([token(T, X, Scope, I) || T <- Tokens]),
	    {lists:append(Ts), lists:append(As)}
    end.

token({arg,{name,Table,F}}, X, Scope, I) ->
    named(Table, isa:name_expr(F), X, Scope, I);
token({arg,{_,_,F}}, _, _, _) -> throw({skip,{fmt,F}});
token({arg,A}, X, Scope, I) ->
    case Scope#scope.modes of
	#{ A := _ } ->
	    {_,#mode{name=Mode,pattern=P}} = lists:keyfind(A, 1, X#insn.modes),
	    #scope{fields=Fs} = maps:get(A, Scope#scope.modes),
	    Base = [maps:get(F, Fs) || {F,_,_} <- P, is_list(F)],
	    Refs = refs(Mode, Fs, I),
	    {[{arg,{mode,Mode,Refs,A++".ext"}}], [{tag,Mode,Base++[A++".ext"]}]};
	_ ->
	    E = isa:inline(isa:name_expr(A), Scope),
	    case E of
		{num,N,_,_} -> {[{int,N}],[]};
		{id,F} ->
		    {var,_,Size,{_,Sign}} = lists:keyfind(F, 2, X#insn.bits),
		    {[{arg,{field,F,Size,case Sign of
					     signed -> signed;
					     unsigned -> any
					 end}}],
		     [{tag,isa:last(F),[F]}]};
		_ -> {[{arg,calc(E, X, I)}], [{tag,A,ids(E, #isa{}) -- ["next"]}]}
	    end
    end;
token(T, _, _, _) -> {[T], []}.

refs(Mode, Fs, I) ->
    #{ Mode := #mode{params=Ps,pattern=P} } = I#isa.modes,
    [maps:get(F, Fs) || F <- Ps ++ [G || {G,_,_} <- P, is_list(G)]].

named(Table, E0, X, Scope, I) ->
    Names = isa:names(Table, I),
    E = isa:inline(E0, Scope),
    case value(E) of
	{num,N,_,_} ->
	    Name = proplists:get_value(N, Names, "?"),
	    {isa_asm:scan_template(Name),[{lit,Name}]};
	_ ->
	    Free = free(X),
	    Fs = ids(E, #isa{}) ++ part(E, X, Names, I),
	    {[{arg,{name,calc(E, X, I),Table}}],
	     [case lists:any(fun(F) -> lists:member(F, Free) end, Fs) of
		  true -> {tag,Table,Fs};
		  %% ax or eax from only the prefixes
		  false -> {lit,case E0 of {id,F} -> F; {_,_,F} -> F end}
	      end]}
    end.

%% x3 is sf * 32 + 3 in the table and {gpr,{3,1}} in the term, also when sf is
%% not a field in the instruction
part(E, #insn{bits=Bits}, Names, I) ->
    case isa:unit(I) =/= 8 andalso sum(E) of
	{N,[_|_]=Ws} ->
	    Sizes = [{W,Size} || {F,W} <- lists:keysort(2, Ws),
				 {var,F1,Size,_} <- Bits, F1 =:= F],
	    %% the fields are all the low bits
	    Total = lists:foldl(fun({W,Size}, T) when W =:= 1 bsl T -> T + Size;
				   (_, _) -> none
				end, 0, Sizes),
	    if Total =:= none -> [N];
	       N band ((1 bsl Total)-1) =/= 0 -> [N];
	       true -> [N bsr Total ||
			   lists:any(fun({V,_}) -> V >= 1 bsl Total end, Names)]
	    end;
	_ -> []
    end.

calc(E, X, I) ->
    Ix = #{ F => F || {var,F,_,_} <- X#insn.bits },
    try calc(isa:unit(I) div 8, E, X, Ix,
	     I#isa{addrsize=isa_sim_generate:pc_bits(I)})
    catch throw:undefined -> throw({skip,{fmt,E}}) end.

%% With instructions of one size pc is next - 4, and adrp in arm64 has
%% (pc & ~0xFFF): then there is {page,AddrSize,12,4}
calc(1, E, X, Ix, I) -> isa_asm_generate:calc(next_is_pc(E), X, Ix, I);
calc(Unit, E, X, Ix, I) ->
    case page(E) of
	{0,_} when Unit =:= 4 ->
	    try isa_asm_generate:calc(this_pc(E, Unit), X, Ix, I)
	    catch throw:undefined -> given(E, X, Ix, I) end;
	{0,_} -> isa_asm_generate:calc(this_pc(E, Unit), X, Ix, I);
	{K,E1} ->
	    {calc,{address,N},Cases,Signed} = isa_asm_generate:calc(E1, X, Ix, I),
	    {calc,{page,N,K,Unit},Cases,Signed}
    end.

%% imms - immr + 1: when immr is known from another operand it is a calculation
%% with only imms. {given,How,[{Field,Weight}]}
given(E, X=#insn{bits=Bits}, Ix, I) ->
    Fields = [{V,Size} || {var,V,Size,_} <- Bits, lists:member(V, ids(E, #isa{}))],
    length(Fields) > 1 orelse throw(undefined),
    Try = fun(G, Size) ->
		  Rest = [F || F={V,_} <- Fields, V =/= G],
		  F = fun(N, Seed) ->
			      isa_sem:eval(E, maps:from_list(
						[{G,N}|[{V,erlang:phash2({V,Seed}, 1 bsl S)} ||
							   {V,S} <- Rest]]))
		      end,
		  W = F(1, 0) - F(0, 0),
		  lists:all(fun(K) -> N = K rem (1 bsl Size),
				      F(N, K) =:= F(0, K) + N*W end, lists:seq(0, 100))
		      orelse throw(undefined),
		  E1 = replace(E, G, num(0)),
		  {calc,How,Cases,Signed} = isa_asm_generate:calc(E1, X, Ix, I),
		  {calc,{given,How,[{G,W}]},Cases,Signed}
	  end,
    case [C || {G,Size} <- Fields,
	       C <- try [Try(G, Size)] catch throw:undefined -> [] end] of
	[C|_] -> C;
	[] -> throw(undefined)
    end.

replace({id,V}, V, To) -> To;
replace(E=#op{args=As}, V, To) -> E#op{args=[replace(A, V, To) || A <- As]};
replace(E, _, _) -> E.

page(#op{op='&',args=[PC={id,"pc"},#op{op='~',args=[{num,M,_,_}]}]}) ->
    {length(integer_to_list(M, 2)), PC};
page(E=#op{args=As}) ->
    {Ks,As1} = lists:unzip([page(A) || A <- As]),
    {lists:max(Ks), E#op{args=As1}};
page(E) -> {0,E}.

this_pc({id,"pc"}, N) -> op('-', [{id,"pc"},num(N)]);
this_pc({id,"next"}, _) -> {id,"pc"};
this_pc(E=#op{args=As}, N) -> E#op{args=[this_pc(A, N) || A <- As]};
this_pc(E, _) -> E.

next_is_pc({id,"next"}) -> {id,"pc"};
next_is_pc(E=#op{args=As}) -> E#op{args=[next_is_pc(A) || A <- As]};
next_is_pc(E) -> E.

%%
%% Generated code
%%

modes(I) ->
    [{M,variants(M, I)} || {_,M} <- lists:sort(maps:to_list(I#isa.modes))].

ref(N) when is_integer(N) -> integer_to_list(N);
ref(F) -> isa:var(F).

refs(Refs) -> [[ref(R),","] || R <- Refs].

%% P={F_seg,0,..}
prefix_pattern(#insn{scope=#scope{fields=Fs}}, I) ->
    ["P={",lists:join(",", [ref(maps:get(F, Fs)) || F <- fields(I)]),"}"].

params(#mode{params=Ps,pattern=P}) -> Ps ++ [F || {F,_,_} <- P, is_list(F)].

param_patterns(M, #insn{scope=#scope{fields=Fs}}) ->
    refs([maps:get(F, Fs) || F <- params(M)]).

ext(X) -> ["{",lists:join(",", [isa:var(F) || F <- free(X)]),"}"].

args(#insn{args=As}) -> ["[",lists:join(",", [isa:arg(A) || A <- As]),"]"].

%% A pattern for the bits, and code with the modes in it
take(Bits, N, Done) ->
    {Head,Rest} = lists:splitwith(fun(B) -> element(1,B) =/= ext end, Bits),
    R = "R" ++ integer_to_list(N),
    Pattern = case Head of
		  [] -> R;
		  _ -> ["<<",[[isa:bin_field(B),","] || B <- Head],R,"/bitstring>>"]
	      end,
    {Pattern,
     case Rest of
	 [] -> Done(R);
	 [{ext,V,Mode,Refs}|Bits1] ->
	     {Next,Code} = take(Bits1, N+1, Done),
	     ["case dec_",Mode,"(",refs(Refs),"P,",R,")of{",isa:var(V),",",Next,
	      "}->",Code,";_->error end"]
     end}.

%% prefixes, and the modes. {dec_..}(Params,P,Bin) -> {Ext,Rest} | error
decoder(I) ->
    Fs = fields(I),
    [case isa:unit(I) of
	 8 -> [[["pfx(",Pattern,",P)",Code,";"] ||
		   {Pattern,Code} <- pfx(prefixes(I), Fs)],
	       "pfx(R,P)->{P,R}.\n"];
	 _ -> ""
     end,
     [[[["dec_",M#mode.name,"(",param_patterns(M, X),prefix_pattern(X, I),",",
	 Pattern,")",isa:guards(X),"->",Code,";"] ||
	   X <- Xs,
	   {Pattern,Code} <- [take(X#insn.bits, 1,
				   fun(R) -> ["{",ext(X),",",R,"}"] end)]],
       "dec_",M#mode.name,"(",["_," || _ <- params(M)],"_,_)->error.\n"] ||
	 {M,Xs} <- modes(I)]].

%% a second prefix of the same kind makes the first one a separate instruction
pfx(Prefixes, Fs) ->
    [begin
	 Pattern = ["<<",[[isa:bin_field(B),","] || B <- Bits],"R/binary>>"],
	 Both = [{F,integer_to_list(V)} || {F,V} <- Set] ++
	     [{F,isa:var(F)} || {F,_} <- Vars],
	 New = lists:foldl(fun({F,V}, P) ->
				   ["setelement(",ix(F, Fs),",",P,",",V,")"]
			   end, "P", Both),
	 {Pattern, [[" when element(",ix(F, Fs),",P)=:=0"] || {F,_} <- [hd(Set)]] ++
	      ["->",case Vars of
			[] -> ["pfx(R,",New,")"];
			_ -> ["{",New,",R}"]   %% must be the last
		    end]}
     end || {_,Set,Vars,Bits} <- Prefixes, Set =/= []].

ix(F, Fs) -> integer_to_list(length(lists:takewhile(fun(G) -> G =/= F end, Fs))+1).

none(I) -> ["{",lists:join(",", ["0" || _ <- fields(I)]),"}"].

%% a prefix that is not for an instruction
alone(I, Code) ->
    [[["alone(<<",[[isa:bin_field(B),","] || B <- Bits],"R/binary>>",Code(Name, Vars),
       ";"] || {Name,_,Vars,Bits} <- prefixes(I)]].

dis(I) ->
    Mod = isa:module(I, "_dis"),
    Asm = isa:module(I, "_asm"),
    Clauses = [begin
		   {Pattern,Code} =
		       take(X#insn.bits, 1,
			    fun(R) -> ["{",isa:atom(X#insn.name),",",args(X),",",R,"}"]
			    end),
		   {[Pattern,",",prefix_pattern(X, I)],
		    [isa:guards(X),"->",Code]}
	       end || X <- I#isa.insns],
    source(Mod, "isa_dis_generate", I,
	   ["-module(",Mod,").\n"
	    "-export([decode/1,disassemble/1,format/1,format/2,list/2]).\n"
	    "-compile([nowarn_unused_vars,nowarn_opportunistic]).\n",
	    case isa:unit(I) of
		 8 -> ["decode(Bin)->{P,R}=pfx(Bin,",none(I),"),"
		       "case dec(R,P)of "
		       "{Name,Args,Rest}->{term(Name,Args,pairs(P)),Rest};"
		       "error->alone(Bin)end.\n"];
		 _ -> ["decode(Bin= <<",word(I),",Rest/binary>>)->"
		       "case dec(<<W:",integer_to_list(isa:unit(I)),">>,{})of "
		       "{Name,Args,<<>>}->{term(Name,Args,[]),Rest};"
		       "error->alone(Bin)end;"
		       "decode(Bin)->alone(Bin).\n"]
	     end,
	    "term(Name,[],[])->{Name,[]};"
	    "term(Name,[A],[])->{Name,A};"
	    "term(Name,As,[])->{Name,As};"
	    "term(Name,As,P)->{Name,[{prefix,P}|As]}.\n",
	    case isa:unit(I) of
		8 -> ["pairs({",lists:join(",", [isa:var(F) || F <- fields(I)]),"})->"
		      "[FV||{_,V}=FV<-[",
		      lists:join(",", [["{",isa:atom(F),",",isa:var(F),"}"] ||
					  F <- fields(I)]),
		      "],V=/=0].\n"];
		_ -> ""
	    end,
	    alone(I, fun(Name, Vars) ->
			     [")->{{",isa:atom(Name),",[",
			      lists:join(",", [["{",isa:atom(F),",",isa:var(F),"}"] ||
						  {F,_} <- Vars]),"]},R}"]
		     end),
	    "alone(Bin)->{error,{unknown_opcode,Bin}}.\n",
	    isa:chain("dec", Clauses, {"R,P","error"}),
	    decoder(I),
	    "disassemble(Bin)->disassemble(Bin,[]).\n"
	    "disassemble(<<>>,Acc)->lists:reverse(Acc);"
	    "disassemble(Bin,Acc)->case decode(Bin)of "
	    "{error,_}=Err->{error,{lists:reverse(Acc),Err,Bin}};"
	    "{Instr,Rest}->disassemble(Rest,[Instr|Acc])end.\n"
	    "format(Instr)->format(Instr,0).\n"
	    "format(Instr,PC)->isa_flex:format(",Asm,",Instr,PC).\n"
	    "list(PC,Bin)->isa_flex:list(",Mod,",",Asm,",PC,Bin).\n"]).

source(Mod, By, I, Code) ->
    {Mod, unicode:characters_to_binary(
	    ["%%% Generated from the ", I#isa.machine,
	     " description by ",By,". Do not edit\n",
	     [io_lib:format("%% line ~w not here: ~0kp~n", [L,R]) ||
		 {L,R} <- I#isa.skipped],
	     isa:layout(Code)])}.

%% A pattern for an instruction, when they are of the same size
word(I) ->
    ["W:",integer_to_list(isa:unit(I)),
     case isa:swapped(I) of true -> "/little"; false -> "" end].

%% encode/1, and what isa_flex must know: form/3 and mode_form/4 give the
%% number of the variant and the values of the fields
asm(I) ->
    Mod = isa:module(I, "_asm"),
    Insns = lists:enumerate(I#isa.insns),
    Modes = modes(I),
    Head = fun(X) -> [isa:atom(X#insn.name),",",args(X),",",prefix_pattern(X, I)] end,
    Fs = fields(I),
    source(Mod, "isa_asm_generate", I,
	   ["-module(",Mod,").\n"
	    "-export([encode/1,string/1,file/1,syntax/0,info/0]).\n"
	    "-export([form/3,mode_form/4]).\n"
	    "-compile([nowarn_unused_vars,nowarn_opportunistic]).\n"
	    "string(Text)->isa_asm:string(",Mod,",Text).\n"
	    "file(File)->isa_asm:file(",Mod,",File).\n"
	    "encode({Name,{prefix,L}})->encode(Name,[],L);"
	    "encode({Name,[{prefix,L}|As]})->encode(Name,As,L);"
	    "encode({Name,As})when is_list(As)->encode(Name,As,[]);"
	    "encode({Name,A})->encode(Name,[A],[]).\n",
	    [["encode(",isa:atom(Name),",[",
	      lists:join(",", [["{",isa:atom(F),",",isa:var(F),"}"] || {F,_} <- Vars]),
	      "],[])-><<",isa:bin_pattern(Bits),">>;"] || {Name,_,Vars,Bits} <- prefixes(I)],
	    "encode(Name,As,L)->P={",
	    lists:join(",", [["proplists:get_value(",isa:atom(F),",L,0)"] || F <- Fs]),
	    "},",case isa:unit(I) of
		     8 -> "<<(pre(P))/binary,(enc(Name,As,P))/binary>>.\n";
		     U -> ["<<W:",integer_to_list(U),">> =enc(Name,As,P),<<",
			   word(I),">>.\n"]
		 end,
	    case isa:unit(I) of
		8 -> ["pre({",lists:join(",", [isa:var(F) || F <- Fs]),
		      "})->iolist_to_binary([",
		      lists:join(",", [pre(P) || P={_,Set,_,_} <- prefixes(I),
						 Set =/= []]),"]).\n"];
		_ -> ""
	    end,
	    isa:chain("enc", [{Head(X),[ranges(X),"->",bytes(X)]} || {_,X} <- Insns],
		      {"Name,As,P","error({no_such_instruction,{Name,As,P}})"}),
	    isa:chain("form",
		      [{Head(X),[isa:guards(X),"->{",integer_to_list(N),",[",
				 lists:join(",", [isa:var(F) || F <- free(X)]),"]}"]} ||
			  {N,X} <- Insns], {"Name,As,P","false"}),
	    [[[["enc_",M#mode.name,"(",param_patterns(M, X),prefix_pattern(X, I),",",
		ext(X),")",ranges(X),"->",bytes(X),";"] || X <- Xs],
	      "enc_",M#mode.name,"(",["_," || _ <- params(M)],"_,Ext)->"
	      "error({no_such_instruction,{",isa:atom(M#mode.name),",Ext}}).\n"] ||
		{M,Xs} <- Modes],
	    [["mode_form(",isa:atom(M#mode.name),",{",
	      lists:join(",", [ref(maps:get(F, (X#insn.scope)#scope.fields)) ||
				  F <- params(M)]),"},",prefix_pattern(X, I),",",
	      ext(X),")",isa:guards(X),"->{",integer_to_list(N),",[",
	      lists:join(",", [isa:var(F) || F <- free(X)]),"]};"] ||
		{M,Xs} <- Modes, {N,X} <- lists:enumerate(Xs)],
	    "mode_form(_,_,_,_)->false.\n",
	    io_lib:format("info()->~0kp.\n", [info(I, Modes)]),
	    io_lib:format("syntax()->~0kp.\n",
			  [{[{X#insn.name,form(N, X),X#insn.args} || {N,X} <- Insns],
			    [{M#mode.name,params(M),
			      [form(N, X) || {N,X} <- lists:enumerate(Xs)]} ||
				{M,Xs} <- Modes]}])]).

form(N, X=#insn{known=Known,derived=Derived,template=T}) ->
    {N, free(X), lists:sort(maps:to_list(Known)) ++ Derived, T}.

info(I, Modes) ->
    Tables = [T || X <- I#isa.insns ++ lists:append([Xs || {_,Xs} <- Modes]),
		   {arg,{name,_,T}} <- X#insn.template],
    #{ endian => I#isa.endian,
       addrsize => I#isa.addrsize,
       word => case isa:unit(I) of 8 -> 16; U -> U end,
       unit => isa:unit(I) div 8,
       hex => maps:get("hex", I#isa.options, "$"),
       names => #{ T => isa:names(T, I) || T <- lists:usort(Tables) },
       pseudos => isa_asm_generate:pseudos(I),
       fields => fields(I),
       prefixes => [Name || {Name,_,[],_} <- prefixes(I)],
       %% {Name,Field,Value}
       set => [{Name,F,V} || {Name,[{F,V}],[],_} <- prefixes(I)] }.

pre({_,Set,Vars,Bits}) ->
    Test = [[isa:var(F),"=:=",integer_to_list(V)] || {F,V} <- Set] ++
	[],
    Any = case Vars of
	      [] -> lists:join(" andalso ", Test);
	      _ -> lists:join(" orelse ", Test ++ [[isa:var(F),"=/=0"] || {F,_} <- Vars])
	  end,
    ["if ",Any,"-><<",isa:bin_pattern(Bits),">>;true-><<>> end"].

bytes(#insn{bits=Bits}) ->
    ["<<",lists:join(",", [case B of
			       {ext,V,Mode,Refs} ->
				   ["(enc_",Mode,"(",refs(Refs),"P,",isa:var(V),
				    "))/bitstring"];
			       _ -> isa:bin_field(B)
			   end || B <- Bits]),">>"].

ranges(X=#insn{bits=Bits,guards=Gs}) ->
    case [case Sign of
	      signed -> [isa:var(V),">=",integer_to_list(-(1 bsl (N-1))),",",
			 isa:var(V),"=<",integer_to_list((1 bsl (N-1))-1)];
	      unsigned -> [isa:var(V),">=0,",isa:var(V),"=<",
			   integer_to_list((1 bsl N)-1)]
	  end || {var,V,N,{_,Sign}} <- Bits] ++ Gs of
	[] -> isa:guards(X);
	All -> [" when ",lists:join(",", All)]
    end.

%%
%% Simulator
%%
%% mr_Mode_Name(Params,P,Ext,S) -> {Value,S1} and mw_Mode_Name(..,V,S) -> S1 read
%% and write what a mode has
%%

sim(I) ->
    Modes = modes(I),
    {Clauses,Skipped} =
	lists:foldr(
	  fun({N,X}, {Cs,Ss}) ->
		  try [insn(N, X, I)|Cs] of
		      Cs1 -> {Cs1,Ss}
		  catch
		      throw:{sem,Line,Reason} -> {Cs,[{Line,Reason}|Ss]}
		  end
	  end, {[],[]}, lists:enumerate(I#isa.insns)),
    Mask = isa_sim_generate:mask(isa_sim_generate:pc_bits(I)),
    {[%% where the code is, with the macro code_address(pc) if there is one
      "step(S=#s{pc=PC})->Code=code(code_address(PC,S),",
      case isa:unit(I) of 8 -> "15"; U -> integer_to_list(U div 8) end,",S),"
      "try exec(Code,S#s{writes=[]})of "
      "{ok,S1}->{ok,S1#s{pc=S1#s.npc}};"
      "illegal->{error,{illegal,PC,peek(code_address(PC,S),S)}}"
      "catch throw:{trap,N}->{error,{trap,N,PC}}end.\n"
      "trap(N)->throw({trap,N}).\n",
      code_address(I),
      "exec(Code,S)->",
      case isa:unit(I) of
	  8 -> ["{P,R}=pfx(Code,",none(I),"),"];
	  _ -> ["<<",word(I),">> =Code,P={},R= <<W:",integer_to_list(isa:unit(I)),">>,"]
      end,
      "NPC=S#s.pc+byte_size(Code),"
      "case dec(R,P,NPC,S)of error->alone(Code,S);Done->Done end.\n",
      alone(I, fun(_, _) ->
		       [",S)->{ok,S#s{npc=(S#s.pc+1)band ",Mask,"}}"]
	       end),
      "alone(_,_)->illegal.\n",
      isa:chain("dec", [C || {C,_} <- Clauses], {"R,P,NPC,S","error"}),
      [F || {_,F} <- Clauses],
      decoder(I),
      [access(M, Xs, I) || {M,Xs} <- Modes]], Skipped}.

code_address(I) ->
    case I#isa.macros of
	#{ "code_address" := #macro{params=[_]} } ->
	    X = #insn{ sem = [#op{op='=',line=0,
				  args=[{id,"cycles"},
					#call{line=0,func={id,"code_address"},
					      args=[{id,"pc"}]}]}] },
	    {Code,S} = isa_sem:insn(X, #{}, #{}, I),
	    ["code_address(_,S)->",Code,S,"#s.cycles.\n"];
	_ -> "code_address(PC,_)->PC.\n"
    end.

insn(N, X, I) ->
    Mask = isa_sim_generate:mask(isa_sim_generate:pc_bits(I)),
    {Code,S} = isa_sem:insn(X, (op_refs(X))#{ "next" => {val,"NPC"} },
			    mode_refs(X, I), I),
    Name = ["i",integer_to_list(N),"_",
	    [C || C <- X#insn.name, C >= $a, C =< $z]],
    Vars = refs(free(X)),
    {Pattern,Call} =
	take(X#insn.bits, 1,
	     fun(R) -> [Name,"(",Vars,"P,(NPC-byte_size(",R,"))band ",Mask,",S)"] end),
    {{[Pattern,",",prefix_pattern(X, I),",NPC,S"], [isa:guards(X),"->",Call]},
     [Name,"(",Vars,prefix_pattern(X, I),",NPC,S0)->S=S0#s{npc=NPC},",
      Code,"{ok,",S,"}.\n"]}.

op_refs(#insn{scope=#scope{fields=Fs}}) -> #{ F => {val,ref(V)} || F := V <- Fs }.

%% {Instance,Name}: the fields, and what is defined in the mode
mode_refs(#insn{scope=#scope{modes=Ms},modes=Modes,bits=Bits}, I) ->
    maps:from_list(
      lists:append(
	[begin
	     #{ Inst := #scope{fields=Fs} } = Ms,
	     {ext,_,Mode,Refs} = lists:keyfind(Inst++".ext", 2, Bits),
	     Args = [refs(Refs),"P,",isa:var(Inst++".ext")],
	     [{{Inst,N},{shared,Mode,N,Args}} || N <- defined(M, I)] ++
		 [{{Inst,F},{val,ref(V)}} || F := V <- Fs]
	 end || {Inst,M} <- Modes])).

defined(M, I) ->
    lists:usort([Name || X <- variants(M, I), Name <- maps:keys(isa:defs(X#insn.stmts))]).

access(M=#mode{name=Mode}, Xs, I) ->
    [access(How, Name, M, Xs, I) || Name <- defined(M, I), How <- [read,write],
				    Mode =/= ""].

access(How, Name, M, Xs, I) ->
    {F,V} = case How of read -> {"mr_",""}; write -> {"mw_","V,"} end,
    Clauses = [[F,M#mode.name,"_",Name,"(",param_patterns(M, X),
		prefix_pattern(X, I),",",ext(X),",",V,"S)",isa:guards(X),"->",Code] ||
		  X <- Xs, is_map_key(Name, isa:defs(X#insn.stmts)),
		  Code <- try [isa_sem:access(How, Name, needed(Name, X#insn.stmts),
					      %% S is before anything is done
					      (op_refs(X))#{ "next" => {val,"S#s.npc"} },
					      mode_refs(X, I), I)]
			  catch throw:{sem,_,{unsupported,{assign,_}}} -> [] end],
    [[lists:join(";", Clauses),".\n"] || Clauses =/= []].

%% Only the values that Name is made of
needed(Name, Stmts) ->
    Defs = isa:defs(Stmts),
    All = need([Name], Defs, []),
    [S || S <- Stmts, lists:member(def_name(S), All)].

need([N|Ns], Defs, Done) ->
    case Defs of
	#{ N := E } ->
	    case lists:member(N, Done) of
		true -> need(Ns, Defs, Done);
		false -> need(ids(E, #isa{}) ++ Ns, Defs, [N|Done])
	    end;
	_ -> need(Ns, Defs, Done)
    end;
need([], _, Done) -> Done.

def_name({operand,_,_,Name,_}) -> Name;
def_name({local,_,Name,_}) -> Name.
