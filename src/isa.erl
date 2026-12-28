%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Load an ISA description, and generate modules from it
%%%
%%%    isa:load("priv/v1/6502.isa")           -> {ok,#isa{}}
%%%    isa:write("priv/v1/6502.isa", "src")   -> {ok,[File]}
%%%    isa:compile("priv/v1/6502.isa")        -> {ok,[Module]}
%%%
%%%    isa:dis("prog.elf")                    -> [{Address,Instruction}]
%%%    isa:list("prog.elf")                   as text on the screen
%%%    isa:asm("prog.s", z80)                 -> {ok,#{code,symbols}}
%%%    isa:sim("prog.elf")                    -> {ok,Module,State}
%%%
%%%    The modules are Machine_dis, Machine_asm and Machine_sim.
%%%
%%%    What the generators do not handle (yet) is not an error here, it is
%%%    in #isa.skipped. isa_check tells what is missing.
%%% @end

-module(isa).

-export([expand/2]).
-export([load/1, defs_in/1, model/1]).
-export([write/2, write/3, compile/1]).
-export([dis/1, dis/2, dis/3, list/1, list/2, list/3, asm/2, sim/1, sim/2, sim/3]).
-export([module/2, num/1, var/1, atom/1, bin_pattern/1, args/1, guards/1, chain/3,
	 unit/1, compact/1, flex/1, swap/2, swapped/1, names/2, inline/2, free/1, layout/1,
	 defs/1, last/1, arg/1, split/1, name_expr/1, bin_field/1, opts/2, bound/1]).

-include("../include/isa.hrl").

%% With a file, see isa_file. Machine is undefined for the one in the file, and
%% Start is an address or a symbol
dis(File) -> isa_file:dis(File).
dis(File, Machine) -> isa_file:dis(File, Machine).
dis(File, Machine, Start) -> isa_file:dis(File, Machine, Start).
list(File) -> isa_file:list(File).
list(File, Machine) -> isa_file:list(File, Machine).
list(File, Machine, Start) -> isa_file:list(File, Machine, Start).
asm(File, Machine) -> isa_file:asm(File, Machine).
sim(File) -> isa_file:sim(File).
sim(File, Machine) -> isa_file:sim(File, Machine).
sim(File, Machine, Start) -> isa_file:sim(File, Machine, Start).

-spec load(File::string()) -> {ok,#isa{}} | {error,term()}.
load(File) ->
    case defs_in(File) of
	{ok,Defs} ->
	    %% a file that is only a part of others may have no const for a size
	    try {ok, model(Defs)}
	    catch error:{undefined_const,_}=Reason -> {error,Reason}
	    end;
	Error -> Error
    end.

%% with the files that are included, from the same directory
defs_in(File) ->
    case isa_parse:file(File) of
	{ok,Defs} -> included(Defs, filename:dirname(File), []);
	Error -> Error
    end.

included([#include{filename=Name}|Defs], Dir, Acc) ->
    case defs_in(filename:join(Dir, Name)) of
	{ok,New} -> included(Defs, Dir, lists:reverse(New, Acc));
	{error,Reason} -> {error,{Name,Reason}}
    end;
included([D|Defs], Dir, Acc) -> included(Defs, Dir, [D|Acc]);
included([], _, Acc) -> {ok,lists:reverse(Acc)}.

-spec model([term()]) -> #isa{}.
model(Defs0) ->
    %% the size of a type can be a const: unsigned:XLEN. The last one is used,
    %% also in what was included before it
    Defs = sized(Defs0, maps:from_list([{N,E} || #const{name=N,expr=E} <- Defs0])),
    I0 = computed(lists:foldl(fun def/2, #isa{}, Defs)),
    I = I0#isa { sizes = sizes(Defs) },
    {Insns,Skipped} =
	lists:foldl(
	  fun(Op=#opcode{line=Line}, {Is,Ss}) ->
		  try case flex(I) of
			  false -> insns(Op, I);
			  true -> isa_flex_generate:insns(Op, I)
		      end of
		      New -> {lists:reverse(New, Is), Ss}
		  catch
		      throw:{skip,Reason} -> {Is, [{Line,Reason}|Ss]}
		  end;
	     (_, Acc) -> Acc
	  end, {[],[]}, Defs),
    I#isa { insns = lists:reverse(Insns),
	    skipped = I#isa.skipped ++ lists:reverse(Skipped) }.

sized({Sign,{const,Name}}, Consts) when Sign =:= signed; Sign =:= unsigned ->
    case Consts of
	#{ Name := E } -> {Sign,isa_sem:eval(E, #{})};
	_ -> error({undefined_const,Name})
    end;
sized(T, Consts) when is_tuple(T) ->
    list_to_tuple(sized(tuple_to_list(T), Consts));
sized([H|T], Consts) -> [sized(H, Consts)|sized(T, Consts)];
sized(X, _) -> X.

def({machine,_,Name}, I) -> I#isa { machine = Name };
def({endian,_,Endian}, I) -> I#isa { endian = Endian };
def({wordsize,_,N}, I) -> I#isa { wordsize = num(N) };
def({addrsize,_,N}, I) -> I#isa { addrsize = num(N) };
def({option,_,Name,V}, I) -> I#isa { options = (I#isa.options)#{ Name => V }};
def(#cpu{body=Body}, I) -> lists:foldl(fun cpu/2, I, Body);
def(M=#mode{name=Name}, I) -> I#isa { modes = (I#isa.modes)#{ Name => M }};
def(M=#macro{name=Name}, I) ->
    I#isa { macros = (I#isa.macros)#{ Name => M }};
def(#table{name=Name,entries=Es}, I) ->
    T = maps:from_list([{num(K),V} || #entry{key=K,value=V} <- Es]),
    I#isa { tables = (I#isa.tables)#{ Name => T }};
def({table_of,_,Name,Var,Size,E}, I) ->
    I#isa { tables = (I#isa.tables)#{ Name => {Var,num(Size),E} }};
def(#const{name=Name,expr=E}, I) ->
    I#isa { consts = (I#isa.consts)#{ Name => E }};
def(#alias{name=Name,value=V}, I) ->
    I#isa { aliases = I#isa.aliases ++ [{Name,V}] };
def(P=#pseudo{}, I) -> I#isa { pseudos = I#isa.pseudos ++ [P] };
def(#include{line=L}, I) -> skip(L, include, I);
def(#extend_table{name=Name,entries=Es}, I) ->
    T = maps:from_list([{num(K),V} || #entry{key=K,value=V} <- Es]),
    I#isa { tables = maps:merge_with(fun(_,Old,New) -> maps:merge(Old, New) end,
				     I#isa.tables, #{ Name => T }) };
%% the register gets a new name, the old is some of the bits in it
def({extend_reg,Line,Old,Type,New,Overlays}, I) ->
    {_,Bits} = lists:keyfind(Old, 1, I#isa.regs),
    Ov = maps:map(fun(_, {R,Hi,Lo}) when R =:= Old -> {New,Hi,Lo};
		     (_, O) -> O
		  end, (I#isa.overlays)#{ Old => {Old,Bits-1,0} }),
    I1 = cpu({reg,Line,New,Type,Overlays}, I#isa { regs = [], overlays = #{} }),
    I1#isa { regs = lists:append([case R of
				      {Old,_} -> I1#isa.regs;
				      _ -> [R]
				  end || R <- I#isa.regs]),
	     overlays = maps:remove(New, maps:merge(Ov, I1#isa.overlays)) };
def(#override_opcode{line=L}, I) -> skip(L, override, I);
def(#override_macro{line=L}, I) -> skip(L, override, I);
%% the same bytes again replaces it
def(P=#prefix{pattern=Pattern}, I) ->
    Key = [element(1, F) || F <- Pattern],
    I#isa { prefixes = [Q || Q=#prefix{pattern=Old} <- I#isa.prefixes,
			     Key =/= [element(1, F) || F <- Old]] ++ [P] };
def(_, I) -> I.

sizes(Defs) ->
    Literals = [{F,length(integer_to_list(N, 2))} ||
		   #opcode{body=Body} <- Defs, {local,_,F,{num,N,_,_}} <- Body],
    lists:foldl(
      fun({F,Size}, M) -> maps:update_with(F, fun(N) -> max(N, Size) end, Size, M) end,
      #{}, Literals ++ [{F,N} || D <- Defs, P <- case D of
					 #opcode{pattern=P0} -> [P0];
					 #mode{pattern=P0} when is_list(P0) -> [P0];
					 _ -> []
				     end,
		     {F,{num,N,_,_},_} <- P, is_list(F)]).

%% table t[i : 13] = expr; has the value for each i as its name, in hexadecimal
%% when that is how numbers are written
computed(I) ->
    Prefix = maps:get("hex", I#isa.options, "$"),
    I#isa { tables =
		maps:map(
		  fun(_, {Var,Size,E0}) ->
			  E = expand(E0, I),
			  maps:from_list(
			    [{N,Prefix ++ string:lowercase(integer_to_list(V, 16))} ||
				N <- lists:seq(0, (1 bsl Size)-1),
				V <- [isa_sem:eval(E, #{ Var => N })], V >= 0]);
		     (_, T) -> T
		  end, I#isa.tables) }.

%% Macros that are only a return, and constants
expand(E=#call{func={id,Name},args=As0}, I) ->
    As = [expand(A, I) || A <- As0],
    case I#isa.macros of
	#{ Name := #macro{params=Ps,body=[{return,_,Body}]} } ->
	    replace(expand(Body, I), maps:from_list(lists:zip(Ps, As)));
	_ -> E#call{args=As}
    end;
expand({id,Name}, I) when is_map_key(Name, I#isa.consts) ->
    expand(maps:get(Name, I#isa.consts), I);
expand(E=#op{args=As}, I) -> E#op{args=[expand(A, I) || A <- As]};
expand(E, _) -> E.

replace({id,Name}, M) when is_map_key(Name, M) -> maps:get(Name, M);
replace(E=#op{args=As}, M) -> E#op{args=[replace(A, M) || A <- As]};
replace(E=#call{args=As}, M) -> E#call{args=[replace(A, M) || A <- As]};
replace(E, _) -> E.

skip(Line, Reason, I) ->
    I#isa { skipped = I#isa.skipped ++ [{Line,Reason}] }.

cpu({reg,_,Name,Type}, I) ->
    I#isa { regs = I#isa.regs ++ [{Name,bits(Type)}] };
cpu({regs,_,Names,Type}, I) ->
    I#isa { regs = I#isa.regs ++ [{Name,bits(Type)} || Name <- Names] };
cpu({reg,Line,Name,Type,Overlays}, I) ->
    I1 = cpu({reg,Line,Name,Type}, I),
    Map = lists:foldl(
	    fun({overlay,_,N,{Hi,Lo},Mod}, M) when Mod =:= []; Mod =:= ["zero_extend"] ->
		    M#{ N => {Name,num(Hi),num(Lo)} };
	       (_, M) -> M
	    end, I1#isa.overlays, Overlays),
    lists:foldl(fun({overlay,_,N,_,["zero_extend"]}, J) ->
			J#isa { zero_extend = [N|J#isa.zero_extend] };
		   ({overlay,L,_,_,[_|_]}, J) -> skip(L, overlay_modifier, J);
		   (_, J) -> J
		end, I1#isa { overlays = maps:remove(Name, Map) }, Overlays);
%% flags that are not part of a register
cpu({flags,_,Names}, I) ->
    I#isa { regs = I#isa.regs ++ [{N,1} || N <- Names] };
cpu(_, I) -> I.

bits({_Sign,{num,N,_,_}}) -> N;
bits({_Sign,N}) -> N.

num({num,N,_,_}) -> N;
num(N) when is_integer(N) -> N.

%% Instructions are read as units with this number of bits, and the pattern
%% has the highest bit first. In bytes a unit has the endian of the machine.
unit(I) -> maps:get("insnsize", I#isa.options, 8).

%% Some instructions are shorter, 16 bits in riscv. They are tried first
compact(I) -> maps:get("compact", I#isa.options, false).

%% The modes are functions in the generated code, see isa_flex_generate. For
%% machines with prefixes, or with shared_modes = 1; in the header
flex(I) -> I#isa.prefixes =/= [] orelse
	       maps:get("shared_modes", I#isa.options, 0) =:= 1.

%% Code to turn the bytes around when the units are little endian
swapped(I) -> unit(I) > 8 andalso I#isa.endian =:= little.

swap(Code, I) ->
    case swapped(I) of
	true -> ["swap(",Code,")"];
	false -> Code
    end.

%%
%% From opcode to instructions
%%

insns(#opcode{line=Line,pattern=Pattern,constraint=Constraint,body=Body}, I) ->
    Wheres = [expand(E, I) || E <- [Constraint || Constraint =/= []] ++
				  [E || {where,_,E} <- Body]],
    X0 = #insn { line = Line,
		 stmts = [S || S <- Body, element(1,S) =:= local orelse
				   element(1,S) =:= operand andalso
				   tuple_size(S) =:= 5 ],
		 bind = [{Pos,bound(E)} || {operand_binding,_,{Pos,_},E} <- Body],
		 fmt = case [F || {fmt,F} <- Body] of
			   [F|_] -> F;
			   [] -> undefined
		       end,
		 cycles = case [E || {property,_,"cycles",E} <- Body] of
			      [E|_] -> E;
			      [] -> undefined
			  end,
		 sem = case [S || #sem{body=S} <- Body] of
			   [S|_] -> S;
			   [] -> undefined
		       end },
    lists:append(
      [begin
	   {Bits, Modes, Conds} = lists:foldl(fun join/2, {[],[],[]}, Choice),
	   [finish(X0#insn { name = Name, bits = Bits, modes = Modes },
		   Conds ++ [{"",E} || E <- Wheres], Known, Body, I) ||
	       {Name,Known} <- names(Body, Bits, Modes, I)]
       end || Choice <- product([field_choices(P, I) || P <- Pattern])]) -- [none].

%% dst mem8[hl] and dst reg8[r] look the same for the parser
bound({lookup,Mem="mem"++_,E}) -> {mem,Mem,E};
bound({mem,E}) -> {mem,"mem",E};
bound(E) -> E.

product([L|Ls]) -> [[X|Xs] || X <- L, Xs <- product(Ls)];
product([]) -> [[]].

join({Bits,Modes,Conds}, {Bits0,Modes0,Conds0}) ->
    {Bits0 ++ Bits, Modes0 ++ Modes, Conds0 ++ Conds}.

%% [{Bits,[{Instance,#mode{}}],[{Scope,Cond}]}] a Cond is Expr or {no,Expr}
field_choices({mode,Name,Inst0}, I) ->
    Inst = case Inst0 of undefined -> Name; _ -> Inst0 end,
    case I#isa.modes of
	#{ Name := M=#mode{pattern=P,body=Body} } ->
	    {Whens, Common} =
		lists:partition(fun(S) -> element(1,S) =:= 'when' end, Body),
	    [{[field(F, Inst ++ ".", I) || F <- P ++ Extra],
	      [{Inst,M#mode{pattern=P++Extra,body=Common++Stmts}}],
	      [{Inst,C} || C <- Conds]} ||
		{Extra,Stmts,Conds} <- whens(Whens, [])];
	_ -> throw({skip,{undefined_mode,Name}})
    end;
field_choices(P, I) -> [{[field(P, "", I)],[],[]}].

whens([], []) -> [{[],[],[]}];
whens([{'when',_,Cond,Extra,Body}|Whens], Before) ->
    [{case Extra of undefined -> []; _ -> Extra end, Body, [Cond|Before]} |
     case Whens of
	 [] -> [];
	 _ -> whens(Whens, [{no,Cond}|Before])
     end].

field({mode,_,_}, _, _) -> throw({skip,mode_in_mode});
field({{num,V,_,_},Size,Opts}, _, I) -> {fixed, V, num(Size), opts(Opts, I)};
field({Var,Size,Opts}, Pre, I) -> {var, Pre ++ Var, num(Size), opts(Opts, I)}.

opts(Opts, I) ->
    {case {lists:member(little, Opts), lists:member(big, Opts)} of
	 {true,_} -> little;
	 {_,true} -> big;
	 _ -> case unit(I) of 8 -> I#isa.endian; _ -> big end
     end,
     case lists:member(signed, Opts) of true -> signed; false -> unsigned end}.

%% [{Name,Fields known from the name}]
names(Body, Bits, Modes, I) ->
    case [N || {name,_,N} <- Body] of
	[] -> throw({skip,no_name});
	[{lookup,Table,{var,Var}}] ->
	    Entries = case I#isa.tables of
			  #{ Table := T } -> lists:sort(maps:to_list(T));
			  _ -> throw({skip,{undefined_table,Table}})
		      end,
	    Field = case (scope(Bits, Modes, #{}))#scope.fields of
			#{ Var := F } -> F;
			_ -> throw({skip,{undefined,Var}})
		    end,
	    {var,_,Size,_} = lists:keyfind(Field, 2, Bits),
	    [{Name,#{ Field => V }} ||
		{V,Name} <- Entries, is_list(Name), V < 1 bsl Size];
	[Name] -> [{Name,#{}}];
	_ -> throw({skip,many_names})
    end.

finish(X=#insn{bits=Bits,modes=Modes,bind=Bind}, Conds, Named, Body, I) ->
    Size = lists:sum([N || {_,_,N,_} <- Bits]),
    (Size rem unit(I) =:= 0 orelse Size =:= compact(I)) andalso Size > 0 orelse
	throw({skip,{not_whole_units,Size}}),
    Known = lists:foldl(
	      fun({_,{no,_}}, K) -> K;
		 ({Inst,C}, K) -> equal(C, scope_of(Inst, scope(Bits, Modes, K)), K)
	      end, Named, Conds),
    Scope0 = scope(Bits, Modes, Known),
    Defs = maps:merge(defs(X#insn.stmts),
		      maps:from_list([{atom_to_list(P),E} || {P,E} <- Bind])),
    Scope = Scope0#scope { defs = Defs },
    Guards = [case C of
		  {no,E} -> negate(guard(E, scope_of(Inst, Scope)));
		  E -> guard(E, scope_of(Inst, Scope))
	      end || {Inst,C} <- Conds],
    case lists:member(false, Guards) of
	true -> none;
	false ->
	    X1 = X#insn { size = Size, scope = Scope,
			  bits = [fix(B, Known) || B <- Bits],
			  guards = [G || G <- Guards, G =/= true],
			  suffix = [suffix(S, Scope, I) || S <- Body,
							   element(1,S) =:= suffix] },
	    X1#insn { args = arguments(X1, maps:keys(Named), Body, I) }
    end.

fix({var,V,Size,Opts={_,Sign}}, Known) when is_map_key(V, Known) ->
    N = maps:get(V, Known),
    Sign =:= signed orelse N < 1 bsl Size orelse throw({skip,{range,V}}),
    {fixed, N band ((1 bsl Size)-1), Size, Opts};
fix(B, _) -> B.

%% In an opcode a field in a mode is m:r, or r when there is only one r
scope(Bits, Modes, Known) ->
    Value = fun(F) -> maps:get(F, Known, F) end,
    Own = maps:from_list([{V,Value(V)} || {var,V,_,_} <- Bits,
					  not lists:member($., V)]),
    Subs = maps:from_list(
	     [{Inst,#scope{ fields = maps:from_list(
				       [{F,Value(Inst++"."++F)} ||
					   {F,_,_} <- P, is_list(F)]),
			    defs = defs(Body) }} ||
		 {Inst,#mode{pattern=P,body=Body}} <- Modes]),
    All = [FV || #scope{fields=Fs} <- maps:values(Subs), FV <- maps:to_list(Fs)],
    One = maps:from_list([{F,V} || {F,V} <- All,
				   length([1 || {G,_} <- All, G =:= F]) =:= 1]),
    #scope { fields = maps:merge(One, Own), modes = Subs }.

scope_of("", Scope) -> Scope;
scope_of(Inst, Scope) -> maps:get(Inst, Scope#scope.modes).

defs(Stmts) ->
    maps:from_list(
      [case S of
	   {operand,_,Type,Name,E} -> {Name,typed(Type, E)};
	   {local,Type,Name,E} -> {Name,typed(Type, E)}
       end || S <- Stmts, element(1,S) =:= local orelse
		  element(1,S) =:= operand andalso tuple_size(S) =:= 5]).

typed(undefined, E) -> E;
typed(_, E={index,_,_}) -> E;
typed(Type, E) -> #op{ line = 0, op = cast, args = [Type,E] }.

%% fields that must have a value when the condition is true
equal(#op{op='&&',args=[A,B]}, Scope, Known) ->
    equal(B, Scope, equal(A, Scope, Known));
equal(#op{op='==',args=[F,{num,N,_,_}]}, Scope, Known) ->
    case field_of(F, Scope) of
	Name when is_list(Name) -> Known#{ Name => N };
	_ -> Known
    end;
equal(_, _, Known) -> Known.

field_of({id,V}, #scope{fields=Fs}) -> maps:get(V, Fs, undefined);
field_of({mode_field,Inst,V}, #scope{modes=Ms}) when is_map_key(Inst, Ms) ->
    field_of({id,V}, maps:get(Inst, Ms));
field_of({num,N,_,_}, _) -> N;
field_of(_, _) -> undefined.

%% true | false | integer() | Code
guard({num,N,_,_}, _) -> N;
guard(E=#op{op=Op,args=[A,B]}, Scope) ->
    X = guard(A, Scope),
    Y = guard(B, Scope),
    Ops = #{ '==' => "=:=", '!=' => "=/=", '<' => "<", '>' => ">",
	     '<=' => "=<", '>=' => ">=", '&' => " band ", '|' => " bor " },
    case Ops of
	_ when Op =:= '&&' ->
	    if X =:= false; Y =:= false -> false;
	       X =:= true -> Y;
	       Y =:= true -> X;
	       true -> ["(",X," andalso ",Y,")"]
	    end;
	_ when Op =:= '||' ->
	    if X =:= true; Y =:= true -> true;
	       X =:= false -> Y;
	       Y =:= false -> X;
	       true -> ["(",X," orelse ",Y,")"]
	    end;
	#{ Op := _ } when is_integer(X), is_integer(Y) ->
	    case isa_sem:eval(E#op{args=[{num,X,10,""},{num,Y,10,""}]}, #{}) of
		V when Op =:= '&'; Op =:= '|' -> V;
		V -> V =:= 1
	    end;
	#{ Op := Text } -> ["(",code(X),Text,code(Y),")"];
	_ -> throw({skip,{where,Op}})
    end;
guard(E, Scope) ->
    case field_of(E, Scope) of
	undefined -> throw({skip,where});
	N when is_integer(N) -> N;
	F -> var(F)
    end.

negate(true) -> false;
negate(false) -> true;
negate(C) -> ["(not ",C,")"].

code(N) when is_integer(N) -> integer_to_list(N);
code(C) -> C.

%% The text for a field, first what is written by the disassembler. An
%% alias with an empty name is what is written
names(Table, I) ->
    case I#isa.tables of
	#{ Table := T } ->
	    lists:append(
	      [begin
		   Al = [A || {A,V} <- I#isa.aliases, V =:= Name],
		   [{K,N} || N <- [A || A="" <- Al] ++ [Name] ++
				 [A || A <- Al, A =/= ""]]
	       end || {K,Name} <- lists:sort(maps:to_list(T)), is_list(Name)]);
	_ -> throw({skip,{undefined_table,Table}})
    end.

suffix({suffix,_,{lookup,{var,Table},{var,F}}}, Scope, I) ->
    _ = names(Table, I),
    {field_of({id,F}, Scope), {table,Table}};
%% suffix.s s: a letter when the bit is set
suffix({suffix,_,Text,{var,F}}, Scope, _) ->
    {field_of({id,F}, Scope), {text,Text}};
suffix(_, _, _) -> throw({skip,suffix}).

%% How the operands are written in the term
arguments(X=#insn{fmt=Fmt,scope=Scope}, Named, Body, I) ->
    Suffix = [{tag,F,[F]} || {F,_} <- X#insn.suffix, is_list(F)],
    InName = Named ++ [F || {tag,F,_} <- Suffix],
    Args = case Fmt of
	       undefined -> pattern_args(X, Named, Body, I);
	       _ -> lists:append([fmt_args(Part, X) || Part <- split(Fmt)])
	   end,
    {Args1, Done} =
	lists:foldl(
	  fun(A={lit,_}, {As,D}) -> {[A|As], D};
	     ({tag,T,Fs}, {As,D}) ->
		  Free = [F || F <- Fs, is_list(F)],
		  case Free =/= [] andalso Free -- D =:= [] of
		      true -> {As, D};
		      false -> {[{tag,T,Fs}|As], D ++ Free}
		  end
	  end, {[], InName}, Args),
    Rest = [{tag,last(F),[F]} || F <- free(X), not lists:member(F, Done)],
    _ = Scope,
    [{tag,last(T),Fs} || {tag,T,Fs} <- Suffix] ++ lists:reverse(Args1, Rest).

%% name without the instance
last(F) -> lists:last(string:split(F, ".", all)).

%% fields without a known value
free(#insn{bits=Bits}) -> [V || {var,V,_,_} <- Bits].

pattern_args(X=#insn{modes=Modes,scope=Scope,bits=Bits}, Named, Body, I) ->
    As = [{tag,M#mode.name,mode_fields(Inst, X)} || {Inst,M} <- Modes] ++
	[{tag,F,[case V of
		     _ when is_integer(V) -> {const,V};
		     _ -> V
		 end]} || {F,V} <- maps:to_list(Scope#scope.fields),
			  is_integer(V) orelse lists:keymember(V, 2, Bits),
			  V =:= F orelse is_integer(V),
			  not lists:member(F, Named),
			  not in_mode(F, Scope)],
    case As of
	[] -> [{lit,R} || {operand,reg,{id,R}} <- Body] ++
		  [{lit,R} || {_,{id,R}} <- X#insn.bind,
			      lists:keymember(R, 1, I#isa.regs)];
	_ -> As
    end.

in_mode(F, #scope{modes=Ms}) ->
    lists:any(fun(#scope{fields=Fs}) -> is_map_key(F, Fs) end, maps:values(Ms)).

mode_fields(Inst, #insn{modes=Modes,scope=Scope}) ->
    {_,#mode{pattern=P}} = lists:keyfind(Inst, 1, Modes),
    #scope{fields=Fs} = scope_of(Inst, Scope),
    [case maps:get(F, Fs) of
	 N when is_integer(N) -> {const,N};
	 V -> V
     end || {F,_,_} <- P, is_list(F)].

%% an operand without $ is a literal
fmt_args(Part, X=#insn{scope=Scope}) ->
    case [A || {arg,A} <- isa_asm:scan_template(Part)] of
	[] -> [{lit,string:trim(Part)}];
	As ->
	    [case A of
		 {_,Table,F} -> {tag,Table,field_arg(F, Scope)};
		 _ when is_map_key(A, Scope#scope.modes) -> mode_arg(A, X);
		 _ when is_map_key(A, Scope#scope.fields) ->
		     {tag,last(A),field_arg(A, Scope)};
		 _ -> def_arg(A, X)
	     end || A <- As]
    end.

mode_arg(Inst, X) ->
    {_,#mode{name=Mode}} = lists:keyfind(Inst, 1, X#insn.modes),
    {tag,Mode,mode_fields(Inst, X)}.

%% $dst, or something calculated
def_arg(A, X=#insn{scope=Scope=#scope{defs=Defs,modes=Modes}}) ->
    case Defs of
	#{ A := {mode_field,Inst,_} } when is_map_key(Inst, Modes) ->
	    mode_arg(Inst, X);
	_ -> {tag, case maps:get(A, Defs, undefined) of
		       {lookup,_,{id,F}} -> F;
		       _ -> A
		   end, uses(inline({id,A}, Scope))}
    end.

field_arg(F, Scope) ->
    case field_of(name_expr(F), Scope) of
	undefined -> throw({skip,{fmt,F}});
	N when is_integer(N) -> [{const,N}];
	V -> [V]
    end.

name_expr(F) ->
    case string:split(F, ":") of
	[Inst,Name] -> {mode_field,Inst,Name};
	%% $gpr[2]
	_ -> case string:to_integer(F) of
		 {N,""} -> {num,N,10,F};
		 _ -> {id,F}
	     end
    end.

%% at , that are not in ( [ or {
split(Fmt) -> split(Fmt, 0, []).

split([$,|Cs], 0, Acc) -> [lists:reverse(Acc)|split(Cs, 0, [])];
split([C|Cs], N, Acc) ->
    D = case lists:member(C, "([{") of
	    true -> 1;
	    false -> case lists:member(C, ")]}") of true -> -1; false -> 0 end
	end,
    split(Cs, N+D, [C|Acc]);
split([], _, []) -> [];
split([], _, Acc) -> [lists:reverse(Acc)].

%% The expression with only fields, pc and numbers. A register from a table
%% is the number of the register
inline({num,_,_,_}=E, _) -> E;
inline(E={id,"pc"}, _) -> E;
inline(E={id,"next"}, _) -> E;
inline({lookup,_,E}, Scope) -> inline(E, Scope);
inline({index,{id,"mem"++_},_}, _) -> throw({skip,fmt});
inline({index,{id,_},E}, Scope) -> inline(E, Scope);
inline(E={id,Name}, Scope=#scope{defs=Defs}) ->
    case field_of(E, Scope) of
	N when is_integer(N) -> {num,N,10,integer_to_list(N)};
	F when is_list(F) -> {id,F};
	undefined ->
	    case maps:take(Name, Defs) of
		{Def,Defs1} -> inline(Def, Scope#scope{defs=Defs1});
		error -> throw({skip,{fmt,Name}})
	    end
    end;
inline({mode_field,Inst,Name}, #scope{modes=Ms}) when is_map_key(Inst, Ms) ->
    inline({id,Name}, maps:get(Inst, Ms));
inline(E=#op{op=cast,args=[T,A]}, Scope) -> E#op{args=[T,inline(A, Scope)]};
inline(E=#op{args=As}, Scope) -> E#op{args=[inline(A, Scope) || A <- As]};
inline(E=#call{args=As}, Scope) -> E#call{args=[inline(A, Scope) || A <- As]};
inline(_, _) -> throw({skip,fmt}).

uses({id,"pc"}) -> [];
uses({id,F}) -> [F];
uses(#op{op=cast,args=[_,A]}) -> uses(A);
uses(#op{args=As}) -> lists:usort(lists:append([uses(A) || A <- As]));
uses(#call{args=As}) -> lists:usort(lists:append([uses(A) || A <- As]));
uses(_) -> [].

%%
%% Parts of generated code
%%

module(I, Suffix) -> I#isa.machine ++ Suffix.

%% a variable for a field
var(Name) -> ["F_",[case C of $. -> $_; _ -> C end || C <- Name]].

atom(Name) -> io_lib:format("~p", [list_to_atom(Name)]).

%% inside << >>
bin_pattern(Bits) ->
    lists:join(",", [bin_field(B) || B <- Bits]).

bin_field({fixed,V,Size,{Endian,_}}) ->
    ["16#",integer_to_list(V,16),":",integer_to_list(Size),endian(Size,Endian)];
bin_field({var,V,Size,{Endian,signed}}) ->
    [var(V),":",integer_to_list(Size),"/signed",
     [["-",atom_to_list(Endian)] || Size > 8]];
bin_field({var,V,Size,{Endian,unsigned}}) ->
    [var(V),":",integer_to_list(Size),endian(Size,Endian)].

endian(Size, little) when Size > 8 -> "/little";
endian(_, _) -> "".

%% The operands as a term: [] no operand, one operand or a list. A mode is
%% {abs8_x,V}, or {Mode,{V1,V2..}} when it has more than one field
args(#insn{args=Args}) ->
    case [arg(A) || A <- Args] of
	[] -> "[]";
	[A] -> A;
	As -> ["[",lists:join(",",As),"]"]
    end.

arg({lit,Text}) -> atom(Text);
arg({tag,Tag,[V]}) -> ["{",atom(Tag),",",arg_value(V),"}"];
arg({tag,Tag,Vs}) ->
    ["{",atom(Tag),",{",lists:join(",",[arg_value(V) || V <- Vs]),"}}"].

arg_value({const,N}) -> integer_to_list(N);
arg_value(V) -> var(V).

%% A function with a clause {Args,GuardAndBody} for each instruction. It is many
%% functions, the compiler needs minutes for hundreds of binary patterns
chain(Name, Clauses, Last) -> chain(Name, "", Clauses, Last, 2).

chain(Name, No, Clauses, Last, N) ->
    {Cs, Rest} = lists:split(min(30, length(Clauses)), Clauses),
    {Args, End} = Last,
    Next = ["_",integer_to_list(N)],
    [[[Name,No,"(",A,")",B,";"] || {A,B} <- Cs],
     Name,No,"(",Args,")->",
     case Rest of
	 [] -> [End,".\n"];
	 _ -> [Name,Next,"(",Args,").\n",chain(Name, Next, Rest, Last, N+1)]
     end].

%% "when .." or nothing
guards(#insn{guards=[]}) -> "";
guards(#insn{guards=Gs}) -> [" when ",lists:join(",", Gs)].

%% let Erlang do the layout of generated code
layout(Text) ->
    {ok, Tokens, _} = erl_scan:string(lists:flatten(Text)),
    [erl_pp:form(F, [{linewidth,78}]) || F <- forms(Tokens, [])].

forms([], []) -> [];
forms([Dot={dot,_}|Ts], Acc) ->
    case erl_parse:parse_form(lists:reverse(Acc, [Dot])) of
	{ok,F} -> [F|forms(Ts, [])];
	{error,Reason} -> error({generated_code,Reason,lists:reverse(Acc)})
    end;
forms([T|Ts], Acc) -> forms(Ts, [T|Acc]).

%%
%% Generate
%%

%% no simulator when the registers are not described
generators(I) ->
    [{dis,isa_dis_generate}, {asm,isa_asm_generate}] ++
	[{sim,isa_sim_generate} || I#isa.regs =/= []].

write(File, Dir) ->
    write(File, Dir, [dis,asm,sim]).

-spec write(File::string(), Dir::string(), [dis|asm|sim]) ->
	  {ok,[string()]} | {error,term()}.
write(File, Dir, Types) ->
    case load(File) of
	{ok,I} ->
	    {ok, [begin
		      {Name,Source} = Mod:source(I),
		      Out = filename:join(Dir, Name ++ ".erl"),
		      ok = file:write_file(Out, Source),
		      Out
		  end || {T,Mod} <- generators(I), lists:member(T, Types)]};
	Error -> Error
    end.

%% Without files
-spec compile(File::string()) -> {ok,[module()]} | {error,term()}.
compile(File) ->
    case load(File) of
	{ok,I} -> {ok, [load_source(Mod:source(I)) || {_,Mod} <- generators(I)]};
	Error -> Error
    end.

load_source({Name,Source}) ->
    {ok,Tokens,_} = erl_scan:string(unicode:characters_to_list(Source)),
    {ok,Mod,Beam} = compile:forms(forms(Tokens, []), []),
    code:purge(Mod),
    {module,Mod} = code:load_binary(Mod, Name ++ ".erl", Beam),
    Mod.
