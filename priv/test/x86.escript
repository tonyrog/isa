#!/usr/bin/env escript
%%! -pa ../../ebin
%% Compares x86_16, x86_32 or x86_64 with the GNU assembler, and with the
%% processor in this computer. The Makefile has how it is used.
%%
%%   x86.escript as  Cpu Tmp File.lst    bytes <tab> text
%%   x86.escript cpu Cpu Tmp File.cpu N  what the processor does, see run/2 in
%%                                       isa_cpu_tests. N tests for each
%%                                       instruction, 2 of them are saved
%%
%% The files are only written when nothing is wrong. A seed can be given last.

-mode(compile).
-include("../../include/isa.hrl").

main(["as",Cpu,Tmp,File|Seed]) -> seed(Seed), assembler(Cpu, Tmp, File);
main(["cpu",Cpu,Tmp,File,N|Seed]) ->
    seed(Seed),
    processor(Cpu, Tmp, File, list_to_integer(N));
main(_) -> io:format("x86.escript as|cpu Cpu Tmp File [N] [Seed]~n"), halt(1).

seed([]) -> seed(["1"]);
seed([Seed]) -> rand:seed(exsss, list_to_integer(Seed)).

module(Cpu, Ext) -> list_to_atom(Cpu ++ Ext).

bits("x86_16") -> 16;
bits("x86_32") -> 32;
bits("x86_64") -> 64.

load(Cpu) ->
    {ok,I} = isa:load(filename:join([filename:dirname(escript:script_name()),
				     "../../priv/v1",Cpu++".isa"])),
    I.

%%
%% Random instructions: some prefixes, and an opcode
%%

random(X, Cpu, I) ->
    Prefixes = [P || #prefix{pattern=[{{num,P,_,_},_,_}]} <- I#isa.prefixes,
		     P =/= 16#F0],
    Rex = [16#40 + rand:uniform(16) - 1 || Cpu =:= "x86_64", rand:uniform(2) =:= 1],
    Bin = iolist_to_binary(
	    [[lists:nth(rand:uniform(length(Prefixes)), Prefixes) ||
		 rand:uniform(3) =:= 1],
	     [16#66 || Cpu =/= "x86_16", rand:uniform(4) =:= 1], Rex,
	     << <<(bits(B, Cpu))/bitstring>> || B <- X#insn.bits >>,
	     <<0:128>>]),
    Name = list_to_atom(X#insn.name),
    case (module(Cpu, "_dis")):decode(Bin) of
	{{Name,_}=Instr,Rest} when byte_size(Bin) - byte_size(Rest) =< 15 ->
	    {Instr,binary:part(Bin, 0, byte_size(Bin) - byte_size(Rest))};
	_ -> false
    end.

bits({fixed,V,Size,_}, _) -> <<V:Size>>;
bits({var,_,Size,{little,_}}, _) when Size > 8 -> <<(value(Size)):Size/little>>;
bits({var,_,Size,_}, _) -> <<(value(Size)):Size>>;
%% the rest of an address, and maybe an immediate
bits({ext,_,_,_}, "x86_16") -> << <<(value(8)):8>> || _ <- lists:seq(1, 8) >>;
bits({ext,_,_,_}, _) ->
    Offset = case rand:uniform(3) of
		 1 -> 16#30000 + rand:uniform(16#2FF00);
		 2 -> rand:uniform(512) - 256;
		 3 -> value(32)
	     end,
    Sib = [value(8) || rand:uniform(2) =:= 1],
    <<(list_to_binary(Sib))/binary,Offset:32/little,(value(32)):32,(value(32)):32>>.

value(Size) ->
    case rand:uniform(5) of
	1 -> 0;
	2 -> (1 bsl Size) - 1;
	3 -> rand:uniform(min(Size, 8)) - 1;
	_ -> rand:uniform(1 bsl Size) - 1
    end.

some(_, 0, _) -> [];
some(_, _, 0) -> [];
some(F, N, Try) ->
    case F() of
	false -> some(F, N, Try-1);
	V -> [V|some(F, N-1, Try-1)]
    end.

%%
%% The assembler
%%

assembler(Cpu, Tmp, File) ->
    I = load(Cpu),
    Dis = module(Cpu, "_dis"),
    Asm = module(Cpu, "_asm"),
    Tests = lists:usort(
	      [begin
		   Bin = check(Bin0, Asm:encode(Instr)),
		   {Instr,<<>>} = Dis:decode(Bin),
		   Text = Dis:format(Instr, 0),
		   {ok,#{code := [{0,Ours}]}} = Asm:string([" ",Text,"\n"]),
		   {Text,Bin,Ours}
	       end || X <- I#isa.insns,
		      {Instr,Bin0} <- some(fun() -> random(X, Cpu, I) end, 4, 200)]),
    Gnu = gnu(Cpu, filename:join(Tmp, Cpu), Tests),
    {Same,Other} = lists:partition(fun({{_,_,Ours},Theirs}) -> Ours =:= Theirs end, Gnu),
    Differ = [T || {{Text,_,_},_}=T <- Other, not needless(Text)],
    io:format("~s: ~p instructions, ~p the same bytes. Of the others ~p have a zero "
	      "or a prefix that is not needed, and these are to be other ways to "
	      "write the same instruction:~n",
	      [Cpu,length(Tests),length(Same),length(Other)-length(Differ)]),
    [io:format("  ~-44s ~s   as: ~s~n", [Text,hex(Ours),hex(Theirs)]) ||
	{{Text,_,Ours},Theirs} <- Differ],
    ok = file:write_file(File, [[hex(Bin),"\t",Text,"\n"] ||
				   {{Text,_,Bin},_} <- Same,
				   {Instr,<<>>} <- [Dis:decode(Bin)],
				   Dis:format(Instr, 0) =:= Text]).

%% The order of the prefixes can be another
check(Bin, New) when byte_size(Bin) =:= byte_size(New) -> New.

hex(Bin) -> binary:encode_hex(Bin, lowercase).

needless(Text) ->
    re:run(Text, "\\+0\\]|ds:\\[|ss:\\[.*(bp|sp)") =/= nomatch.

%% [{Test,Bytes}]. There are 32 bytes for each, and byte 16 is the length
gnu(Cpu, Name, Tests) ->
    Lines = [["1: ",target(Text, bits(Cpu)),"\n2: .balign 16\n.byte 2b-1b\n.balign 16\n"] || {Text,_,_} <- Tests],
    ok = file:write_file(Name++".s", [".intel_syntax noprefix\n.code",
				      integer_to_list(bits(Cpu)),"\n",Lines]),
    Out = os:cmd(["as -mindex-reg ",case bits(Cpu) of 64 -> "--64 "; _ -> "--32 " end,
		  Name,".s -o ",Name,".o"]),
    case re:run(Out, ":(\\d+): Error: (.*)", [global,{capture,[1,2],list}]) of
	nomatch ->
	    os:cmd(["objcopy -O binary -j .text ",Name,".o ",Name,".bin"]),
	    {ok,Bin} = file:read_file(Name++".bin"),
	    lists:zip(Tests, [binary:part(B, 0, N) || <<B:16/binary,N,_:15/binary>> <= Bin]);
	{match,Errors} ->
	    Refused = [(list_to_integer(L)+1) div 4 || [L,_] <- Errors],
	    [io:format("  as: ~s: ~s~n", [element(1, lists:nth(N, Tests)),Why]) ||
		{N,[_,Why]} <- lists:zip(Refused, Errors),
		%% es: and such are never needed
		string:find(Why, "not supported in 64-bit mode") =:= nomatch],
	    gnu(Cpu, Name, [T || {N,T} <- lists:enumerate(Tests),
				 not lists:member(N, Refused)])
    end.

%% An address is relative to where the instruction is
target(Text, Bits) ->
    case re:run(Text, "^(.*\\b(?:call|j[a-z]+|loop[a-z]*)) 0x([0-9a-f]+)$",
		[{capture,[1,2],list}]) of
	{match,[Name,Hex]} ->
	    <<N:Bits/signed>> = <<(list_to_integer(Hex, 16)):Bits>>,
	    io_lib:format("~s 1b+(~w)", [Name,N]);
	nomatch ->
	    case re:run(Text, "^(.*\\b(?:call|j[a-z]+|loop[a-z]*)) ([0-9]+)$",
			[{capture,[1,2],list}]) of
		{match,[Name,N]} -> [Name," 1b+",N];
		nomatch -> Text
	    end
    end.

%%
%% The processor
%%

%% These need more than a process has, or a segment
not_here() ->
    ["in","out","insb","insw","insd","outsb","outsw","outsd","hlt","cli","sti",
     "int","int3","into","iret","popf","pushf","les","lds","lss","lfs","lgs",
     "retf","fwait","bound","syscall","ud2","cmpxchg16b","clflush"].

processor(Cpu, Tmp, File, N) ->
    I = load(Cpu),
    Tests = lists:append(
	      [some(fun() -> test(X, Cpu, I) end, N, 5*N+100) ||
		  X <- I#isa.insns, X#insn.sem =/= undefined,
		  not lists:member(X#insn.name, not_here())]),
    Name = filename:join(Tmp, Cpu),
    ok = file:write_file(Name++".t", [words(T, bits(Cpu)) || {_,T,_} <- Tests]),
    %% it must not go on for ever when an instruction does something unexpected
    [] = os:cmd(["timeout -k 5 100 ",filename:join(Tmp, "x86_step"),
		 " < ",Name,".t > ",Name,".r || echo stopped or failed"]),
    {ok,Out} = file:read_file(Name++".r"),
    Results = results(Tests, Out, bits(Cpu)),
    Count = fun(What) -> length([1 || {W,_,_} <- Results, W =:= What]) end,
    Differ = [{T,R} || {differ,T,R} <- Results],
    io:format("~s: ~p tests, ~p the same, ~p exceptions, ~p stopped at the end of a "
	      "segment or at a jump out of the memory, ~p differ~n",
	      [Cpu,length(Results),Count(same),Count(trap),Count(fault),length(Differ)]),
    [io:format("  ~s~n    from ~0p~n    sim ~0p~n    cpu ~0p~n",
	       [(module(Cpu, "_dis")):format(Instr, 0),T,Sim,R]) ||
	{{Instr,T,Sim},R} <- lists:sublist(Differ, 20)],
    Differ =:= [] orelse halt(1),
    Saved = lists:append(
	      [lists:sublist(L, 2) ||
		  {_,L} <- lists:sort(
			     maps:to_list(
			       maps:groups_from_list(
				 fun({{{Name1,Args},_,_},_}) -> {Name1,kinds(Args)} end,
				 [{T,R} || {same,T,R} <- Results])))]),
    Count1 = case bits(Cpu) of 64 -> 16; _ -> 8 end,
    ok = file:write_file(File, [io_lib:format("~0p.~n", [{hex(Code),Regs,Flags,R}]) ||
				   {{_,T,_},R} <- Saved,
				   {Code,Regs,Flags} <- [isa_cpu_tests:less(Cpu, Count1, T, R)]]).

kinds(As) when is_list(As) -> [kinds(A) || A <- As];
kinds({prefix,L}) -> [F || {F,_} <- L, F =:= rep orelse F =:= rex_w orelse F =:= opsize];
kinds(T) when is_tuple(T) -> element(1, T);
kinds(A) -> A.

%% {Instr,{Code,Regs,Flags},What the simulator does}
test(X, Cpu, I) ->
    case random(X, Cpu, I) of
	false -> false;
	{Instr={Name,Args},Code} ->
	    Bits = bits(Cpu),
	    Regs = [reg(N, Bits) || N <- lists:seq(0, case Bits of 64 -> 15; _ -> 7 end)]
		++ case vectors(Instr) of
		       true -> vectors_for(case Bits of 64 -> 16; _ -> 8 end);
		       false -> []
		   end,
	    T = {Code,Regs,(rand:uniform(16#1000) - 1) band 16#CD5},
	    case segment(Name, Args, Bits) orelse isa_cpu_tests:run(Cpu, T) of
		true -> false;
		outside -> false;
		{trap,_}=Trap -> rand:uniform(4) =:= 1 andalso {Instr,T,Trap};
		Sim -> {Instr,T,Sim}
	    end
    end.

%% Segment registers have other values here
segment(Name, Args, Bits) ->
    L = case Args of _ when is_list(Args) -> Args; _ -> [Args] end,
    P = proplists:get_value(prefix, L, []),
    lists:member(proplists:get_value(seg, P), [5,6]) orelse
	(Bits =:= 32 andalso proplists:get_value(seg, P) =:= 2) orelse
	lists:any(fun({Mode,_}) when Mode =:= sreg; Mode =:= rms -> true;
		     (S) -> Name =:= push andalso (S =:= fs orelse S =:= gs) orelse
				Name =:= pop andalso (S =:= fs orelse S =:= gs)
		  end, L).

%% Most of them are addresses
reg(4, 16) -> rand:uniform(16#7000)*2 + 16#400;
reg(4, _) -> 16#30000 + rand:uniform(16#17000)*2 + 16#400;
reg(_, 16) -> value(16);
reg(_, Bits) ->
    case rand:uniform(10) of
	N when N =< 5 -> 16#31000 + rand:uniform(16#2E000);
	6 -> rand:uniform(8) - 1;
	7 -> rand:uniform(300);
	8 -> (1 bsl Bits) - rand:uniform(300);
	_ -> value(Bits)
    end.

words({Code,Regs0,Flags}, Bits) ->
    {Regs,Vs} = lists:split(case Bits of 64 -> 16; _ -> 8 end, Regs0),
    [[<<W:64/little>> || W <- [Bits] ++ Regs ++ lists:duplicate(16-length(Regs), 0) ++
			     [Flags]],
     [<<V:128/little>> || V <- Vs ++ lists:duplicate(16-length(Vs), 0)],
     [<<W:64/little>> || W <- [byte_size(Code)|binary_to_list(Code)]]].

%% Is there an xmm register in it?
vectors(T) when is_tuple(T) -> vectors(tuple_to_list(T));
vectors([H|T]) -> vectors(H) orelse vectors(T);
vectors(A) when is_atom(A) -> string:find(atom_to_list(A), "xm") =/= nomatch;
vectors(_) -> false.

%% A vector with lanes that are interesting as numbers
vector() -> vector(lists:nth(rand:uniform(5), [8,16,32,32,64]), any).

%% In half of the tests all have the same size, and the same kind of numbers
vectors_for(Count) ->
    case rand:uniform(6) of
	K when K =< 3 -> [vector() || _ <- lists:seq(1, Count)];
	K ->
	    N = lists:nth(rand:uniform(3), [32,64,64]),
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

lane(N) when N < 32 -> value(N);
lane(N) ->
    {P,Bias} = case N of 32 -> {24,127}; 64 -> {53,1023} end,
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
	    _ -> ((Bias + rand:uniform(80) - 40) bsl (P-1)) + rand:uniform(1 bsl (P-1)) - 1
	end,
    X bor ((rand:uniform(2) - 1) bsl (N-1)).

%% {same|trap|fault|undefined|differ,Test,{Regs,Flags,Mask,PC,Memory}}
results([T={Instr,{_,Regs0,_},Sim}|Tests],
	<<Signal:64/little,Rs:128/binary,Flags:64/little,PC:64/little,
	  Vs:256/binary,N:64/little,Ms:(N*16)/binary,Out/binary>>, Bits) ->
    Count = case Bits of 64 -> 16; _ -> 8 end,
    Regs = [R band ((1 bsl Bits)-1) || <<R:64/little>> <= binary:part(Rs, 0, 8*Count)]
	++ [V || <<V:128/little>> <= Vs],
    Memory = [{A,V} || <<A:64/little,V:64/little>> <= Ms],
    Again = PC =:= isa_cpu_tests:start(Bits),
    Mask = defined(Instr, Regs0, Bits, Again),
    Got = {isa_cpu_tests:changed(Regs0, lists:sublist(Regs, length(Regs0))),if Mask =:= undefined -> 0; true -> Flags band Mask end,Mask,PC,Memory},
    What = case Sim of
	       {trap,0} when Signal =:= 8 -> trap;
	       %% these are not in the simulator
	       {_,_,_,_,true} when Signal =:= 11, Bits =:= 16 -> fault;
	       {_,_,To,_,_} when Signal =:= 11, Bits =:= 64, To >= 1 bsl 47 -> fault;
	       {trap,0} when Signal =:= 11, Bits =:= 16 -> fault;
	       %% also when nothing is written
	       _ when Signal =:= 11, element(1, Instr) =:= maskmovdqu -> fault;
	       %% not aligned
	       {trap,13} when Signal =:= 11 -> trap;
	       _ when Signal =/= 5; element(1, Sim) =:= trap -> differ;
	       _ when Mask =:= undefined -> undefined;
	       _ ->
		   case isa_cpu_tests:same(Regs0, Sim, Got) of
		       true -> same;
		       false -> differ
		   end
	   end,
    [{What,T,Got} | results(Tests, Out, Bits)];
results([], <<>>, _) -> [].

%% The flags that have a value according to the manual, or undefined if the
%% result has none: CF 1, PF 4, AF 10, ZF 40, SF 80, DF 400, OF 800
defined({Name,Args}, Regs, Bits, Again) ->
    L = case Args of _ when is_list(Args) -> Args; _ -> [Args] end,
    P = proplists:get_value(prefix, L, []),
    Is = fun(Names) -> lists:member(Name, Names) end,
    Size = case {lists:keymember(rmb, 1, L),proplists:get_value(rex_w, P, 0),
		 proplists:get_value(opsize, P, 0)} of
	       {true,_,_} -> 8;
	       {_,1,_} -> 64;
	       {_,_,1} -> 16;
	       _ -> min(Bits, 32)
	   end,
    Count = case lists:last([none|L]) of
		cl -> lists:nth(2, Regs);
		{i,N} -> N;
		_ -> 1
	    end band case Size of 64 -> 63; _ -> 31 end,
    Rotate = Is([rol,ror,rcl,rcr]),
    Double = Is([shld,shrd]),
    Shift = Is([shl,shr,sar]),
    All = 16#CD5,
    if Again ->
	    %% in the middle of rep cmps and scas the flags are as before
	    16#400;
       Double, Count > Size -> undefined;
       Rotate; Double; Shift ->
	    Flags = if Rotate; Count =:= 0 -> All; true -> All - 16#10 end,
	    Flags - if Count > 1 -> 16#800; true -> 0 end
		- if Shift, Count > Size -> 1; true -> 0 end;
       true ->
	    lists:foldl(fun({Names,Flags}, Acc) ->
				case Is(Names) of true -> Flags; false -> Acc end
			end, All,
			[{[mul,imul],16#C01}, {['div',idiv],16#400},
			 {['and','or','xor',test],All-16#10},
			 {[aam,aad],16#4C4}, {[aaa,aas],16#411}, {[daa,das],All-16#800},
			 {[bt,bts,btr,btc],16#441}, {[bsf,'bsr'],16#440}])
    end.
