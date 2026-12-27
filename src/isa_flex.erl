%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Text to and from instructions for the machines in isa_flex_generate.
%%%    isa_asm does the rest: lines, labels, directives and expressions.
%%%
%%%    To assemble all ways to write an instruction are tried, and of those
%%%    that match the text the shortest is used (the first of them).
%%% @end

-module(isa_flex).

-export([format/3, list/4]).
-export([prepare/2, use/1, assemble/7]).

%%
%% Instruction to text
%%

format(Asm, Instr, PC) ->
    Info = Asm:info(),
    {Insns,Modes} = Asm:syntax(),
    {Prefixes,Text} =
	format(Asm, Instr, PC, Insns,
	       maps:from_list([{M,{Ps,Fs}} || {M,Ps,Fs} <- Modes]), Info),
    lists:flatten([[[P," "] || P <- Prefixes], Text]).

format(Asm, Instr={Name,Args0}, PC, Insns, Modes, Info) ->
    {Prefix,Args} = split(Args0),
    Fields = maps:get(fields, Info),
    P = list_to_tuple([proplists:get_value(list_to_atom(F), Prefix, 0) || F <- Fields]),
    case Asm:form(Name, Args, P) of
	{N,Values} ->
	    {_,{N,Free,Known,Template},_} = lists:nth(N, Insns),
	    Next = PC + byte_size(Asm:encode(Instr)),
	    Vs = values(Free ++ Fields, Values ++ tuple_to_list(P), Known),
	    put(isa_flex_seen, [F || {F,V} <- Known, is_integer(V)]),
	    Text = isa_asm:spaces(tokens(Template, Vs, {Asm,P,Next,Modes,Info})),
	    Seen = erase(isa_flex_seen),
	    %% a prefix that is not seen in the operands: rep movsb
	    Unseen = [S || {S,F,V} <- maps:get(set, Info), maps:get(F, Vs) =:= V,
			   not lists:member(F, Seen)],
	    {Unseen, text([atom_to_list(Name)," ",Text])};
	false ->
	    {[], text([atom_to_list(Name)," ",
		       lists:join(",", [integer_to_list(V) || {_,V} <- Args])])}
    end.

text(T) -> lists:flatten(string:trim(lists:flatten(T))).

split({prefix,L}) -> {L,[]};
split([{prefix,L}|As]) -> {L,As};
split(As) when is_list(As) -> {[],As};
split(A) -> {[],[A]}.

values(Names, Values, Known) ->
    maps:merge(known(Known), maps:from_list(lists:zip(Names, Values))).

value(N, _) when is_integer(N) -> N;
value(F, Vs) -> maps:get(F, Vs).

tokens(Template, Vs, Env) -> lists:append([token(T, Vs, Env) || T <- Template]).

token({arg,{mode,Mode,Refs,Ext}}, Vs, Env={Asm,P,_,Modes,#{fields := Fields}}) ->
    Params = [value(R, Vs) || R <- Refs],
    {N,Values} = Asm:mode_form(list_to_atom(Mode), list_to_tuple(Params), P,
			       maps:get(Ext, Vs)),
    #{ Mode := {Names,Forms} } = Modes,
    {N,Free,Known,Template} = lists:nth(N, Forms),
    seen([F || {F,V} <- Known, is_integer(V), lists:any(fun(T) -> shows(T, Fields) end, Template)]),
    tokens(Template, values(Names ++ Free ++ Fields,
			    Params ++ Values ++ tuple_to_list(P), Known), Env);
token({arg,{name,Calc={calc,_,Cases,_},Table}}, Vs, {_,_,Next,_,#{names := Names}}) ->
    seen([F || {Known,_,_,_,Runs} <- Cases,
	       F <- [K || {K,_} <- Known] ++ [K || {K,_,_,_} <- Runs]]),
    [proplists:get_value(isa_asm:calc_value(Calc, Vs, Next), maps:get(Table, Names),
			 "?")];
token(T, Vs, {_,_,Next,_,Info}) -> [isa_asm:text(T, Vs, Next, Info)].

%% Is there something in the text that is special for the variant? A number is not
shows({id,_}, _) -> true;
shows({arg,{name,{calc,_,Cases,_},_}}, Prefix) ->
    lists:any(fun({_,_,_,_,Runs}) ->
		      lists:any(fun({F,_,_,_}) -> not lists:member(F, Prefix) end, Runs)
	      end, Cases);
shows(_, _) -> false.

seen(Fs) -> put(isa_flex_seen, Fs ++ get(isa_flex_seen)).

list(_, _, _, <<>>) -> ok;
list(Dis, Asm, PC, Bin) ->
    {Text,Rest} = case Dis:decode(Bin) of
		      {error,_} -> isa_asm:data(Bin, maps:get(unit, Asm:info()), Asm:info());
		      {Instr,Rest0} -> {Dis:format(Instr, PC),Rest0}
		  end,
    N = byte_size(Bin) - byte_size(Rest),
    io:format("~8.16.0b  ~-30s ~s~n",
	      [PC, [io_lib:format("~2.16.0b ", [B]) || <<B>> <= binary:part(Bin, 0, N)],
	       Text]),
    list(Dis, Asm, PC+N, Rest).

%%
%% Text to instruction
%%

prepare({Insns,Modes}, #{tokens := Tokens}) ->
    {maps:groups_from_list(fun({Name,_,_}) -> string:lowercase(Name) end, Insns),
     maps:from_list([{M,{Ps,Fs}} || {M,Ps,Fs} <- Modes]),
     Insns,
     %% names that can not be labels
     #{ Id => true || _ := Names <- Tokens, {_,Ts,_} <- Names, {id,Id} <- Ts }}.

use({_,_,Insns,Registers}) ->
    put(isa_flex_insns, Insns),
    put(isa_flex_registers, Registers).

%% {ok,Binary} | error. Size is the size it must have, or any. A label that is
%% not known yet is far away
assemble(Asm, Name, Ts, PC, Syntax, Size, Env) ->
    assemble(Asm, Name, Ts, PC, Syntax, Size, Env, #{}).

%% Set has the prefixes that were written before the instruction
assemble(Asm, Name, Ts, PC, Syntax={Insns,Modes,_,_}, Size, {Info,Syms}, Set) ->
    Forms = maps:get(Name, Insns, []),
    Relative = lists:any(fun({_,{_,_,_,T},_}) -> relative(T) end, Forms),
    Try = fun(Tokens, Info1) ->
		  [Found1 || Len <- case Info of
				  _ when not Relative -> [0];
				  #{unit := 1} -> lists:seq(1, 15);
				  #{unit := N} -> [N]
			      end,
			     Form <- Forms,
			     {_,Bin}=Found1 <-
				 instruction(Asm, Form, Tokens, Set,
					     {Asm,PC,PC+Len,Modes,Info1,Syms}),
			     not Relative orelse byte_size(Bin) =:= Len]
	  end,
    Short = Info#{ short => true },
    Found = first([fun() -> Try(Ts, Info) end,
		   fun() -> Try(zero(Ts), Info) end,
		   fun() -> one_size(Try(Ts, Short)) end,
		   fun() -> one_size(Try(zero(Ts), Short)) end]),
    case [Bin || Bin <- Found, Size =:= any orelse byte_size(Bin) =:= Size] of
	[] ->
	    case lists:member(Name, maps:get(prefixes, Info)) of
		true when Ts =:= [], Set =:= #{} -> {ok,Asm:encode({list_to_atom(Name),[]})};
		true ->
		    prefixed(Asm, Name, Ts, PC, Syntax, Size, {Info,Syms}, Set);
		false -> error
	    end;
	[B|Bs] ->
	    {ok,lists:foldl(fun(X, Best) when byte_size(X) < byte_size(Best) -> X;
			       (_, Best) -> Best
			    end, B, Bs)}
    end.

first([F|Fs]) ->
    case F() of
	[] -> first(Fs);
	Found -> [Bin || {_,Bin} <- Found]
    end;
first([]) -> [].

%% mov eax,[ebx] can only be a dword, but inc [ebx] can be anything
one_size(Found) ->
    case lists:usort([Size || {Size,_} <- Found]) -- [none] of
	[_] -> Found;
	[] -> Found;
	_ -> []
    end.

%% lock add [bx],ax is one instruction, or two if the prefix has nothing to do
%% with it
prefixed(Asm, Name, [{id,Next0}|Ts], PC, Syntax, Size, Env={Info,_}, Set) ->
    Next = string:lowercase(Next0),
    More = #{ F => V || {N,F,V} <- maps:get(set, Info), N =:= Name,
			not is_map_key(F, Set) },
    case More =/= #{} andalso
	assemble(Asm, Next, Ts, PC, Syntax, Size, Env, maps:merge(Set, More)) of
	{ok,Bin} -> {ok,Bin};
	_ when Set =/= #{} -> error;
	_ ->
	    First = Asm:encode({list_to_atom(Name),[]}),
	    Size1 = case Size of any -> any; _ -> Size - byte_size(First) end,
	    case assemble(Asm, Next, Ts, PC + byte_size(First), Syntax, Size1, Env) of
		{ok,Bin} -> {ok,<<First/binary,Bin/binary>>};
		error -> error
	    end
    end;
prefixed(_, _, _, _, _, _, _, _) -> error.

%% [bp] is [bp+0] when there is no other way to write it
zero([$]|Ts]) -> [$+,{int,0},$]|Ts];
zero([T|Ts]) -> [T|zero(Ts)];
zero([]) -> [].

relative(Template) ->
    lists:any(fun({arg,{calc,{page,_,_,_},_,_}}) -> true;
		 ({arg,{calc,{address,_},Cases,_}}) ->
		      lists:any(fun({_,P,_,_,_}) -> P =/= 0 end, Cases);
		 (_) -> false
	      end, Template).

instruction(Asm, {Name,{_,Free,Known,Template},Args}, Ts, Set, Env) ->
    Fields = maps:get(fields, element(5, Env)),
    #{names := _, set := Prefixes} = element(5, Env),
    [{maps:get(size, As, none),Bin} ||
	    Start <- merge(Set, known(Known)),
	    {As0,[]} <- match(Template, Ts, Start, Env),
	    As <- [derived(Known, derived(Known, As0))],
	    lists:all(fun(F) -> is_map_key(F, As) end, Free),
	    P <- [[{list_to_atom(F),maps:get(F, As, 0)} || F <- Fields]],
	    Instr <- [{list_to_atom(Name),[{prefix,P}|args(Args, As)]}],
	    Bin <- try [Asm:encode(Instr)]
		   catch error:{no_such_instruction,_} -> [] end,
	    same(Asm, As, list_to_tuple([V || {_,V} <- P])),
	    %% only the prefixes that are written, or part of an operand
	    [] =:= [F || {_,F,V} <- Prefixes, maps:get(F, As, 0) =:= V,
			 not is_map_key(F, Set)] orelse
		[] =:= [F || {N,F,_} <- Prefixes,
			     lists:member(N, unseen(Asm, Instr, Env)),
			     not is_map_key(F, Set)]].

known(Known) -> #{ F => V || {F,V} <- Known, is_integer(V) }.

%% Fields that are not in the text, but can be calculated from the others
derived([{F,{sum,N,Ws}}|Known], As) ->
    case is_map_key(F, As) orelse
	not lists:all(fun({G,_}) -> is_map_key(G, As) end, Ws) of
	true -> derived(Known, As);
	false -> derived(Known, As#{ F => N + lists:sum([maps:get(G, As)*W || {G,W} <- Ws]) })
    end;
derived([_|Known], As) -> derived(Known, As);
derived([], As) -> As.

unseen(Asm, Instr, {_,_,_,Modes,Info,_}) ->
    {Unseen,_} = format(Asm, Instr, 0, get(isa_flex_insns), Modes, Info),
    Unseen.

args(Args, As) ->
    [case A of
	 {lit,L} -> list_to_atom(L);
	 {tag,T,Fs} ->
	     {list_to_atom(T), case [case F of {const,N} -> N; _ -> maps:get(F, As) end ||
					F <- Fs] of
				   [V] -> V;
				   Vs -> list_to_tuple(Vs)
			       end}
     end || A <- Args].

%% The modes that were matched must be what the bytes mean. As has
%% {mode,Ext} => {Mode,Refs,N,As} for each
same(Asm, As, P) ->
    lists:all(fun({{mode,Ext},{Mode,Refs,N,As1}}) ->
		      Params = list_to_tuple([value(R, As) || R <- Refs]),
		      case Asm:mode_form(list_to_atom(Mode), Params, P,
					 maps:get(Ext, As)) of
			  {N,_} -> same(Asm, As1, P);
			  _ -> false
		      end;
		 (_) -> true
	      end, maps:to_list(As)).

%% All ways: [{Fields,Rest}]
match([{arg,{calc,{given,How,Given},Cases,Signed}}|Template], Ts, As, Env) ->
    case lists:all(fun({F,_}) -> is_map_key(F, As) end, Given) of
	true ->
	    K = lists:sum([maps:get(F, As)*W || {F,W} <- Given]),
	    match([{arg,{less,K,{calc,How,Cases,Signed}}}|Template], Ts, As, Env);
	false -> []
    end;
match([{arg,A}|Template], Ts, As, Env) ->
    [Done || {New,Rest} <- arg(A, Ts, Env),
	     All <- merge(New, As),
	     Done <- match(Template, Rest, All, Env)];
%% bx+-2 is bx-2
match([$+,A={arg,{field,_,_,_}}|Template], [$-|_]=Ts, As, Env) ->
    match([A|Template], Ts, As, Env);
match([{id,A}|Template], [{id,B}|Ts1]=Ts, As, Env) ->
    case string:equal(A, B, true) of
	true -> match(Template, Ts1, As, Env);
	false ->
	    case {Template,Ts1,element(5, Env)} of
		{[{id,"ptr"}|Template1],[$:|_],#{short := true}} ->
		    match(Template1, Ts, As#{ size => A }, Env);
		_ -> []
	    end
    end;
%% short: dword ptr can be left out before an address
match([{id,Size},{id,"ptr"}|Template], [T|_]=Ts, As, Env) when T =:= $[ ->
    case element(5, Env) of
	#{short := true} -> match(Template, Ts, As#{ size => Size }, Env);
	_ -> []
    end;
match([T|Template], [T|Ts], As, Env) -> match(Template, Ts, As, Env);
match([], Ts, As, _) -> [{As,Ts}];
match(_, _, _, _) -> [].

%% the same field must have the same value
merge(New, As) ->
    case lists:all(fun({F,V}) -> maps:get(F, As, V) =:= V end, maps:to_list(New)) of
	true -> [maps:merge(As, New)];
	false -> []
    end.

arg({name,Calc,Table}, Ts, {_,_,Next,_,Info=#{tokens := Names},_}) ->
    [{maps:from_list(Fs),Rest} || {_,Name,V} <- maps:get(Table, Names),
				  Rest <- case {Name,Info} of
					      %% [eax+ebx]
					      {[$*,{int,1}],#{short := true}}
						when hd(Ts) =/= $* -> [Ts];
					      %% ds:[0x100]
					      {[{id,_},$:],#{short := true}}
						when V =:= 0, hd(Ts) =:= $[ -> [Ts];
					      _ -> [isa_asm:after_name(Name, Ts)]
					  end,
				  Rest =/= false,
				  Fs <- isa_asm:solve(Calc, V, Next)];
arg({mode,Mode,Refs,Ext}, Ts, Env={_,_,_,Modes,#{fields := Prefix},_}) ->
    #{ Mode := {Params,Forms} } = Modes,
    [{All#{ Ext => list_to_tuple([maps:get(F, As) || F <- Free]),
	    {mode,Ext} => {Mode,Refs,N,As} },Rest} ||
	{N,Free,Known,Template} <- Forms,
	{As0,Rest} <- match(Template, Ts, known(Known), Env),
	As <- [derived(Known, As0)],
	lists:all(fun(F) -> is_map_key(F, As) end, Free),
	All <- outside(lists:zip(Params, Refs), As, maps:with([size|Prefix], As))];
arg({less,K,A}, Ts, {_,PC,Next,_,_,Syms}) ->
    case isa_asm:expr(Ts) of
	{E,Rest} ->
	    case isa_asm:eval(E, PC, Syms) of
		V when is_integer(V) ->
		    [{maps:from_list(Fs),Rest} || Fs <- isa_asm:solve(A, V-K, Next)];
		_ -> []
	    end;
	error -> []
    end;
arg(A, Ts, {_,PC,Next,_,_,Syms}) ->
    case isa_asm:expr(Ts) of
	{E,Rest} ->
	    V = case isa_asm:eval(E, PC, Syms) of
		    N when is_integer(N) -> N;
		    {undefined,Name} ->
			case get(isa_flex_registers) of
			    #{ Name := _ } -> none;
			    _ -> unknown(A, Next)
			end;
		    _ -> none
		end,
	    [{maps:from_list(Fs),Rest} || is_integer(V),
					  Fs <- isa_asm:solve(A, V, Next)];
	error -> []
    end.

unknown({calc,{address,N},_,_}, Next) -> (Next + (1 bsl min(N-2, 30))) band ((1 bsl N)-1);
unknown({field,_,Size,_}, _) when Size =< 8 -> none;
unknown({field,_,16,_}, _) -> 16#7FFF;
unknown(_, _) -> 16#7FFFFFF.

%% What is known about the parameters is known about the fields they are
outside([{P,Ref}|Params], As, Out) ->
    case As of
	#{ P := V } when is_integer(Ref) ->
	    if V =:= Ref -> outside(Params, As, Out); true -> [] end;
	#{ P := V } ->
	    [Done || All <- merge(#{ Ref => V }, Out), Done <- outside(Params, As, All)];
	_ -> outside(Params, As, Out)
    end;
outside([], _, Out) -> [Out].
