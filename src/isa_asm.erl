%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    A small assembler, for the instructions in a generated module.
%%%
%%%    ; comment
%%%    size = 4                name = expression
%%%            .org $0200      also * = $0200
%%%    start:  ldx #size       a label, may be alone on the line
%%%    loop:   lda table,x
%%%            dex
%%%            bne loop
%%%            jmp *           * is the address of the instruction
%%%    table:  .byte 1, <start, >start, "text", 'c'
%%%            .word start
%%%            .res 10         bytes with 0
%%%            .align 4
%%%
%%%    Numbers are 10, $0a, 0x0a and %1010. Operators are + - * / << >> & |
%%%    and < > for the low and high byte. A word is 32 bits when that is the
%%%    size of the instructions, .half is always 16 and .long 32.
%%%
%%%    The shortest instruction with room for the operand is used. When the
%%%    operand has a label defined further down it is not known, and the
%%%    longest is used.
%%%
%%%    The result has the code as [{Address,Binary}], as the option load in
%%%    the simulator (and in trasim_chip:new/2).
%%% @end

-module(isa_asm).

-export([string/2, file/2]).
-export([format/4, data/3, scan_template/1]).
%% for isa_flex
-export([spaces/1, text/4, calc_value/3, solve/3, after_name/2, expr/1, eval/3]).

-include("../include/isa.hrl").

-export_type([result/0]).
-type result() :: {ok, #{ code => [{integer(),binary()}],
			  symbols => #{ string() => integer() } }} |
		  {error, {Line::integer(), Reason::term()}}.

-spec file(module(), string()) -> result() | {error,term()}.
file(Mod, File) ->
    case file:read_file(File) of
	{ok,Bin} -> string(Mod, binary_to_list(Bin));
	Error -> Error
    end.

-spec string(module(), string()) -> result().
string(Mod, Text) ->
    {Info,Syntax} = prepared(Mod),
    try
	Lines = [{L, scan(string:trim(Line, trailing, "\r"))} ||
		    {L,Line} <- lists:enumerate(
				  string:split(unicode:characters_to_list(Text),
					       "\n", all))],
	Stmts = lists:append([line(L, Ts) || {L,Ts} <- Lines]),
	{Sized, {_, Syms}} = lists:foldl(
			       fun(S, {Out,Acc}) ->
				       {New, Acc1} = sizes(S, Syntax, Info, Acc),
				       {lists:reverse(New, Out), Acc1}
			       end, {[],{0,#{}}}, Stmts),
	Code = [emit(S, case Syntax of {flex,_,_} -> Syntax; _ -> Mod end,
		     Info, Syms) || S <- lists:reverse(Sized)],
	{ok, #{ code => segments(Code), symbols => Syms }}
    catch
	throw:{asm,L,Reason} -> {error,{L,Reason}}
    end.

%% It takes longer to make the tables than to assemble a short text, so they
%% are kept until there is a new version of the module
prepared(Mod) ->
    Version = Mod:module_info(md5),
    case persistent_term:get({?MODULE,Mod}, none) of
	{Version,Info,{flex,_,Prepared}=Syntax} ->
	    isa_flex:use(Prepared),
	    {Info,Syntax};
	{Version,Info,Syntax} -> {Info,Syntax};
	_ ->
	    Info = info(Mod:info()),
	    Syntax =
		case Mod:syntax() of
		    {_,_}=Flex -> {flex,Mod,isa_flex:prepare(Flex, Info)};
		    Forms ->
			maps:groups_from_list(
			  fun({Name,_}) -> Name end, fun({_,Form}) -> Form end,
			  lists:append([names(Form, Info) || Form <- Forms]))
		end,
	    persistent_term:put({?MODULE,Mod}, {Version,Info,Syntax}),
	    prepared(Mod)
    end.

%% The names in a table as tokens, the longest first
info(Info=#{names := Names}) ->
    Info#{ tokens =>
	       maps:map(fun(_, Vs) ->
				%% and the lowest value first
				[{N,Ts,-V} ||
				    {N,Ts,V} <-
					lists:reverse(
					  lists:sort(
					    [{length(Ts),Ts,-V} ||
						{V,Text} <- Vs,
						Ts <- [lower(scan_template(Text))]]))]
			end, Names) }.

lower(Ts) -> [case T of
		  {id,Id} -> {id,string:lowercase(Id)};
		  _ -> T
	      end || T <- Ts].

%% The name with each suffix. The form has the values for them
%% {Name,Bytes,Args,Template,[{I,Value}]}
names({Name,Bytes,Suffix,Args,Template}, Info) ->
    [{Text, {Name,Bytes,Args,Template,Vs}} ||
	{Text,Vs} <- lists:foldl(
		       fun({F,How}, Acc) ->
			       [{Text ++ S, case F of
						{const,_} -> Vs;
						_ -> [{F,V}|Vs]
					    end} ||
				   {Text,Vs} <- Acc,
				   {V,S} <- suffixes(How, Info),
				   is_integer(F) orelse F =:= {const,V}]
		       end, [{atom_to_list(Name),[]}], Suffix)].

suffixes({text,S}, _) -> [{0,""},{1,S}];
suffixes({table,T}, #{names := Names}) -> maps:get(T, Names).

%% join code that is after each other
segments(Code) ->
    lists:foldr(fun({_,[]}, Acc) -> Acc;
		   ({A,Data}, Acc) ->
			Bin = iolist_to_binary(Data),
			End = A + byte_size(Bin),
			case Acc of
			    _ when Bin =:= <<>> -> Acc;
			    [{End,Next}|Rest] -> [{A,<<Bin/binary,Next/binary>>}|Rest];
			    _ -> [{A,Bin}|Acc]
			end
		end, [], Code).

%%
%% Lines: {Line, {label,Name} | {set,Name,Expr} | {org,Expr} | {data,..} |
%%               {insn,Name,Tokens}}
%%

line(L, Tokens) ->
    case Tokens of
	{error,Reason} -> throw({asm,L,Reason});
	[] -> [];
	[{id,Name},$:|Ts] -> [{L,{label,Name}}|line(L, Ts)];
	[{id,Name},$=|Ts] -> [{L,{set,Name,whole(L, Ts)}}];
	[$*,$=|Ts] -> [{L,{org,whole(L, Ts)}}];
	[$.,{id,Dir}|Ts] -> [{L,directive(L, string:lowercase(Dir), Ts)}];
	[{id,Name}|Ts] -> [{L,{insn,string:lowercase(Name),Ts}}];
	_ -> throw({asm,L,syntax})
    end.

directive(L, "org", Ts) -> {org,whole(L, Ts)};
directive(L, "byte", Ts) -> {data,8,list(L, Ts)};
directive(L, "word", Ts) -> {data,word,list(L, Ts)};
directive(L, "half", Ts) -> {data,16,list(L, Ts)};
directive(L, "long", Ts) -> {data,32,list(L, Ts)};
directive(L, "align", Ts) -> {align,whole(L, Ts)};
directive(L, "res", Ts) -> {res,whole(L, Ts)};
directive(L, Dir, _) -> throw({asm,L,{unknown_directive,Dir}}).

list(L, [{string,S}]) -> [{int,C} || C <- S] ++ list(L, []);
list(L, [{string,S},$,|Ts]) -> [{int,C} || C <- S] ++ list(L, Ts);
list(_, []) -> [];
list(L, Ts) ->
    case expr(Ts) of
	{E,[]} -> [E];
	{E,[$,|Ts1]} -> [E|list(L, Ts1)];
	_ -> throw({asm,L,syntax})
    end.

whole(L, Ts) ->
    case expr(Ts) of
	{E,[]} -> E;
	_ -> throw({asm,L,syntax})
    end.

%%
%% First pass: addresses, and how instructions are written
%%

size({L,{label,Name}}, _, _, {A,Syms}) ->
    {{A,L,none}, {A,define(L, Name, A, Syms)}};
size({L,{set,Name,E}}, _, _, {A,Syms}) ->
    {{A,L,none}, {A,define(L, Name, value(L, E, A, Syms), Syms)}};
size({L,{org,E}}, _, #{addrsize := N}, {A,Syms}) ->
    To = value(L, E, A, Syms),
    To >= 0 andalso To < 1 bsl N orelse throw({asm,L,{range,To}}),
    {{A,L,none}, {To,Syms}};
size({L,{res,E}}, _, _, {A,Syms}) ->
    N = value(L, E, A, Syms),
    N >= 0 orelse throw({asm,L,{range,N}}),
    {{A,L,{res,N}}, {A+N,Syms}};
size({L,{align,E}}, _, _, {A,Syms}) ->
    N = value(L, E, A, Syms),
    N > 0 orelse throw({asm,L,{range,N}}),
    Fill = (N - A rem N) rem N,
    {{A,L,{res,Fill}}, {A+Fill,Syms}};
size({L,{data,Bits0,Es}}, _, #{word := Word}, {A,Syms}) ->
    Bits = case Bits0 of word -> Word; _ -> Bits0 end,
    {{A,L,{data,Bits,Es}}, {A + length(Es)*Bits div 8, Syms}};
size({L,{insn,Forms}}, _, _, {A,Syms}) ->
    %% ($10),y is not the number ($10) and then ,y
    Most = lists:max([literals(F) || {F,_} <- Forms]),
    {_, _, Form, Es} = lists:min(
			 [{case fits(Es, A, Syms) of
			       true -> {0, element(2,Form)};
			       unknown -> {1, -element(2,Form)};
			       false -> {2, -element(2,Form)}
			   end, N, Form, Es} ||
			     {N,{Form,Es}} <- lists:enumerate(Forms),
			     literals(Form) =:= Most]),
    {{A,L,{insn,Form,Es}}, {A+element(2,Form),Syms}}.

%% A statement can be many instructions
sizes({L,{insn,Name,Ts}}, {flex,Mod,Syntax}, Info, {A,Syms}) ->
    case isa_flex:assemble(Mod, Name, Ts, A, Syntax, any, {Info,Syms}) of
	{ok,Bin} -> {[{A,L,{flex,Name,Ts,byte_size(Bin)}}], {A+byte_size(Bin),Syms}};
	error -> throw({asm,L,{operand,Name}})
    end;
sizes({L,{insn,Name,Ts}}, Syntax, Info, Acc={A,Syms}) ->
    Forms = maps:get(Name, Syntax, []),
    case [{F,Es} || F={_,_,_,Template,_} <- Forms,
		    {ok,Es} <- [match(Template, Ts, Info)]] of
	[] ->
	    Pseudos = [P || P={N,Params,_,_} <- maps:get(pseudos, Info),
			    N =:= Name, length(Params) =:= length(split(Ts))],
	    if Pseudos =:= [], Forms =:= [] ->
		    throw({asm,L,{unknown_instruction,Name}});
	       Pseudos =:= [] -> throw({asm,L,{operand,Name}});
	       true -> ok
	    end,
	    New = expand(L, Pseudos, split(Ts), A, Syms),
	    {Out, Acc1} = lists:mapfoldl(
			    fun(S, Ac) -> sizes(S, Syntax, Info, Ac) end, Acc, New),
	    {lists:append(Out), Acc1};
	Matching ->
	    {S, Acc1} = size({L,{insn,Matching}}, Syntax, Info, Acc),
	    {[S], Acc1}
    end;
sizes(S, Syntax, Info, Acc) ->
    {New, Acc1} = size(S, Syntax, Info, Acc),
    {[New], Acc1}.

%% at , outside ( ) and [ ]
split([]) -> [];
split(Ts) -> split(Ts, 0, []).

split([$,|Ts], 0, Acc) -> [lists:reverse(Acc)|split(Ts, 0, [])];
split([T|Ts], N, Acc) when T =:= $(; T =:= $[ -> split(Ts, N+1, [T|Acc]);
split([T|Ts], N, Acc) when T =:= $); T =:= $] -> split(Ts, N-1, [T|Acc]);
split([T|Ts], N, Acc) -> split(Ts, N, [T|Acc]);
split([], _, Acc) -> [lists:reverse(Acc)].

%% The first with a condition that is true, or the last when it is not known
expand(L, [{_,Params,Cond,Body}|Pseudos], Args, A, Syms) ->
    Ps = maps:from_list(lists:zip(Params, Args)),
    Use = Cond =:= [] orelse
	case eval({calc,Cond,Ps}, A, Syms) of
	    0 -> false;
	    V when is_integer(V) -> true;
	    _ -> Pseudos =:= []
	end,
    if Use ->
	    [{L,{insn,Name,lists:append(
			     lists:join([$,], [tokens(E, Ps) || E <- Es]))}} ||
		{Name,Es} <- Body];
       Pseudos =:= [] -> throw({asm,L,{operand,pseudo}});
       true -> expand(L, Pseudos, Args, A, Syms)
    end.

%% An expression in a pseudo instruction
tokens({id,Name}, Ps) -> maps:get(Name, Ps, [{id,Name}]);
tokens({num,N,_,_}, _) -> [{int,N}];
tokens(E=#call{func={id,"sext"}}, Ps) -> [{calc,E,Ps}];
%% 4(sp) looks the same
tokens(#call{func=F,args=As}, Ps) ->
    tokens(F, Ps) ++ [$(] ++
	lists:append(lists:join([$,], [tokens(A, Ps) || A <- As])) ++ [$)];
tokens(E, Ps) -> [{calc,E,Ps}].

define(L, Name, _, Syms) when is_map_key(Name, Syms) ->
    throw({asm,L,{defined_twice,Name}});
define(_, Name, V, Syms) -> Syms#{ Name => V }.

literals({_,_,_,Template,_}) -> length([T || T <- Template, not is_arg(T)]).

is_arg({arg,{name,_,_}}) -> false;
is_arg({arg,_}) -> true;
is_arg(_) -> false.

%% [{Value,Expr}] for the arguments in the template
match([{arg,V={name,_,T}}|Template], Ts, Info=#{tokens := Names}) ->
    first([case match(Template, Rest, Info) of
	       {ok,Es} -> {ok,[{V,{int,N}}|Es]};
	       false -> false
	   end || {_,Name,N} <- maps:get(T, Names),
		  Rest <- [after_name(Name, Ts)], Rest =/= false]);
%% a name or a number
match([{arg,V={open,I,T,Size}}|Template], Ts, Info) ->
    case match([{arg,{name,I,T}}|Template], Ts, Info) of
	{ok,[{_,E}|Es]} -> {ok,[{V,E}|Es]};
	false ->
	    case match([{arg,{field,I,Size,unsigned}}|Template], Ts, Info) of
		{ok,[{_,E}|Es]} -> {ok,[{V,E}|Es]};
		false -> false
	    end
    end;
match([{arg,V={set,_,T}}|Template], Ts, Info=#{tokens := Names}) ->
    case set(Ts, maps:get(T, Names), 0) of
	{N,Rest} ->
	    case match(Template, Rest, Info) of
		{ok,Es} -> {ok,[{V,{int,N}}|Es]};
		false -> false
	    end;
	false -> false
    end;
match([{arg,V}|Template], Ts, Info) ->
    case expr(Ts) of
	{E,Ts1} ->
	    case match(Template, Ts1, Info) of
		{ok,Es} -> {ok,[{V,E}|Es]};
		false -> false
	    end;
	error -> false
    end;
%% (ix-5) is (ix+-5)
match([$+,{arg,V}|Template], [$-|_]=Ts, Info) ->
    match([{arg,V}|Template], Ts, Info);
%% a register that is always the same, with all its names
match([{names,Names}|Template], Ts, Info) ->
    first([case after_name(lower(Name), Ts) of
	       false -> false;
	       Rest -> match(Template, Rest, Info)
	   end || Name <- Names] ++ [false]);
match([{id,R}|Template], [{id,Id}|Ts], Info) ->
    case string:equal(R, Id, true) of
	true -> match(Template, Ts, Info);
	false -> false
    end;
match([T|Template], [T|Ts], Info) -> match(Template, Ts, Info);
match([], [], _) -> {ok,[]};
match([{id,_}], [], _) -> {ok,[]};  %% asl is asl a
match(_, _, _) -> false.

first([false|L]) -> first(L);
first([X|_]) -> X;
first([]) -> false.

after_name([{id,A}|Name], [{id,B}|Ts]) ->
    case string:lowercase(B) of
	A -> after_name(Name, Ts);
	_ -> false
    end;
after_name([T|Name], [T|Ts]) -> after_name(Name, Ts);
after_name([], Ts) -> Ts;
after_name(_, _) -> false.

%% r0,r4-r7
set(Ts, Names, Acc) ->
    case one(Ts, Names) of
	{A,[$-|Ts1]} ->
	    case one(Ts1, Names) of
		{B,Ts2} when B >= A ->
		    set_next(Ts2, Names, Acc bor (((2 bsl (B-A))-1) bsl A));
		_ -> false
	    end;
	{A,Ts1} -> set_next(Ts1, Names, Acc bor (1 bsl A));
	false -> false
    end.

set_next([$,|Ts], Names, Acc) -> set(Ts, Names, Acc);
set_next(Ts, _, Acc) -> {Acc,Ts}.

one(Ts, Names) ->
    first([{V,Rest} || {_,Name,V} <- Names, Name =/= [],
		       Rest <- [after_name(Name, Ts)], Rest =/= false]
	  ++ [false]).

fits(Es, PC, Syms) ->
    lists:foldl(
      fun({V,E}, Acc) ->
	      case eval(E, PC, Syms) of
		  {undefined,_} when Acc =:= true -> unknown;
		  {undefined,_} -> Acc;
		  X ->
		      case field(V, X, PC) of
			  {ok,_} -> Acc;
			  {fields,_} -> Acc;
			  _ -> false
		      end
	      end
      end, true, Es).

%% What to put in the field for a value. An address may wrap around
field({field,_,Size,any}, X, _PC)
  when X >= -(1 bsl (Size-1)), X < 1 bsl Size ->
    {ok, X band ((1 bsl Size)-1)};
field({field,_,Size,Sign}, X, _PC) when Sign =/= any -> range(X, Size, Sign);
field({name,_,_}, X, _) -> {ok,X};
field({set,_,_}, X, _) -> {ok,X};
field({open,_,_,Size}, X, _) -> range(X, Size, unsigned);
%% addresses go around at the end of memory
field({calc,{address,Size},Cases,Signed}, X, PC) ->
    first([calc(C, Y, PC, Signed) || Y <- [X, X + (1 bsl Size), X - (1 bsl Size)],
			     C <- Cases] ++ [range]);
%% -1 is 0xffffffff in 32 bits
field({calc,32,Cases,Signed}, X, PC) when X < 0, X >= -(1 bsl 31) ->
    field({calc,32,Cases,Signed}, X + (1 bsl 32), PC);
field({calc,_,Cases,Signed}, X, PC) ->
    first([calc(C, X, PC, Signed) || C <- Cases] ++ [range]);
field(_, _, _) -> range.

given(Given, Vs) -> lists:sum([maps:get(F, Vs)*W || {F,W} <- Given]).

%% The page of 2^K bytes where the instruction is
page(Next, K, Unit) -> ((Next - Unit) bsr K) bsl K.

%% All fields that give the value: [[{I,Value}]]
solve({field,I,Size,any}, X, _) ->
    [[{I,X band ((1 bsl Size)-1)}] || X >= -(1 bsl (Size-1)), X < 1 bsl Size];
solve({field,I,Size,Sign}, X, _) -> [[{I,V}] || {ok,V} <- [range(X, Size, Sign)]];
solve({calc,{page,N,K,Unit},Cases,Signed}, X, Next) ->
    solve({calc,{address,N},Cases,Signed}, X, page(Next, K, Unit));
solve({calc,How,Cases,Signed}, X, PC) ->
    lists:usort([Fs || Y <- case How of
				{address,N} -> [X, X + (1 bsl N), X - (1 bsl N)];
				_ -> [X]
			    end,
		       C <- Cases, {fields,Fs} <- [calc(C, Y, PC, Signed)]]).

%% {fields,[{I,Value}]} for a value, isa_asm_generate has what a case is
calc({Known,P,B,Sign,Runs}, X, PC, Signed) ->
    V0 = Sign*(X - P*PC - B),
    Low = lists:sum([W || {_,_,_,W} <- Runs, W < 0]),
    V = if V0 < 0 -> V0 - Low; true -> V0 end,
    Set = [{I,Lo,if W < 0 -> if V0 < 0 -> 1; true -> 0 end;
		    true -> (V div W) band ((1 bsl N)-1)
		 end,W} || {I,Lo,N,W} <- Runs, V >= 0],
    case lists:sum([Bits*W || {_,_,Bits,W} <- Set]) of
	V0 when V >= 0 ->
	    {fields, maps:to_list(
		       signed(Signed, lists:foldl(fun({I,Lo,Bits,_}, M) ->
					   M#{ I => maps:get(I, M, 0) bor
						   (Bits bsl Lo) }
				   end, maps:from_list(Known), Set)))};
	_ -> false
    end.

signed([{I,Size}|Signed], M) ->
    case M of
	#{ I := V } when V >= 1 bsl (Size-1) ->
	    signed(Signed, M#{ I => V - (1 bsl Size) });
	_ -> signed(Signed, M)
    end;
signed([], M) -> M.

range(X, Size, unsigned) when X >= 0, X < 1 bsl Size -> {ok,X};
range(X, Size, signed) when X >= -(1 bsl (Size-1)), X < 1 bsl (Size-1) ->
    {ok,X};
range(_, _, _) -> range.

%%
%% Second pass
%%

emit({A,_,none}, _, _, _) -> {A,[]};
emit({A,L,{flex,Name,Ts,Size}}, {flex,Mod,Syntax}, Info, Syms) ->
    case isa_flex:assemble(Mod, Name, Ts, A, Syntax, Size, {Info,Syms}) of
	{ok,Bin} -> {A,Bin};
	error -> throw({asm,L,{range,Name}})
    end;
emit({A,_,{res,N}}, _, _, _) -> {A,binary:copy(<<0>>, N)};
emit({A,L,{data,Bits,Es}}, _, #{endian := Endian}, Syms) ->
    {A, [begin
	     V = value(L, E, A, Syms),
	     V >= -(1 bsl (Bits-1)) andalso V < 1 bsl Bits orelse
		 throw({asm,L,{range,V}}),
	     case Endian of
		 little -> <<V:Bits/little>>;
		 big -> <<V:Bits/big>>
	     end
	 end || E <- Es]};
emit({A,L,{insn,{Name,_,Args,_,Known},Es}}, Mod, _, Syms) ->
    Fields = lists:append(
	       [begin
		    X = value(L, E, A, Syms),
		    case field(V, X, A) of
			{ok,F} -> [{element(2,V),F}];
			{fields,Fs} -> Fs;
			Reason -> throw({asm,L,{Reason,X}})
		    end
		end || {V,E} <- Es]) ++ Known,
    {A, try Mod:encode({Name,term(Args, maps:from_list(Fields))})
	catch error:{no_such_instruction,_} -> throw({asm,L,{operand,Name}})
	end}.

%% as isa:args/1
term(Args, Fields) ->
    case [case A of
	      {Tag,Vs} ->
		  case [case V of
			    {const,N} -> N;
			    _ -> maps:get(V, Fields)
			end || V <- Vs] of
		      [V] -> {Tag,V};
		      Many -> {Tag,list_to_tuple(Many)}
		  end;
	      _ -> A
	  end || A <- Args] of
	[T] -> T;
	Ts -> Ts
    end.

%%
%% Expressions
%%

value(L, E, PC, Syms) ->
    case eval(E, PC, Syms) of
	{undefined,Name} -> throw({asm,L,{undefined,Name}});
	{error,Reason} -> throw({asm,L,Reason});
	V -> V
    end.

eval({int,N}, _, _) -> N;
%% an expression from the description, with tokens for the parameters
eval({calc,E,Ps}, PC, Syms) ->
    Values = [{P, case expr(Ts) of
		      {A,[]} -> eval(A, PC, Syms);
		      _ -> {undefined,P}
		  end} || {P,Ts} <- maps:to_list(Ps)],
    Known = maps:from_list([{"pc",PC}|[KV || KV={_,V} <- Values, is_integer(V)]]),
    try isa_sem:eval(E, Known)
    catch throw:undefined ->
	    case [V || {_,V} <- Values, not is_integer(V)] of
		[V|_] -> V;
		[] -> {error,expression}
	    end
    end;
eval(pc, PC, _) -> PC;
eval({id,Name}, _, Syms) -> maps:get(Name, Syms, {undefined,Name});
eval({Op,A}, PC, Syms) ->
    case eval(A, PC, Syms) of
	X when is_integer(X) ->
	    case Op of
		$- -> -X;
		$< -> X band 255;
		$> -> (X bsr 8) band 255
	    end;
	Undefined -> Undefined
    end;
eval({Op,A,B}, PC, Syms) ->
    case {eval(A, PC, Syms), eval(B, PC, Syms)} of
	{X,Y} when is_integer(X), is_integer(Y) ->
	    case Op of
		$+ -> X + Y;
		$- -> X - Y;
		$* -> X * Y;
		$& -> X band Y;
		$| -> X bor Y;
		$< -> X bsl Y;
		$> -> X bsr Y;
		$/ when Y =:= 0 -> {error,division_by_zero};
		$/ -> X div Y
	    end;
	{X,Undefined} when is_integer(X) -> Undefined;
	{Undefined,_} -> Undefined
    end.

%% {Expr,Rest} | error
expr([Op|Ts]) when Op =:= $<; Op =:= $> ->
    case expr(Ts) of
	{E,Rest} -> {{Op,E},Rest};
	error -> error
    end;
expr(Ts) -> binary(fun shift/1, "&|", Ts).

shift(Ts) ->
    case add(Ts) of
	{A,Rest} -> shift(A, Rest);
	error -> error
    end.

shift(A, [Op,Op|Ts]) when Op =:= $<; Op =:= $> ->
    case add(Ts) of
	{B,Rest} -> shift({Op,A,B}, Rest);
	error -> error
    end;
shift(A, Ts) -> {A,Ts}.

add(Ts) -> binary(fun mul/1, "+-", Ts).

mul(Ts) -> binary(fun unary/1, "*/", Ts).

binary(Next, Ops, Ts) ->
    case Next(Ts) of
	{A,Rest} -> binary(Next, Ops, A, Rest);
	error -> error
    end.

binary(Next, Ops, A, Ts=[Op|Rest]) ->
    case is_integer(Op) andalso lists:member(Op, Ops) of
	true ->
	    case Next(Rest) of
		{B,Rest1} -> binary(Next, Ops, {Op,A,B}, Rest1);
		error -> error
	    end;
	false -> {A,Ts}
    end;
binary(_, _, A, []) -> {A,[]}.

unary([$-|Ts]) ->
    case unary(Ts) of
	{E,Rest} -> {{$-,E},Rest};
	error -> error
    end;
unary([$(|Ts]) ->
    case expr(Ts) of
	{E,[$)|Rest]} -> {E,Rest};
	_ -> error
    end;
unary([$*|Ts]) -> {pc,Ts};
unary([E={int,_}|Ts]) -> {E,Ts};
unary([E={calc,_,_}|Ts]) -> {E,Ts};
unary([E={id,_}|Ts]) -> {E,Ts};
unary(_) -> error.

%%
%% Tokens: {id,Name} {int,N} {string,S} and characters
%%

scan([C|Cs]) when C =:= $\s; C =:= $\t -> scan(Cs);
scan([$;|_]) -> [];
scan([$$|Cs]) -> number(16, Cs);
scan([$0,X|Cs]) when X =:= $x; X =:= $X -> number(16, Cs);
scan([$%|Cs]) -> number(2, Cs);
scan([$',C,$'|Cs]) -> cons({int,C}, scan(Cs));
scan([$"|Cs]) ->
    case string:split(Cs, "\"") of
	[S,Rest] -> cons({string,S}, scan(Rest));
	_ -> {error,string}
    end;
scan([C|_]=Cs) when C >= $0, C =< $9 -> number(10, Cs);
scan([C|Rest]=Cs) ->
    case is_letter(C) of
	true ->
	    {Id,Rest1} = identifier(Cs),
	    cons({id,Id}, scan(Rest1));
	false -> cons(C, scan(Rest))
    end;
scan([]) -> [].

cons(_, {error,Reason}) -> {error,Reason};
cons(T, Ts) -> [T|Ts].

number(Base, Cs) ->
    {Ds,Rest} = lists:splitwith(fun is_id/1, Cs),
    try list_to_integer(Ds, Base) of
	N -> cons({int,N}, scan(Rest))
    catch
	error:_ -> {error,{number,Ds}}
    end.

is_letter(C) -> C >= $a andalso C =< $z orelse C >= $A andalso C =< $Z
		    orelse C =:= $_.
is_id(C) -> is_letter(C) orelse C >= $0 andalso C =< $9.

%% there may be a . inside, as in lr.w
identifier(Cs) ->
    case lists:splitwith(fun is_id/1, Cs) of
	{Id,[$.,C|Rest]} when C =/= $. ->
	    case is_letter(C) of
		true ->
		    {Id1,Rest1} = identifier([C|Rest]),
		    {Id ++ [$.|Id1], Rest1};
		false when C >= $0, C =< $9 ->
		    %% v0.4s, but not when there are only digits
		    case lists:splitwith(fun is_id/1, [C|Rest]) of
			{Id1,Rest1} ->
			    case lists:any(fun is_letter/1, Id1) of
				true -> {Id ++ [$.|Id1], Rest1};
				false -> {Id,[$.,C|Rest]}
			    end
		    end;
		false -> {Id,[$.,C|Rest]}
	    end;
	IdRest -> IdRest
    end.

%% The same for fmt in a mode or opcode, where $name is {arg,Name}, $m:name is
%% {arg,"m:name"}, $table[name] is {arg,{name,Table,Name}} and $table{name} is
%% {arg,{set,Table,Name}}. $table[name?] is {arg,{open,Table,Name}}
-spec scan_template(string()) -> [term()].
scan_template([$$|Cs]) ->
    {Id,Rest} = template_id(Cs),
    case Rest of
	[$[|Rest1] ->
	    case template_id(Rest1) of
		{F,[$]|Rest2]} -> [{arg,{name,Id,F}}|scan_template(Rest2)];
		{F,[$?,$]|Rest2]} -> [{arg,{open,Id,F}}|scan_template(Rest2)]
	    end;
	[${|Rest1] ->
	    {F,[$}|Rest2]} = template_id(Rest1),
	    [{arg,{set,Id,F}}|scan_template(Rest2)];
	_ -> [{arg,Id}|scan_template(Rest)]
    end;
scan_template([C|Cs]) when C =:= $\s; C =:= $\t -> scan_template(Cs);
scan_template([C|Rest]=Cs) ->
    case is_letter(C) of
	true ->
	    {Id,Rest1} = identifier(Cs),
	    [{id,Id}|scan_template(Rest1)];
	false when C >= $0, C =< $9 ->
	    {Ds,Rest1} = lists:splitwith(fun is_id/1, Cs),
	    case string:to_integer(Ds) of
		{0,"x"++Hex} -> [{int,list_to_integer(Hex, 16)}|scan_template(Rest1)];
		{N,_} -> [{int,N}|scan_template(Rest1)]
	    end;
	false -> [C|scan_template(Rest)]
    end;
scan_template([]) -> [].

template_id(Cs) ->
    lists:splitwith(fun(C) -> is_id(C) orelse C =:= $: end, Cs).

%%
%% From an instruction to text that is assembled to the same
%%

-spec format(term(), PC::integer(), [term()], map()) -> string().
format({Name,Term}, PC, Syntax, Info) ->
    Terms = if is_list(Term) -> Term; true -> [Term] end,
    case forms(Syntax, Name, Terms) of
	{Suffix,Template,Vs} ->
	    Tail = [proplists:get_value(case F of
					    {const,N} -> N;
					    _ -> maps:get(F, Vs)
					end, suffixes(How, Info), "?") ||
		       {F,How} <- Suffix],
	    lists:flatten(string:trim([atom_to_list(Name),Tail," ",
				       spaces([text(T, Vs, PC, Info) ||
						  T <- Template])]));
	false -> lists:flatten(io_lib:format("~0p", [{Name,Term}]))
    end.

%% The guards are not known here, so take the most specific, that is with most
%% constants
forms(Syntax, Name, Terms) ->
    Forms = [{map_size(Vs),N,{Suffix,Template,Vs}} ||
		{N,{Name1,_,Suffix,Args,Template}} <- lists:enumerate(Syntax),
		Name1 =:= Name,
		Vs <- [values(Args, Terms, #{})], Vs =/= false],
    case Forms of
	[] -> false;
	_ -> element(3, lists:min(Forms))
    end.

%% The fields, when the term looks like this
values([{Tag,[V]}|Args], [{Tag,X}|Ts], Vs) when is_integer(X) ->
    value1([V], [X], Args, Ts, Vs);
values([{Tag,Fs}|Args], [{Tag,X}|Ts], Vs)
  when is_tuple(X), length(Fs) =:= tuple_size(X), length(Fs) =/= 1 ->
    value1(Fs, tuple_to_list(X), Args, Ts, Vs);
values([A|Args], [A|Ts], Vs) when is_atom(A) -> values(Args, Ts, Vs);
values([], [], Vs) -> Vs;
values(_, _, _) -> false.

value1([{const,N}|Fs], [N|Xs], Args, Ts, Vs) -> value1(Fs, Xs, Args, Ts, Vs);
value1([I|Fs], [X|Xs], Args, Ts, Vs) when is_integer(I) ->
    value1(Fs, Xs, Args, Ts, Vs#{ I => X });
value1([], [], Args, Ts, Vs) -> values(Args, Ts, Vs);
value1(_, _, _, _, _) -> false.

%% rrx r1 is not rrxr1, and lsl #2 looks better. (ix+-5) is (ix-5)
spaces(Texts) -> spaces_([T || T <- lists:map(fun lists:flatten/1, Texts),
			       T =/= ""]).

spaces_(["+",[$-|_]=B|Ts]) -> spaces_([B|Ts]);
spaces_([A,[C|_]=B|Ts]) ->
    case is_id(lists:last(A)) andalso (is_id(C) orelse C =:= $#
				       orelse C =:= $$) of
	true -> [A," "|spaces_([B|Ts])];
	false -> [A|spaces_([B|Ts])]
    end;
spaces_(Ts) -> Ts.

text({arg,{field,I,Size,Sign}}, Vs, _, Info) ->
    V = maps:get(I, Vs),
    if Sign =:= signed -> integer_to_list(V);
       true -> hex(V, Size, Info)
    end;
text({arg,{name,I,T}}, Vs, _, #{names := Names}) ->
    proplists:get_value(maps:get(I, Vs), maps:get(T, Names), "?");
text({arg,{open,I,T,Size}}, Vs, _, Info=#{names := Names}) ->
    V = maps:get(I, Vs),
    proplists:get_value(V, maps:get(T, Names), hex(V, Size, Info));
text({arg,{set,I,T}}, Vs, _, #{names := Names}) ->
    Set = maps:get(I, Vs),
    lists:join(",", [proplists:get_value(N, maps:get(T, Names), "?") ||
			N <- lists:seq(0, bit_length(Set)-1),
			Set band (1 bsl N) =/= 0]);
text({arg,Calc={calc,How,_,_}}, Vs, PC, Info) ->
    case calc_value(Calc, Vs, PC) of
	false -> "?";
	V ->
	    case How of
		{address,N} -> hex(V band ((1 bsl N)-1), N, Info);
		{page,N,_,_} -> hex(V band ((1 bsl N)-1), N, Info);
		signed -> integer_to_list(V);
		{given,_,_} -> integer_to_list(V);
		Size -> hex(V, Size, Info)
	    end
    end;
text({names,[Name|_]}, Vs, PC, Info) -> [text(T, Vs, PC, Info) || T <- Name];
text({id,Id}, _, _, _) -> Id;
text({int,N}, _, _, _) -> integer_to_list(N);
text(C, _, _, _) -> [C].

calc_value({calc,{given,How,Given},Cases,S}, Vs, PC) ->
    case calc_value({calc,How,Cases,S}, Vs, PC) of
	false -> false;
	V -> V + given(Given, Vs)
    end;
calc_value({calc,{page,N,K,Unit},Cases,S}, Vs, Next) ->
    calc_value({calc,{address,N},Cases,S}, Vs, page(Next, K, Unit));
calc_value({calc,_,Cases,_}, Vs, PC) ->
    case [C || C={Known,_,_,_,_} <- Cases,
	       lists:all(fun({I,V}) -> maps:get(I, Vs) =:= V end, Known)] of
	[{_,P,B,Sign,Runs}|_] ->
	    P*PC + B +
		Sign*lists:sum([((maps:get(I, Vs) bsr Lo) band ((1 bsl K)-1))*W ||
				   {I,Lo,K,W} <- Runs]);
	[] -> false
    end.

bit_length(0) -> 0;
bit_length(N) -> 1 + bit_length(N bsr 1).

%% $ is with all digits
hex(V, Size, #{hex := "$"}) ->
    [$$,string:pad(string:lowercase(integer_to_list(V,16)), (Size+3) div 4,
		   leading, $0)];
hex(V, _, _) when V < 10 -> integer_to_list(V);
hex(V, _, #{hex := Hex}) -> [Hex,string:lowercase(integer_to_list(V,16))].

%% What is not an instruction
data(Bin, N, #{hex := Hex}) when N > 1, byte_size(Bin) >= N ->
    <<Bytes:N/binary,Rest/binary>> = Bin,
    {[".byte ",lists:join(",", [io_lib:format("~s~2.16.0b", [Hex,B]) ||
				   <<B>> <= Bytes])], Rest};
data(<<B,Rest/binary>>, _, #{hex := Hex}) ->
    {io_lib:format(".byte ~s~2.16.0b", [Hex,B]), Rest}.
