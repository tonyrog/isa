%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Generate an assembler from an ISA description
%%%
%%%    m6502_asm:encode({lda,{abs8_x,16#10}})  -> <<16#b5,16#10>>
%%%    m6502_asm:string("loop: dex\n bne loop\n")
%%%    m6502_asm:file("prog.s")
%%%
%%%    encode/1 is the opposite of decode/1 in the disassembler. The text
%%%    assembler is isa_asm, it uses syntax/0 in the generated module.
%%% @end

-module(isa_asm_generate).

-export([source/1, syntax/1, info/1, calc/4, pseudos/1]).

-include("../include/isa.hrl").

-spec source(#isa{}) -> {ModuleName::string(), binary()}.
source(I) ->
    case isa:flex(I) of
	true -> flex(I);
	false -> plain(I)
    end.

flex(I) ->
    isa_flex_generate:asm(I).

plain(I) ->
    Mod = isa:module(I, "_asm"),
    Clauses = [encode(X, I) || X <- I#isa.insns],
    {Mod, unicode:characters_to_binary(
	    ["%%% Generated from the ", I#isa.machine,
	     " description by isa_asm_generate. Do not edit\n",
	     isa:layout(
	       ["-module(",Mod,").\n"
		"-export([encode/1,string/1,file/1,syntax/0,info/0]).\n",
		"string(Text)->isa_asm:string(",Mod,",Text).\n"
		"file(File)->isa_asm:file(",Mod,",File).\n",
		io_lib:format("info()->~0kp.\n", [info(I)]),
		lists:join(";", Clauses ++
			       ["encode(Insn)->error({no_such_instruction,Insn})"]),
		".\n",
		[["swap(<<W:",U,",R/binary>>)-><<W:",U,"/little,(swap(R))/binary>>;",
		  [["swap(<<W:",C,">>)-><<W:",C,"/little>>;"] ||
		      N <- [isa:compact(I)], N =/= false, C <- [integer_to_list(N)]],
		  "swap(R)->R.\n"] ||
		    isa:swapped(I), U <- [integer_to_list(isa:unit(I))]],
		io_lib:format("syntax()->~0kp.\n", [syntax(I)])])])}.

%% What isa_asm must know
info(I) ->
    #{ endian => I#isa.endian,
       addrsize => I#isa.addrsize,
       word => case isa:unit(I) of 8 -> 16; U -> U end,
       hex => maps:get("hex", I#isa.options, "$"),
       names => maps:from_list(
		  [{T,isa:names(T, I)} || T <- lists:usort(tables(I))]),
       pseudos => pseudos(I) }.

pseudos(I) ->
    [{Name, [P || {var,P} <- Params],
		    Cond,
		    case B of
			{expand_single,N,Es} -> [{N,Es}];
			{expand_multi,L} -> L
		    end} ||
		      #pseudo{name=Name,params=Params0,constraint=C,body=B}
			  <- I#isa.pseudos,
		      Cond <- condition(C, I),
		      Params <- [case Params0 of
				     undefined -> [];
				     _ -> Params0
				 end]].

%% [] when it is known to be false, as XLEN == 32 in riscv64
condition(C, _) when C =:= undefined; C =:= [] -> [[]];
condition(C0, I) ->
    C = isa:expand(C0, I),
    try isa_sem:eval(C, #{}) of
	0 -> [];
	_ -> [[]]
    catch throw:undefined -> [C]
    end.

tables(I) ->
    lists:append([[T || {_,{table,T}} <- Suffix] ++
		      [T || {arg,{Kind,_,T}} <- Template,
			    Kind =:= name orelse Kind =:= set] ++
		      [T || {arg,{open,_,T,_}} <- Template] ||
		     {_,_,Suffix,_,Template} <- syntax(I)]).

encode(X=#insn{bits=Bits}, I) ->
    Guard = [range(isa:var(V), Size, Sign) || {var,V,Size,{_,Sign}} <- Bits] ++
	X#insn.guards,
    ["encode({",isa:atom(X#insn.name),",",isa:args(X),"})",
     [["when ",lists:join(",", Guard)] || Guard =/= []],
     "->",isa:swap(["<<",isa:bin_pattern(Bits),">>"], I)].

range(V, Size, unsigned) ->
    [V,">=0,",V,"=<",integer_to_list((1 bsl Size)-1)];
range(V, Size, signed) ->
    [V,">=",integer_to_list(-(1 bsl (Size-1))),",",
     V,"=<",integer_to_list((1 bsl (Size-1))-1)].

%% How instructions are written: {Name, Bytes, Suffix, Args, Template}
%%   Suffix   what is added to the name [{I,{table,Table} | {text,S}}]
%%   Args     how the term is made [{Tag,[I | {const,N}]} | Atom]. I is the
%%            number of a field
%%   Template tokens as in isa_asm:scan/1 and {arg,Value}, where Value is
%%     {field,I,Size,signed|unsigned|any}
%%     {name,I,Table}   a name from the table
%%     {open,I,Table,Size}  a name, or a number when it has no name
%%     {set,I,Table}    names from the table, one for each bit that is set
%%     {calc,{address,N}|signed|Size,Cases,Signed}  calculated from
%%       fields, see calc/4. Signed is {I,Size} for the signed fields
%% Instructions that can not be written, as there is a field not in the
%% template, are left out.
-spec syntax(#isa{}) -> [term()].
syntax(I) ->
    lists:append([syntax(X, I) || X <- I#isa.insns]).

syntax(X=#insn{args=Args}, I) ->
    Fields = lists:foldl(fun(F, Fs) ->
				 case lists:member(F, Fs) of
				     true -> Fs;
				     false -> Fs ++ [F]
				 end
			 end, [], lists:append([[F || F <- Fs, is_list(F)] ||
						   {tag,_,Fs} <- Args])),
    Ix = maps:from_list([{F,N} || {N,F} <- lists:enumerate(Fields)]),
    try
	Template = template(X, Ix, I),
	Suffix = [{case F of
		       _ when is_integer(F) -> {const,F};
		       _ -> maps:get(F, Ix)
		   end, How} || {F,How} <- X#insn.suffix],
	Used = lists:append([used(V) || {arg,V} <- Template]) ++
	    [N || {N,_} <- Suffix, is_integer(N)],
	[] = maps:values(Ix) -- Used,
	[{list_to_atom(X#insn.name), X#insn.size div 8, Suffix,
	  [case A of
	       {lit,R} -> list_to_atom(R);
	       {tag,Tag,Fs} -> {list_to_atom(Tag),
				[case F of
				     {const,_} -> F;
				     _ -> maps:get(F, Ix)
				 end || F <- Fs]}
	   end || A <- Args], Template}]
    catch
	throw:undefined -> [];
	error:{badmatch,[N|_]} when is_integer(N) -> []
    end.

used({calc,_,[{Fixed,_,_,_,Runs}|_],_}) ->
    [N || {N,_} <- Fixed] ++ [N || {N,_,_,_} <- Runs];
used({_,N,_}) -> [N];
used({open,N,_,_}) -> [N];
used({field,N,_,_}) -> [N].

template(X=#insn{fmt=undefined,args=Args,modes=Modes}, Ix, I) ->
    lists:append(
      lists:join(
	[$,], [case A of
		   {lit,R} -> isa_asm:scan_template(R);
		   {tag,T,Fs} ->
		       case mode_of(T, Fs, Modes) of
			   false -> [value(F, false, X, Ix) || F <- Fs];
			   Inst -> mode(Inst, X, Ix, I)
		       end
	       end || A <- Args, not in_name(A, X)]));
template(X=#insn{fmt=Fmt,scope=Scope}, Ix, I) ->
    tokens(Fmt, Scope, false, X, Ix, I).

%% written as a suffix
in_name({tag,_,[F]}, #insn{suffix=Suffix}) -> lists:keymember(F, 1, Suffix);
in_name(_, _) -> false.

%% the tag is only the name of the mode, there may be two
mode_of(Tag, Fs, Modes) ->
    case [Inst || {Inst,#mode{name=N}} <- Modes, N =:= Tag,
		  lists:all(fun(F) -> not is_list(F) orelse
					  lists:prefix(Inst ++ ".", F) end, Fs)] of
	[Inst|_] -> Inst;
	[] -> false
    end.

mode(Inst, X=#insn{modes=Modes,scope=#scope{modes=Scopes}}, Ix, I) ->
    {_,#mode{pattern=P,body=Body}} = lists:keyfind(Inst, 1, Modes),
    Imm = lists:any(fun(S) -> element(1,S) =:= operand andalso
				  element(2,S) =:= imm end, Body),
    Fmt = case [F || {fmt,F} <- Body] of
	      [F|_] -> F;
	      [] -> lists:append(lists:join(",", [[$$|V] || {V,_,_} <- P,
							    is_list(V)]))
	  end,
    tokens(Fmt, maps:get(Inst, Scopes), Imm, X, Ix, I).

tokens(Fmt, Scope, Imm, X, Ix, I) ->
    lists:append([case T of
		      {arg,A} -> arg(A, Scope, Imm, X, Ix, I);
		      _ -> [T]
		  end || T <- isa_asm:scan_template(Fmt)]).

arg({How,Table,F}, Scope, _, X, Ix, I) ->
    case from_table(How, Table, field_name(F), Scope, Ix, I) of
	[{arg,{open,N,_}}] ->
	    [V] = [V || {V,N1} <- maps:to_list(Ix), N1 =:= N],
	    {var,V,Size,_} = lists:keyfind(V, 2, X#insn.bits),
	    [{arg,{open,N,Table,Size}}];
	Ts -> Ts
    end;
arg(A, Scope=#scope{modes=Modes,defs=Defs}, Imm, X, Ix, I) ->
    case Defs of
	_ when is_map_key(A, Modes) -> mode(A, X, Ix, I);
	#{ A := {lookup,Table,E} } -> from_table(name, Table, E, Scope, Ix, I);
	#{ A := {index,{id,Table},E} } when is_map_key(Table, I#isa.tables) ->
	    from_table(name, Table, E, Scope, Ix, I);
	#{ A := {mode_field,Inst,_} } when is_map_key(Inst, Modes) ->
	    mode(Inst, X, Ix, I);
	#{ A := {id,R} } ->
	    case lists:keymember(R, 1, I#isa.regs) of
		true -> isa_asm:scan_template(R);
		false -> calculated(A, Scope, Imm, X, Ix, I)
	    end;
	_ -> calculated(A, Scope, Imm, X, Ix, I)
    end.

from_table(How, Table, E, Scope, Ix, I) ->
    Names = isa:names(Table, I),
    case isa:inline(E, Scope) of
	{num,N,_,_} ->
	    case [isa_asm:scan_template(Name) || {K,Name} <- Names, K =:= N] of
		[] -> "?";
		[Ts] -> Ts;
		Many -> [{names,Many}]
	    end;
	{id,V} -> [{arg,{How,maps:get(V, Ix),Table}}];
	_ -> throw(undefined)
    end.

field_name(F) -> isa:name_expr(F).

calculated(A, Scope, Imm, X, Ix, I) ->
    E = try isa:inline(field_name(A), Scope)
	catch throw:{skip,_} -> throw(undefined) end,
    case E of
	{num,N,_,_} -> [{int,N}];
	{id,V} -> [value(V, Imm, X, Ix)];
	_ -> [{arg,calc(E, X, Ix, I)}]
    end.

value({const,N}, _, _, _) -> {int,N};
value(V, Imm, X, Ix) ->
    {var,V,Size,{_,Sign}} = lists:keyfind(V, 2, X#insn.bits),
    {arg,{field, maps:get(V, Ix), Size, if Imm -> any; true -> Sign end}}.

%% A value calculated from fields, and pc. It must be possible to go from the
%% value to the fields: then it is P*pc + B + Sign*(the sum of the bits in the
%% fields, each with a weight). The weights are different powers of two, only
%% the largest may be negative. When it is not like this for all values of the
%% fields it may be when a few of them are known, and there are many cases:
%%   {[{I,Value}], P, B, Sign, [{I,LowestBit,NumberOfBits,Weight}]}
calc(E0, X, Ix, I) ->
    PC = has_pc(E0),
    E = if PC -> uncast(E0); true -> E0 end,
    Fields = [{V,Size,Sign} || {var,V,Size,{_,Sign}} <- X#insn.bits, uses(V, E)],
    Fields =/= [] orelse throw(undefined),
    Known = [{lists:sum([S || {_,S,_} <- K]),K} || K <- subsets(Fields)],
    Cases = first_cases([K || {Bits,K} <- lists:sort(Known), Bits =< 5],
			Fields, E, Ix),
    Low = lists:min([lists:sum([S*(W bsl N - W) || {_,_,N,W} <- Rs, S*W < 0]) ||
			{_,_,_,S,Rs} <- Cases]),
    Size = lists:max([1|[bits(abs(B) + abs(W) bsl N - 1) ||
			    {_,_,B,_,Rs} <- Cases, {_,_,N,W} <- Rs]]),
    {calc, if PC -> {address,I#isa.addrsize}; Low < 0 -> signed; true -> Size end, Cases,
     [{maps:get(V, Ix),Size1} || {V,Size1,signed} <- Fields]}.

bits(0) -> 0;
bits(N) -> 1 + bits(N bsr 1).

uncast(#op{op=cast,args=[_,E]}) -> uncast(E);
uncast(E) -> E.

has_pc(E) -> uses("pc", E).

uses(V, {id,V}) -> true;
uses(V, #op{args=As}) -> lists:any(fun(A) -> uses(V, A) end, As);
uses(V, #call{args=As}) -> lists:any(fun(A) -> uses(V, A) end, As);
uses(_, _) -> false.

subsets([]) -> [[]];
subsets([X|Xs]) -> [[X|S] || S <- subsets(Xs)] ++ subsets(Xs).

first_cases([Known|Rest], Fields, E, Ix) ->
    try
	Cs = [sum_of_bits(Vs, Fields -- Known, E, Ix) || Vs <- values(Known)],
	%% +0 before -0
	{Plus,Minus} = lists:partition(fun({_,_,_,S,_}) -> S > 0 end, Cs),
	Plus ++ Minus
    catch
	throw:not_linear -> first_cases(Rest, Fields, E, Ix)
    end;
first_cases([], _, _, _) -> throw(undefined).

values([{V,Size,Sign}|Fs]) ->
    [[{V,field_value(X, Size, Sign)}|Vs] ||
	X <- lists:seq(0, (1 bsl Size)-1), Vs <- values(Fs)];
values([]) -> [[]].

field_value(X, Size, signed) when X >= 1 bsl (Size-1) -> X - (1 bsl Size);
field_value(X, _, _) -> X.

sum_of_bits(Known, Fields, E, Ix) ->
    F = fun(Vs, PC) ->
		try isa_sem:eval(E, maps:from_list([{"pc",PC}|Known ++ Vs]))
		catch throw:undefined -> throw(undefined) end
	end,
    Zero = [{V,0} || {V,_,_} <- Fields],
    With = fun(V, Size, Sign, N) ->
		   lists:keyreplace(V, 1, Zero,
				    {V,field_value(1 bsl N, Size, Sign)})
	   end,
    B = F(Zero, 0),
    P = F(Zero, 1) - B,
    Ws = lists:sort(
	   fun({_,_,W1}, {_,_,W2}) -> abs(W1) =< abs(W2) end,
	   [{V,N,F(With(V, Size, Sign, N), 0) - B} ||
	       {V,Size,Sign} <- Fields, N <- lists:seq(0, Size-1)]),
    {S,Rest} = case Ws of
		   [] -> {1,[]};
		   [{_,_,W0}|_] when W0 < 0 -> {-1,lists:droplast(Ws)};
		   _ -> {1,lists:droplast(Ws)}
	       end,
    Abs = [abs(W) || {_,_,W} <- Ws],
    lists:all(fun(W) -> W > 0 andalso W band (W-1) =:= 0 end, Abs) andalso
	length(lists:usort(Abs)) =:= length(Abs) andalso
	lists:all(fun({_,_,W}) -> S*W > 0 end, Rest) orelse throw(not_linear),
    %% is it a sum?
    lists:foreach(
      fun(K) ->
	      Vs = [{V,Size,Sign,erlang:phash2({V,K}, 1 bsl Size)} ||
		       {V,Size,Sign} <- Fields],
	      PC = K * 1236,
	      Sum = P*PC + B + lists:sum([W || {V,N,W} <- Ws,
					       {V1,_,_,X} <- Vs, V1 =:= V,
					       X band (1 bsl N) =/= 0]),
	      F([{V,field_value(X, Size, Sign)} || {V,Size,Sign,X} <- Vs], PC)
		  =:= Sum orelse throw(not_linear)
      end, lists:seq(0, 40)),
    {[{maps:get(V, Ix),X} || {V,X} <- Known], P, B, S,
     runs([{maps:get(V, Ix),N,S*W} || {V,N,W} <- Ws])}.

runs([{I,N,W}|Ws]) ->
    case runs(Ws) of
	[{I,N1,Count,W1}|Rs] when N1 =:= N+1, W1 =:= 2*W ->
	    [{I,N,Count+1,W}|Rs];
	Rs -> [{I,N,1,W}|Rs]
    end;
runs([]) -> [].
