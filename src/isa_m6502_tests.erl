%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    eunit:test(isa_m6502_tests, [verbose])
%%%
%%%    The comparison with the transistors is only done when trasim is in
%%%    the code path: ERL_LIBS=/home/../erlang
%%% @end

-module(isa_m6502_tests).

-include_lib("eunit/include/eunit.hrl").

%% every opcode there is, with all 8 bit and some 16 bit operands
instructions() ->
    [{I,Bin} || Op <- lists:seq(0,255), Arg <- operands(),
		{I={_,_},Rest} <- [m6502_dis:decode(<<Op,Arg/binary>>)],
		Bin <- [binary:part(<<Op,Arg/binary>>, 0, 3-byte_size(Rest))]].

operands() ->
    [<<L,H>> || L <- lists:seq(0,255), H <- [1,16#7f,16#ff]].

opcodes_test() ->
    ?assertEqual(151, length(lists:usort([Op || {_,<<Op,_/binary>>} <-
						    instructions()]))).

encode_test() ->
    [?assertEqual(Bin, m6502_asm:encode(I)) || {I,Bin} <- instructions()].

%% what the disassembler writes is assembled to the same bytes. A few
%% thousand lines at a time, the addresses must be in memory
text_test_() ->
    {timeout, 60,
     fun() ->
	     PC = 16#4000,
	     All = lists:usort(instructions()),
	     [begin
		  {ok,#{code := Code}} =
		      m6502_asm:string([[" * = $4000\n",
					 m6502_dis:format(I, PC),"\n"]]),
		  ?assertEqual([{PC,Bin}], Code)
	      end || {I,Bin} <- All]
     end}.

asm(Text) -> m6502_asm:string(Text).

assembler_test() ->
    {ok,#{code := Code, symbols := Syms}} =
	asm("n = 3\n * = $200\n"
	    "start: ldx #n ; comment\n"
	    "loop: lda table-1,x\n sta $10,x\n dex\n bne loop\n"
	    " lda #<table\n ldy #>table\n jmp (vec)\n"
	    "table: .byte 1,\"AB\",'c',-1\n"
	    "vec: .word start\n"
	    " .org $300\n asl\n ASL A\n lda ($10),y\n lda ($10,x)\n"),
    ?assertEqual([{16#200,<<16#a2,3, 16#bd,16#10,2, 16#95,16#10, 16#ca,
			    16#d0,16#f8, 16#a9,16#11, 16#a0,2,
			    16#6c,16#16,2, 1,"ABc",255, 0,2>>},
		  {16#300,<<16#0a,16#0a,16#b1,16#10,16#a1,16#10>>}], Code),
    ?assertEqual(16#202, maps:get("loop", Syms)).

assembler_error_test() ->
    ?assertEqual({error,{2,{undefined,"x1"}}}, asm("\n jmp x1")),
    ?assertEqual({error,{1,{range,16#300}}}, asm(" bne $300")),
    ?assertEqual({error,{1,{unknown_instruction,"foo"}}}, asm(" foo")),
    ?assertEqual({error,{1,{operand,"sta"}}}, asm(" sta #1")),
    ?assertEqual({error,{2,{defined_twice,"a1"}}}, asm("a1:\na1:")).

%% 5! in a subroutine with multiplication by addition
simulator_test() ->
    {ok,#{code := Code}} =
	asm(" * = $200\n ldx #5\n lda #1\n"
	    "next: stx $10\n jsr mul\n dex\n bne next\n"
	    "stop: jmp stop\n"
	    "mul: sta $11\n lda #0\n ldy $10\n"
	    "add: clc\n adc $11\n dey\n bne add\n rts\n"),
    S0 = m6502_sim:new(#{ load => Code, regs => #{ pc => 16#200, sp => 255 }}),
    {ok,S1} = m6502_sim:run(200, S0),
    ?assertEqual([120,16#20c,255],
		 [m6502_sim:reg(R, S1) || R <- [a,pc,sp]]),
    ?assertEqual({error,{illegal,0,16#02}},
		 m6502_sim:step(m6502_sim:new(#{ load => [{0,<<2>>}] }))).

%% where is a guard, and a name from a table is an instruction for each
where_test() ->
    Text = "version = 1; machine = tst; wordsize = 8; addrsize = 16;"
	"table t { 0 inc, 1 dec, }\n"
	"opcode <<0b01:2, d:3, s:3>> { where d != 6 && s != 6; name ld; }\n"
	"opcode <<0x76:8>> { name halt; }\n"
	"opcode <<0b1:1, op:1, r:6>> { name t[op]; }\n",
    {ok,Defs} = isa_parse:string(Text),
    {_,Source} = isa_dis_generate:source(isa:model(Defs)),
    {ok,Ts,_} = erl_scan:string(binary_to_list(Source)),
    {ok,tst_dis,Beam} = compile:forms(forms(Ts, [])),
    {module,_} = code:load_binary(tst_dis, "tst_dis", Beam),
    ?assertMatch({{halt,[]},<<>>}, tst_dis:decode(<<16#76>>)),
    ?assertMatch({{ld,[{d,0},{s,1}]},<<>>}, tst_dis:decode(<<16#41>>)),
    ?assertMatch({error,_}, tst_dis:decode(<<16#70>>)),
    ?assertMatch({{dec,{r,5}},<<>>}, tst_dis:decode(<<16#c5>>)).

forms([], []) -> [];
forms([D={dot,_}|Ts], Acc) ->
    {ok,F} = erl_parse:parse_form(lists:reverse(Acc, [D])),
    [F|forms(Ts, [])];
forms([T|Ts], Acc) -> forms(Ts, [T|Acc]).

transistor_test_() ->
    case code:which(trasim_chip) of
	non_existing -> [];
	_ ->
	    {timeout, 60,
	     fun() ->
		     #{ differ := D, not_run := N } =
			 isa_trasim:random("6502", #{ runs => 40, steps => 300 }),
		     ?assertEqual({[],[]}, {D,N})
	     end}
    end.
