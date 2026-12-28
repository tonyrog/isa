%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Translate sem blocks to Erlang
%%%
%%%    Variables and results are integers without limit, registers and
%%%    memory keep the bits they have room for. So tmp = a - v is negative
%%%    when there is a borrow, and tmp > 0xFF when there is a carry.
%%%
%%%    pc is the address of the instruction. Assigning it is seen after
%%%    the instruction. cycles is a counter, the number of cycles in the
%%%    description is added first (the lowest when it is a range).
%%%
%%%    Macros are expanded, arguments are by value. A macro sees its
%%%    arguments, its own variables, the operands of the instruction
%%%    (src, dst, target ..) and registers, in that order.
%%%
%%%    A register may be selected with a table of names, gpr[rd]. A switch has
%%%    no fall through, a case ends where the next begins.
%%%
%%%    sext(V,Bits) and zext(V,Bits) are there without being defined, and
%%%    in8(Port) and out8(Port,V) for machines with separate i/o.
%%%
%%%    What is not handled is thrown as {sem,Line,Reason}.
%%% @end

-module(isa_sem).

-export([insn/2, insn/4, access/6, eval/2, table_regs/2]).
-export([start/0, functions/0]).

-include("../include/isa.hrl").

%% floating point, see isa_float
-define(FLOAT, #{ {"fadd",3} => "add", {"fsub",3} => "sub", {"fmul",3} => "mul",
		  {"fdiv",3} => "divide", {"fsqrt",2} => "sqrt",
		  {"fma",4} => "fma", {"fcompare",3} => "compare",
		  {"fmin",3} => "min", {"fmax",3} => "max",
		  {"fminnm",3} => "minnm", {"fmaxnm",3} => "maxnm",
		  {"fconvert",3} => "convert", {"from_int",3} => "from_int",
		  {"to_int",6} => "to_int", {"fround",3} => "round",
		  %% with rounding, and with flags above the result
		  {"fadd",4} => "add", {"fsub",4} => "sub", {"fmul",4} => "mul",
		  {"fdiv",4} => "divide", {"fsqrt",3} => "sqrt", {"fma",5} => "fma",
		  {"fminnm",4} => "minnm", {"fmaxnm",4} => "maxnm",
		  {"fcompare",4} => "compare", {"fconvert",4} => "convert",
		  {"from_int",4} => "from_int", {"to_int_flags",6} => "to_int_flags" }).

%% values are Erlang code
-type code() :: iodata().
-type ref() :: {val,code()} | {reg,string()} | {mem,integer(),code()} |
	       {table,string(),code()} |
	       %% functions made by isa_flex_generate, code for the arguments
	       {shared,Mode::string(),Name::string(),code()}.

-record(env,
	{
	 s :: code(),                             %% state
	 locals = #{} :: #{ string() => code() },
	 op = #{} :: #{ string() => ref() },      %% operands and fields
	 modes = #{} :: #{ {string(),string()} => ref() },
	 depth = 0 :: integer(),
	 line = 0 :: integer(),
	 isa :: #isa{}
	}).

%% A macro with a loop is a function in the simulator, one for each set of
%% arguments that are numbers. It has the state as an argument if it needs it.
%% What is declared with function is always one, and the same for all arguments.
-spec start() -> ok.
start() -> put(isa_sem_functions, #{}), ok.

-spec functions() -> code().
functions() ->
    [Code || {_,_,Code} <- lists:keysort(1, [F || F={_,_,_} <-
						      maps:values(erase(isa_sem_functions))])].

%% false or {Name,state | none}
function(Name, M=#macro{params=Params,body=Body}, Cs, Env) ->
    Fs = case get(isa_sem_functions) of undefined -> #{}; Fs0 -> Fs0 end,
    Known = known_args(M, Cs),
    Key = {Name,Known},
    case Fs of
	#{ Key := {{_,F,How},_,_} } -> {F,How};
	#{ Key := false } -> false;
	_ ->
	    Var = get(isa_sem_var),
	    put(isa_sem_var, 0),
	    Args = [case K of any -> "A" ++ integer_to_list(I); _ -> num(K) end ||
		       {I,K} <- lists:enumerate(Known)],
	    Id = "f_" ++ Name ++ "_" ++ integer_to_list(
					  length([1 || {N,_} <- maps:keys(Fs), N =:= Name])),
	    New = try stmts(Body, Env#env{ s = "SArg", op = #{}, modes = #{},
					   depth = Env#env.depth+1,
					   locals = maps:from_list(
						      lists:zip(Params, Args)) }) of
		      {P, Ret, End} ->
			  Code = unicode:characters_to_list(
				   [Id,"(",lists:join(",", [A || {A,any} <- lists:zip(Args, Known)]),
				    ")->",P,case Ret of none -> "0"; {return,V} -> V end,".\n"]),
			  case re:run(Code, "#s[.{]|\\b(rd|wr)[0-9]+\\(|\\b(in8|out8|code|peek)\\(|\\b(rt|wt|mr|mw)_|}=f_") of
			      nomatch -> {{Name,Id,none},Id,lists:flatten(string:replace(Code, "SArg", "none", all))};
			      _ ->
				  {{Name,Id,state},Id,
				   unicode:characters_to_list(
				     [Id,"(",[[A,","] || {A,any} <- lists:zip(Args, Known)],
				      "SArg)->",P,"{",
				      case Ret of none -> "0"; {return,Result} -> Result end,
				      ",",End#env.s,"}.\n"])}
			  end
		  catch throw:{sem,_,_} -> false end,
	    put(isa_sem_var, Var),
	    %% it can have used others
	    put(isa_sem_functions, (get(isa_sem_functions))#{ Key => New }),
	    case New of false -> false; {{_,_,Uses},_,_} -> {Id,Uses} end
    end.

known_args(#macro{function=true}, Cs) -> [any || _ <- Cs];
known_args(_, Cs) -> [case number(C) of false -> any; N -> N end || C <- Cs].

has_loop(T) when element(1, T) =:= for; element(1, T) =:= while; element(1, T) =:= do -> true;
has_loop(T) when is_tuple(T) -> has_loop(tuple_to_list(T));
has_loop([H|T]) -> has_loop(H) orelse has_loop(T);
has_loop(_) -> false.

%% Code to execute the instruction, and the variable with the new state.
%% The state before is in S, fields are in variables isa:var(Name)
-spec insn(#insn{}, #isa{}) -> {code(), code()}.
insn(#insn{sem=undefined,line=Line}, _I) ->
    throw({sem,Line,no_sem});
insn(X=#insn{scope=Scope}, I) ->
    put(isa_sem_var, 0),
    Env0 = #env { s = "S", isa = I, line = X#insn.line },
    {Ps1, Env1} = lists:mapfoldl(
		    fun({Inst,M}, Env) ->
			    mode(Inst, M, maps:get(Inst, Scope#scope.modes), Env)
		    end, Env0, X#insn.modes),
    {Ps, S} = body(X, Env1#env { op = fields(Scope) }),
    {[Ps1,Ps], S}.

%% The same, with references for the fields and what is in the modes
-spec insn(#insn{}, #{ string() => ref() },
	   #{ {string(),string()} => ref() }, #isa{}) -> {code(), code()}.
insn(#insn{sem=undefined,line=Line}, _, _, _) ->
    throw({sem,Line,no_sem});
insn(X, Op, Modes, I) ->
    put(isa_sem_var, 0),
    body(X, #env { s = "S", isa = I, line = X#insn.line, op = Op, modes = Modes }).

%% Read or write Name, that is defined in Stmts
access(How, Name, Stmts, Op, Modes, I) ->
    put(isa_sem_var, 0),
    {P, Env} = mode_body(Stmts, #env { s = "S", isa = I, op = Op, modes = Modes }),
    Ref = maps:get(Name, Env#env.op),
    case How of
	read ->
	    {P1, C, Env1} = read(Ref, Env),
	    [P,P1,"{",C,",",Env1#env.s,"}"];
	write ->
	    {P1, Env1} = write(Ref, "V", Env),
	    [P,P1,Env1#env.s]
    end.

body(X, Env1=#env{isa=I}) ->
    {P0, Env2} = mode_body(X#insn.stmts, Env1),
    {Ps2, Env3} = lists:mapfoldl(
		    fun({Pos,E}, Env) ->
			    {P, Ref, EnvA} = ref(E, Env),
			    {P, def(atom_to_list(Pos), Ref, EnvA)}
		    end, Env2, X#insn.bind),
    {P2, Env4} = add_cycles(X#insn.cycles, Env3),
    %% what is done in every instruction
    First = [#call{line=X#insn.line,func={id,"fetch"},args=[]} ||
		is_map_key("fetch", I#isa.macros), X#insn.sem =/= undefined],
    {PF, _, EnvF} = stmts(First, Env4),
    {P3, _, Env5} = stmts(X#insn.sem, EnvF),
    {[P0,Ps2,P2,PF,P3], Env5#env.s}.

fields(#scope{fields=Fs}) ->
    maps:map(fun(_, N) when is_integer(N) -> {val,num(N)};
		(_, F) -> {val,isa:var(F)}
	     end, Fs).

add_cycles(undefined, Env) -> {[], Env};
add_cycles({range,Low,_}, Env) -> add_cycles(Low, Env);
add_cycles(E, Env) ->
    {P, C, Env1} = expr(E, Env),
    {P1, Env2} = put_state(["cycles=",state(Env1),"#s.cycles+",C], Env1),
    {[P,P1], Env2}.

%% Run the mode, what it defines is found as Instance:Name
mode(Inst, #mode{body=Body}, Scope, Env) ->
    {P, Env1} = mode_body(Body, Env#env { op = fields(Scope) }),
    Modes = maps:fold(fun(K, Ref, M) -> M#{ {Inst,K} => Ref } end,
		      Env#env.modes, Env1#env.op),
    {P, Env1#env { op = Env#env.op, modes = Modes }}.

mode_body([Stmt|Stmts], Env) ->
    {P, Env1} =
	case Stmt of
	    {operand,Kind,_Type,Name,E} when Kind =:= mem; Kind =:= reg ->
		{P0, Ref, Env0} = ref(E, Env),
		{P0, def(Name, Ref, Env0)};
	    {operand,_Kind,Type,Name,E} ->
		value(Name, Type, E, Env);
	    {local,Type,Name,E} -> value(Name, Type, E, Env);
	    {fmt,_} -> {[], Env};
	    {comment,_,_} -> {[], Env};
	    {empty,_} -> {[], Env};
	    #op{op='='} ->
		{P0, none, Env0} = stmts([Stmt], Env),
		{P0, Env0};
	    _ -> unsupported({mode,kind(Stmt)}, Env)
	end,
    {P1, Env2} = mode_body(Stmts, Env1),
    {[P,P1], Env2};
mode_body([], Env) -> {[], Env}.

value(Name, Type, E, Env) ->
    {P, C, Env1} = expr(E, Env),
    {P1, V} = bind(cast(Type, C, Env1)),
    {[P,P1], def(Name, {val,V}, Env1)}.

def(Name, Ref, Env) -> Env#env { op = (Env#env.op)#{ Name => Ref }}.

%% What src m:operand is. The address or number of the register is
%% calculated now, but nothing is read
ref({mode_field,Inst,Field}, Env) ->
    case Env#env.modes of
	#{ {Inst,Field} := Ref } -> {[], Ref, Env};
	_ -> undefined_name(Inst ++ ":" ++ Field, Env)
    end;
ref({id,Name}, Env) ->
    case Env#env.op of
	#{ Name := Ref } -> {[], Ref, Env};
	_ ->
	    case is_reg(Name, Env) of
		true -> {[], {reg,Name}, Env};
		false -> undefined_name(Name, Env)
	    end
    end;
ref({mem,Mem,E}, Env) -> ref({index,{id,Mem},E}, Env);
ref({lookup,Table,E}, Env) -> ref({index,{id,Table},E}, Env);
ref({index,{id,Name},E}, Env) ->
    {P, C, Env1} = expr(E, Env),
    {P1, V} = bind(C),
    {[P,P1], element_of(Name, V, Env1), Env1};
ref(E, Env) ->
    {P, C, Env1} = expr(E, Env),
    {P1, V} = bind(C),
    {[P,P1], {val,V}, Env1}.

%% memory, or a register from a table
element_of(Name, C, Env=#env{isa=I}) ->
    case is_map_key(Name, I#isa.tables) andalso table_regs(Name, I) of
	false -> {mem, width(Name, Env), C};
	[] -> unsupported({index,Name}, Env);
	Regs ->
	    case number(C) of
		false -> {table,Name,C};
		N ->
		    case lists:keyfind(N, 1, Regs) of
			{_,R} -> {reg,R};
			false when is_map_key(N, map_get(Name, I#isa.tables)) ->
			    zero;
			false -> undefined_name(Name++"["++num(N)++"]", Env)
		    end
	    end
    end.

%% [{Index,Register}] for the names in a table that are registers
table_regs(Table, #isa{tables=Tables,aliases=Al,regs=Regs,overlays=Ov}) ->
    [{K,R} || {K,Name} <- lists:sort(maps:to_list(maps:get(Table, Tables))),
	      is_list(Name),
	      R <- lists:sublist(
		     [N || N <- [Name] ++ [A || {A,V} <- Al, V =:= Name] ++
			       [V || {A,V} <- Al, A =:= Name],
			   lists:keymember(N, 1, Regs) orelse
			       is_map_key(N, Ov)], 1)].

%%
%% Statements: {Code, none | {return,Value}, Env}
%%

stmts([S={'if',Line,Cond,Then,Else}|Stmts], Env) ->
    Env0 = Env#env { line = Line },
    case returns(S) of
	true ->  %% the rest is done in the branches that do not return
	    branch(Cond, [Then|Stmts], [Else|Stmts], Env0);
	false ->
	    {P, none, Env1} = branch(Cond, [Then], [Else], Env0),
	    next(P, Stmts, Env1)
    end;
stmts([{return,_,undefined}|_], Env) ->
    {[], {return,"0"}, Env};
stmts([{return,Line,E}|_], Env) ->
    {P, C, Env1} = expr(E, Env#env { line = Line }),
    {P, {return,C}, Env1};
stmts([S={switch,Line,E,Body}|Stmts], Env) ->
    {P, C, Env1} = expr(E, Env#env { line = Line }),
    Cases = [{number(V, Env1), Ss} || {V,Ss} <- cases(Body)],
    Default = {default, lists:append([Ss || {default,Ss} <- Cases])},
    All = [KV || KV={V,_} <- Cases, V =/= default] ++ [Default],
    Rest = case returns(S) of true -> Stmts; false -> [] end,
    {P1, Ret, Env2} =
	case number(C) of
	    false ->
		branches(P, C, [{case V of default -> "_"; _ -> num(V) end,
				 Ss ++ Rest} || {V,Ss} <- All], Env1);
	    N -> known(P, proplists:get_value(N, All, element(2, Default)) ++ Rest,
		       Env1)
	end,
    case Rest of
	[] when Ret =:= none -> next(P1, Stmts, Env2);
	_ -> {P1, Ret, Env2}
    end;
stmts([{while,Line,Cond,Body}|Stmts], Env) ->
    {P, Env1} = loop(Cond, Body, Env#env { line = Line }),
    next(P, Stmts, Env1);
stmts([{do,Line,Body,Cond}|Stmts], Env) ->
    stmts([Body,{while,Line,Cond,Body}|Stmts], Env);
stmts([{for,Line,Init,Cond,Next,Body}|Stmts], Env) ->
    stmts([Init,{while,Line,Cond,{block,Line,[Body,Next]}}|Stmts], Env);
stmts([#op{op=Op,args=[To],line=Line}|Stmts], Env)
  when Op =:= '+++'; Op =:= '---' ->
    Sum = #op{op=case Op of '+++' -> '+'; '---' -> '-' end,line=Line,
	      args=[To,{num,1,10,"1"}]},
    stmts([#op{op='=',line=Line,args=[To,Sum]}|Stmts], Env);
stmts([{block,_,Block}|Stmts], Env) -> stmts(Block ++ Stmts, Env);
stmts([{comment,_,_}|Stmts], Env) -> stmts(Stmts, Env);
stmts([{empty,_}|Stmts], Env) -> stmts(Stmts, Env);
stmts([[]|Stmts], Env) -> stmts(Stmts, Env);   %% no else
stmts([#op{op='=',line=Line,args=[To,E]}|Stmts], Env) ->
    {P1, C, Env1} = expr(E, Env#env { line = Line }),
    {P2, Env2} = assign(To, C, Env1),
    next([P1,P2], Stmts, Env2);
stmts([#call{}=Call|Stmts], Env) ->
    {P, _, Env1} = call(Call, Env),
    next(P, Stmts, Env1);
stmts([S|_], Env) -> unsupported({statement,kind(S)}, Env);
stmts([], Env) -> {[], none, Env}.

next(P, Stmts, Env) ->
    {P1, Ret, Env1} = stmts(Stmts, Env),
    {[P,P1], Ret, Env1}.

returns({return,_,_}) -> true;
returns({'if',_,_,Then,Else}) -> returns(Then) orelse returns(Else);
returns({block,_,Stmts}) -> lists:any(fun returns/1, Stmts);
returns({switch,_,_,S}) -> returns(S);
returns({'case',_,_,S}) -> returns(S);
returns({default,_,S}) -> returns(S);
returns({while,_,_,S}) -> returns(S);
returns({do,_,S,_}) -> returns(S);
returns({for,_,_,_,_,S}) -> returns(S);
returns(_) -> false.

%% [{Value | default, [Stmt]}]
cases({block,_,Stmts}) -> cases(Stmts, []);
cases(Stmt) -> cases([Stmt], []).

cases([{'case',_,V,S}|Stmts], Acc) -> cases(Stmts, [{V,[S]}|Acc]);
cases([{default,_,S}|Stmts], Acc) -> cases(Stmts, [{default,[S]}|Acc]);
cases([S|Stmts], [{V,Ss}|Acc]) -> cases(Stmts, [{V,Ss++[S]}|Acc]);
cases([_|Stmts], []) -> cases(Stmts, []);  %% comment
cases([], Acc) -> lists:reverse(Acc).

number(default, _) -> default;
number(E, Env) ->
    {_, C, _} = expr(E, Env),
    case number(C) of
	false -> unsupported({'case',kind(E)}, Env);
	N -> N
    end.

%% A function that calls itself with the state and the variables there are
loop(Cond, Body, Env=#env{locals=Locals}) ->
    returns(Body) andalso unsupported(return_in_loop, Env),
    %% the others are the same all the time, and may be known numbers
    Set = assigned(Body),
    Names = [N || N <- maps:keys(Locals), lists:member(N, Set)],
    F = new("W"),
    New = fun() -> {new("S"), maps:merge(Locals, maps:from_list([{N,new("V")} || N <- Names]))} end,
    Vars = fun(#env{s=S,locals=Ls}) -> [S|[maps:get(N, Ls) || N <- Names]] end,
    {S1,L1} = New(),
    Env1 = Env#env { s = S1, locals = L1 },
    {P1, Test, Env2} = test(Cond, Env1),
    {P2, none, Env3} = stmts([Body], Env2),
    {S2,L2} = New(),
    Out = Env#env { s = S2, locals = L2 },
    {[tuple(Vars(Out)),"=(fun ",F,"(",lists:join(",", Vars(Env1)),")->",P1,
      "case ",Test," of true->",P2,F,"(",lists:join(",", Vars(Env3)),
      ");false->",tuple(Vars(Env2))," end end)(",
      lists:join(",", Vars(Env)),"),"], Out}.

%% variables that are given a value
assigned(#op{op=Op,args=[{id,Name}|As]}) when Op =:= '='; Op =:= '+++'; Op =:= '---' ->
    [Name|assigned(As)];
assigned(T) when is_tuple(T) -> assigned(tuple_to_list(T));
assigned([H|T]) -> assigned(H) ++ assigned(T);
assigned(_) -> [].

branch(Cond, Then, Else, Env) ->
    case test(Cond, Env) of
	{P, "true", Env1} -> known(P, Then, Env1);
	{P, "false", Env1} -> known(P, Else, Env1);
	{P, Test, Env1} ->
	    branches(P, Test, [{"true",Then},{"false",Else}], Env1)
    end.

known(P, Stmts, Env) ->
    {P1, Ret, Env1} = stmts(Stmts, Env),
    {[P,P1], Ret, Env1}.

%% A case with all of [{Pattern,Stmts}]
branches(P, Test, Cases, Env=#env{locals=Before}) ->
    Done = [{Pattern, stmts(Stmts, Env)} || {Pattern,Stmts} <- Cases],
    After = [Ls || {_, {_, _, #env{locals=Ls}}} <- Done],
    %% variables with a value after all of them
    Names = [N || N <- maps:keys(hd(After)),
		  lists:all(fun(Ls) -> is_map_key(N, Ls) end, After),
		  lists:any(fun(Ls) -> maps:get(N, Ls) =/=
					   maps:get(N, Before, none) end, After)],
    Returns = [R || {_, {_, R={return,_}, _}} <- Done] =/= [],
    Values = fun(R, E) ->
		     [E#env.s] ++ [case R of {return,V} -> V; none -> "0" end ||
				      Returns] ++
			 [maps:get(N, E#env.locals) || N <- Names]
	     end,
    Out = [S1|Vs] = [new("V") || _ <- lists:seq(1, 1 + length(Names) +
						    length([1 || Returns]))],
    {Ret, Vs1} = if Returns -> {{return,hd(Vs)}, tl(Vs)};
		    true -> {none, Vs}
		 end,
    {[P, tuple(Out), "=case ",Test," of ",
      lists:join(";", [[Pattern,"->",P1,tuple(Values(R, E))] ||
			  {Pattern, {P1, R, E}} <- Done]),
      " end,"],
     Ret, Env#env { s = S1,
		    locals = maps:merge(Before,
					maps:from_list(lists:zip(Names, Vs1))) }}.

tuple(Vs) -> ["{",lists:join(",", Vs),"}"].

assign({id,Name}, C, Env=#env{locals=Locals}) ->
    case Env#env.op of
	_ when is_map_key(Name, Locals) -> local(Name, C, Env);
	#{ Name := {val,_} } -> local(Name, C, Env);
	#{ Name := Ref } -> write(Ref, C, Env);
	_ ->
	    case is_reg(Name, Env) of
		true -> write({reg,Name}, C, Env);
		false -> local(Name, C, Env)
	    end
    end;
assign({index,{id,_},_}=To, C, Env) ->
    {P, Ref, Env1} = ref(To, Env),
    {P1, Env2} = write(Ref, C, Env1),
    {[P,P1], Env2};
assign({mode_field,_,_}=To, C, Env) ->
    {[], Ref, Env} = ref(To, Env),
    write(Ref, C, Env);
assign(To, _, Env) -> unsupported({assign,kind(To)}, Env).

local(Name, C, Env=#env{locals=Locals}) ->
    {P, V} = bind(C),
    {P, Env#env { locals = Locals#{ Name => V }}}.

write(zero, _, Env) -> {[], Env};
write({reg,"pc"}, C, Env) -> put_state(["npc=",mask(C, reg_bits("pc",Env))], Env);
write({reg,"cycles"}, C, Env) -> put_state(["cycles=",C], Env);
write({reg,R}, C, Env=#env{isa=I}) ->
    case I#isa.overlays of
	#{ R := {Reg,Hi,Lo} } ->
	    ZeroExtend = lists:member(R, I#isa.zero_extend),
	    Keep = if ZeroExtend -> 0; true -> ((1 bsl reg_bits(Reg,Env))-1) bxor
		(((1 bsl (Hi-Lo+1))-1) bsl Lo) end,
	    put_state([field(Reg),"=(",state(Env),"#s.",field(Reg)," band ",
		       hex(Keep),") bor (",mask(C, Hi-Lo+1)," bsl ",
		       integer_to_list(Lo),")"], Env);
	_ -> put_state([field(R),"=",mask(C, reg_bits(R,Env))], Env)
    end;
write({mem,Width,A}, C, Env) ->
    S = new("S"),
    {[S,"=wr",integer_to_list(Width),"(",A,",",C,",",Env#env.s,"),"],
     Env#env { s = S }};
write({table,T,Ix}, C, Env) ->
    S = new("S"),
    {[S,"=",isa:atom("wt_"++T),"(",Ix,",",C,",",Env#env.s,"),"],
     Env#env { s = S }};
write({shared,Mode,Name,Args}, C, Env) ->
    S = new("S"),
    {[S,"=mw_",Mode,"_",Name,"(",Args,",",C,",",Env#env.s,"),"],
     Env#env { s = S }};
write({val,_}, _, Env) -> unsupported({assign,value}, Env).

put_state(Set, Env) ->
    S = new("S"),
    {[S,"=",state(Env),"#s{",Set,"},"], Env#env { s = S }}.

%%
%% Expressions: {Code before, Code, Env}
%%

expr({num,N,_,_}, Env) -> {[], num(N), Env};
expr(true, Env) -> {[], "1", Env};
expr(false, Env) -> {[], "0", Env};
expr({id,Name}, Env=#env{locals=Locals,isa=I}) ->
    case Locals of
	#{ Name := V } -> {[], V, Env};
	_ ->
	    case Env#env.op of
		#{ Name := Ref } -> read(Ref, Env);
		_ ->
		    case is_reg(Name, Env) of
			true -> read({reg,Name}, Env);
			false when is_map_key(Name, I#isa.consts) ->
			    expr(maps:get(Name, I#isa.consts), Env);
			false -> undefined_name(Name, Env)
		    end
	    end
    end;
expr(E, Env) when element(1, E) =:= mode_field;
		  element(1, E) =:= index, element(1, element(2, E)) =:= id ->
    {P, Ref, Env1} = ref(E, Env),
    {P1, C, Env2} = read(Ref, Env1),
    {[P,P1], C, Env2};
expr(#call{}=Call, Env) -> call(Call, Env);
expr(#op{op='?',args=[Cond,A,B]}, Env) -> choose(Cond, A, B, Env);
expr(#op{op=cast,args=[Type={_,_},A]}, Env) ->
    {P, C, Env1} = expr(A, Env),
    {P, cast(Type, C, Env1), Env1};
expr(E=#op{op=cast,args=[Name,A]}, Env) ->
    case re:run(Name, "^(u?)int([0-9]+)_t$", [{capture,[1,2],list}]) of
	{match,[U,Bits]} ->
	    Sign = case U of "u" -> unsigned; "" -> signed end,
	    expr(E#op{args=[{Sign,list_to_integer(Bits)},A]}, Env);
	nomatch -> unsupported({cast,Name}, Env)
    end;
expr(#op{op=Op,args=[A]}, Env) when Op =:= '-'; Op =:= '~' ->
    {P, C, Env1} = expr(A, Env),
    {P, case number(C) of
	    false -> ["(",case Op of '-' -> "-"; '~' -> "bnot " end,C,")"];
	    N when Op =:= '-' -> num(-N);
	    N -> num(bnot N)
	end, Env1};
expr(#op{op=Op,line=Line,args=[A,B]}=E, Env) ->
    case arith(Op) of
	false -> logical(E, Env);
	Erl ->
	    {P1, C1, Env1} = expr(A, Env#env { line = Line }),
	    {P2, C2, Env2} = expr(B, Env1),
	    {[P1,P2], fold(Op, C1, Erl, C2), Env2}
    end;
expr(#op{}=E, Env) -> logical(E, Env);
expr(E, Env) -> unsupported({expression,kind(E)}, Env).

%% as in C the value is 0 or 1
logical(E, Env) ->
    {P, Test, Env1} = test(E, Env),
    {P, case Test of
	    "true" -> "1";
	    "false" -> "0";
	    _ -> ["b2i(",Test,")"]
	end, Env1}.

%% calculate now when both are numbers
fold(Op, C1, Erl, C2) ->
    case {number(C1),number(C2)} of
	{A,B} when is_integer(A), is_integer(B) ->
	    case eval(#op{op=Op,args=[{num,A,10,""},{num,B,10,""}]}, #{}) of
		V when Op =:= '=='; Op =:= '!='; Op =:= '<'; Op =:= '>';
		       Op =:= '<='; Op =:= '>=' ->
		    case V of 1 -> "true"; 0 -> "false" end;
		V -> num(V)
	    end;
	_ -> ["(",C1,Erl,C2,")"]
    end.

num(N) when N < 0 -> "(" ++ integer_to_list(N) ++ ")";
num(N) -> integer_to_list(N).

number(C) ->
    case re:run(C, "^\\(?(-?[0-9]+)\\)?$", [{capture,[1],list}]) of
	{match,[N]} -> list_to_integer(N);
	nomatch -> false
    end.

choose(Cond, A, B, Env) ->
    {P, {return,V}, Env1} =
	branch(Cond, [{return,Env#env.line,A}], [{return,Env#env.line,B}], Env),
    {P, V, Env1}.

arith('+') -> "+";
arith('-') -> "-";
arith('*') -> "*";
arith('/') -> " div ";
arith('%') -> " rem ";
arith('&') -> " band ";
arith('|') -> " bor ";
arith('^') -> " bxor ";
arith('<<') -> " bsl ";
arith('>>') -> " bsr ";
arith(_) -> false.

%% A true or false in Erlang
test(#op{op=Op,args=[A,B]}=E, Env) ->
    case compare(Op) of
	false when Op =:= '&&' ->
	    logical(A, B, "andalso", {num,0,10,"0"}, Env);
	false when Op =:= '||' ->
	    logical(A, B, "orelse", {num,1,10,"1"}, Env);
	false -> test_value(E, Env);
	Erl ->
	    {P1, C1, Env1} = expr(A, Env),
	    {P2, C2, Env2} = expr(B, Env1),
	    {[P1,P2], fold(Op, C1, Erl, C2), Env2}
    end;
test(#op{op='!',args=[A]}, Env) ->
    {P, Test, Env1} = test(A, Env),
    {P, case Test of
	    "true" -> "false";
	    "false" -> "true";
	    _ -> ["(not ",Test,")"]
	end, Env1};
test(E, Env) -> test_value(E, Env).

test_value(#op{op=Op}, Env)
  when Op =/= '?', Op =/= cast, Op =/= '~', Op =/= '-', Op =/= '+',
       Op =/= '*', Op =/= '/', Op =/= '%', Op =/= '&', Op =/= '|',
       Op =/= '^', Op =/= '<<', Op =/= '>>' ->
    unsupported({operator,Op}, Env);
test_value(E, Env) ->
    {P, C, Env1} = expr(E, Env),
    {P, case number(C) of
	    false -> ["(",C,"=/=0)"];
	    0 -> "false";
	    _ -> "true"
	end, Env1}.

%% B is not calculated when A is enough
logical(A, B, Erl, Short, Env) ->
    case test(A, Env) of
	{P1, "true", Env1} when Erl =:= "andalso" -> also(P1, test(B, Env1));
	{P1, "false", Env1} when Erl =:= "orelse" -> also(P1, test(B, Env1));
	{_, T, _}=Known when T =:= "true"; T =:= "false" -> Known;
	TA -> logical(TA, A, B, Erl, Short, Env)
    end.

also(P, {P1, T, Env}) -> {[P,P1], T, Env}.

logical({P1, T1, Env1}, A, B, Erl, Short, Env) ->
    case test(B, Env1) of
	{P2, T2, Env2} when Env2#env.s =:= Env1#env.s ->
	    case iolist_size(P2) of
		0 -> {P1, ["(",T1," ",Erl," ",T2,")"], Env2};
		_ -> {[P1,P2], ["(",T1," ",Erl," ",T2,")"], Env2}
	    end;
	_ ->
	    {P, V, Env2} = case Erl of
			       "andalso" -> choose(A, B, Short, Env);
			       "orelse" -> choose(A, Short, B, Env)
			   end,
	    {P, ["(",V,"=/=0)"], Env2}
    end.

compare('==') -> "=:=";
compare('!=') -> "=/=";
compare('<') -> "<";
compare('>') -> ">";
compare('<=') -> "=<";
compare('>=') -> ">=";
compare(_) -> false.

read({val,C}, Env) -> {[], C, Env};
%% not a register
read(zero, Env) -> {[], "0", Env};
read({reg,R}, Env=#env{isa=I}) ->
    C = case I#isa.overlays of
	    #{ R := {Reg,Hi,Lo} } ->
		["((",state(Env),"#s.",field(Reg)," bsr ",integer_to_list(Lo),
		 ") band ",hex((1 bsl (Hi-Lo+1))-1),")"];
	    _ -> [state(Env),"#s.",field(R)]
	end,
    {[], C, Env};
read({table,T,Ix}, Env) ->
    {[], [isa:atom("rt_"++T),"(",Ix,",",state(Env),")"], Env};
read({shared,Mode,Name,Args}, Env) ->
    [V,S] = [new("V"),new("S")],
    {["{",V,",",S,"}=mr_",Mode,"_",Name,"(",Args,",",Env#env.s,"),"],
     V, Env#env { s = S }};
read({mem,Width,A}, Env) ->
    [V,S] = [new("V"),new("S")],
    {["{",V,",",S,"}=rd",integer_to_list(Width),"(",A,",",Env#env.s,"),"],
     V, Env#env { s = S }}.

call(#call{line=Line,func={id,Name},args=Args}, Env=#env{isa=I}) ->
    {Ps, {Cs, Env1}} =
	lists:mapfoldl(fun(A, {Cs,E}) ->
			       {P, C, E1} = expr(A, E),
			       {P1, V} = bind(C),
			       {[P,P1], {Cs ++ [V], E1}}
		       end, {[], Env#env { line = Line }}, Args),
    case I#isa.macros of
	#{ Name := #macro{params=Params,body=Body} }
	  when length(Params) =:= length(Args) ->
	    Env1#env.depth < 20 orelse unsupported({recursive,Name}, Env1),
	    M = maps:get(Name, I#isa.macros),
	    case get(isa_sem_functions) =/= undefined andalso
		(M#macro.function orelse has_loop(Body)) andalso
		function(Name, M, Cs, Env1) of
		false -> inline(M, Ps, Cs, Line, Env, Env1);
		{F,none} ->
		    {P, V} = bind([F,"(",lists:join(",", [C || {C,any} <- lists:zip(Cs, known_args(M, Cs))]),
				   ")"]),
		    {[Ps,P], V, Env1};
		{F,state} ->
		    [V,S] = [new("V"),new("S")],
		    {[Ps,"{",V,",",S,"}=",F,"(",[[C,","] || {C,any} <- lists:zip(Cs, known_args(M, Cs))],
		      Env1#env.s,"),"], V, Env1#env { s = S }}
	    end;
	#{ Name := _ } -> throw({sem,Line,{arguments,Name}});
	_ when Name =:= "sext"; Name =:= "zext", length(Cs) =:= 2 ->
	    {Ps, [Name,"(",lists:join(",", Cs),")"], Env1};
	_ when is_map_key({Name,length(Cs)}, ?FLOAT) ->
	    #{ {Name,length(Cs)} := F } = ?FLOAT,
	    case maps:get("float", I#isa.options, none) of
		Style when Style =:= "x86"; Style =:= "arm"; Style =:= "riscv" ->
		    {P, V} = bind(["isa_float:",F,"(",
				   lists:join(",", [Style|Cs]),")"]),
		    {[Ps,P], V, Env1};
		_ -> unsupported({Name,no_option_float}, Env1)
	    end;
	_ when Name =:= "in8", length(Cs) =:= 1 ->
	    [V,S] = [new("V"),new("S")],
	    {[Ps,"{",V,",",S,"}=in8(",Cs,",",Env1#env.s,"),"], V,
	     Env1#env { s = S }};
	%% an exception: step/1 returns {error,{trap,N,PC}}
	_ when Name =:= "trap", length(Cs) =:= 1 ->
	    {[Ps,"trap(",Cs,"),"], "0", Env1};
	_ when Name =:= "out8", length(Cs) =:= 2 ->
	    S = new("S"),
	    {[Ps,S,"=out8(",lists:join(",", Cs),",",Env1#env.s,"),"], "0",
	     Env1#env { s = S }};
	_ -> undefined_name(Name ++ "()", Env1)
    end;
call(#call{line=Line}, _Env) ->
    throw({sem,Line,{unsupported,call}}).

inline(#macro{params=Params,body=Body}, Ps, Cs, Line, Env, Env1) ->
    {P, Ret, Env2} =
	stmts(Body, Env1#env { depth = Env1#env.depth+1,
			       locals = maps:from_list(lists:zip(Params, Cs)) }),
    {[Ps,P], case Ret of none -> "0"; {return,V} -> V end,
     Env2#env { locals = Env#env.locals, depth = Env#env.depth, line = Line }}.

cast({signed,N}, C, _) -> ["sext(",C,",",integer_to_list(isa:num(N)),")"];
cast({unsigned,N}, C, _) -> mask(C, isa:num(N));
cast(undefined, C, Env) -> mask(C, (Env#env.isa)#isa.addrsize).

mask(C, Bits) -> ["(",C," band ",hex((1 bsl Bits)-1),")"].

hex(N) -> ["16#",integer_to_list(N,16)].

%% a variable for the value, not when it is one or a number
bind(C) ->
    Text = lists:flatten(C),
    case re:run(Text, "^([A-Za-z0-9_]*|\\(-[0-9]+\\))$") of
	nomatch -> V = new("V"), {[V,"=",Text,","], V};
	_ -> {[], Text}
    end.

new(Prefix) ->
    N = get(isa_sem_var) + 1,
    put(isa_sem_var, N),
    Prefix ++ integer_to_list(N).

state(#env{s=S}) -> S.

field(Reg) -> ["'",Reg,"'"].

is_reg("cycles", _) -> true;
is_reg(Name, #env{isa=I}) ->
    lists:keymember(Name, 1, I#isa.regs) orelse
	is_map_key(Name, I#isa.overlays).

reg_bits(Reg, #env{isa=I}=Env) ->
    case lists:keyfind(Reg, 1, I#isa.regs) of
	{_,Bits} -> Bits;
	false -> undefined_name(Reg, Env)
    end.

width("mem", Env) -> (Env#env.isa)#isa.wordsize;
width("mem8", _) -> 8;
width("mem16", _) -> 16;
width("mem32", _) -> 32;
width("mem64", _) -> 64;
width("mem128", _) -> 128;
width(Name, Env) -> unsupported({index,Name}, Env).

kind(#op{op=Op}) -> Op;
kind(T) when is_tuple(T) -> element(1, T);
kind(T) -> T.

undefined_name(Name, Env) -> throw({sem,Env#env.line,{undefined,Name}}).

unsupported(What, Env) -> throw({sem,Env#env.line,{unsupported,What}}).

%% The value of an expression with only names in the map, throws undefined
-spec eval(expr(), #{ string() => integer() }) -> integer().
eval({num,N,_,_}, _) -> N;
eval({id,Name}, M) when is_map_key(Name, M) -> maps:get(Name, M);
eval(#op{op='?',args=[C,A,B]}, M) ->
    case eval(C, M) of
	0 -> eval(B, M);
	_ -> eval(A, M)
    end;
eval(#op{op=cast,args=[{Sign,Bits},A]}, M) ->
    sign(Sign, eval(A, M), isa:num(Bits));
eval(#call{func={id,"sext"},args=[A,B]}, M) ->
    sign(signed, eval(A, M), eval(B, M));
eval(#op{op='&&',args=[A,B]}, M) ->
    bool(eval(A, M) =/= 0 andalso eval(B, M) =/= 0);
eval(#op{op='||',args=[A,B]}, M) ->
    bool(eval(A, M) =/= 0 orelse eval(B, M) =/= 0);
eval(#op{op='!',args=[A]}, M) -> bool(eval(A, M) =:= 0);
eval(#op{op='-',args=[A]}, M) -> -eval(A, M);
eval(#op{op='~',args=[A]}, M) -> bnot eval(A, M);
eval(#op{op=Op,args=[A,B]}, M) when Op =/= cast ->
    X = eval(A, M),
    Y = eval(B, M),
    case Op of
	'+' -> X + Y;
	'-' -> X - Y;
	'*' -> X * Y;
	'/' when Y =/= 0 -> X div Y;
	'%' when Y =/= 0 -> X rem Y;
	'<<' -> X bsl Y;
	'>>' -> X bsr Y;
	'&' -> X band Y;
	'|' -> X bor Y;
	'^' -> X bxor Y;
	'==' -> bool(X =:= Y);
	'!=' -> bool(X =/= Y);
	'<' -> bool(X < Y);
	'>' -> bool(X > Y);
	'<=' -> bool(X =< Y);
	'>=' -> bool(X >= Y);
	_ -> throw(undefined)
    end;
eval(_, _) -> throw(undefined).

bool(true) -> 1;
bool(false) -> 0.

sign(unsigned, V, N) -> V band ((1 bsl N) - 1);
sign(signed, V, N) ->
    Top = 1 bsl (N-1),
    ((V band ((1 bsl N) - 1)) bxor Top) - Top.
