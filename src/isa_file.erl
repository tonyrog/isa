%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Disassemble, assemble and simulate a file, with the modules in gen_src.
%%%    isa:dis/1 and the others are these.
%%%
%%%    The machine is taken from the file when it is there (ELF, Mach-O),
%%%    otherwise it has to be given. Object files are read by obj, that is an
%%%    application of its own. It is only needed when there is an object file.
%%% @end

-module(isa_file).

-export([dis/1, dis/2, dis/3, list/1, list/2, list/3]).
-export([asm/2, sim/1, sim/2, sim/3]).
-export([machines/0]).

-type machine() :: atom() | string().   %% riscv64, or "6502" for m6502
-type start() :: undefined | non_neg_integer() | string().  %% or a symbol
-type instruction() :: {Name::atom(), Operands::term()}.
-export_type([machine/0, start/0, instruction/0]).

%% Everything that is executable, or from Start to the end of that part. What
%% is not an instruction is {data,Binary}
-spec dis(file:name_all()) ->
	  [{Address::non_neg_integer(), instruction() | {data,binary()}}] |
	  {error,term()}.
dis(File) -> dis(File, undefined).
dis(File, Machine) -> dis(File, Machine, undefined).

-spec dis(file:name_all(), machine() | undefined, start()) ->
	  [{non_neg_integer(), instruction() | {data,binary()}}] | {error,term()}.
dis(File, Machine, Start) ->
    decoded(File, Machine, Start,
	    fun(Dis, Unit, Parts, _) ->
		    [{A,I} || {_,Addr,Bin} <- Parts,
			      {A,_,I} <- decode(Dis, Unit, Addr, Bin)]
	    end).

%% The same as text on the screen
-spec list(file:name_all()) -> ok | {error,term()}.
list(File) -> list(File, undefined).
list(File, Machine) -> list(File, Machine, undefined).

-spec list(file:name_all(), machine() | undefined, start()) -> ok | {error,term()}.
list(File, Machine, Start) ->
    decoded(File, Machine, Start,
	    fun(Dis, Unit, Parts, Symbols) ->
		    lists:foreach(fun(P) -> list_part(Dis, Unit, P, Symbols) end, Parts)
	    end).

%% {ok,#{code := [{Address,Binary}], symbols := #{Name => Address}}}
-spec asm(file:name_all(), machine()) -> isa_asm:result() | {error,term()}.
asm(File, Machine) ->
    case module(Machine, "_asm") of
	{ok,Asm} -> Asm:file(File);
	Error -> Error
    end.

%% A program in memory, and pc where it starts: Mod:step(S), Mod:run(N, S),
%% Mod:reg(pc, S) .. A file .s or .asm is assembled first
-spec sim(file:name_all()) -> {ok,module(),State::term()} | {error,term()}.
sim(File) -> sim(File, undefined).
sim(File, Machine) -> sim(File, Machine, undefined).

-spec sim(file:name_all(), machine() | undefined, start()) ->
	  {ok,module(),State::term()} | {error,term()}.
sim(File, Machine0, Start) ->
    case program(File, Machine0) of
	{ok,Machine,#{segments := Segments, entry := Entry} = P} ->
	    case {module(Machine, "_sim"),address(Start, P)} of
		{{ok,Sim},{ok,A}} ->
		    PC = if A =:= undefined -> Entry; true -> A end,
		    {ok,Sim,Sim:new(#{ load => Segments, regs => #{ pc => PC } })};
		{{ok,_},Error} -> Error;
		{Error,_} -> Error
	    end;
	Error -> Error
    end.

%% The machines there are modules for
-spec machines() -> [atom()].
machines() ->
    Dir = filename:dirname(code:which(?MODULE)),
    [list_to_atom(filename:basename(F, "_dis.beam")) ||
	F <- lists:sort(filelib:wildcard("*_dis.beam", Dir)),
	filelib:is_file(filename:join(Dir, filename:basename(F, "_dis.beam") ++ "_asm.beam"))].

%%
%% Disassemble
%%

decoded(File, Machine0, Start, F) ->
    case program(File, Machine0) of
	{ok,Machine,P=#{parts := Parts, symbols := Symbols}} ->
	    case {module(Machine, "_dis"),address(Start, P)} of
		{{ok,Dis},{ok,A}} ->
		    case from(A, Parts) of
			[] when Start =/= undefined -> {error,{no_code_at,Start}};
			Some -> F(Dis, unit(Dis), Some, Symbols)
		    end;
		{{ok,_},Error} -> Error;
		{Error,_} -> Error
	    end;
	Error -> Error
    end.

from(undefined, Parts) -> Parts;
from(A, Parts) ->
    lists:sublist([{Name,A,binary:part(Bin, A-Addr, byte_size(Bin)-(A-Addr))} ||
		      {Name,Addr,Bin} <- Parts,
		      A >= Addr, A < Addr + byte_size(Bin)], 1).

%% bytes to skip when it is not an instruction
unit(riscv32_dis) -> 2;
unit(riscv64_dis) -> 2;
unit(arm32_dis) -> 4;
unit(arm64_dis) -> 4;
unit(_) -> 1.

%% [{Address,Bytes,Instruction}]
decode(_, _, _, <<>>) -> [];
decode(Dis, Unit, A, Bin) ->
    {I,N} = case Dis:decode(Bin) of
		{error,_} ->
		    Size = min(Unit, byte_size(Bin)),
		    {{data,binary:part(Bin, 0, Size)},Size};
		{Instr,Rest} -> {Instr,byte_size(Bin) - byte_size(Rest)}
	    end,
    <<Bytes:N/binary,Next/binary>> = Bin,
    [{A,Bytes,I}|decode(Dis, Unit, A+N, Next)].

list_part(Dis, Unit, {Name,Addr,Bin}, Symbols) ->
    Name =:= "" orelse io:format("~n~ts:~n", [Name]),
    Labels = maps:groups_from_list(fun({_,A}) -> A end, fun({S,_}) -> S end,
				   [{S,A} || {S,A,In} <- Symbols, In =:= Name orelse Name =:= ""]),
    All = decode(Dis, Unit, Addr, Bin),
    Width = 3*lists:max([0|[byte_size(B) || {_,B,_} <- All]]),
    [begin
	 [io:format("~ts:~n", [L]) || L <- maps:get(A, Labels, [])],
	 Text = case I of
		    {data,D} -> [".byte ",lists:join(",", [io_lib:format("0x~2.16.0b", [B]) ||
							      <<B>> <= D])];
		    _ -> Dis:format(I, A)
		end,
	 io:format("~8.16.0b  ~-*s ~ts~n",
		   [A,Width,lists:flatten([io_lib:format("~2.16.0b ", [B]) || <<B>> <= Bytes]),
		    Text])
     end || {A,Bytes,I} <- All],
    ok.

%%
%% Files
%%

%% {ok,Machine,#{segments,entry,parts := [{Name,Address,Binary}] with code,
%%               symbols := [{Name,Address,Part}]}}
program(File, Machine) ->
    case lists:member(string:lowercase(filename:extension(File)), [".s",".asm"]) of
	true when Machine =:= undefined -> {error,no_machine};
	true ->
	    case asm(File, Machine) of
		{ok,#{code := Code, symbols := Symbols}} ->
		    {ok,Machine,#{segments => Code,
				  entry => case Code of [{A,_}|_] -> A; [] -> 0 end,
				  parts => [{"",A,Bin} || {A,Bin} <- Code],
				  symbols => [{N,A,""} || N := A <- Symbols]}};
		Error -> Error
	    end;
	false -> object(File, Machine)
    end.

object(File, Machine0) ->
    case code:ensure_loaded(obj) of
	{module,obj} ->
	    case load(File) of
		{ok,Obj} ->
		    case if Machine0 =:= undefined -> obj:machine(Obj); true -> Machine0 end of
			undefined -> {error,no_machine};
			Machine ->
			    {ok,Machine,
			     #{segments => obj:segments(Obj),
			       entry => case obj:entry(Obj) of undefined -> 0; E -> E end,
			       parts => parts(Obj),
			       symbols => [{N,A,Section} ||
					      #{name := N, addr := A, type := T,
						section := Section} <- obj:symbols(Obj),
					      Section =/= undefined, T =/= section,
					      T =/= file, N =/= ""]}}
		    end;
		Error -> Error
	    end;
	_ -> {error,{no_application,obj}}
    end.

%% what is not known is only bytes, at address 0
load(File) ->
    case obj:load(File) of
	{error,{unknown_format,_}} -> obj:load(File, #{ format => bin });
	{error,unknown_format} -> obj:load(File, #{ format => bin });
	Result -> Result
    end.

%% The sections with code, or all there is when there are no sections
parts(Obj) ->
    case [S || S <- obj:sections(Obj), lists:member(execute, maps:get(flags, S))] of
	[] -> [{"",A,Bin} || {A,Bin} <- obj:segments(Obj)];
	Sections ->
	    [{Name,A,Bin} || #{name := Name, addr := A} <- Sections,
			     {ok,Bin} <- [obj:section(Obj, Name)]]
    end.

address(undefined, _) -> {ok,undefined};
address(A, _) when is_integer(A) -> {ok,A};
address(Name, #{symbols := Symbols}) ->
    case [A || {N,A,_} <- Symbols, N =:= Name] of
	[A|_] -> {ok,A};
	[] -> {error,{no_symbol,Name}}
    end.

%% 6502 is in m6502_dis
module(Machine, Suffix) ->
    Name = lists:flatten(io_lib:format("~ts", [Machine])),
    case [M || M <- [list_to_atom(Name ++ Suffix),list_to_atom("m" ++ Name ++ Suffix)],
	       code:ensure_loaded(M) =:= {module,M}] of
	[M|_] -> {ok,M};
	[] -> {error,{no_such_machine,Machine}}
    end.
