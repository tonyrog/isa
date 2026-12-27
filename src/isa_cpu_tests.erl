%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    eunit:test(isa_cpu_tests, [verbose])
%%%
%%%    6800 and z80 are compared with the transistors, when trasim is in the
%%%    code path. riscv32 and arm32 are compared with what the GNU assembler
%%%    makes, and run C programs, priv/test/prog.c, with the same output as
%%%    on a PC.
%%% @end

-module(isa_cpu_tests).

-include_lib("eunit/include/eunit.hrl").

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
			   {arm32_dis,arm32_asm,"arm32.lst"}]].

binutils(Dis, Asm, List) ->
    [begin
	 [W,Text] = binary:split(Line, <<"\t">>),
	 Bin = <<(binary_to_integer(W, 16)):32/little>>,
	 {Instr,<<>>} = Dis:decode(Bin),
	 ?assertEqual({W,Bin}, {W,Asm:encode(Instr)}),
	 ?assertEqual({W,binary_to_list(Text)}, {W,Dis:format(Instr, 0)}),
	 {ok,#{code := Code}} = Asm:string([" ",Text,"\n"]),
	 ?assertEqual({Text,[{0,Bin}]}, {Text,Code})
     end || Line <- lines(List)].

program_test_() ->
    [{File, {timeout, 60, fun() -> program(Sim, File) end}} ||
	{Sim,File} <- [{riscv32_sim,"riscv32-O0.bin"},
		       {riscv32_sim,"riscv32-O2.bin"},
		       {arm32_sim,"arm32-O0.bin"},
		       {arm32_sim,"arm32-O2.bin"}]].

program(Sim, File) ->
    {ok,Bin} = file:read_file(file(File)),
    S = loop(Sim, Sim:new(#{ load => [{0,Bin}] }), 200000),
    Want = lines("prog.out"),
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

transistors_test_() ->
    [{Cpu, {timeout, 120,
	    fun() ->
		    #{ran := Ran, differ := Differ} =
			isa_trasim:random(Cpu, #{runs => 20, steps => 100,
						 seed => 5}),
		    ?assert(Ran > 500),
		    ?assertEqual([], Differ)
	    end}} || Cpu <- ["6800","z80"], code:which(trasim_chip) =/= non_existing].
