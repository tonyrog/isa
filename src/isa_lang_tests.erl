%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    The description language, with a small machine:
%%%    eunit:test(isa_lang_tests, [verbose])
%%% @end

-module(isa_lang_tests).

-include_lib("eunit/include/eunit.hrl").

text() ->
    "version = 1;\nmachine = \"tstl\";\nendian = big;\nwordsize = 16;\n"
	"addrsize = 16;\n"
	"cpu tstl { u16 reg r1, r2, r3, pc; u8 reg f; }\n"
	"table gpr { 0 zero, 1 r1, 2 r2, 3 r3, }\n"
	"table cond { 0 eq, 1 al, }\n"
	"alias '' al;\nalias a r1;\n"
	"mode from <<m:2, r:2>> {\n"
	"  when m == 0: fmt = \"$gpr[r]\"; u16 operand = gpr[r];\n"
	"  when m == 1 && r == 0: <<v:16>> fmt = \"#$v\"; u16 operand = v;\n"
	"  when m == 1: <<d:8/signed>> fmt = \"$d($gpr[r])\";\n"
	"    u16 operand = mem8[gpr[r] + d];\n"
	"}\n"
	%% switch, and a condition as suffix
	"opcode <<0:1, op:2, c:1, rd:2, 0:6, from s>> {\n"
	"  name op; suffix cond[c]; fmt = \"$op,$gpr[rd],$s\";\n"
	"  sem { switch (op) { case 0: x = s:operand; case 1: x = gpr[rd] + s:operand;\n"
	"    case 2: x = gpr[rd] - s:operand; default: x = 7; }\n"
	"    if (c == 1 || f == 0) { gpr[rd] = x; } }\n"
	"}\n"
	%% loops
	"opcode <<0b10:2, rd:2, rs:2, k:2>> {\n"
	"  where k < 2; name bits; fmt = \"$gpr[rd],$gpr[rs],$k\";\n"
	"  sem { n = 0; v = gpr[rs]; for (i = 0; i < 16; i++) {\n"
	"    if ((v >> i & 1) == k) { n = n + 1; } } gpr[rd] = n; }\n"
	"}\n"
	%% a split immediate, relative to pc
	"opcode <<0b11:2, h:2/signed, 0b0101:4, l:8>> {\n"
	"  name jmp; u16 target = pc + 2 + (h << 8 | l) * 2; fmt = \"$target\";\n"
	"  sem { pc = target; }\n"
	"}\n"
	"pseudo clr rd { expand bits rd, zero, 1 }\n".

setup() ->
    {ok,Defs} = isa_parse:string(text()),
    I = isa:model(Defs),
    [begin
	 {_,Source} = Gen:source(I),
	 {ok,Ts,_} = erl_scan:string(unicode:characters_to_list(Source)),
	 {ok,Mod,Beam} = compile:forms(forms(Ts, [])),
	 {module,_} = code:load_binary(Mod, "tstl", Beam)
     end || Gen <- [isa_dis_generate,isa_asm_generate,isa_sim_generate]],
    ok.

forms([], []) -> [];
forms([D={dot,_}|Ts], Acc) ->
    {ok,F} = erl_parse:parse_form(lists:reverse(Acc, [D])),
    [F|forms(Ts, [])];
forms([T|Ts], Acc) -> forms(Ts, [T|Acc]).

language_test_() ->
    {setup, fun setup/0,
     [fun when_/0, fun suffix/0, fun switch/0, fun loops/0, fun split/0,
      fun pseudo/0, fun outside/0]}.

asm(Text) ->
    case tstl_asm:string([" ",Text,"\n"]) of
	{ok,#{code := [{0,Bin}]}} -> Bin;
	Error -> Error
    end.

%% through all of them: text -> bytes -> term -> text
both(Text) ->
    Bin = asm(Text),
    {I,<<>>} = tstl_dis:decode(Bin),
    ?assertEqual(Bin, asm(tstl_dis:format(I))),
    ?assertEqual(Bin, tstl_asm:encode(I)),
    Bin.

run(Text, Regs, Mem) ->
    S = tstl_sim:new(#{ load => [{0,asm(Text)}|Mem], regs => Regs }),
    {ok,S1} = tstl_sim:step(S),
    maps:from_list([{R,tstl_sim:reg(R, S1)} || R <- [r1,r2,r3,pc]]).

when_() ->
    ?assertEqual(2, byte_size(both("op 0,r1,r2"))),
    ?assertEqual(4, byte_size(both("op 0,r1,#$1234"))),
    ?assertEqual(3, byte_size(both("op 0,r1,-3(r2)"))),
    ?assertMatch(#{r1 := 16#1234, pc := 4}, run("op 0,r1,#$1234", #{}, [])),
    ?assertMatch(#{r1 := 9, pc := 3},
		 run("op 0,r1,-3(r2)", #{r2 => 16#103}, [{16#100,<<9>>}])).

suffix() ->
    both("opeq 0,r1,r2"),
    ?assertEqual(asm("op 0,r1,r2"), asm("opal 0,a,r2")),
    ?assertMatch(#{r1 := 5}, run("opeq 0,r1,r2", #{r2 => 5, f => 0}, [])),
    ?assertMatch(#{r1 := 0}, run("opeq 0,r1,r2", #{r2 => 5, f => 1}, [])).

switch() ->
    Regs = #{r1 => 10, r2 => 3},
    [?assertMatch(#{r1 := X}, run(["op ",Op,",r1,r2"], Regs, [])) ||
	{Op,X} <- [{"0",3},{"1",13},{"2",7},{"3",7}]],
    ?assertMatch(#{r1 := 16#ffff}, run("op 2,r1,r2", #{r2 => 1}, [])).

%% zero is not a register: read as 0, not written
loops() ->
    both("bits r3,r1,0"),
    ?assertMatch(#{r3 := 5}, run("bits r3,r1,1", #{r1 => 16#8f}, [])),
    ?assertMatch(#{r3 := 16}, run("bits r3,zero,0", #{}, [])),
    ?assertMatch(#{r1 := 1, r2 := 0, r3 := 0},
		 run("bits zero,r1,1", #{r1 => 1}, [])),
    ?assertMatch({error,_}, tstl_dis:decode(<<16#82>>)).

split() ->
    ?assertEqual(<<16#c5,16#7f>>, both("jmp $100")),
    ?assertEqual(<<16#f5,16#ff>>, both("jmp $0")),
    ?assertMatch(#{pc := 16#100}, run("jmp $100", #{}, [])),
    ?assertMatch(#{pc := 0}, run("jmp $0", #{}, [])),
    ?assertMatch({error,_}, asm("jmp $1")).

pseudo() ->
    ?assertEqual(asm("bits r2,zero,1"), asm("clr r2")).

outside() ->
    ?assertMatch({error,_}, asm("op 4,r1,r2")),
    ?assertMatch({error,_}, asm("op 0,r1,-129(r2)")),
    ?assertMatch({error,_}, asm("bits r1,r2,2")).
