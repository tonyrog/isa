%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    eunit:test(isa_cpu_tests, [verbose])
%%%
%%%    6800 and z80 are compared with the transistors, when trasim is in the
%%%    code path. riscv32 and arm32 are compared with what the GNU assembler
%%%    makes, and run C programs, priv/test/prog.c, with the same output as
%%%    on a PC. So are the three for x86, and single instructions are compared
%%%    with what a real processor did. For arm64 that is qemu.
%%% @end

-module(isa_cpu_tests).

-include_lib("eunit/include/eunit.hrl").

%% for priv/test/x86.escript
-export([numbers/1,program/4,run/2, same/3, changed/2, start/1, less/4]).
%% the bus in run/2
-export([read/3, write/3]).

file(Name) ->
    Dir = filename:dirname(filename:dirname(code:which(?MODULE))),
    filename:join([Dir,"priv","test",Name]).

lines(Name) ->
    {ok,Bin} = file:read_file(file(Name)),
    binary:split(Bin, <<"\n">>, [global,trim]).

%% word <tab> text
binutils_test_() ->
    [{atom_to_list(Asm), {timeout, 60, fun() -> binutils(Dis, Asm, List) end}} ||
	{Dis,Asm,List} <- [{riscv32_dis,riscv32_asm,"riscv32.lst"},
			   {riscv64_dis,riscv64_asm,"riscv64.lst"},
			   {arm32_dis,arm32_asm,"arm32.lst"}]].

binutils(Dis, Asm, List) ->
    [begin
	 [W,Text] = binary:split(Line, <<"\t">>),
	 Bin = <<(binary_to_integer(W, 16)):(4*byte_size(W))/little>>,
	 {Instr,<<>>} = Dis:decode(Bin),
	 ?assertEqual({W,Bin}, {W,Asm:encode(Instr)}),
	 ?assertEqual({W,binary_to_list(Text)}, {W,Dis:format(Instr, 0)}),
	 {ok,#{code := Code}} = Asm:string([" ",Text,"\n"]),
	 ?assertEqual({Text,[{0,Bin}]}, {Text,Code})
     end || Line <- lines(List)].

program_test_() ->
    [{File, {timeout, 60, fun() -> program(Sim, File, "prog.out", 200000) end}} ||
	{Sim,File} <- [{riscv32_sim,"riscv32-O0.bin"},
		       {riscv32_sim,"riscv32-O2.bin"},
		       {riscv64_sim,"riscv64-O0.bin"},
		       {riscv64_sim,"riscv64-O2.bin"},
		       {riscv32_sim,"riscv32c-O2.bin"},
		       {riscv64_sim,"riscv64c-O2.bin"},
		       {x86_32_sim,"x86_32-O0.bin"},
		       {x86_32_sim,"x86_32-O2.bin"},
		       {arm64_sim,"arm64-O0.bin"},
		       {arm64_sim,"arm64-O2.bin"},
		       {x86_64_sim,"x86_64-O0.bin"},
		       {x86_64_sim,"x86_64-O2.bin"},
		       {arm32_sim,"arm32-O0.bin"},
		       {arm32_sim,"arm32-O2.bin"}]].

%% The pseudo instruction li with numbers of all sizes
riscv_li_test_() ->
    [{atom_to_list(Asm), fun() -> [li(Asm, Sim, Bits, V) || V <- numbers(Bits)] end} ||
	{Asm,Sim,Bits} <- [{riscv32_asm,riscv32_sim,32},{riscv64_asm,riscv64_sim,64}]].

li(Asm, Sim, Bits, V) ->
    {ok,#{code := Code}} = Asm:string(io_lib:format(" li a0,~w\n", [V])),
    {ok,S} = Sim:run(lists:sum([byte_size(B) || {_,B} <- Code]) div 4,
		     Sim:new(#{ load => Code })),
    ?assertEqual({V,V band ((1 bsl Bits) - 1)}, {V,Sim:reg(x10, S)}).

numbers(Bits) ->
    lists:usort([S*((1 bsl N) + D) || N <- [0,7,8,11,12,19,20,31,32,39,40,43,44,51,52,62],
				      N < Bits, D <- [-1,0,1,2048,-2048], S <- [1,-1],
				      abs((1 bsl N) + D) < 1 bsl (Bits-1)])
	++ [-(1 bsl (Bits-1)),(1 bsl (Bits-1)) - 1].

%% floating point and vectors
float_test_() ->
    [{File, {timeout, 60, fun() -> program(Sim, File, "float.out", 1000000) end}} ||
	{Sim,File} <- [{x86_32_sim,"float_x86_32-O2.bin"},
		       {x86_64_sim,"float_x86_64-O0.bin"},
		       {x86_64_sim,"float_x86_64-O3.bin"},
		       {arm64_sim,"float_arm64-O0.bin"},
		       {arm64_sim,"float_arm64-O3.bin"},
		       {riscv32_sim,"float_riscv32-O0.bin"},
		       {riscv32_sim,"float_riscv32-O2.bin"},
		       {riscv64_sim,"float_riscv64-O0.bin"},
		       {riscv64_sim,"float_riscv64-O2.bin"},
		       {riscv32_sim,"float_riscv32v-O3.bin"},
		       {riscv64_sim,"float_riscv64v-O3.bin"}]].

program(Sim, File, Output, Steps) ->
    {ok,Bin} = file:read_file(file(File)),
    S = loop(Sim, Sim:new(#{ load => [{0,Bin}] }), Steps),
    Want = lines(Output),
    Got = [begin
	       <<W:32/little>> = << <<(Sim:peek(16#80000+I+J, S))>> ||
				      J <- [0,1,2,3] >>,
	       iolist_to_binary(io_lib:format("~8.16.0b", [W]))
	   end || I <- lists:seq(0, 4*(length(Want)-1), 4)],
    ?assertEqual(Want, Got).

%% it ends with a jump to itself
loop(Sim, S, N) when N > 0 ->
    {ok,S1} = Sim:step(S),
    case Sim:reg(pc, S1) =:= Sim:reg(pc, S) of
	true -> S1;
	false -> loop(Sim, S1, N-1)
    end.

%% bytes <tab> text
x86_text_test_() ->
    [{Cpu, {timeout, 60, fun() -> x86_text(Dis, Asm, Cpu++".lst") end}} ||
	{Cpu,Dis,Asm} <- [{"x86_16",x86_16_dis,x86_16_asm},
			  {"x86_32",x86_32_dis,x86_32_asm},
			  {"x86_64",x86_64_dis,x86_64_asm},
			  {"arm64",arm64_dis,arm64_asm}]].

x86_text(Dis, Asm, List) ->
    [begin
	 [Hex,Text] = binary:split(Line, <<"\t">>),
	 Bin = binary:decode_hex(Hex),
	 {Instr,<<>>} = Dis:decode(Bin),
	 ?assertEqual({Hex,Bin}, {Hex,Asm:encode(Instr)}),
	 ?assertEqual({Hex,binary_to_list(Text)}, {Hex,Dis:format(Instr, 0)}),
	 {ok,#{code := Code}} = Asm:string([" ",Text,"\n"]),
	 ?assertEqual({Text,[{0,Bin}]}, {Text,Code})
     end || Line <- lines(List)].

x86_processor_test_() ->
    [{Cpu, {timeout, 60,
	    fun() ->
		    {ok,Tests} = file:consult(file(Cpu++".cpu")),
		    ?assert(length(Tests) > 200),
		    [begin
			 Sim = run(Cpu, {binary:decode_hex(Hex),Regs,Flags}),
			 ?assert(same(Regs, Sim, Want), {Hex,Regs,Flags,Sim,Want})
		     end || {Hex,Regs,Flags,Want} <- Tests]
	    end}} || Cpu <- ["x86_16","x86_32","x86_64","arm64",
				   "riscv64","riscv32"]].

%% One instruction, with the memory as in priv/test/x86_step.c:
%% {Regs,Flags,PC,[{Address,Value}],Wraps}, {trap,N}, or outside when it uses
%% something else. Wraps is true when a word was at the end of a segment.
run(Cpu, {Code,Regs,Flags}) ->
    {Sim,All,F,More} =
	case Cpu of
	    "x86_16" -> {x86_16_sim,[ax,cx,dx,bx,sp,bp,si,di],flags,segments()};
	    "x86_32" -> {x86_32_sim,[eax,ecx,edx,ebx,esp,ebp,esi,edi|vectors("xmm", 8)],eflags,
			 #{ pc => start(32) }};
	    "x86_64" -> {x86_64_sim,[rax,rcx,rdx,rbx,rsp,rbp,rsi,rdi,r8,r9,r10,r11,
				     r12,r13,r14,r15|vectors("xmm", 16)],rflags,#{ pc => start(64) }};
	    "arm64" -> {arm64_sim,arm64_regs(),nzcv,#{ pc => start(arm64) }};
	    "riscv64" -> {riscv64_sim,riscv_regs(),fcsr,#{ pc => start(arm64) }};
	    "riscv32" -> {riscv32_sim,riscv_regs(),fcsr,#{ pc => start(arm64) }}
	end,
    %% the vector registers are only there in some of the tests
    Names = lists:sublist(All, length(Regs)),
    S = Sim:new(#{ load => [{maps:get(pc, More, 16#20000),Code}],
		   bus => {?MODULE,#{ used => [], written => #{} }},
		   regs => maps:merge(More, maps:from_list(
					      [{F,Flags}|lists:zip(Names, Regs)])) }),
    try Sim:step(S) of
	{ok,S1} ->
	    {_,#{used := Used,written := W}} = Sim:bus(S1),
	    case Cpu =/= "x86_16" orelse
		lists:all(fun(R) -> Sim:reg(R, S1) =:= maps:get(R, More) end,
			  maps:keys(More)) of
		true ->
		    {[Sim:reg(R, S1) || R <- Names],Sim:reg(F, S1),Sim:reg(pc, S1),
		     [{A,V} || {A,V} <- lists:sort(maps:to_list(W)), V =/= fill(A)],
		     [] =/= [A || A <- Used, A band 16#FFFF =:= 0,
				  lists:member(A-1, Used)]};
		false -> outside
	    end;
	{error,{trap,N,_}} -> {trap,N}
    catch throw:outside -> outside end.

segments() -> #{ cs => 16#2000, ds => 16#3000, es => 16#4000, ss => 16#5000 }.

vectors(Name, N) -> [list_to_atom(Name++integer_to_list(K)) || K <- lists:seq(0, N-1)].

arm64_regs() ->
    [list_to_atom("x"++integer_to_list(N)) || N <- lists:seq(0, 30)] ++ [sp|vectors("v", 32)].

riscv_regs() ->
    tl(vectors("x", 32)) ++ vectors("f", 32) ++ vectors("v", 32) ++ [vl,vtype,vstart,vcsr].

start(16) -> 0;
start(arm64) -> 16#28000;
start(_) -> 16#20000.

same(Regs0, {Regs,Flags,PC,Memory,_}, Want) ->
    {Changed,Flags1,Mask,PC1,Memory1} = Want,
    {changed(Regs0, Regs),Flags band Mask,PC,Memory} =:= {Changed,Flags1,PC1,Memory1};
same(_, _, _) -> false.

%% The same test with 0 in the vector registers that have nothing to do with it:
%% those after the first N. It makes the files smaller
less(Cpu, N, {Code,Regs,Flags}, Want) ->
    Zero = fun(I, Rs) ->
		   {A,[_|B]} = lists:split(I, Rs),
		   New = A ++ [0|B],
		   case same(New, run(Cpu, {Code,New,Flags}), Want) of
		       true -> New;
		       false -> Rs
		   end
	   end,
    {Code,lists:foldl(Zero, Regs, lists:seq(N, length(Regs)-1)),Flags}.

changed(Before, After) ->
    [{N,B} || {N,{A,B}} <- lists:enumerate(0, lists:zip(Before, After)), A =/= B].

fill(A) -> ((A*167 + (A bsr 8)*59) bxor (A bsr 3)) band 255.

read(A, _, B=#{used := Used}) when is_integer(A), A >= 16#30000, A < 16#60000 ->
    {maps:get(A, maps:get(written, B), fill(A)),B#{ used := [A|Used] }};
read(_, _, _) -> throw(outside).

write(A, V, B=#{used := Used,written := W})
  when is_integer(A), A >= 16#30000, A < 16#60000 ->
    B#{ used := [A|Used], written := W#{ A => V } };
write(_, _, _) -> throw(outside).

transistors_test_() ->
    [{Cpu, {timeout, 120,
	    fun() ->
		    #{ran := Ran, differ := Differ} =
			isa_trasim:random(Cpu, #{runs => 20, steps => 100,
						 seed => 5}),
		    ?assert(Ran > 500),
		    ?assertEqual([], Differ)
	    end}} || Cpu <- ["6800","z80"], code:which(trasim_chip) =/= non_existing].
