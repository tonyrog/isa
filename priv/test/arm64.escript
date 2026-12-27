#!/usr/bin/env escript
%%! -pa ../../ebin
%% Compares arm64 with the GNU assembler, and with a processor or qemu.
%% The Makefile has how it is used.
%%
%%   arm64.escript as  Tmp Prefix File.lst    bytes <tab> text
%%   arm64.escript cpu Tmp Qemu File.cpu N    what the processor does, see run/2
%%                                            in isa_cpu_tests. N tests for each
%%                                            instruction, 2 of them are saved
%%
%% The files are only written when nothing is wrong. A seed can be given last.

-mode(compile).
-include("../../include/isa.hrl").

main(["as",Tmp,Prefix,File|Seed]) -> seed(Seed), assembler(Tmp, Prefix, File);
main(["cpu",Tmp,Qemu,File,N|Seed]) ->
    seed(Seed),
    processor(Tmp, Qemu, File, list_to_integer(N));
main(_) -> io:format("arm64.escript as|cpu Tmp Prefix|Qemu File [N] [Seed]~n"), halt(1).

seed([]) -> seed(["1"]);
seed([Seed]) -> rand:seed(exsss, list_to_integer(Seed)).

load() ->
    {ok,I} = isa:load(filename:join([filename:dirname(escript:script_name()),
				     "../../priv/v1/arm64.isa"])),
    I.

%% {Instr,Bytes} for an opcode, or false
random(X) ->
    <<W:32>> = << <<(bits(B))/bitstring>> || B <- X#insn.bits, element(1, B) =/= ext >>,
    Name = list_to_atom(X#insn.name),
    case arm64_dis:decode(<<W:32/little>>) of
	{{Name,_}=Instr,<<>>} -> {Instr,<<W:32/little>>};
	_ -> false
    end.

bits({fixed,V,Size,_}) -> <<V:Size>>;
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

%%
%% The assembler
%%

assembler(Tmp, Prefix, File) ->
    #isa{insns=Insns} = load(),
    Tests = lists:usort(
	      [begin
		   Text = arm64_dis:format(Instr, 0),
		   Ours = case arm64_asm:string([" ",Text,"\n"]) of
			      {ok,#{code := [{0,B}]}} -> B;
			      Error -> io:format("  ~s: ~0p~n", [Text,Error]), <<>>
			  end,
		   {Text,Bin,Ours}
	       end || X <- Insns, {Instr,Bin} <- some(fun() -> random(X) end, 8, 2000)]),
    %% GNU as leaves the page to the linker
    {Page,Tests1} = lists:partition(fun({Text,_,_}) -> lists:prefix("adrp", Text) end,
				    [{lists:flatten(T),B,O} || {T,B,O} <- Tests]),
    Gnu = [{T,B} || T={_,B,_} <- Page] ++
	gnu(Prefix, filename:join(Tmp, "arm64"), Tests1),
    {Same,Other} = lists:partition(
		     %% some immediates can be written in more than one way
		     fun({{Text,_,Ours},Theirs}) ->
			     Ours =:= Theirs andalso same_text(Text, Ours) end,
		     Gnu),
    io:format("arm64: ~p instructions, ~p the same bytes, ~p differ~n",
	      [length(Gnu),length(Same),length(Other)]),
    [io:format("  ~-40s ~s ~s  as: ~s~n", [Text,hex(Bin),hex(Ours),hex(Theirs)]) ||
	{{Text,Bin,Ours},Theirs} <- lists:sublist(Other, 60)],
    Other =:= [] orelse halt(1),
    ok = file:write_file(File, [[hex(Ours),"\t",Text,"\n"] || {{Text,_,Ours},_} <- Same]).

same_text(Text, Bin) ->
    {Instr,_} = arm64_dis:decode(Bin),
    lists:flatten(arm64_dis:format(Instr, 0)) =:= Text.

%% [{Test,Bytes}]
gnu(Prefix, Name, Tests) ->
    ok = file:write_file(Name++".s", [".arch armv8-a+crc\n",
				      [["1: ",target(Text),"\n"] || {Text,_,_} <- Tests]]),
    Out = os:cmd([Prefix,"as ",Name,".s -o ",Name,".o"]),
    case re:run(Out, ":(\\d+): Error: (.*)", [global,{capture,[1,2],list}]) of
	nomatch ->
	    os:cmd([Prefix,"objcopy -O binary -j .text ",Name,".o ",Name,".bin"]),
	    {ok,Bin} = file:read_file(Name++".bin"),
	    lists:zip(Tests, [W || <<W:4/binary>> <= Bin]);
	{match,Errors} ->
	    Refused = lists:usort([list_to_integer(L)-1 || [L,_] <- Errors]),
	    [io:format("  as: ~s: ~s~n", [element(1, lists:nth(list_to_integer(L)-1, Tests)),
					  Why]) || [L,Why] <- Errors],
	    gnu(Prefix, Name, [T || {N,T} <- lists:enumerate(Tests),
				    not lists:member(N, Refused)])
    end.

%% An address is relative to where the instruction is, here 0. For adrp there
%% is no label that is far enough: the number is as .+n
target(Text) ->
    case re:run(Text, "^(b|bl|b\\...|cbn?z .*,|tbn?z .*,|adrp? .*,|ldr(?:sw)? [wx][^,]*,) ?(0x[0-9a-f]+|[0-9]+)$",
		[{capture,[1,2],list}]) of
	{match,[Name,To]} ->
	    <<N:64/signed>> = <<(case To of
				     "0x"++Hex -> list_to_integer(Hex, 16);
				     _ -> list_to_integer(To)
				 end):64>>,
	    io_lib:format("~s 1b+(~w)", [Name,N]);
	nomatch -> Text
    end.

%%
%% The processor
%%

%% An exception, or a system call
not_here() -> ["svc","hvc","smc","brk","hlt","mrs","msr"].

processor(Tmp, Qemu, File, N) ->
    #isa{insns=Insns} = load(),
    Tests = lists:append(
	      [some(fun() -> test(X) end, N, 20*N+400) ||
		  X <- Insns, X#insn.sem =/= undefined,
		  not lists:member(X#insn.name, not_here())]),
    None = (lists:usort([X#insn.name || X <- Insns]) -- not_here()) --
	[atom_to_list(Name) || {{Name,_},_,_} <- Tests],
    None =:= [] orelse io:format("  no tests for ~0p~n", [None]),
    Name = filename:join(Tmp, "arm64"),
    ok = file:write_file(Name++".t", [words(T) || {_,T,_} <- Tests]),
    %% it must not go on for ever when an instruction does something unexpected
    [] = os:cmd(["timeout -k 5 100 ",Qemu," ",filename:join(Tmp, "arm64_step"),
		 " < ",Name,".t > ",Name,".r || echo stopped or failed"]),
    {ok,Out} = file:read_file(Name++".r"),
    Results = results(Tests, Out),
    Differ = [{T,R} || {differ,T,R} <- Results],
    io:format("arm64: ~p tests, ~p differ~n", [length(Results),length(Differ)]),
    Kinds = maps:groups_from_list(fun({{{Kind,_},_,_},_}) -> Kind end, Differ),
    [io:format("  ~p ~s~n    from ~0p~n    sim ~0p~n    cpu ~0p~n",
	       [length(L),arm64_dis:format(Instr, 0),lists:enumerate(0, element(2, T)),
		sim(Sim, T),R]) ||
	{_,[{{Instr,T,Sim},R}|_]=L} <- lists:sublist(maps:to_list(Kinds), 12)],
    Differ =:= [] orelse halt(1),
    Saved = lists:append(
	      [lists:sublist(L, 2) ||
		  {_,L} <- lists:sort(
			     maps:to_list(
			       maps:groups_from_list(
				 fun({{{Name1,Args},_,_},_}) -> {Name1,kinds(Args)} end,
				 [{T,R} || {same,T,R} <- Results])))]),
    ok = file:write_file(File, [io_lib:format("~0p.~n", [{hex(Code),Regs,Flags,R}]) ||
				   {{_,T,_},R} <- Saved,
				   {Code,Regs,Flags} <- [isa_cpu_tests:less("arm64", 32, T, R)]]).

sim({Regs,Flags,PC,Memory,_}, {_,Regs0,_}) ->
    {isa_cpu_tests:changed(Regs0, Regs),Flags,PC,Memory};
sim(S, _) -> S.

kinds(As) when is_list(As) -> [kinds(A) || A <- As];
kinds(T) when is_tuple(T) -> element(1, T);
kinds(A) -> A.

test(X) ->
    case random(X) of
	false -> false;
	{Instr,Code} ->
	  Regs = [reg() || _ <- lists:seq(0, 30)] ++ [16#30000 + 16*rand:uniform(16#2F00)]
	      ++ case vectors(Instr) of true -> vectors_for(32); false -> [] end,
	  case unpredictable(Code) orelse not aligned(Code, Regs) of
	   true -> false;
	   false ->
	    T = {Code,Regs,
		 (rand:uniform(16) - 1) bsl 28},
	    case isa_cpu_tests:run("arm64", T) of
		outside -> false;
		%% only 48 bits of an address are used
		{_,_,To,_,_} when To >= 1 bsl 48 -> false;
		%% a jump to itself
		{_,_,16#28000,_,_} -> false;
		Sim -> {Instr,T,Sim}
	    end
	  end
    end.

%% Exclusive and ordered access must be aligned. The simulator does not look at it
aligned(<<W:32/little>>, Regs) ->
    case <<W:32>> of
	<<Size:2,2#001000:6,_:2,Pair:1,_:11,Rn:5,_:5>> ->
	    lists:nth(Rn+1, Regs) rem (1 bsl (Size+Pair)) =:= 0;
	_ -> true
    end.

%% The base register is also written with the value, or is the value that is
%% stored, or the same register is loaded twice
unpredictable(<<W:32/little>>) ->
    case <<W:32>> of
	%% ldr x0,[x0],#8
	<<_:2,2#111:3,0:1,0:2,_:2,0:1,_:9,_:1,1:1,Rn:5,Rt:5>> ->
	    Rn =:= Rt andalso Rn =/= 31;
	<<_:2,2#101:3,0:1,K:3,L:1,_:7,Rt2:5,Rn:5,Rt:5>> ->
	    L =:= 1 andalso Rt =:= Rt2 orelse
		(K =:= 1 orelse K =:= 3) andalso Rn =/= 31 andalso
		(Rn =:= Rt orelse Rn =:= Rt2);
	<<_:2,2#001000:6,0:1,L:1,O1:1,Rs:5,_:1,Rt2:5,Rn:5,Rt:5>> ->
	    L =:= 0 andalso (Rs =:= Rt orelse Rs =:= Rn andalso Rn =/= 31 orelse
			     O1 =:= 1 andalso Rs =:= Rt2) orelse
		L =:= 1 andalso O1 =:= 1 andalso Rt =:= Rt2;
	_ -> false
    end.

%% Many of them are addresses
reg() ->
    case rand:uniform(10) of
	N when N =< 2 -> 16#31000 + rand:uniform(16#2E000);
	N when N =< 4 -> 16#31000 + 16*rand:uniform(16#2E00);
	5 -> rand:uniform(8) - 1;
	6 -> rand:uniform(300);
	7 -> (1 bsl 64) - rand:uniform(300);
	8 -> (1 bsl 32) - rand:uniform(300);
	_ -> rand:uniform(1 bsl 64) - 1
    end.

words({<<Code:32/little>>,Regs,Flags}) ->
    {Rs,Vs} = lists:split(32, Regs),
    [[<<W:64/little>> || W <- Rs ++ [Flags]],
     [<<V:128/little>> || V <- Vs ++ lists:duplicate(32-length(Vs), 0)],
     <<Code:64/little>>].

%% Are there vector registers in it?
vectors(T) when is_tuple(T) -> vectors(tuple_to_list(T));
vectors([H|T]) -> vectors(H) orelse vectors(T);
vectors(A) -> lists:member(A, [fpr,vt,ve]).

%% A vector with lanes that are interesting as numbers, as in x86.escript
vector() -> vector(lists:nth(rand:uniform(6), [8,16,16,32,32,64]), any).

%% In half of the tests all have the same size, and the same kind of numbers
vectors_for(Count) ->
    case rand:uniform(6) of
	K when K =< 3 -> [vector() || _ <- lists:seq(1, Count)];
	K ->
	    N = lists:nth(rand:uniform(3), [16,32,64]),
	    Kind = lists:nth(K-3, [half,special,any]),
	    [vector(N, Kind) || _ <- lists:seq(1, Count)]
    end.

vector(N, Kind) ->
    <<V:128>> = << <<(case Kind of
			  any -> lane(N);
			  _ -> number(Kind, N)
		      end):N>> || _ <- lists:seq(1, 128 div N) >>,
    V.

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

lane(8) ->
    case rand:uniform(5) of 1 -> 0; 2 -> 255; 3 -> rand:uniform(32) - 1; _ -> rand:uniform(256) - 1 end;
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

%% {same|differ,Test,{Changed,Flags,Mask,PC,Memory}}
results([T={_,{_,Regs0,_},Sim}|Tests],
	<<Signal:64/little,Rs:(32*8)/binary,Flags:64/little,Vs:512/binary,PC:64/little,
	  _:64,N:64/little,Ms:(N*16)/binary,Out/binary>>) ->
    Regs = lists:sublist([R || <<R:64/little>> <= Rs] ++ [V || <<V:128/little>> <= Vs],
			 length(Regs0)),
    Memory = [{A,V} || <<A:64/little,V:64/little>> <= Ms],
    Got = {isa_cpu_tests:changed(Regs0, Regs),Flags,16#F0000000,PC,Memory},
    Same = case Sim of
	       %% a branch out of the memory with code
	       {_,_,To,_,_} when Signal =:= 11, To =:= PC -> true;
	       {_,_,To,_,_} when Signal =:= 7, To =:= PC -> To rem 4 =/= 0;
	       _ -> Signal =:= 5
	   end andalso isa_cpu_tests:same(Regs0, Sim, Got),
    [{case Same of true -> same; false -> differ end, T, Got} | results(Tests, Out)];
results([], <<>>) -> [].
