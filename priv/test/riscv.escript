#!/usr/bin/env escript
%%! -pa ../../ebin
%% Compares riscv64 and riscv32 with a processor or qemu. The Makefile has how
%% it is used. The assembler is compared in binutils.escript.
%%
%%   riscv.escript Cpu Tmp Qemu File.cpu N [Seed]
%%
%% N tests for each instruction, 5 of them are saved for isa_cpu_tests, see
%% run/2 there. The file is only written when nothing is wrong.

-mode(compile).
-include("../../include/isa.hrl").

main([Cpu,Tmp,Qemu,File,N]) -> main([Cpu,Tmp,Qemu,File,N,"1"]);
main([Cpu,Tmp,Qemu,File,N,Seed]) ->
    rand:seed(exsss, list_to_integer(Seed)),
    processor(Cpu, Tmp, Qemu, File, list_to_integer(N));
main(_) -> io:format("riscv.escript riscv64|riscv32 Tmp Qemu File N [Seed]~n"), halt(1).

load(Cpu) ->
    Name = case Cpu of "riscv32" -> "riscv.isa"; _ -> Cpu ++ ".isa" end,
    {ok,I} = isa:load(filename:join([filename:dirname(escript:script_name()),
				     "../../priv/v1",Name])),
    I.

dis(Cpu) -> list_to_atom(Cpu ++ "_dis").
xlen("riscv64") -> 64;
xlen("riscv32") -> 32.

%% {Instr,Bytes} for an opcode, or false
random(Cpu, X) ->
    <<W:32>> = << <<(bits(B))/bitstring>> || B <- X#insn.bits >>,
    Name = list_to_atom(X#insn.name),
    case (dis(Cpu)):decode(<<W:32/little>>) of
	{{Name1,_}=Instr,<<>>} ->
	    %% with a suffix, amoadd.w.aq
	    case lists:prefix(X#insn.name, atom_to_list(Name1)) of
		true -> {Name,Instr,<<W:32/little>>};
		false -> false
	    end;
	_ -> false
    end.

bits({fixed,V,Size,_}) -> <<V:Size>>;
%% fflags, frm and fcsr, what a program can use
bits({var,"csr"++_,12,_}) -> <<(rand:uniform(3)):12>>;
bits({var,_,Size,_}) ->
    <<(case rand:uniform(5) of
	   1 -> 0;
	   2 -> (1 bsl Size) - 1;
	   _ -> rand:uniform(1 bsl Size) - 1
       end):Size>>.

some(_, 0, _) -> [];
some(_, _, 0) -> [];
some(F, N, Try) ->
    case F() of
	false -> some(F, N, Try-1);
	V -> [V|some(F, N-1, Try-1)]
    end.

hex(Bin) -> binary:encode_hex(Bin, lowercase).

%% System calls, and what only the operating system may do
not_here() -> ["ecall","ebreak","mret","sret","wfi","sfence.vma"].

processor(Cpu, Tmp, Qemu, File, N) ->
    #isa{insns=Insns} = load(Cpu),
    Tests = lists:append(
	      [some(fun() -> test(Cpu, X) end, N, 20*N+400) ||
		  X <- Insns, X#insn.sem =/= undefined,
		  not lists:member(X#insn.name, not_here())]),
    None = (lists:usort([X#insn.name || X <- Insns]) -- not_here()) --
	[atom_to_list(Name) || {{Name,_,_},_,_} <- Tests],
    None =:= [] orelse io:format("  no tests for ~0p~n", [None]),
    Name = filename:join(Tmp, Cpu),
    ok = file:write_file(Name++".t", [words(T) || {_,T,_} <- Tests]),
    %% it must not go on for ever when an instruction does something unexpected
    [] = os:cmd(["timeout -k 5 100 ",Qemu," ",Name,"_step < ",Name,".t > ",Name,".r"
		 " || echo stopped or failed"]),
    {ok,Out} = file:read_file(Name++".r"),
    Results = results(Tests, Out),
    Differ = [{T,R} || {differ,T,R} <- Results],
    io:format("~s: ~p tests, ~p differ~n", [Cpu,length(Results),length(Differ)]),
    Kinds = maps:groups_from_list(fun({{{Kind,_,_},_,_},_}) -> Kind end, Differ),
    [io:format("  ~p ~s~n    from ~0p~n    sim ~0p~n    cpu ~0p~n",
	       [length(L),(dis(Cpu)):format(Instr, 0),
		{lists:enumerate(1, element(2, T)),element(3, T)},sim(Sim, T),R]) ||
	{_,[{{{_,Instr,_},T,Sim},R}|_]=L} <- maps:to_list(Kinds)],
    Differ =:= [] orelse halt(1),
    Saved = lists:append(
	      [lists:sublist(L, 5) ||
		  {_,L} <- lists:sort(
			     maps:to_list(
			       maps:groups_from_list(
				 fun({{{_,{Name1,Args},_},_,_},_}) -> {Name1,kinds(Args)} end,
				 [{T,R} || {same,T,R} <- Results])))]),
    ok = file:write_file(File, [io_lib:format("~0p.~n", [{hex(Code),Regs,Flags,R}]) ||
				   {{_,T,_},R} <- Saved,
				   {Code,Regs,Flags} <- [isa_cpu_tests:less(Cpu, 31, T, R)]]).

sim({Regs,Flags,PC,Memory,_}, {_,Regs0,_}) ->
    {isa_cpu_tests:changed(Regs0, Regs),Flags,PC,Memory};
sim(S, _) -> S.

kinds(As) when is_list(As) -> [kinds(A) || A <- As];
kinds(T) when is_tuple(T) -> element(1, T);
kinds(A) -> A.

test(Cpu, X) ->
    case random(Cpu, X) of
	false -> false;
	{_,_,Code}=Kind ->
	    Regs = [reg(xlen(Cpu)) || _ <- lists:seq(1, 31)]
		++ case floats(Kind) of true -> floats(); false -> [] end,
	    T = {Code,Regs,(rand:uniform(5) - 1) * 32 + rand:uniform(32) - 1},
	    case aligned(Code, Regs) andalso allowed(Code) andalso
		isa_cpu_tests:run(Cpu, T) of
		false -> false;
		outside -> false;
		%% a jump to itself
		{_,_,16#28000,_,_} -> false;
		%% to the middle of itself, that is something else in qemu
		{_,_,16#28002,_,_} -> false;
		Sim -> {Kind,T,Sim}
	    end
    end.

%% Only fflags, frm and fcsr are there for a program, and rounding mode 5 and
%% up can be written but not used
allowed(<<W:32/little>>) ->
    case <<W:32>> of
	<<Csr:12,_:5,F3:3,_:5,2#1110011:7>> when F3 =/= 0 -> Csr >= 1 andalso Csr =< 3;
	_ -> true
    end.

%% Atomic access must be aligned. The simulator does not look at it
aligned(<<W:32/little>>, Regs) ->
    case <<W:32>> of
	<<_:12,Rs1:5,Size:3,_:5,2#0101111:7>> when Rs1 > 0 ->
	    lists:nth(Rs1, Regs) rem (1 bsl Size) =:= 0;
	_ -> true
    end.

%% Many of them are addresses
reg(XLEN) ->
    case rand:uniform(12) of
	N when N =< 2 -> 16#31000 + rand:uniform(16#2E000);
	N when N =< 4 -> 16#31000 + 16*rand:uniform(16#2E00);
	5 -> rand:uniform(8) - 1;
	6 -> rand:uniform(300);
	7 -> (1 bsl XLEN) - rand:uniform(300);
	8 -> (1 bsl 32) - rand:uniform(300);
	9 -> (1 bsl (XLEN-1)) - rand:uniform(3) + 1;
	10 -> (1 bsl 31) - rand:uniform(3) + 1;
	_ -> rand:uniform(1 bsl XLEN) - 1
    end.

words({<<Code:32/little>>,Regs,Fcsr}) ->
    {Rs,Fs} = lists:split(31, Regs),
    [<<W:64/little>> || W <- Rs ++ [Fcsr] ++ Fs ++ lists:duplicate(32-length(Fs), 0)
			    ++ [Code]].

%% Are there floating point registers in it?
floats(T) when is_tuple(T) -> floats(tuple_to_list(T));
floats([H|T]) -> floats(H) orelse floats(T);
floats(A) -> A =:= freg.

%% In most of the tests all have the same size, and in some they are the same
%% kind of numbers
floats() ->
    N = lists:nth(rand:uniform(2), [32,64]),
    case rand:uniform(6) of
	1 -> [float(lists:nth(rand:uniform(2), [32,64]), any) || _ <- lists:seq(1, 32)];
	2 -> [float(N, half) || _ <- lists:seq(1, 32)];
	3 -> [float(N, special) || _ <- lists:seq(1, 32)];
	4 -> [float(N, small) || _ <- lists:seq(1, 32)];
	_ -> [float(N, any) || _ <- lists:seq(1, 32)]
    end.

%% 32 bits have ones above them, but not always
float(32, Kind) ->
    case rand:uniform(30) of
	1 -> number(Kind, 32);
	_ -> 16#FFFFFFFF bsl 32 + number(Kind, 32)
    end;
float(64, Kind) -> number(Kind, 64).

number(any, N) -> lane(N);
%% products of these are close to the smallest there is
number(small, N) ->
    {P,Bias} = case N of 32 -> {24,127}; 64 -> {53,1023} end,
    ((Bias div 2 + rand:uniform(P) - P div 2) bsl (P-1))
	+ rand:uniform(1 bsl (P-1)) - 1 + ((rand:uniform(2) - 1) bsl (N-1));
number(Kind, N) ->
    {P,Bias} = case N of 16 -> {11,15}; 32 -> {24,127}; 64 -> {53,1023} end,
    Inf = (2*Bias+1) bsl (P-1),
    X = case Kind of
	    half -> half(rand:uniform(8) - 1, P, Bias);
	    special -> lists:nth(rand:uniform(6), [0,0,Inf,Inf+1,Inf+(3 bsl (P-3)),
						   Bias bsl (P-1)])
	end,
    X bor ((rand:uniform(2) - 1) bsl (N-1)).

%% K + 0.5
half(K, P, Bias) ->
    <<V:64>> = <<(K + 0.5)/float>>,
    E = (V bsr 52) - 1023,
    ((E + Bias) bsl (P-1)) + ((V band ((1 bsl 52)-1)) bsr (53-P)).

lane(N) ->
    {P,Bias} = case N of 16 -> {11,15}; 32 -> {24,127}; 64 -> {53,1023} end,
    Inf = (2*Bias+1) bsl (P-1),
    X = case rand:uniform(14) of
	    1 -> 0;
	    2 -> Inf;
	    3 -> Inf + rand:uniform(1 bsl (P-1)) - 1;     %% NaN
	    4 -> rand:uniform(1 bsl (P-1)) - 1;           %% denormal
	    5 -> Inf - rand:uniform(1 bsl (P-3));         %% large
	    6 -> rand:uniform(300) - 1;
	    7 -> rand:uniform(1 bsl (N-1)) - 1;
	    8 -> Bias bsl (P-1);                          %% 1.0
	    %% 0.5, 1.5, 2.5 ..
	    10 -> half(rand:uniform(8) - 1, P, Bias);
	    %% near 1, and with few bits, for exact results
	    9 -> ((Bias + rand:uniform(8) - 2) bsl (P-1)) + ((rand:uniform(16) - 1) bsl (P-5));
	    _ -> ((Bias + rand:uniform(2*(Bias div 2)) - Bias div 2) bsl (P-1))
		     + rand:uniform(1 bsl (P-1)) - 1
	end,
    X bor ((rand:uniform(2) - 1) bsl (N-1)).

%% {same|differ,Test,{Changed,Fcsr,Mask,PC,Memory}}
results([T={_,{_,Regs0,_},Sim}|Tests],
	<<Signal:64/little,Rs:(31*8)/binary,Fcsr:64/little,Fs:(32*8)/binary,PC:64/little,
	  N:64/little,Ms:(N*16)/binary,Out/binary>>) ->
    Regs = lists:sublist([R || <<R:64/little>> <= <<Rs/binary,Fs/binary>>],
			 length(Regs0)),
    Memory = [{A,V} || <<A:64/little,V:64/little>> <= Ms],
    Got = {isa_cpu_tests:changed(Regs0, Regs),Fcsr,16#FF,PC,Memory},
    Same = case Sim of
	       %% a branch out of the memory with code
	       {_,_,To,_,_} when Signal =:= 11, To =:= PC -> true;
	       %% to the middle of an ebreak: qemu has the C extension
	       {_,_,To,_,_} when Signal =:= 4, To =:= PC, To rem 4 =:= 2 -> true;
	       _ -> Signal =:= 5
	   end andalso isa_cpu_tests:same(Regs0, Sim, Got),
    [{case Same of true -> same; false -> differ end, T, Got} | results(Tests, Out)];
results([], <<>>) -> [].
