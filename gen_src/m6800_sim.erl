%%% Generated from the m6800 description by isa_sim_generate. Do not edit
-module(m6800_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{a = 0,
           b = 0,
           x = 0,
           sp = 0,
           pc = 0,
           p = 0,
           npc = 0,
           cycles = 0,
           mem = #{},
           writes = [],
           bus = none}).
new() ->
    new(#{}).
new(Opts) ->
    Mem =
        lists:foldl(fun({A, Bin}, M) ->
                           maps:merge(M,
                                      maps:from_list(lists:enumerate(A,
                                                                     binary_to_list(Bin))))
                    end,
                    maps:get(mem, Opts, #{}),
                    maps:get(load, Opts, [])),
    maps:fold(fun(R, V, S) ->
                     set(R, V, S)
              end,
              #s{mem = Mem, bus = maps:get(bus, Opts, none)},
              maps:get(regs, Opts, #{})).
step(S = #s{pc = PC}) ->
    case exec(code(PC, 3, S), S#s{writes = []}) of
        {ok, S1} ->
            {ok, S1#s{pc = S1#s.npc}};
        illegal ->
            {error, {illegal, PC, peek(PC, S)}}
    end.
run(0, S) ->
    {ok, S};
run(N, S) ->
    case step(S) of
        {ok, S1} ->
            run(N - 1, S1);
        {error, Reason} ->
            {error, Reason, S}
    end.
code(_, 0, _) ->
    <<>>;
code(A, N, S) ->
    <<(peek(A band 65535, S)),(code(A + 1, N - 1, S))/binary>>.
regs(S) ->
    [ 
     {R, reg(R, S)} ||
         R <- [a, b, x, sp, pc, p]
    ].
reg(a, S) ->
    S#s.a;
reg(b, S) ->
    S#s.b;
reg(x, S) ->
    S#s.x;
reg(sp, S) ->
    S#s.sp;
reg(pc, S) ->
    S#s.pc;
reg(p, S) ->
    S#s.p;
reg('C', S) ->
    (S#s.p bsr 0) band 1;
reg('H', S) ->
    (S#s.p bsr 5) band 1;
reg('I', S) ->
    (S#s.p bsr 4) band 1;
reg('N', S) ->
    (S#s.p bsr 3) band 1;
reg('V', S) ->
    (S#s.p bsr 1) band 1;
reg('Z', S) ->
    (S#s.p bsr 2) band 1.
set(a, V, S) ->
    S#s{a = V band 255};
set(b, V, S) ->
    S#s{b = V band 255};
set(x, V, S) ->
    S#s{x = V band 65535};
set(sp, V, S) ->
    S#s{sp = V band 65535};
set(pc, V, S) ->
    S#s{pc = V band 65535};
set(p, V, S) ->
    S#s{p = V band 255};
set('C', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 0) bor (V band 1 bsl 0)};
set('H', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 5) bor (V band 1 bsl 5)};
set('I', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 4) bor (V band 1 bsl 4)};
set('N', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 3) bor (V band 1 bsl 3)};
set('V', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 1) bor (V band 1 bsl 1)};
set('Z', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 2) bor (V band 1 bsl 2)}.
cycles(S) ->
    S#s.cycles.
writes(S) ->
    lists:reverse(S#s.writes).
peek(A, S) ->
    maps:get(A, S#s.mem, 0).
poke(A, V, S = #s{mem = M}) ->
    S#s{mem = M#{A => V}}.
mem(S) ->
    S#s.mem.
bus(S) ->
    S#s.bus.
bus(Bus, S) ->
    S#s{bus = Bus}.
in8(P, S) ->
    case S#s.bus of
        none ->
            {255, S};
        {Mod, B} ->
            case Mod:read({io, P}, S#s.npc, B) of
                memory ->
                    {255, S};
                {V, B1} ->
                    {V, S#s{bus = {Mod, B1}}}
            end
    end.
out8(P, V, S) ->
    case S#s.bus of
        none ->
            S;
        {Mod, B} ->
            case Mod:write({io, P}, V band 255, B) of
                memory ->
                    S;
                B1 ->
                    S#s{bus = {Mod, B1}}
            end
    end.
rt_acc(0, S) ->
    S#s.a;
rt_acc(1, S) ->
    S#s.b;
rt_acc(_, _) ->
    0.
wt_acc(0, V, S) ->
    S#s{a = V band 255};
wt_acc(1, V, S) ->
    S#s{b = V band 255};
wt_acc(_, _, S) ->
    S.
zext(V, N) ->
    V band (1 bsl N - 1).
b2i(true) ->
    1;
b2i(false) ->
    0.
sext(V, N) ->
    V band (1 bsl N - 1) bxor (1 bsl (N - 1)) - (1 bsl (N - 1)).
exec(<<1:1,F_r:1,0:2,0:4,F_m_v:8,_/binary>>, S0) ->
    i1_sub(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,1:4,F_m_v:8,_/binary>>, S0) ->
    i2_cmp(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,2:4,F_m_v:8,_/binary>>, S0) ->
    i3_sbc(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,4:4,F_m_v:8,_/binary>>, S0) ->
    i4_and(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,5:4,F_m_v:8,_/binary>>, S0) ->
    i5_bit(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,6:4,F_m_v:8,_/binary>>, S0) ->
    i6_lda(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,8:4,F_m_v:8,_/binary>>, S0) ->
    i7_eor(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,9:4,F_m_v:8,_/binary>>, S0) ->
    i8_adc(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,10:4,F_m_v:8,_/binary>>, S0) ->
    i9_ora(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,0:2,11:4,F_m_v:8,_/binary>>, S0) ->
    i10_add(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,0:4,F_m_v:8,_/binary>>, S0) ->
    i11_sub(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,1:4,F_m_v:8,_/binary>>, S0) ->
    i12_cmp(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,2:4,F_m_v:8,_/binary>>, S0) ->
    i13_sbc(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,4:4,F_m_v:8,_/binary>>, S0) ->
    i14_and(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,5:4,F_m_v:8,_/binary>>, S0) ->
    i15_bit(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,6:4,F_m_v:8,_/binary>>, S0) ->
    i16_lda(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,8:4,F_m_v:8,_/binary>>, S0) ->
    i17_eor(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,9:4,F_m_v:8,_/binary>>, S0) ->
    i18_adc(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,10:4,F_m_v:8,_/binary>>, S0) ->
    i19_ora(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,1:2,11:4,F_m_v:8,_/binary>>, S0) ->
    i20_add(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,0:4,F_m_v:8,_/binary>>, S0) ->
    i21_sub(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,1:4,F_m_v:8,_/binary>>, S0) ->
    i22_cmp(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,2:4,F_m_v:8,_/binary>>, S0) ->
    i23_sbc(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,4:4,F_m_v:8,_/binary>>, S0) ->
    i24_and(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,5:4,F_m_v:8,_/binary>>, S0) ->
    i25_bit(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,6:4,F_m_v:8,_/binary>>, S0) ->
    i26_lda(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,8:4,F_m_v:8,_/binary>>, S0) ->
    i27_eor(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,9:4,F_m_v:8,_/binary>>, S0) ->
    i28_adc(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,10:4,F_m_v:8,_/binary>>, S0) ->
    i29_ora(F_r, F_m_v, S0);
exec(<<1:1,F_r:1,2:2,11:4,F_m_v:8,_/binary>>, S0) ->
    i30_add(F_r, F_m_v, S0);
exec(B, S) ->
    exec_2(B, S).
exec_2(<<1:1,F_r:1,3:2,0:4,F_m_v:16,_/binary>>, S0) ->
    i31_sub(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,1:4,F_m_v:16,_/binary>>, S0) ->
    i32_cmp(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,2:4,F_m_v:16,_/binary>>, S0) ->
    i33_sbc(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,4:4,F_m_v:16,_/binary>>, S0) ->
    i34_and(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,5:4,F_m_v:16,_/binary>>, S0) ->
    i35_bit(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,6:4,F_m_v:16,_/binary>>, S0) ->
    i36_lda(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,8:4,F_m_v:16,_/binary>>, S0) ->
    i37_eor(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,9:4,F_m_v:16,_/binary>>, S0) ->
    i38_adc(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,10:4,F_m_v:16,_/binary>>, S0) ->
    i39_ora(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,3:2,11:4,F_m_v:16,_/binary>>, S0) ->
    i40_add(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,23:6,F_m_v:8,_/binary>>, S0) ->
    i41_sta(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,39:6,F_m_v:8,_/binary>>, S0) ->
    i42_sta(F_r, F_m_v, S0);
exec_2(<<1:1,F_r:1,55:6,F_m_v:16,_/binary>>, S0) ->
    i43_sta(F_r, F_m_v, S0);
exec_2(<<2:3,F_r:1,0:4,_/binary>>, S0) ->
    i44_neg(F_r, S0);
exec_2(<<2:3,F_r:1,3:4,_/binary>>, S0) ->
    i45_com(F_r, S0);
exec_2(<<2:3,F_r:1,4:4,_/binary>>, S0) ->
    i46_lsr(F_r, S0);
exec_2(<<2:3,F_r:1,6:4,_/binary>>, S0) ->
    i47_ror(F_r, S0);
exec_2(<<2:3,F_r:1,7:4,_/binary>>, S0) ->
    i48_asr(F_r, S0);
exec_2(<<2:3,F_r:1,8:4,_/binary>>, S0) ->
    i49_asl(F_r, S0);
exec_2(<<2:3,F_r:1,9:4,_/binary>>, S0) ->
    i50_rol(F_r, S0);
exec_2(<<2:3,F_r:1,10:4,_/binary>>, S0) ->
    i51_dec(F_r, S0);
exec_2(<<2:3,F_r:1,12:4,_/binary>>, S0) ->
    i52_inc(F_r, S0);
exec_2(<<2:3,F_r:1,13:4,_/binary>>, S0) ->
    i53_tst(F_r, S0);
exec_2(<<2:3,F_r:1,15:4,_/binary>>, S0) ->
    i54_clr(F_r, S0);
exec_2(<<6:4,0:4,F_m_v:8,_/binary>>, S0) ->
    i55_neg(F_m_v, S0);
exec_2(<<6:4,3:4,F_m_v:8,_/binary>>, S0) ->
    i56_com(F_m_v, S0);
exec_2(<<6:4,4:4,F_m_v:8,_/binary>>, S0) ->
    i57_lsr(F_m_v, S0);
exec_2(<<6:4,6:4,F_m_v:8,_/binary>>, S0) ->
    i58_ror(F_m_v, S0);
exec_2(<<6:4,7:4,F_m_v:8,_/binary>>, S0) ->
    i59_asr(F_m_v, S0);
exec_2(<<6:4,8:4,F_m_v:8,_/binary>>, S0) ->
    i60_asl(F_m_v, S0);
exec_2(B, S) ->
    exec_3(B, S).
exec_3(<<6:4,9:4,F_m_v:8,_/binary>>, S0) ->
    i61_rol(F_m_v, S0);
exec_3(<<6:4,10:4,F_m_v:8,_/binary>>, S0) ->
    i62_dec(F_m_v, S0);
exec_3(<<6:4,12:4,F_m_v:8,_/binary>>, S0) ->
    i63_inc(F_m_v, S0);
exec_3(<<6:4,13:4,F_m_v:8,_/binary>>, S0) ->
    i64_tst(F_m_v, S0);
exec_3(<<6:4,15:4,F_m_v:8,_/binary>>, S0) ->
    i65_clr(F_m_v, S0);
exec_3(<<7:4,0:4,F_m_v:16,_/binary>>, S0) ->
    i66_neg(F_m_v, S0);
exec_3(<<7:4,3:4,F_m_v:16,_/binary>>, S0) ->
    i67_com(F_m_v, S0);
exec_3(<<7:4,4:4,F_m_v:16,_/binary>>, S0) ->
    i68_lsr(F_m_v, S0);
exec_3(<<7:4,6:4,F_m_v:16,_/binary>>, S0) ->
    i69_ror(F_m_v, S0);
exec_3(<<7:4,7:4,F_m_v:16,_/binary>>, S0) ->
    i70_asr(F_m_v, S0);
exec_3(<<7:4,8:4,F_m_v:16,_/binary>>, S0) ->
    i71_asl(F_m_v, S0);
exec_3(<<7:4,9:4,F_m_v:16,_/binary>>, S0) ->
    i72_rol(F_m_v, S0);
exec_3(<<7:4,10:4,F_m_v:16,_/binary>>, S0) ->
    i73_dec(F_m_v, S0);
exec_3(<<7:4,12:4,F_m_v:16,_/binary>>, S0) ->
    i74_inc(F_m_v, S0);
exec_3(<<7:4,13:4,F_m_v:16,_/binary>>, S0) ->
    i75_tst(F_m_v, S0);
exec_3(<<7:4,15:4,F_m_v:16,_/binary>>, S0) ->
    i76_clr(F_m_v, S0);
exec_3(<<54:8,_/binary>>, S0) ->
    i77_psha(S0);
exec_3(<<55:8,_/binary>>, S0) ->
    i78_pshb(S0);
exec_3(<<50:8,_/binary>>, S0) ->
    i79_pula(S0);
exec_3(<<51:8,_/binary>>, S0) ->
    i80_pulb(S0);
exec_3(<<16:8,_/binary>>, S0) ->
    i81_sba(S0);
exec_3(<<17:8,_/binary>>, S0) ->
    i82_cba(S0);
exec_3(<<22:8,_/binary>>, S0) ->
    i83_tab(S0);
exec_3(<<23:8,_/binary>>, S0) ->
    i84_tba(S0);
exec_3(<<27:8,_/binary>>, S0) ->
    i85_aba(S0);
exec_3(<<25:8,_/binary>>, S0) ->
    i86_daa(S0);
exec_3(<<140:8,F_m_v:16,_/binary>>, S0) ->
    i87_cpx(F_m_v, S0);
exec_3(<<156:8,F_m_v:8,_/binary>>, S0) ->
    i88_cpx(F_m_v, S0);
exec_3(<<172:8,F_m_v:8,_/binary>>, S0) ->
    i89_cpx(F_m_v, S0);
exec_3(<<188:8,F_m_v:16,_/binary>>, S0) ->
    i90_cpx(F_m_v, S0);
exec_3(B, S) ->
    exec_4(B, S).
exec_4(<<142:8,F_m_v:16,_/binary>>, S0) ->
    i91_lds(F_m_v, S0);
exec_4(<<158:8,F_m_v:8,_/binary>>, S0) ->
    i92_lds(F_m_v, S0);
exec_4(<<174:8,F_m_v:8,_/binary>>, S0) ->
    i93_lds(F_m_v, S0);
exec_4(<<190:8,F_m_v:16,_/binary>>, S0) ->
    i94_lds(F_m_v, S0);
exec_4(<<206:8,F_m_v:16,_/binary>>, S0) ->
    i95_ldx(F_m_v, S0);
exec_4(<<222:8,F_m_v:8,_/binary>>, S0) ->
    i96_ldx(F_m_v, S0);
exec_4(<<238:8,F_m_v:8,_/binary>>, S0) ->
    i97_ldx(F_m_v, S0);
exec_4(<<254:8,F_m_v:16,_/binary>>, S0) ->
    i98_ldx(F_m_v, S0);
exec_4(<<159:8,F_m_v:8,_/binary>>, S0) ->
    i99_sts(F_m_v, S0);
exec_4(<<175:8,F_m_v:8,_/binary>>, S0) ->
    i100_sts(F_m_v, S0);
exec_4(<<191:8,F_m_v:16,_/binary>>, S0) ->
    i101_sts(F_m_v, S0);
exec_4(<<223:8,F_m_v:8,_/binary>>, S0) ->
    i102_stx(F_m_v, S0);
exec_4(<<239:8,F_m_v:8,_/binary>>, S0) ->
    i103_stx(F_m_v, S0);
exec_4(<<255:8,F_m_v:16,_/binary>>, S0) ->
    i104_stx(F_m_v, S0);
exec_4(<<8:8,_/binary>>, S0) ->
    i105_inx(S0);
exec_4(<<9:8,_/binary>>, S0) ->
    i106_dex(S0);
exec_4(<<49:8,_/binary>>, S0) ->
    i107_ins(S0);
exec_4(<<52:8,_/binary>>, S0) ->
    i108_des(S0);
exec_4(<<48:8,_/binary>>, S0) ->
    i109_tsx(S0);
exec_4(<<53:8,_/binary>>, S0) ->
    i110_txs(S0);
exec_4(<<6:8,_/binary>>, S0) ->
    i111_tap(S0);
exec_4(<<7:8,_/binary>>, S0) ->
    i112_tpa(S0);
exec_4(<<10:8,_/binary>>, S0) ->
    i113_clv(S0);
exec_4(<<11:8,_/binary>>, S0) ->
    i114_sev(S0);
exec_4(<<12:8,_/binary>>, S0) ->
    i115_clc(S0);
exec_4(<<13:8,_/binary>>, S0) ->
    i116_sec(S0);
exec_4(<<14:8,_/binary>>, S0) ->
    i117_cli(S0);
exec_4(<<15:8,_/binary>>, S0) ->
    i118_sei(S0);
exec_4(<<2:4,0:4,F_m_v:8/signed,_/binary>>, S0) ->
    i119_bra(F_m_v, S0);
exec_4(<<2:4,2:4,F_m_v:8/signed,_/binary>>, S0) ->
    i120_bhi(F_m_v, S0);
exec_4(B, S) ->
    exec_5(B, S).
exec_5(<<2:4,3:4,F_m_v:8/signed,_/binary>>, S0) ->
    i121_bls(F_m_v, S0);
exec_5(<<2:4,4:4,F_m_v:8/signed,_/binary>>, S0) ->
    i122_bcc(F_m_v, S0);
exec_5(<<2:4,5:4,F_m_v:8/signed,_/binary>>, S0) ->
    i123_bcs(F_m_v, S0);
exec_5(<<2:4,6:4,F_m_v:8/signed,_/binary>>, S0) ->
    i124_bne(F_m_v, S0);
exec_5(<<2:4,7:4,F_m_v:8/signed,_/binary>>, S0) ->
    i125_beq(F_m_v, S0);
exec_5(<<2:4,8:4,F_m_v:8/signed,_/binary>>, S0) ->
    i126_bvc(F_m_v, S0);
exec_5(<<2:4,9:4,F_m_v:8/signed,_/binary>>, S0) ->
    i127_bvs(F_m_v, S0);
exec_5(<<2:4,10:4,F_m_v:8/signed,_/binary>>, S0) ->
    i128_bpl(F_m_v, S0);
exec_5(<<2:4,11:4,F_m_v:8/signed,_/binary>>, S0) ->
    i129_bmi(F_m_v, S0);
exec_5(<<2:4,12:4,F_m_v:8/signed,_/binary>>, S0) ->
    i130_bge(F_m_v, S0);
exec_5(<<2:4,13:4,F_m_v:8/signed,_/binary>>, S0) ->
    i131_blt(F_m_v, S0);
exec_5(<<2:4,14:4,F_m_v:8/signed,_/binary>>, S0) ->
    i132_bgt(F_m_v, S0);
exec_5(<<2:4,15:4,F_m_v:8/signed,_/binary>>, S0) ->
    i133_ble(F_m_v, S0);
exec_5(<<110:8,F_m_v:8,_/binary>>, S0) ->
    i134_jmp(F_m_v, S0);
exec_5(<<126:8,F_m_v:16,_/binary>>, S0) ->
    i135_jmp(F_m_v, S0);
exec_5(<<141:8,F_m_v:8/signed,_/binary>>, S0) ->
    i136_bsr(F_m_v, S0);
exec_5(<<173:8,F_m_v:8,_/binary>>, S0) ->
    i137_jsr(F_m_v, S0);
exec_5(<<189:8,F_m_v:16,_/binary>>, S0) ->
    i138_jsr(F_m_v, S0);
exec_5(<<57:8,_/binary>>, S0) ->
    i139_rts(S0);
exec_5(<<59:8,_/binary>>, S0) ->
    i140_rti(S0);
exec_5(<<63:8,_/binary>>, S0) ->
    i141_swi(S0);
exec_5(<<62:8,_/binary>>, S0) ->
    i142_wai(S0);
exec_5(<<1:8,_/binary>>, S0) ->
    i143_nop(S0);
exec_5(B, S) ->
    illegal.
i1_sub(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 - V1 - 0,
    S5 = S2#s{p = S2#s.p band 254 bor (b2i(V4 < 0) band 1 bsl 0)},
    V6 = b2i((V3 bxor V1) band (V3 bxor V4) band 128 =/= 0),
    S7 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    S10 = wt_acc(F_r, V4 band 255, S9),
    {ok, S10}.
i2_cmp(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 - V1 - 0,
    S5 = S2#s{p = S2#s.p band 254 bor (b2i(V4 < 0) band 1 bsl 0)},
    V6 = b2i((V3 bxor V1) band (V3 bxor V4) band 128 =/= 0),
    S7 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    V10 = V4 band 255,
    S11 = wt_acc(F_r, V3, S9),
    {ok, S11}.
i3_sbc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = (S2#s.p bsr 0) band 1,
    V5 = V3 - V1 - V4,
    S6 = S2#s{p = S2#s.p band 254 bor (b2i(V5 < 0) band 1 bsl 0)},
    V7 = b2i((V3 bxor V1) band (V3 bxor V5) band 128 =/= 0),
    S8 = S6#s{p = S6#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 = S9#s{p = S9#s.p band 253 bor (V7 band 1 bsl 1)},
    S11 = wt_acc(F_r, V5 band 255, S10),
    {ok, S11}.
i4_and(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 band V1,
    S5 = S2#s{p = S2#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = wt_acc(F_r, V3 band V1, S7),
    {ok, S8}.
i5_bit(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 band V1,
    S5 = S2#s{p = S2#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = wt_acc(F_r, V3, S7),
    {ok, S8}.
i6_lda(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    S4 = S2#s{p = S2#s.p band 247 bor ((V1 bsr 7) band 1 band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V1 band 255 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wt_acc(F_r, V1, S6),
    {ok, S7}.
i7_eor(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 bxor V1,
    S5 = S2#s{p = S2#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = wt_acc(F_r, V3 bxor V1, S7),
    {ok, S8}.
i8_adc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = (S2#s.p bsr 0) band 1,
    V5 = V3 + V1 + V4,
    S6 =
        S2#s{p = S2#s.p band 223
                 bor
                 (b2i(V3 band 15 + V1 band 15 + V4 > 15) band 1 bsl 5)},
    S7 = S6#s{p = S6#s.p band 254 bor (b2i(V5 > 255) band 1 bsl 0)},
    V8 = b2i((V3 bxor V5) band (V1 bxor V5) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    S12 = wt_acc(F_r, V5 band 255, S11),
    {ok, S12}.
i9_ora(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 bor V1,
    S5 = S2#s{p = S2#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = wt_acc(F_r, V3 bor V1, S7),
    {ok, S8}.
i10_add(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = rt_acc(F_r, S2),
    V4 = V3 + V1 + 0,
    S5 =
        S2#s{p = S2#s.p band 223
                 bor
                 (b2i(V3 band 15 + V1 band 15 + 0 > 15) band 1 bsl 5)},
    S6 = S5#s{p = S5#s.p band 254 bor (b2i(V4 > 255) band 1 bsl 0)},
    V7 = b2i((V3 bxor V4) band (V1 bxor V4) band 128 =/= 0),
    S8 = S6#s{p = S6#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S10 = S9#s{p = S9#s.p band 253 bor (V7 band 1 bsl 1)},
    S11 = wt_acc(F_r, V4 band 255, S10),
    {ok, S11}.
i11_sub(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4 - 0,
    S7 = S5#s{p = S5#s.p band 254 bor (b2i(V6 < 0) band 1 bsl 0)},
    V8 = b2i((V3 bxor V4) band (V3 bxor V6) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    S12 = wt_acc(F_r, V6 band 255, S11),
    {ok, S12}.
i12_cmp(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4 - 0,
    S7 = S5#s{p = S5#s.p band 254 bor (b2i(V6 < 0) band 1 bsl 0)},
    V8 = b2i((V3 bxor V4) band (V3 bxor V6) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    V12 = V6 band 255,
    S13 = wt_acc(F_r, V3, S11),
    {ok, S13}.
i13_sbc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = (S5#s.p bsr 0) band 1,
    V7 = V3 - V4 - V6,
    S8 = S5#s{p = S5#s.p band 254 bor (b2i(V7 < 0) band 1 bsl 0)},
    V9 = b2i((V3 bxor V4) band (V3 bxor V7) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = wt_acc(F_r, V7 band 255, S12),
    {ok, S13}.
i14_and(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 band V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 band V4, S9),
    {ok, S10}.
i15_bit(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 band V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3, S9),
    {ok, S10}.
i16_lda(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    S6 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S8 = S7#s{p = S7#s.p band 253 bor (0 band 1 bsl 1)},
    S9 = wt_acc(F_r, V4, S8),
    {ok, S9}.
i17_eor(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 bxor V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 bxor V4, S9),
    {ok, S10}.
i18_adc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = (S5#s.p bsr 0) band 1,
    V7 = V3 + V4 + V6,
    S8 =
        S5#s{p = S5#s.p band 223
                 bor
                 (b2i(V3 band 15 + V4 band 15 + V6 > 15) band 1 bsl 5)},
    S9 = S8#s{p = S8#s.p band 254 bor (b2i(V7 > 255) band 1 bsl 0)},
    V10 = b2i((V3 bxor V7) band (V4 bxor V7) band 128 =/= 0),
    S11 = S9#s{p = S9#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S12 =
        S11#s{p = S11#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S13 = S12#s{p = S12#s.p band 253 bor (V10 band 1 bsl 1)},
    S14 = wt_acc(F_r, V7 band 255, S13),
    {ok, S14}.
i19_ora(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 bor V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 bor V4, S9),
    {ok, S10}.
i20_add(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 + V4 + 0,
    S7 =
        S5#s{p = S5#s.p band 223
                 bor
                 (b2i(V3 band 15 + V4 band 15 + 0 > 15) band 1 bsl 5)},
    S8 = S7#s{p = S7#s.p band 254 bor (b2i(V6 > 255) band 1 bsl 0)},
    V9 = b2i((V3 bxor V6) band (V4 bxor V6) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = wt_acc(F_r, V6 band 255, S12),
    {ok, S13}.
i21_sub(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4 - 0,
    S7 = S5#s{p = S5#s.p band 254 bor (b2i(V6 < 0) band 1 bsl 0)},
    V8 = b2i((V3 bxor V4) band (V3 bxor V6) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    S12 = wt_acc(F_r, V6 band 255, S11),
    {ok, S12}.
i22_cmp(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4 - 0,
    S7 = S5#s{p = S5#s.p band 254 bor (b2i(V6 < 0) band 1 bsl 0)},
    V8 = b2i((V3 bxor V4) band (V3 bxor V6) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    V12 = V6 band 255,
    S13 = wt_acc(F_r, V3, S11),
    {ok, S13}.
i23_sbc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = (S5#s.p bsr 0) band 1,
    V7 = V3 - V4 - V6,
    S8 = S5#s{p = S5#s.p band 254 bor (b2i(V7 < 0) band 1 bsl 0)},
    V9 = b2i((V3 bxor V4) band (V3 bxor V7) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = wt_acc(F_r, V7 band 255, S12),
    {ok, S13}.
i24_and(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 band V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 band V4, S9),
    {ok, S10}.
i25_bit(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 band V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3, S9),
    {ok, S10}.
i26_lda(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    S6 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S8 = S7#s{p = S7#s.p band 253 bor (0 band 1 bsl 1)},
    S9 = wt_acc(F_r, V4, S8),
    {ok, S9}.
i27_eor(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 bxor V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 bxor V4, S9),
    {ok, S10}.
i28_adc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = (S5#s.p bsr 0) band 1,
    V7 = V3 + V4 + V6,
    S8 =
        S5#s{p = S5#s.p band 223
                 bor
                 (b2i(V3 band 15 + V4 band 15 + V6 > 15) band 1 bsl 5)},
    S9 = S8#s{p = S8#s.p band 254 bor (b2i(V7 > 255) band 1 bsl 0)},
    V10 = b2i((V3 bxor V7) band (V4 bxor V7) band 128 =/= 0),
    S11 = S9#s{p = S9#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S12 =
        S11#s{p = S11#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S13 = S12#s{p = S12#s.p band 253 bor (V10 band 1 bsl 1)},
    S14 = wt_acc(F_r, V7 band 255, S13),
    {ok, S14}.
i29_ora(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 bor V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 bor V4, S9),
    {ok, S10}.
i30_add(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 + V4 + 0,
    S7 =
        S5#s{p = S5#s.p band 223
                 bor
                 (b2i(V3 band 15 + V4 band 15 + 0 > 15) band 1 bsl 5)},
    S8 = S7#s{p = S7#s.p band 254 bor (b2i(V6 > 255) band 1 bsl 0)},
    V9 = b2i((V3 bxor V6) band (V4 bxor V6) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = wt_acc(F_r, V6 band 255, S12),
    {ok, S13}.
i31_sub(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4 - 0,
    S7 = S5#s{p = S5#s.p band 254 bor (b2i(V6 < 0) band 1 bsl 0)},
    V8 = b2i((V3 bxor V4) band (V3 bxor V6) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    S12 = wt_acc(F_r, V6 band 255, S11),
    {ok, S12}.
i32_cmp(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4 - 0,
    S7 = S5#s{p = S5#s.p band 254 bor (b2i(V6 < 0) band 1 bsl 0)},
    V8 = b2i((V3 bxor V4) band (V3 bxor V6) band 128 =/= 0),
    S9 = S7#s{p = S7#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S10 = S9#s{p = S9#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S11 = S10#s{p = S10#s.p band 253 bor (V8 band 1 bsl 1)},
    V12 = V6 band 255,
    S13 = wt_acc(F_r, V3, S11),
    {ok, S13}.
i33_sbc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = (S5#s.p bsr 0) band 1,
    V7 = V3 - V4 - V6,
    S8 = S5#s{p = S5#s.p band 254 bor (b2i(V7 < 0) band 1 bsl 0)},
    V9 = b2i((V3 bxor V4) band (V3 bxor V7) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = wt_acc(F_r, V7 band 255, S12),
    {ok, S13}.
i34_and(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 band V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 band V4, S9),
    {ok, S10}.
i35_bit(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 band V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3, S9),
    {ok, S10}.
i36_lda(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    S6 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S8 = S7#s{p = S7#s.p band 253 bor (0 band 1 bsl 1)},
    S9 = wt_acc(F_r, V4, S8),
    {ok, S9}.
i37_eor(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 bxor V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 bxor V4, S9),
    {ok, S10}.
i38_adc(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = (S5#s.p bsr 0) band 1,
    V7 = V3 + V4 + V6,
    S8 =
        S5#s{p = S5#s.p band 223
                 bor
                 (b2i(V3 band 15 + V4 band 15 + V6 > 15) band 1 bsl 5)},
    S9 = S8#s{p = S8#s.p band 254 bor (b2i(V7 > 255) band 1 bsl 0)},
    V10 = b2i((V3 bxor V7) band (V4 bxor V7) band 128 =/= 0),
    S11 = S9#s{p = S9#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S12 =
        S11#s{p = S11#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S13 = S12#s{p = S12#s.p band 253 bor (V10 band 1 bsl 1)},
    S14 = wt_acc(F_r, V7 band 255, S13),
    {ok, S14}.
i39_ora(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 bor V4,
    S7 = S5#s{p = S5#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (0 band 1 bsl 1)},
    S10 = wt_acc(F_r, V3 bor V4, S9),
    {ok, S10}.
i40_add(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    {V4, S5} = rd8(V1, S2),
    V6 = V3 + V4 + 0,
    S7 =
        S5#s{p = S5#s.p band 223
                 bor
                 (b2i(V3 band 15 + V4 band 15 + 0 > 15) band 1 bsl 5)},
    S8 = S7#s{p = S7#s.p band 254 bor (b2i(V6 > 255) band 1 bsl 0)},
    V9 = b2i((V3 bxor V6) band (V4 bxor V6) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V6 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V6 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = wt_acc(F_r, V6 band 255, S12),
    {ok, S13}.
i41_sta(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = rt_acc(F_r, S2),
    S4 = wr8(V1, V3, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    {ok, S7}.
i42_sta(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    V3 = rt_acc(F_r, S2),
    S4 = wr8(V1, V3, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    {ok, S7}.
i43_sta(F_r, F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = rt_acc(F_r, S2),
    S4 = wr8(V1, V3, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    {ok, S7}.
i44_neg(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = 0 - V2 - 0,
    S4 = S1#s{p = S1#s.p band 254 bor (b2i(V3 < 0) band 1 bsl 0)},
    V5 = b2i((0 bxor V2) band (0 bxor V3) band 128 =/= 0),
    S6 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S8 = S7#s{p = S7#s.p band 253 bor (V5 band 1 bsl 1)},
    S9 = wt_acc(F_r, V3 band 255, S8),
    {ok, S9}.
i45_com(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 bxor 255,
    S4 = S1#s{p = S1#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = S6#s{p = S6#s.p band 254 bor (1 band 1 bsl 0)},
    S8 = wt_acc(F_r, V2 bxor 255, S7),
    {ok, S8}.
i46_lsr(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 bsr 1,
    V4 = V2 band 1,
    S5 = S1#s{p = S1#s.p band 254 bor (V4 band 1 bsl 0)},
    S6 = S5#s{p = S5#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S8 =
        S7#s{p = S7#s.p band 253
                 bor
                 (((S7#s.p bsr 3) band 1 bxor (S7#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    S9 = wt_acc(F_r, V3 band 255, S8),
    {ok, S9}.
i47_ror(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 bsr 1 bor ((S1#s.p bsr 0) band 1 bsl 7),
    V4 = V2 band 1,
    S5 = S1#s{p = S1#s.p band 254 bor (V4 band 1 bsl 0)},
    S6 = S5#s{p = S5#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S8 =
        S7#s{p = S7#s.p band 253
                 bor
                 (((S7#s.p bsr 3) band 1 bxor (S7#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    S9 = wt_acc(F_r, V3 band 255, S8),
    {ok, S9}.
i48_asr(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 bsr 1 bor V2 band 128,
    V4 = V2 band 1,
    S5 = S1#s{p = S1#s.p band 254 bor (V4 band 1 bsl 0)},
    S6 = S5#s{p = S5#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S8 =
        S7#s{p = S7#s.p band 253
                 bor
                 (((S7#s.p bsr 3) band 1 bxor (S7#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    S9 = wt_acc(F_r, V3 band 255, S8),
    {ok, S9}.
i49_asl(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 bsl 1,
    V4 = V2 bsr 7,
    S5 = S1#s{p = S1#s.p band 254 bor (V4 band 1 bsl 0)},
    S6 = S5#s{p = S5#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S8 =
        S7#s{p = S7#s.p band 253
                 bor
                 (((S7#s.p bsr 3) band 1 bxor (S7#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    S9 = wt_acc(F_r, V3 band 255, S8),
    {ok, S9}.
i50_rol(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 bsl 1 bor (S1#s.p bsr 0) band 1,
    V4 = V2 bsr 7,
    S5 = S1#s{p = S1#s.p band 254 bor (V4 band 1 bsl 0)},
    S6 = S5#s{p = S5#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S8 =
        S7#s{p = S7#s.p band 253
                 bor
                 (((S7#s.p bsr 3) band 1 bxor (S7#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    S9 = wt_acc(F_r, V3 band 255, S8),
    {ok, S9}.
i51_dec(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 - 1,
    V4 = b2i(V2 =:= 128),
    S5 = S1#s{p = S1#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (V4 band 1 bsl 1)},
    S8 = wt_acc(F_r, (V2 - 1) band 255, S7),
    {ok, S8}.
i52_inc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    V3 = V2 + 1,
    V4 = b2i(V2 =:= 127),
    S5 = S1#s{p = S1#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (V4 band 1 bsl 1)},
    S8 = wt_acc(F_r, (V2 + 1) band 255, S7),
    {ok, S8}.
i53_tst(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    S3 = S1#s{p = S1#s.p band 247 bor ((V2 bsr 7) band 1 band 1 bsl 3)},
    S4 = S3#s{p = S3#s.p band 251 bor (b2i(V2 band 255 =:= 0) band 1 bsl 2)},
    S5 = S4#s{p = S4#s.p band 253 bor (0 band 1 bsl 1)},
    S6 = S5#s{p = S5#s.p band 254 bor (0 band 1 bsl 0)},
    S7 = wt_acc(F_r, V2, S6),
    {ok, S7}.
i54_clr(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = rt_acc(F_r, S1),
    S3 = S1#s{p = S1#s.p band 247 bor (0 band 1 bsl 3)},
    S4 = S3#s{p = S3#s.p band 251 bor (1 band 1 bsl 2)},
    S5 = S4#s{p = S4#s.p band 253 bor (0 band 1 bsl 1)},
    S6 = S5#s{p = S5#s.p band 254 bor (0 band 1 bsl 0)},
    S7 = wt_acc(F_r, 0, S6),
    {ok, S7}.
i55_neg(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = 0 - V3 - 0,
    S6 = S4#s{p = S4#s.p band 254 bor (b2i(V5 < 0) band 1 bsl 0)},
    V7 = b2i((0 bxor V3) band (0 bxor V5) band 128 =/= 0),
    S8 = S6#s{p = S6#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 = S9#s{p = S9#s.p band 253 bor (V7 band 1 bsl 1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i56_com(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bxor 255,
    S6 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S8 = S7#s{p = S7#s.p band 253 bor (0 band 1 bsl 1)},
    S9 = S8#s{p = S8#s.p band 254 bor (1 band 1 bsl 0)},
    V10 = V3 bxor 255,
    S11 = wr8(V1, V10, S9),
    {ok, S11}.
i57_lsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsr 1,
    V6 = V3 band 1,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i58_ror(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsr 1 bor ((S4#s.p bsr 0) band 1 bsl 7),
    V6 = V3 band 1,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i59_asr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsr 1 bor V3 band 128,
    V6 = V3 band 1,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i60_asl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1,
    V6 = V3 bsr 7,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i61_rol(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1 bor (S4#s.p bsr 0) band 1,
    V6 = V3 bsr 7,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i62_dec(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 - 1,
    V6 = b2i(V3 =:= 128),
    S7 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    V10 = (V3 - 1) band 255,
    S11 = wr8(V1, V10, S9),
    {ok, S11}.
i63_inc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 + 1,
    V6 = b2i(V3 =:= 127),
    S7 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    V10 = (V3 + 1) band 255,
    S11 = wr8(V1, V10, S9),
    {ok, S11}.
i64_tst(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{p = S7#s.p band 254 bor (0 band 1 bsl 0)},
    {ok, S8}.
i65_clr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor (0 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (1 band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{p = S7#s.p band 254 bor (0 band 1 bsl 0)},
    S9 = wr8(V1, 0, S8),
    {ok, S9}.
i66_neg(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = 0 - V3 - 0,
    S6 = S4#s{p = S4#s.p band 254 bor (b2i(V5 < 0) band 1 bsl 0)},
    V7 = b2i((0 bxor V3) band (0 bxor V5) band 128 =/= 0),
    S8 = S6#s{p = S6#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 = S9#s{p = S9#s.p band 253 bor (V7 band 1 bsl 1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i67_com(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bxor 255,
    S6 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S7 = S6#s{p = S6#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S8 = S7#s{p = S7#s.p band 253 bor (0 band 1 bsl 1)},
    S9 = S8#s{p = S8#s.p band 254 bor (1 band 1 bsl 0)},
    V10 = V3 bxor 255,
    S11 = wr8(V1, V10, S9),
    {ok, S11}.
i68_lsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsr 1,
    V6 = V3 band 1,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i69_ror(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsr 1 bor ((S4#s.p bsr 0) band 1 bsl 7),
    V6 = V3 band 1,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i70_asr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsr 1 bor V3 band 128,
    V6 = V3 band 1,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i71_asl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1,
    V6 = V3 bsr 7,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i72_rol(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1 bor (S4#s.p bsr 0) band 1,
    V6 = V3 bsr 7,
    S7 = S4#s{p = S4#s.p band 254 bor (V6 band 1 bsl 0)},
    S8 = S7#s{p = S7#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S10 =
        S9#s{p = S9#s.p band 253
                 bor
                 (((S9#s.p bsr 3) band 1 bxor (S9#s.p bsr 0) band 1) band 1
                  bsl
                  1)},
    V11 = V5 band 255,
    S12 = wr8(V1, V11, S10),
    {ok, S12}.
i73_dec(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 - 1,
    V6 = b2i(V3 =:= 128),
    S7 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    V10 = (V3 - 1) band 255,
    S11 = wr8(V1, V10, S9),
    {ok, S11}.
i74_inc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 + 1,
    V6 = b2i(V3 =:= 127),
    S7 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V5 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    V10 = (V3 + 1) band 255,
    S11 = wr8(V1, V10, S9),
    {ok, S11}.
i75_tst(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{p = S7#s.p band 254 bor (0 band 1 bsl 0)},
    {ok, S8}.
i76_clr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor (0 band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (1 band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{p = S7#s.p band 254 bor (0 band 1 bsl 0)},
    S9 = wr8(V1, 0, S8),
    {ok, S9}.
i77_psha(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.a,
    V3 = S1#s.sp,
    S4 = wr8(V3, V2, S1),
    S5 = S4#s{sp = (S4#s.sp - 1) band 65535},
    {ok, S5}.
i78_pshb(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.b,
    V3 = S1#s.sp,
    S4 = wr8(V3, V2, S1),
    S5 = S4#s{sp = (S4#s.sp - 1) band 65535},
    {ok, S5}.
i79_pula(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.sp + 1) band 65535},
    V3 = S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{a = V4 band 255},
    {ok, S6}.
i80_pulb(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.sp + 1) band 65535},
    V3 = S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{b = V4 band 255},
    {ok, S6}.
i81_sba(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = S1#s.a,
    V3 = S1#s.b,
    V4 = V2 - V3 - 0,
    S5 = S1#s{p = S1#s.p band 254 bor (b2i(V4 < 0) band 1 bsl 0)},
    V6 = b2i((V2 bxor V3) band (V2 bxor V4) band 128 =/= 0),
    S7 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    S10 = S9#s{a = V4 band 255 band 255},
    {ok, S10}.
i82_cba(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = S1#s.a,
    V3 = S1#s.b,
    V4 = V2 - V3 - 0,
    S5 = S1#s{p = S1#s.p band 254 bor (b2i(V4 < 0) band 1 bsl 0)},
    V6 = b2i((V2 bxor V3) band (V2 bxor V4) band 128 =/= 0),
    S7 = S5#s{p = S5#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S9 = S8#s{p = S8#s.p band 253 bor (V6 band 1 bsl 1)},
    V10 = V4 band 255,
    {ok, S9}.
i83_tab(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{b = S1#s.a band 255},
    V3 = S2#s.a,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    {ok, S6}.
i84_tba(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{a = S1#s.b band 255},
    V3 = S2#s.b,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 band 255 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    {ok, S6}.
i85_aba(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = S1#s.a,
    V3 = S1#s.b,
    V4 = V2 + V3 + 0,
    S5 =
        S1#s{p = S1#s.p band 223
                 bor
                 (b2i(V2 band 15 + V3 band 15 + 0 > 15) band 1 bsl 5)},
    S6 = S5#s{p = S5#s.p band 254 bor (b2i(V4 > 255) band 1 bsl 0)},
    V7 = b2i((V2 bxor V4) band (V3 bxor V4) band 128 =/= 0),
    S8 = S6#s{p = S6#s.p band 247 bor ((V4 bsr 7) band 1 band 1 bsl 3)},
    S9 = S8#s{p = S8#s.p band 251 bor (b2i(V4 band 255 =:= 0) band 1 bsl 2)},
    S10 = S9#s{p = S9#s.p band 253 bor (V7 band 1 bsl 1)},
    S11 = S10#s{a = V4 band 255 band 255},
    {ok, S11}.
i86_daa(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    {V2, V3} =
        case
            (S1#s.p bsr 5) band 1 =:= 1
            orelse
            S1#s.a band 15 > 9
        of
            true ->
                {S1, 6};
            false ->
                {S1, 0}
        end,
    {V5, V6} =
        case
            (V2#s.p bsr 0) band 1 =:= 1
            orelse
            V2#s.a > 153
        of
            true ->
                V4 = V3 bor 96,
                {V2, V4};
            false ->
                {V2, V3}
        end,
    V7 = V5#s.a + V6,
    S8 =
        V5#s{p = V5#s.p band 254
                 bor
                 (b2i((V5#s.p bsr 0) band 1 =:= 1
                      orelse
                      V7 > 255)
                  band
                  1
                  bsl
                  0)},
    V9 = b2i((S8#s.a bxor V7) band (V6 bxor V7) band 128 =/= 0),
    S10 = S8#s{p = S8#s.p band 247 bor ((V7 bsr 7) band 1 band 1 bsl 3)},
    S11 =
        S10#s{p = S10#s.p band 251 bor (b2i(V7 band 255 =:= 0) band 1 bsl 2)},
    S12 = S11#s{p = S11#s.p band 253 bor (V9 band 1 bsl 1)},
    S13 = S12#s{a = V7 band 255},
    {ok, S13}.
i87_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = S2#s.x bsr 8 - (V1 bsr 8),
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 7) band 1 band 1 bsl 3)},
    S5 =
        S4#s{p = S4#s.p band 253
                 bor
                 (b2i((S4#s.x bsr 8 bxor (V1 bsr 8))
                      band
                      (S4#s.x bsr 8 bxor V3)
                      band
                      128
                      =/=
                      0)
                  band
                  1
                  bsl
                  1)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(S5#s.x =:= V1) band 1 bsl 2)},
    {ok, S6}.
i88_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd16(V1, S2),
    V5 = S4#s.x bsr 8 - (V3 bsr 8),
    S6 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S7 =
        S6#s{p = S6#s.p band 253
                 bor
                 (b2i((S6#s.x bsr 8 bxor (V3 bsr 8))
                      band
                      (S6#s.x bsr 8 bxor V5)
                      band
                      128
                      =/=
                      0)
                  band
                  1
                  bsl
                  1)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(S7#s.x =:= V3) band 1 bsl 2)},
    {ok, S8}.
i89_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd16(V1, S2),
    V5 = S4#s.x bsr 8 - (V3 bsr 8),
    S6 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S7 =
        S6#s{p = S6#s.p band 253
                 bor
                 (b2i((S6#s.x bsr 8 bxor (V3 bsr 8))
                      band
                      (S6#s.x bsr 8 bxor V5)
                      band
                      128
                      =/=
                      0)
                  band
                  1
                  bsl
                  1)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(S7#s.x =:= V3) band 1 bsl 2)},
    {ok, S8}.
i90_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd16(V1, S2),
    V5 = S4#s.x bsr 8 - (V3 bsr 8),
    S6 = S4#s{p = S4#s.p band 247 bor ((V5 bsr 7) band 1 band 1 bsl 3)},
    S7 =
        S6#s{p = S6#s.p band 253
                 bor
                 (b2i((S6#s.x bsr 8 bxor (V3 bsr 8))
                      band
                      (S6#s.x bsr 8 bxor V5)
                      band
                      128
                      =/=
                      0)
                  band
                  1
                  bsl
                  1)},
    S8 = S7#s{p = S7#s.p band 251 bor (b2i(S7#s.x =:= V3) band 1 bsl 2)},
    {ok, S8}.
i91_lds(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = S2#s{p = S2#s.p band 247 bor ((V1 bsr 15) band 1 bsl 3)},
    S4 = S3#s{p = S3#s.p band 251 bor (b2i(V1 =:= 0) band 1 bsl 2)},
    S5 = S4#s{p = S4#s.p band 253 bor (0 band 1 bsl 1)},
    S6 = S5#s{sp = V1 band 65535},
    {ok, S6}.
i92_lds(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd16(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{sp = V3 band 65535},
    {ok, S8}.
i93_lds(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd16(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{sp = V3 band 65535},
    {ok, S8}.
i94_lds(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd16(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{sp = V3 band 65535},
    {ok, S8}.
i95_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = S2#s{p = S2#s.p band 247 bor ((V1 bsr 15) band 1 bsl 3)},
    S4 = S3#s{p = S3#s.p band 251 bor (b2i(V1 =:= 0) band 1 bsl 2)},
    S5 = S4#s{p = S4#s.p band 253 bor (0 band 1 bsl 1)},
    S6 = S5#s{x = V1 band 65535},
    {ok, S6}.
i96_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd16(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{x = V3 band 65535},
    {ok, S8}.
i97_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd16(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{x = V3 band 65535},
    {ok, S8}.
i98_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd16(V1, S2),
    S5 = S4#s{p = S4#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S6 = S5#s{p = S5#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S7 = S6#s{p = S6#s.p band 253 bor (0 band 1 bsl 1)},
    S8 = S7#s{x = V3 band 65535},
    {ok, S8}.
i99_sts(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = S2#s.sp,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wr16(V1, V3, S6),
    {ok, S7}.
i100_sts(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.sp,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wr16(V1, V3, S6),
    {ok, S7}.
i101_sts(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    V3 = S2#s.sp,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wr16(V1, V3, S6),
    {ok, S7}.
i102_stx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wr16(V1, V3, S6),
    {ok, S7}.
i103_stx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wr16(V1, V3, S6),
    {ok, S7}.
i104_stx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 247 bor ((V3 bsr 15) band 1 bsl 3)},
    S5 = S4#s{p = S4#s.p band 251 bor (b2i(V3 =:= 0) band 1 bsl 2)},
    S6 = S5#s{p = S5#s.p band 253 bor (0 band 1 bsl 1)},
    S7 = wr16(V1, V3, S6),
    {ok, S7}.
i105_inx(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{x = (S1#s.x + 1) band 65535},
    S3 = S2#s{p = S2#s.p band 251 bor (b2i(S2#s.x =:= 0) band 1 bsl 2)},
    {ok, S3}.
i106_dex(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{x = (S1#s.x - 1) band 65535},
    S3 = S2#s{p = S2#s.p band 251 bor (b2i(S2#s.x =:= 0) band 1 bsl 2)},
    {ok, S3}.
i107_ins(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.sp + 1) band 65535},
    {ok, S2}.
i108_des(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.sp - 1) band 65535},
    {ok, S2}.
i109_tsx(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{x = (S1#s.sp + 1) band 65535},
    {ok, S2}.
i110_txs(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.x - 1) band 65535},
    {ok, S2}.
i111_tap(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = (S1#s.a bor 192) band 255},
    {ok, S2}.
i112_tpa(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{a = (S1#s.p bor 192) band 255},
    {ok, S2}.
i113_clv(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 253 bor (0 band 1 bsl 1)},
    {ok, S2}.
i114_sev(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 253 bor (1 band 1 bsl 1)},
    {ok, S2}.
i115_clc(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 254 bor (0 band 1 bsl 0)},
    {ok, S2}.
i116_sec(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 254 bor (1 band 1 bsl 0)},
    {ok, S2}.
i117_cli(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 239 bor (0 band 1 bsl 4)},
    {ok, S2}.
i118_sei(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 239 bor (1 band 1 bsl 4)},
    {ok, S2}.
i119_bra(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = S2#s{npc = V1 band 65535},
    {ok, S3}.
i120_bhi(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case
            b2i((S2#s.p bsr 0) band 1 =:= 0
                andalso
                (S2#s.p bsr 2) band 1 =:= 0)
            =/=
            0
        of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i121_bls(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case
            b2i((S2#s.p bsr 0) band 1 =:= 1
                orelse
                (S2#s.p bsr 2) band 1 =:= 1)
            =/=
            0
        of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i122_bcc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 0) band 1 =:= 0) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i123_bcs(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 0) band 1 =:= 1) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i124_bne(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 2) band 1 =:= 0) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i125_beq(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 2) band 1 =:= 1) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i126_bvc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 1) band 1 =:= 0) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i127_bvs(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 1) band 1 =:= 1) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i128_bpl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 3) band 1 =:= 0) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i129_bmi(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 3) band 1 =:= 1) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i130_bge(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 3) band 1 =:= (S2#s.p bsr 1) band 1) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i131_blt(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case b2i((S2#s.p bsr 3) band 1 =/= (S2#s.p bsr 1) band 1) =/= 0 of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i132_bgt(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case
            b2i((S2#s.p bsr 2) band 1 =:= 0
                andalso
                (S2#s.p bsr 3) band 1 =:= (S2#s.p bsr 1) band 1)
            =/=
            0
        of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i133_ble(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V4} =
        case
            b2i((S2#s.p bsr 2) band 1 =:= 1
                orelse
                (S2#s.p bsr 3) band 1 =/= (S2#s.p bsr 1) band 1)
            =/=
            0
        of
            true ->
                S3 = S2#s{npc = V1 band 65535},
                {S3};
            false ->
                {S2}
        end,
    {ok, V4}.
i134_jmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = S2#s{npc = V1 band 65535},
    {ok, S3}.
i135_jmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = S2#s{npc = V1 band 65535},
    {ok, S3}.
i136_bsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_v + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 8},
    V3 = S2#s.pc + 2,
    V4 = V3 band 255,
    V5 = S2#s.sp,
    S6 = wr8(V5, V4, S2),
    S7 = S6#s{sp = (S6#s.sp - 1) band 65535},
    V8 = V3 bsr 8,
    V9 = S7#s.sp,
    S10 = wr8(V9, V8, S7),
    S11 = S10#s{sp = (S10#s.sp - 1) band 65535},
    S12 = S11#s{npc = V1 band 65535},
    {ok, S12}.
i137_jsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.x + F_m_v) band 65535,
    S2 = S#s{cycles = S#s.cycles + 8},
    V3 = S2#s.pc + 2,
    V4 = V3 band 255,
    V5 = S2#s.sp,
    S6 = wr8(V5, V4, S2),
    S7 = S6#s{sp = (S6#s.sp - 1) band 65535},
    V8 = V3 bsr 8,
    V9 = S7#s.sp,
    S10 = wr8(V9, V8, S7),
    S11 = S10#s{sp = (S10#s.sp - 1) band 65535},
    S12 = S11#s{npc = V1 band 65535},
    {ok, S12}.
i138_jsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 9},
    V3 = S2#s.pc + 3,
    V4 = V3 band 255,
    V5 = S2#s.sp,
    S6 = wr8(V5, V4, S2),
    S7 = S6#s{sp = (S6#s.sp - 1) band 65535},
    V8 = V3 bsr 8,
    V9 = S7#s.sp,
    S10 = wr8(V9, V8, S7),
    S11 = S10#s{sp = (S10#s.sp - 1) band 65535},
    S12 = S11#s{npc = V1 band 65535},
    {ok, S12}.
i139_rts(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 5},
    S2 = S1#s{sp = (S1#s.sp + 1) band 65535},
    V3 = S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{sp = (S5#s.sp + 1) band 65535},
    V7 = S6#s.sp,
    {V8, S9} = rd8(V7, S6),
    S10 = S9#s{npc = (V4 bsl 8 bor V8) band 65535},
    {ok, S10}.
i140_rti(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 10},
    S2 = S1#s{sp = (S1#s.sp + 1) band 65535},
    V3 = S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{p = (V4 bor 192) band 255},
    S7 = S6#s{sp = (S6#s.sp + 1) band 65535},
    V8 = S7#s.sp,
    {V9, S10} = rd8(V8, S7),
    S11 = S10#s{b = V9 band 255},
    S12 = S11#s{sp = (S11#s.sp + 1) band 65535},
    V13 = S12#s.sp,
    {V14, S15} = rd8(V13, S12),
    S16 = S15#s{a = V14 band 255},
    S17 = S16#s{sp = (S16#s.sp + 1) band 65535},
    V18 = S17#s.sp,
    {V19, S20} = rd8(V18, S17),
    S21 = S20#s{sp = (S20#s.sp + 1) band 65535},
    V22 = S21#s.sp,
    {V23, S24} = rd8(V22, S21),
    S25 = S24#s{x = (V19 bsl 8 bor V23) band 65535},
    S26 = S25#s{sp = (S25#s.sp + 1) band 65535},
    V27 = S26#s.sp,
    {V28, S29} = rd8(V27, S26),
    S30 = S29#s{sp = (S29#s.sp + 1) band 65535},
    V31 = S30#s.sp,
    {V32, S33} = rd8(V31, S30),
    S34 = S33#s{npc = (V28 bsl 8 bor V32) band 65535},
    {ok, S34}.
i141_swi(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 12},
    V2 = S1#s.pc + 1,
    V3 = V2 band 255,
    V4 = S1#s.sp,
    S5 = wr8(V4, V3, S1),
    S6 = S5#s{sp = (S5#s.sp - 1) band 65535},
    V7 = V2 bsr 8,
    V8 = S6#s.sp,
    S9 = wr8(V8, V7, S6),
    S10 = S9#s{sp = (S9#s.sp - 1) band 65535},
    V11 = S10#s.x,
    V12 = V11 band 255,
    V13 = S10#s.sp,
    S14 = wr8(V13, V12, S10),
    S15 = S14#s{sp = (S14#s.sp - 1) band 65535},
    V16 = V11 bsr 8,
    V17 = S15#s.sp,
    S18 = wr8(V17, V16, S15),
    S19 = S18#s{sp = (S18#s.sp - 1) band 65535},
    V20 = S19#s.a,
    V21 = S19#s.sp,
    S22 = wr8(V21, V20, S19),
    S23 = S22#s{sp = (S22#s.sp - 1) band 65535},
    V24 = S23#s.b,
    V25 = S23#s.sp,
    S26 = wr8(V25, V24, S23),
    S27 = S26#s{sp = (S26#s.sp - 1) band 65535},
    V28 = S27#s.p bor 192,
    V29 = S27#s.sp,
    S30 = wr8(V29, V28, S27),
    S31 = S30#s{sp = (S30#s.sp - 1) band 65535},
    S32 = S31#s{p = S31#s.p band 239 bor (1 band 1 bsl 4)},
    {V33, S34} = rd16(65530, S32),
    S35 = S34#s{npc = V33 band 65535},
    {ok, S35}.
i142_wai(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 9},
    V2 = S1#s.pc + 1,
    V3 = V2 band 255,
    V4 = S1#s.sp,
    S5 = wr8(V4, V3, S1),
    S6 = S5#s{sp = (S5#s.sp - 1) band 65535},
    V7 = V2 bsr 8,
    V8 = S6#s.sp,
    S9 = wr8(V8, V7, S6),
    S10 = S9#s{sp = (S9#s.sp - 1) band 65535},
    V11 = S10#s.x,
    V12 = V11 band 255,
    V13 = S10#s.sp,
    S14 = wr8(V13, V12, S10),
    S15 = S14#s{sp = (S14#s.sp - 1) band 65535},
    V16 = V11 bsr 8,
    V17 = S15#s.sp,
    S18 = wr8(V17, V16, S15),
    S19 = S18#s{sp = (S18#s.sp - 1) band 65535},
    V20 = S19#s.a,
    V21 = S19#s.sp,
    S22 = wr8(V21, V20, S19),
    S23 = S22#s{sp = (S22#s.sp - 1) band 65535},
    V24 = S23#s.b,
    V25 = S23#s.sp,
    S26 = wr8(V25, V24, S23),
    S27 = S26#s{sp = (S26#s.sp - 1) band 65535},
    V28 = S27#s.p bor 192,
    V29 = S27#s.sp,
    S30 = wr8(V29, V28, S27),
    S31 = S30#s{sp = (S30#s.sp - 1) band 65535},
    {ok, S31}.
i143_nop(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    {ok, S1}.
rd8(A0, S) ->
    A = A0 band 65535,
    case S#s.bus of
        none ->
            {peek(A, S), S};
        {Mod, B} ->
            case Mod:read(A, S#s.npc, B) of
                memory ->
                    {peek(A, S), S};
                {V, B1} ->
                    {V, S#s{bus = {Mod, B1}}}
            end
    end.
wr8(A0, V0, S) ->
    A = A0 band 65535,
    V = V0 band 255,
    S1 = S#s{writes = [{A, V} | S#s.writes]},
    case S#s.bus of
        none ->
            poke(A, V, S1);
        {Mod, B} ->
            case Mod:write(A, V, B) of
                memory ->
                    poke(A, V, S1);
                B1 ->
                    S1#s{bus = {Mod, B1}}
            end
    end.
rd16(A, S) ->
    {L, S1} = rd8(A + 1, S),
    {H, S2} = rd8(A, S1),
    {H bsl 8 bor L, S2}.
wr16(A, V, S) ->
    wr8(A, V bsr 8, wr8(A + 1, V, S)).
rd32(A, S) ->
    {L, S1} = rd16(A + 2, S),
    {H, S2} = rd16(A, S1),
    {H bsl 16 bor L, S2}.
wr32(A, V, S) ->
    wr16(A, V bsr 16, wr16(A + 2, V, S)).
