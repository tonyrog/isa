%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    isa:dis, isa:list, isa:asm and isa:sim with files. Those with object
%%%    files need obj, and are only run when it is there (ERL_LIBS)
%%% @end

-module(isa_file_tests).

-include_lib("eunit/include/eunit.hrl").

source_test() ->
    with_file("t.s", riscv_source(),
	      fun(File) ->
		      {ok,#{code := [{0,_}], symbols := #{"loop" := 8}}} =
			  isa:asm(File, riscv64),
		      Is = isa:dis(File, riscv64),
		      ?assertEqual([0,4,8,10,14,18], [A || {A,_} <- Is]),
		      ?assertEqual([addi,addi,'c.add',addi,bne,jal],
				   [element(1, I) || {_,I} <- Is]),
		      %% from a label, and from an address
		      ?assertEqual(lists:nthtail(2, Is), isa:dis(File, riscv64, "loop")),
		      ?assertEqual(lists:nthtail(3, Is), isa:dis(File, riscv64, 10)),
		      {ok,Sim,S0} = isa:sim(File, riscv64),
		      {ok,S} = Sim:run(18, S0),
		      ?assertEqual(15, Sim:reg(x11, S)),
		      {ok,_,S1} = isa:sim(File, riscv64, "loop"),
		      ?assertEqual(8, Sim:reg(pc, S1))
	      end).

errors_test() ->
    with_file("t.s", riscv_source(),
	      fun(File) ->
		      ?assertEqual({error,no_machine}, isa:dis(File)),
		      ?assertMatch({error,{no_such_machine,_}}, isa:dis(File, pdp11)),
		      ?assertEqual({error,{no_symbol,"x"}}, isa:dis(File, riscv64, "x")),
		      ?assertEqual({error,{no_code_at,4096}}, isa:dis(File, riscv64, 4096))
	      end).

m6502_test() ->
    with_file("t.asm", "*=$200\n lda #5\n sta $10\nl: jmp l\n",
	      fun(File) ->
		      ?assertEqual([{16#200,{lda,{immediate,5}}},
				    {16#202,{sta,{abs8,16#10}}},
				    {16#204,{jmp,{abs16,16#204}}}],
				   isa:dis(File, "6502"))
	      end).

machines_test() ->
    ?assertEqual([], [arm64,m6502,riscv32,x86_64,z80] -- isa_file:machines()).

%% What is not an instruction, and only bytes in the file
data_test() ->
    with_obj("t.bin", <<16#13,0,0,0, 0,0, 16#13,0,0,0, 7>>,
	     fun(File) ->
		     ?assertMatch([{0,{addi,_}},{4,{data,<<0,0>>}},{6,{addi,_}},
				   {10,{data,<<7>>}}], isa:dis(File, riscv64)),
		     ?assertEqual({error,no_machine}, isa:dis(File))
	     end).

%% The machine, the start and the symbols are in the file
elf_test() ->
    Code = <<16#00500513:32/little, 16#852e:16/little>>,        % li, c.mv
    with_obj("t.elf", elf(Code),
	     fun(File) ->
		     ?assertMatch([{16#10000,{addi,_}},{16#10004,{'c.mv',_}}], isa:dis(File)),
		     {ok,riscv64_sim,S0} = isa:sim(File),
		     ?assertEqual(16#10000, riscv64_sim:reg(pc, S0)),
		     {ok,S} = riscv64_sim:run(1, S0),
		     ?assertEqual(5, riscv64_sim:reg(x10, S))
	     end).

%% 64 bits, little endian, RISC-V, with one segment and no sections
elf(Code) ->
    Size = byte_size(Code),
    [<<16#7f,"ELF",2,1,1,0:72, 2:16/little,243:16/little,1:32/little,
       16#10000:64/little,64:64/little,0:64/little,0:32/little,
       64:16/little,56:16/little,1:16/little,64:16/little,0:16/little,0:16/little>>,
     <<1:32/little,5:32/little,120:64/little,16#10000:64/little,16#10000:64/little,
       Size:64/little,Size:64/little,4:64/little>>, Code].

riscv_source() ->
    "start: li a0,5\n li a1,0\nloop: c.add a1,a0\n addi a0,a0,-1\n"
	" bnez a0,loop\ndone: j done\n".

with_obj(Name, Data, F) ->
    case code:ensure_loaded(obj) of
	{module,obj} -> with_file(Name, Data, F);
	_ -> ok
    end.

with_file(Name, Data, F) ->
    Dir = filename:join(filename:basedir(user_cache, "isa_test"), os:getpid()),
    File = filename:join(Dir, Name),
    ok = filelib:ensure_dir(File),
    ok = file:write_file(File, Data),
    try F(File) after file:delete(File), file:del_dir(Dir) end.
