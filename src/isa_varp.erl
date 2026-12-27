%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    What an instruction does, from its sem block, as a varp formula that
%%%    trasim_varp can prove for the 6502 transistors.
%%%
%%%    {ok,I} = isa:load("priv/v1/6502.isa"),
%%%    isa_varp:goal(16#69, I)                     the formula
%%%    isa_varp:prove(adc, I, #{ dir => "tmp" })   {proved,Info} | ..
%%%
%%%    The sem block is run with formulas as values. A0 is register a before
%%%    and A1 after, CF0 and CF1 the carry, M the operand, as in
%%%    trasim_varp:specs/0. Only instructions that do not use the memory,
%%%    with decimal mode off.
%%%
%%%    All arithmetic is in 16 bits with sign, there is room for any result
%%%    from 8 bit registers.
%%% @end

-module(isa_varp).

-export([goal/2, prove/3]).

-include("../include/isa.hrl").

-define(REGS, [{"a","A"},{"x","X"},{"y","Y"},{"sp","S"}]).
-define(FLAGS, ["C","Z","I","D","V","N"]).

%% values are integer() | {int,Text} | {bool,Text}

-spec prove(atom(), #isa{}, map()) ->
	  {proved | counterexample | unknown, map()}.
prove(Spec, I, Opts) ->
    {[Opcode|_], _} = maps:get(Spec, trasim_varp:specs()),
    trasim_varp:prove(Spec, Opts#{ goal => goal(Opcode, I) }).

-spec goal(byte(), #isa{}) -> string().
goal(Opcode, I) ->
    [X] = [X || X=#insn{bits=[{fixed,Op,8,_}|_]} <- I#isa.insns, Op =:= Opcode],
    Ops = case X#insn.args of
	      [{tag,"immediate",_}] -> #{ "src" => int("M") };
	      [{lit,_}] -> #{};
	      [] -> #{}
	  end,
    Regs0 = maps:from_list([{R,int(V++"0")} || {R,V} <- ?REGS] ++
			       [{F,{bool,F++"F0"}} || F <- ?FLAGS]),
    {_, {_,Regs1,_}} = stmts(X#insn.sem, {#{}, Regs0#{ "D" => 0 }, Ops}, I),
    Bytes = X#insn.size div 8,
    lists:flatten(
      lists:join(
	" &&\n  ",
	[["(",V,"1 == wrap(",text(maps:get(R, Regs1)),", 8/unsigned))"] ||
	    {R,V} <- ?REGS] ++
	    [["(",F,"F1 <-> ",bool(maps:get(F, Regs1)),")"] ||
		F <- ?FLAGS, F =/= "D"] ++
	    ["(ADDR1 == PC + 1 || PC == 65535)",
	     ["(ADDR2 == PC + ",integer_to_list(Bytes)," || PC >= 65534)"]])).

int(V) -> {int,["wrap(",V,", 16/signed)"]}.

text(N) when is_integer(N) -> integer_to_list(N);
text({int,T}) -> T;
text({bool,T}) -> ["(",T," ? 1 : 0)"].

bool(0) -> "false";
bool(N) when is_integer(N) -> "true";
bool({bool,T}) -> ["(",T,")"];
bool({int,T}) -> ["(",T," != 0)"].

%% Env is {Locals,Registers,Operands}, the result {none | {return,V}, Env}
stmts([{'if',_,Cond,Then,Else}|Stmts], Env, I) ->
    case expr(Cond, Env, I) of
	0 -> stmts([Else|Stmts], Env, I);
	N when is_integer(N) -> stmts([Then|Stmts], Env, I);
	C ->
	    {R1,{L1,G1,O}} = stmts([Then|Stmts], Env, I),
	    {R2,{L2,G2,O}} = stmts([Else|Stmts], Env, I),
	    {case {R1,R2} of
		 {{return,V1},{return,V2}} -> {return,either(C, V1, V2)};
		 {none,none} -> none
	     end, {both(C, L1, L2), both(C, G1, G2), O}}
    end;
stmts([{return,_,E}|_], Env, I) -> {{return,expr(E, Env, I)}, Env};
stmts([{block,_,Block}|Stmts], Env, I) -> stmts(Block ++ Stmts, Env, I);
stmts([{comment,_,_}|Stmts], Env, I) -> stmts(Stmts, Env, I);
stmts([[]|Stmts], Env, I) -> stmts(Stmts, Env, I);
stmts([#op{op='=',args=[{id,Name},E]}|Stmts], Env={Ls,Rs,Ops}, I) ->
    V = expr(E, Env, I),
    Env1 = case is_map_key(Name, Rs) andalso not is_map_key(Name, Ls) of
	       true -> {Ls,Rs#{ Name => reg(Name, V) },Ops};
	       false -> {Ls#{ Name => V },Rs,Ops}
	   end,
    stmts(Stmts, Env1, I);
stmts([#call{func={id,Name},args=Args}|Stmts], Env={Ls,_,Ops}, I) ->
    #macro{params=Ps,body=Body} = maps:get(Name, I#isa.macros),
    Vs = [expr(A, Env, I) || A <- Args],
    {_, {_,Rs,_}} = stmts(Body, {maps:from_list(lists:zip(Ps, Vs)),
				 element(2, Env), Ops}, I),
    stmts(Stmts, {Ls,Rs,Ops}, I);
stmts([S|_], _, _) -> throw({not_here,S});
stmts([], Env, _) -> {none,Env}.

both(C, M1, M2) ->
    maps:intersect_with(fun(_, V, V) -> V;
			   (_, V1, V2) -> either(C, V1, V2)
			end, M1, M2).

either(C, V1, V2) ->
    {int,["(",bool(C)," ? ",wide(V1)," : ",wide(V2),")"]}.

reg(Name, V) ->
    case lists:member(Name, ?FLAGS) of
	true when is_integer(V) -> V band 1;
	true -> V;
	false when is_integer(V) -> V band 255;
	false -> {int,["wrap(wrap(",text(V),", 8/unsigned), 16/signed)"]}
    end.

expr({num,N,_,_}, _, _) -> N;
expr({id,Name}, {Ls,Rs,Ops}, _) ->
    case {Ls,Ops,Rs} of
	{#{ Name := V },_,_} -> V;
	{_,#{ Name := V },_} -> V;
	{_,_,#{ Name := V }} -> V;
	_ -> throw({not_here,Name})
    end;
%% only macros that do not change registers in an expression
expr(#call{func={id,Name},args=Args}, Env={_,Rs,Ops}, I) ->
    #macro{params=Ps,body=Body} = maps:get(Name, I#isa.macros),
    Vs = [expr(A, Env, I) || A <- Args],
    case stmts(Body, {maps:from_list(lists:zip(Ps, Vs)),Rs,Ops}, I) of
	{{return,V},{_,Rs,_}} -> V;
	_ -> throw({not_here,Name})
    end;
expr(#op{op='?',args=[C,A,B]}, Env, I) ->
    case expr(C, Env, I) of
	0 -> expr(B, Env, I);
	N when is_integer(N) -> expr(A, Env, I);
	T -> either(T, expr(A, Env, I), expr(B, Env, I))
    end;
expr(#op{op=Op,args=[A,B]}, Env, I) ->
    op(Op, expr(A, Env, I), expr(B, Env, I));
expr(E, _, _) -> throw({not_here,E}).

op(Op, A, B) when is_integer(A), is_integer(B) ->
    case Op of
	'+' -> A + B;
	'-' -> A - B;
	'&' -> A band B;
	'|' -> A bor B;
	'^' -> A bxor B;
	'<<' -> A bsl B;
	'>>' -> A bsr B;
	'==' when A =:= B -> 1;
	'==' -> 0;
	'!=' when A =/= B -> 1;
	'!=' -> 0;
	_ -> throw({not_here,Op})
    end;
op(Op, A, B) when Op =:= '=='; Op =:= '!='; Op =:= '<'; Op =:= '>';
		  Op =:= '<='; Op =:= '>=' ->
    {bool,["(",wide(A)," ",atom_to_list(Op)," ",wide(B),")"]};
op(Op, A, B) when Op =:= '<<', is_integer(B); Op =:= '>>', is_integer(B) ->
    {int,["wrap((",wide(A)," ",atom_to_list(Op)," ",text(B),"), 16/signed)"]};
op(Op, A, B) when Op =:= '+'; Op =:= '-'; Op =:= '&'; Op =:= '|'; Op =:= '^' ->
    {int,["wrap((",wide(A)," ",atom_to_list(Op)," ",wide(B),"), 16/signed)"]};
op(Op, _, _) -> throw({not_here,Op}).

%% {int,_} already is
wide({int,T}) -> T;
wide(V) -> ["wrap(",text(V),", 16/signed)"].
