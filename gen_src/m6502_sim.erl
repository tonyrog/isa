%%% Generated from the m6502 description by isa_sim_generate. Do not edit
-module(m6502_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{a = 0,
           x = 0,
           y = 0,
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
         R <- [a, x, y, sp, pc, p]
    ].
reg(a, S) ->
    S#s.a;
reg(x, S) ->
    S#s.x;
reg(y, S) ->
    S#s.y;
reg(sp, S) ->
    S#s.sp;
reg(pc, S) ->
    S#s.pc;
reg(p, S) ->
    S#s.p;
reg('C', S) ->
    (S#s.p bsr 0) band 1;
reg('D', S) ->
    (S#s.p bsr 3) band 1;
reg('I', S) ->
    (S#s.p bsr 2) band 1;
reg('N', S) ->
    (S#s.p bsr 7) band 1;
reg('V', S) ->
    (S#s.p bsr 6) band 1;
reg('Z', S) ->
    (S#s.p bsr 1) band 1.
set(a, V, S) ->
    S#s{a = V band 255};
set(x, V, S) ->
    S#s{x = V band 255};
set(y, V, S) ->
    S#s{y = V band 255};
set(sp, V, S) ->
    S#s{sp = V band 255};
set(pc, V, S) ->
    S#s{pc = V band 65535};
set(p, V, S) ->
    S#s{p = V band 255};
set('C', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 0) bor (V band 1 bsl 0)};
set('D', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 3) bor (V band 1 bsl 3)};
set('I', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 2) bor (V band 1 bsl 2)};
set('N', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 7) bor (V band 1 bsl 7)};
set('V', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 6) bor (V band 1 bsl 6)};
set('Z', V, S) ->
    S#s{p = S#s.p band bnot (1 bsl 1) bor (V band 1 bsl 1)}.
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
zext(V, N) ->
    V band (1 bsl N - 1).
b2i(true) ->
    1;
b2i(false) ->
    0.
sext(V, N) ->
    V band (1 bsl N - 1) bxor (1 bsl (N - 1)) - (1 bsl (N - 1)).
exec(<<169:8,F_m_v:8,_/binary>>, S0) ->
    i1_lda(F_m_v, S0);
exec(<<165:8,F_m_v:8,_/binary>>, S0) ->
    i2_lda(F_m_v, S0);
exec(<<181:8,F_m_v:8,_/binary>>, S0) ->
    i3_lda(F_m_v, S0);
exec(<<173:8,F_m_v:16/little,_/binary>>, S0) ->
    i4_lda(F_m_v, S0);
exec(<<189:8,F_m_v:16/little,_/binary>>, S0) ->
    i5_lda(F_m_v, S0);
exec(<<185:8,F_m_v:16/little,_/binary>>, S0) ->
    i6_lda(F_m_v, S0);
exec(<<161:8,F_m_v:8,_/binary>>, S0) ->
    i7_lda(F_m_v, S0);
exec(<<177:8,F_m_v:8,_/binary>>, S0) ->
    i8_lda(F_m_v, S0);
exec(<<162:8,F_m_v:8,_/binary>>, S0) ->
    i9_ldx(F_m_v, S0);
exec(<<166:8,F_m_v:8,_/binary>>, S0) ->
    i10_ldx(F_m_v, S0);
exec(<<182:8,F_m_v:8,_/binary>>, S0) ->
    i11_ldx(F_m_v, S0);
exec(<<174:8,F_m_v:16/little,_/binary>>, S0) ->
    i12_ldx(F_m_v, S0);
exec(<<190:8,F_m_v:16/little,_/binary>>, S0) ->
    i13_ldx(F_m_v, S0);
exec(<<160:8,F_m_v:8,_/binary>>, S0) ->
    i14_ldy(F_m_v, S0);
exec(<<164:8,F_m_v:8,_/binary>>, S0) ->
    i15_ldy(F_m_v, S0);
exec(<<180:8,F_m_v:8,_/binary>>, S0) ->
    i16_ldy(F_m_v, S0);
exec(<<172:8,F_m_v:16/little,_/binary>>, S0) ->
    i17_ldy(F_m_v, S0);
exec(<<188:8,F_m_v:16/little,_/binary>>, S0) ->
    i18_ldy(F_m_v, S0);
exec(<<133:8,F_m_v:8,_/binary>>, S0) ->
    i19_sta(F_m_v, S0);
exec(<<149:8,F_m_v:8,_/binary>>, S0) ->
    i20_sta(F_m_v, S0);
exec(<<141:8,F_m_v:16/little,_/binary>>, S0) ->
    i21_sta(F_m_v, S0);
exec(<<157:8,F_m_v:16/little,_/binary>>, S0) ->
    i22_sta(F_m_v, S0);
exec(<<153:8,F_m_v:16/little,_/binary>>, S0) ->
    i23_sta(F_m_v, S0);
exec(<<129:8,F_m_v:8,_/binary>>, S0) ->
    i24_sta(F_m_v, S0);
exec(<<145:8,F_m_v:8,_/binary>>, S0) ->
    i25_sta(F_m_v, S0);
exec(<<134:8,F_m_v:8,_/binary>>, S0) ->
    i26_stx(F_m_v, S0);
exec(<<150:8,F_m_v:8,_/binary>>, S0) ->
    i27_stx(F_m_v, S0);
exec(<<142:8,F_m_v:16/little,_/binary>>, S0) ->
    i28_stx(F_m_v, S0);
exec(<<132:8,F_m_v:8,_/binary>>, S0) ->
    i29_sty(F_m_v, S0);
exec(<<148:8,F_m_v:8,_/binary>>, S0) ->
    i30_sty(F_m_v, S0);
exec(B, S) ->
    exec_2(B, S).
exec_2(<<140:8,F_m_v:16/little,_/binary>>, S0) ->
    i31_sty(F_m_v, S0);
exec_2(<<170:8,_/binary>>, S0) ->
    i32_tax(S0);
exec_2(<<138:8,_/binary>>, S0) ->
    i33_txa(S0);
exec_2(<<168:8,_/binary>>, S0) ->
    i34_tay(S0);
exec_2(<<152:8,_/binary>>, S0) ->
    i35_tya(S0);
exec_2(<<186:8,_/binary>>, S0) ->
    i36_tsx(S0);
exec_2(<<154:8,_/binary>>, S0) ->
    i37_txs(S0);
exec_2(<<72:8,_/binary>>, S0) ->
    i38_pha(S0);
exec_2(<<104:8,_/binary>>, S0) ->
    i39_pla(S0);
exec_2(<<8:8,_/binary>>, S0) ->
    i40_php(S0);
exec_2(<<40:8,_/binary>>, S0) ->
    i41_plp(S0);
exec_2(<<105:8,F_m_v:8,_/binary>>, S0) ->
    i42_adc(F_m_v, S0);
exec_2(<<101:8,F_m_v:8,_/binary>>, S0) ->
    i43_adc(F_m_v, S0);
exec_2(<<117:8,F_m_v:8,_/binary>>, S0) ->
    i44_adc(F_m_v, S0);
exec_2(<<109:8,F_m_v:16/little,_/binary>>, S0) ->
    i45_adc(F_m_v, S0);
exec_2(<<125:8,F_m_v:16/little,_/binary>>, S0) ->
    i46_adc(F_m_v, S0);
exec_2(<<121:8,F_m_v:16/little,_/binary>>, S0) ->
    i47_adc(F_m_v, S0);
exec_2(<<97:8,F_m_v:8,_/binary>>, S0) ->
    i48_adc(F_m_v, S0);
exec_2(<<113:8,F_m_v:8,_/binary>>, S0) ->
    i49_adc(F_m_v, S0);
exec_2(<<233:8,F_m_v:8,_/binary>>, S0) ->
    i50_sbc(F_m_v, S0);
exec_2(<<229:8,F_m_v:8,_/binary>>, S0) ->
    i51_sbc(F_m_v, S0);
exec_2(<<245:8,F_m_v:8,_/binary>>, S0) ->
    i52_sbc(F_m_v, S0);
exec_2(<<237:8,F_m_v:16/little,_/binary>>, S0) ->
    i53_sbc(F_m_v, S0);
exec_2(<<253:8,F_m_v:16/little,_/binary>>, S0) ->
    i54_sbc(F_m_v, S0);
exec_2(<<249:8,F_m_v:16/little,_/binary>>, S0) ->
    i55_sbc(F_m_v, S0);
exec_2(<<225:8,F_m_v:8,_/binary>>, S0) ->
    i56_sbc(F_m_v, S0);
exec_2(<<241:8,F_m_v:8,_/binary>>, S0) ->
    i57_sbc(F_m_v, S0);
exec_2(<<232:8,_/binary>>, S0) ->
    i58_inx(S0);
exec_2(<<200:8,_/binary>>, S0) ->
    i59_iny(S0);
exec_2(<<202:8,_/binary>>, S0) ->
    i60_dex(S0);
exec_2(B, S) ->
    exec_3(B, S).
exec_3(<<136:8,_/binary>>, S0) ->
    i61_dey(S0);
exec_3(<<230:8,F_m_v:8,_/binary>>, S0) ->
    i62_inc(F_m_v, S0);
exec_3(<<246:8,F_m_v:8,_/binary>>, S0) ->
    i63_inc(F_m_v, S0);
exec_3(<<238:8,F_m_v:16/little,_/binary>>, S0) ->
    i64_inc(F_m_v, S0);
exec_3(<<254:8,F_m_v:16/little,_/binary>>, S0) ->
    i65_inc(F_m_v, S0);
exec_3(<<198:8,F_m_v:8,_/binary>>, S0) ->
    i66_dec(F_m_v, S0);
exec_3(<<214:8,F_m_v:8,_/binary>>, S0) ->
    i67_dec(F_m_v, S0);
exec_3(<<206:8,F_m_v:16/little,_/binary>>, S0) ->
    i68_dec(F_m_v, S0);
exec_3(<<222:8,F_m_v:16/little,_/binary>>, S0) ->
    i69_dec(F_m_v, S0);
exec_3(<<41:8,F_m_v:8,_/binary>>, S0) ->
    i70_and(F_m_v, S0);
exec_3(<<37:8,F_m_v:8,_/binary>>, S0) ->
    i71_and(F_m_v, S0);
exec_3(<<53:8,F_m_v:8,_/binary>>, S0) ->
    i72_and(F_m_v, S0);
exec_3(<<45:8,F_m_v:16/little,_/binary>>, S0) ->
    i73_and(F_m_v, S0);
exec_3(<<61:8,F_m_v:16/little,_/binary>>, S0) ->
    i74_and(F_m_v, S0);
exec_3(<<57:8,F_m_v:16/little,_/binary>>, S0) ->
    i75_and(F_m_v, S0);
exec_3(<<33:8,F_m_v:8,_/binary>>, S0) ->
    i76_and(F_m_v, S0);
exec_3(<<49:8,F_m_v:8,_/binary>>, S0) ->
    i77_and(F_m_v, S0);
exec_3(<<9:8,F_m_v:8,_/binary>>, S0) ->
    i78_ora(F_m_v, S0);
exec_3(<<5:8,F_m_v:8,_/binary>>, S0) ->
    i79_ora(F_m_v, S0);
exec_3(<<21:8,F_m_v:8,_/binary>>, S0) ->
    i80_ora(F_m_v, S0);
exec_3(<<13:8,F_m_v:16/little,_/binary>>, S0) ->
    i81_ora(F_m_v, S0);
exec_3(<<29:8,F_m_v:16/little,_/binary>>, S0) ->
    i82_ora(F_m_v, S0);
exec_3(<<25:8,F_m_v:16/little,_/binary>>, S0) ->
    i83_ora(F_m_v, S0);
exec_3(<<1:8,F_m_v:8,_/binary>>, S0) ->
    i84_ora(F_m_v, S0);
exec_3(<<17:8,F_m_v:8,_/binary>>, S0) ->
    i85_ora(F_m_v, S0);
exec_3(<<73:8,F_m_v:8,_/binary>>, S0) ->
    i86_eor(F_m_v, S0);
exec_3(<<69:8,F_m_v:8,_/binary>>, S0) ->
    i87_eor(F_m_v, S0);
exec_3(<<85:8,F_m_v:8,_/binary>>, S0) ->
    i88_eor(F_m_v, S0);
exec_3(<<77:8,F_m_v:16/little,_/binary>>, S0) ->
    i89_eor(F_m_v, S0);
exec_3(<<93:8,F_m_v:16/little,_/binary>>, S0) ->
    i90_eor(F_m_v, S0);
exec_3(B, S) ->
    exec_4(B, S).
exec_4(<<89:8,F_m_v:16/little,_/binary>>, S0) ->
    i91_eor(F_m_v, S0);
exec_4(<<65:8,F_m_v:8,_/binary>>, S0) ->
    i92_eor(F_m_v, S0);
exec_4(<<81:8,F_m_v:8,_/binary>>, S0) ->
    i93_eor(F_m_v, S0);
exec_4(<<201:8,F_m_v:8,_/binary>>, S0) ->
    i94_cmp(F_m_v, S0);
exec_4(<<197:8,F_m_v:8,_/binary>>, S0) ->
    i95_cmp(F_m_v, S0);
exec_4(<<213:8,F_m_v:8,_/binary>>, S0) ->
    i96_cmp(F_m_v, S0);
exec_4(<<205:8,F_m_v:16/little,_/binary>>, S0) ->
    i97_cmp(F_m_v, S0);
exec_4(<<221:8,F_m_v:16/little,_/binary>>, S0) ->
    i98_cmp(F_m_v, S0);
exec_4(<<217:8,F_m_v:16/little,_/binary>>, S0) ->
    i99_cmp(F_m_v, S0);
exec_4(<<193:8,F_m_v:8,_/binary>>, S0) ->
    i100_cmp(F_m_v, S0);
exec_4(<<209:8,F_m_v:8,_/binary>>, S0) ->
    i101_cmp(F_m_v, S0);
exec_4(<<224:8,F_m_v:8,_/binary>>, S0) ->
    i102_cpx(F_m_v, S0);
exec_4(<<228:8,F_m_v:8,_/binary>>, S0) ->
    i103_cpx(F_m_v, S0);
exec_4(<<236:8,F_m_v:16/little,_/binary>>, S0) ->
    i104_cpx(F_m_v, S0);
exec_4(<<192:8,F_m_v:8,_/binary>>, S0) ->
    i105_cpy(F_m_v, S0);
exec_4(<<196:8,F_m_v:8,_/binary>>, S0) ->
    i106_cpy(F_m_v, S0);
exec_4(<<204:8,F_m_v:16/little,_/binary>>, S0) ->
    i107_cpy(F_m_v, S0);
exec_4(<<10:8,_/binary>>, S0) ->
    i108_asl(S0);
exec_4(<<6:8,F_m_v:8,_/binary>>, S0) ->
    i109_asl(F_m_v, S0);
exec_4(<<22:8,F_m_v:8,_/binary>>, S0) ->
    i110_asl(F_m_v, S0);
exec_4(<<14:8,F_m_v:16/little,_/binary>>, S0) ->
    i111_asl(F_m_v, S0);
exec_4(<<30:8,F_m_v:16/little,_/binary>>, S0) ->
    i112_asl(F_m_v, S0);
exec_4(<<74:8,_/binary>>, S0) ->
    i113_lsr(S0);
exec_4(<<70:8,F_m_v:8,_/binary>>, S0) ->
    i114_lsr(F_m_v, S0);
exec_4(<<86:8,F_m_v:8,_/binary>>, S0) ->
    i115_lsr(F_m_v, S0);
exec_4(<<78:8,F_m_v:16/little,_/binary>>, S0) ->
    i116_lsr(F_m_v, S0);
exec_4(<<94:8,F_m_v:16/little,_/binary>>, S0) ->
    i117_lsr(F_m_v, S0);
exec_4(<<42:8,_/binary>>, S0) ->
    i118_rol(S0);
exec_4(<<38:8,F_m_v:8,_/binary>>, S0) ->
    i119_rol(F_m_v, S0);
exec_4(<<54:8,F_m_v:8,_/binary>>, S0) ->
    i120_rol(F_m_v, S0);
exec_4(B, S) ->
    exec_5(B, S).
exec_5(<<46:8,F_m_v:16/little,_/binary>>, S0) ->
    i121_rol(F_m_v, S0);
exec_5(<<62:8,F_m_v:16/little,_/binary>>, S0) ->
    i122_rol(F_m_v, S0);
exec_5(<<106:8,_/binary>>, S0) ->
    i123_ror(S0);
exec_5(<<102:8,F_m_v:8,_/binary>>, S0) ->
    i124_ror(F_m_v, S0);
exec_5(<<118:8,F_m_v:8,_/binary>>, S0) ->
    i125_ror(F_m_v, S0);
exec_5(<<110:8,F_m_v:16/little,_/binary>>, S0) ->
    i126_ror(F_m_v, S0);
exec_5(<<126:8,F_m_v:16/little,_/binary>>, S0) ->
    i127_ror(F_m_v, S0);
exec_5(<<36:8,F_m_v:8,_/binary>>, S0) ->
    i128_bit(F_m_v, S0);
exec_5(<<44:8,F_m_v:16/little,_/binary>>, S0) ->
    i129_bit(F_m_v, S0);
exec_5(<<16:8,F_m_v:8/signed,_/binary>>, S0) ->
    i130_bpl(F_m_v, S0);
exec_5(<<48:8,F_m_v:8/signed,_/binary>>, S0) ->
    i131_bmi(F_m_v, S0);
exec_5(<<80:8,F_m_v:8/signed,_/binary>>, S0) ->
    i132_bvc(F_m_v, S0);
exec_5(<<112:8,F_m_v:8/signed,_/binary>>, S0) ->
    i133_bvs(F_m_v, S0);
exec_5(<<144:8,F_m_v:8/signed,_/binary>>, S0) ->
    i134_bcc(F_m_v, S0);
exec_5(<<176:8,F_m_v:8/signed,_/binary>>, S0) ->
    i135_bcs(F_m_v, S0);
exec_5(<<208:8,F_m_v:8/signed,_/binary>>, S0) ->
    i136_bne(F_m_v, S0);
exec_5(<<240:8,F_m_v:8/signed,_/binary>>, S0) ->
    i137_beq(F_m_v, S0);
exec_5(<<76:8,F_m_v:16/little,_/binary>>, S0) ->
    i138_jmp(F_m_v, S0);
exec_5(<<108:8,F_m_v:16/little,_/binary>>, S0) ->
    i139_jmp(F_m_v, S0);
exec_5(<<32:8,F_m_v:16/little,_/binary>>, S0) ->
    i140_jsr(F_m_v, S0);
exec_5(<<96:8,_/binary>>, S0) ->
    i141_rts(S0);
exec_5(<<64:8,_/binary>>, S0) ->
    i142_rti(S0);
exec_5(<<24:8,_/binary>>, S0) ->
    i143_clc(S0);
exec_5(<<56:8,_/binary>>, S0) ->
    i144_sec(S0);
exec_5(<<88:8,_/binary>>, S0) ->
    i145_cli(S0);
exec_5(<<120:8,_/binary>>, S0) ->
    i146_sei(S0);
exec_5(<<184:8,_/binary>>, S0) ->
    i147_clv(S0);
exec_5(<<216:8,_/binary>>, S0) ->
    i148_cld(S0);
exec_5(<<248:8,_/binary>>, S0) ->
    i149_sed(S0);
exec_5(<<234:8,_/binary>>, S0) ->
    i150_nop(S0);
exec_5(B, S) ->
    exec_6(B, S).
exec_6(<<0:8,_/binary>>, S0) ->
    i151_brk(S0);
exec_6(B, S) ->
    illegal.
i1_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    S3 = S2#s{a = V1 band 255},
    V4 = S3#s.a,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i2_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = V3 band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i3_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = V3 band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i4_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = V3 band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i5_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = V4 band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i6_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = V4 band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i7_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    {V9, S10} = rd8(V7, S8),
    S11 = S10#s{a = V9 band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i8_lda(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    {V9, S10} = rd8(V6, S8),
    S11 = S10#s{a = V9 band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i9_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    S3 = S2#s{x = V1 band 255},
    V4 = S3#s.x,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i10_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{x = V3 band 255},
    V6 = S5#s.x,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i11_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.y) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{x = V3 band 255},
    V6 = S5#s.x,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i12_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{x = V3 band 255},
    V6 = S5#s.x,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i13_ldx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{x = V4 band 255},
    V7 = S6#s.x,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i14_ldy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    S3 = S2#s{y = V1 band 255},
    V4 = S3#s.y,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i15_ldy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{y = V3 band 255},
    V6 = S5#s.y,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i16_ldy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{y = V3 band 255},
    V6 = S5#s.y,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i17_ldy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{y = V3 band 255},
    V6 = S5#s.y,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i18_ldy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{y = V4 band 255},
    V7 = S6#s.y,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i19_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = wr8(V1, S2#s.a, S2),
    {ok, S3}.
i20_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = wr8(V1, S2#s.a, S2),
    {ok, S3}.
i21_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = wr8(V1, S2#s.a, S2),
    {ok, S3}.
i22_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    S3 = wr8(V1, S2#s.a, S2),
    {ok, S3}.
i23_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    S2 = S#s{cycles = S#s.cycles + 5},
    S3 = wr8(V1, S2#s.a, S2),
    {ok, S3}.
i24_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    S9 = wr8(V7, S8#s.a, S8),
    {ok, S9}.
i25_sta(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    S7 = S5#s{cycles = S5#s.cycles + 6},
    S8 = wr8(V6, S7#s.a, S7),
    {ok, S8}.
i26_stx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = wr8(V1, S2#s.x, S2),
    {ok, S3}.
i27_stx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.y) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = wr8(V1, S2#s.x, S2),
    {ok, S3}.
i28_stx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = wr8(V1, S2#s.x, S2),
    {ok, S3}.
i29_sty(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = wr8(V1, S2#s.y, S2),
    {ok, S3}.
i30_sty(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = wr8(V1, S2#s.y, S2),
    {ok, S3}.
i31_sty(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    S3 = wr8(V1, S2#s.y, S2),
    {ok, S3}.
i32_tax(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{x = S1#s.a band 255},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i33_txa(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{a = S1#s.x band 255},
    V3 = S2#s.a,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i34_tay(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{y = S1#s.a band 255},
    V3 = S2#s.y,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i35_tya(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{a = S1#s.y band 255},
    V3 = S2#s.a,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i36_tsx(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{x = S1#s.sp band 255},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i37_txs(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{sp = S1#s.x band 255},
    {ok, S2}.
i38_pha(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 3},
    V2 = S1#s.a,
    V3 = 256 + S1#s.sp,
    S4 = wr8(V3, V2, S1),
    S5 = S4#s{sp = (S4#s.sp - 1) band 255 band 255},
    {ok, S5}.
i39_pla(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.sp + 1) band 255 band 255},
    V3 = 256 + S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{a = V4 band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i40_php(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 3},
    V2 = S1#s.p bor 48,
    V3 = 256 + S1#s.sp,
    S4 = wr8(V3, V2, S1),
    S5 = S4#s{sp = (S4#s.sp - 1) band 255 band 255},
    {ok, S5}.
i41_plp(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    S2 = S1#s{sp = (S1#s.sp + 1) band 255 band 255},
    V3 = 256 + S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{p = V4 band 207 band 255},
    {ok, S6}.
i42_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = S2#s.a + V1 + (S2#s.p bsr 0) band 1,
    {V27} =
        case (S2#s.p bsr 3) band 1 =:= 1 of
            true ->
                V4 = S2#s.a band 15 + V1 band 15 + (S2#s.p bsr 0) band 1,
                {V6, V7} =
                    case V4 > 9 of
                        true ->
                            V5 = (V4 + 6) band 15 + 16,
                            {S2, V5};
                        false ->
                            {S2, V4}
                    end,
                V8 = V6#s.a band 240 + V1 band 240 + V7,
                S9 =
                    V6#s{p = V6#s.p band 127
                             bor
                             ((V8 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{p = S9#s.p band 253
                             bor
                             (b2i(V3 band 255 =:= 0) band 1 bsl 1)},
                V11 = S10#s.a,
                S12 =
                    S10#s{p = S10#s.p band 191
                              bor
                              (b2i((V11 bxor V8) band (V1 bxor V8) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V14, V15} =
                    case V8 > 159 of
                        true ->
                            V13 = V8 + 96,
                            {S12, V13};
                        false ->
                            {S12, V8}
                    end,
                S16 =
                    V14#s{p = V14#s.p band 254
                              bor
                              (b2i(V15 > 255) band 1 bsl 0)},
                S17 = S16#s{a = V15 band 255 band 255},
                {S17};
            false ->
                V18 = S2#s.a,
                S19 =
                    S2#s{p = S2#s.p band 191
                             bor
                             (b2i((V18 bxor V3) band (V1 bxor V3) band 128
                                  =/=
                                  0)
                              band
                              1
                              bsl
                              6)},
                S20 =
                    S19#s{p = S19#s.p band 254
                              bor
                              (b2i(V3 > 255) band 1 bsl 0)},
                S21 = S20#s{a = V3 band 255 band 255},
                V22 = S21#s.a,
                S23 =
                    S21#s{p = S21#s.p band 127
                              bor
                              ((V22 bsr 7) band 1 band 1 bsl 7)},
                {V24, V25} =
                    case V22 =:= 0 of
                        true ->
                            {S23, 1};
                        false ->
                            {S23, 0}
                    end,
                S26 = V24#s{p = V24#s.p band 253 bor (V25 band 1 bsl 1)},
                {S26}
        end,
    {ok, V27}.
i43_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    V5 = S4#s.a + V3 + (S4#s.p bsr 0) band 1,
    {V29} =
        case (S4#s.p bsr 3) band 1 =:= 1 of
            true ->
                V6 = S4#s.a band 15 + V3 band 15 + (S4#s.p bsr 0) band 1,
                {V8, V9} =
                    case V6 > 9 of
                        true ->
                            V7 = (V6 + 6) band 15 + 16,
                            {S4, V7};
                        false ->
                            {S4, V6}
                    end,
                V10 = V8#s.a band 240 + V3 band 240 + V9,
                S11 =
                    V8#s{p = V8#s.p band 127
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 7)},
                S12 =
                    S11#s{p = S11#s.p band 253
                              bor
                              (b2i(V5 band 255 =:= 0) band 1 bsl 1)},
                V13 = S12#s.a,
                S14 =
                    S12#s{p = S12#s.p band 191
                              bor
                              (b2i((V13 bxor V10) band (V3 bxor V10) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V16, V17} =
                    case V10 > 159 of
                        true ->
                            V15 = V10 + 96,
                            {S14, V15};
                        false ->
                            {S14, V10}
                    end,
                S18 =
                    V16#s{p = V16#s.p band 254
                              bor
                              (b2i(V17 > 255) band 1 bsl 0)},
                S19 = S18#s{a = V17 band 255 band 255},
                {S19};
            false ->
                V20 = S4#s.a,
                S21 =
                    S4#s{p = S4#s.p band 191
                             bor
                             (b2i((V20 bxor V5) band (V3 bxor V5) band 128
                                  =/=
                                  0)
                              band
                              1
                              bsl
                              6)},
                S22 =
                    S21#s{p = S21#s.p band 254
                              bor
                              (b2i(V5 > 255) band 1 bsl 0)},
                S23 = S22#s{a = V5 band 255 band 255},
                V24 = S23#s.a,
                S25 =
                    S23#s{p = S23#s.p band 127
                              bor
                              ((V24 bsr 7) band 1 band 1 bsl 7)},
                {V26, V27} =
                    case V24 =:= 0 of
                        true ->
                            {S25, 1};
                        false ->
                            {S25, 0}
                    end,
                S28 = V26#s{p = V26#s.p band 253 bor (V27 band 1 bsl 1)},
                {S28}
        end,
    {ok, V29}.
i44_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    V5 = S4#s.a + V3 + (S4#s.p bsr 0) band 1,
    {V29} =
        case (S4#s.p bsr 3) band 1 =:= 1 of
            true ->
                V6 = S4#s.a band 15 + V3 band 15 + (S4#s.p bsr 0) band 1,
                {V8, V9} =
                    case V6 > 9 of
                        true ->
                            V7 = (V6 + 6) band 15 + 16,
                            {S4, V7};
                        false ->
                            {S4, V6}
                    end,
                V10 = V8#s.a band 240 + V3 band 240 + V9,
                S11 =
                    V8#s{p = V8#s.p band 127
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 7)},
                S12 =
                    S11#s{p = S11#s.p band 253
                              bor
                              (b2i(V5 band 255 =:= 0) band 1 bsl 1)},
                V13 = S12#s.a,
                S14 =
                    S12#s{p = S12#s.p band 191
                              bor
                              (b2i((V13 bxor V10) band (V3 bxor V10) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V16, V17} =
                    case V10 > 159 of
                        true ->
                            V15 = V10 + 96,
                            {S14, V15};
                        false ->
                            {S14, V10}
                    end,
                S18 =
                    V16#s{p = V16#s.p band 254
                              bor
                              (b2i(V17 > 255) band 1 bsl 0)},
                S19 = S18#s{a = V17 band 255 band 255},
                {S19};
            false ->
                V20 = S4#s.a,
                S21 =
                    S4#s{p = S4#s.p band 191
                             bor
                             (b2i((V20 bxor V5) band (V3 bxor V5) band 128
                                  =/=
                                  0)
                              band
                              1
                              bsl
                              6)},
                S22 =
                    S21#s{p = S21#s.p band 254
                              bor
                              (b2i(V5 > 255) band 1 bsl 0)},
                S23 = S22#s{a = V5 band 255 band 255},
                V24 = S23#s.a,
                S25 =
                    S23#s{p = S23#s.p band 127
                              bor
                              ((V24 bsr 7) band 1 band 1 bsl 7)},
                {V26, V27} =
                    case V24 =:= 0 of
                        true ->
                            {S25, 1};
                        false ->
                            {S25, 0}
                    end,
                S28 = V26#s{p = V26#s.p band 253 bor (V27 band 1 bsl 1)},
                {S28}
        end,
    {ok, V29}.
i45_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    V5 = S4#s.a + V3 + (S4#s.p bsr 0) band 1,
    {V29} =
        case (S4#s.p bsr 3) band 1 =:= 1 of
            true ->
                V6 = S4#s.a band 15 + V3 band 15 + (S4#s.p bsr 0) band 1,
                {V8, V9} =
                    case V6 > 9 of
                        true ->
                            V7 = (V6 + 6) band 15 + 16,
                            {S4, V7};
                        false ->
                            {S4, V6}
                    end,
                V10 = V8#s.a band 240 + V3 band 240 + V9,
                S11 =
                    V8#s{p = V8#s.p band 127
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 7)},
                S12 =
                    S11#s{p = S11#s.p band 253
                              bor
                              (b2i(V5 band 255 =:= 0) band 1 bsl 1)},
                V13 = S12#s.a,
                S14 =
                    S12#s{p = S12#s.p band 191
                              bor
                              (b2i((V13 bxor V10) band (V3 bxor V10) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V16, V17} =
                    case V10 > 159 of
                        true ->
                            V15 = V10 + 96,
                            {S14, V15};
                        false ->
                            {S14, V10}
                    end,
                S18 =
                    V16#s{p = V16#s.p band 254
                              bor
                              (b2i(V17 > 255) band 1 bsl 0)},
                S19 = S18#s{a = V17 band 255 band 255},
                {S19};
            false ->
                V20 = S4#s.a,
                S21 =
                    S4#s{p = S4#s.p band 191
                             bor
                             (b2i((V20 bxor V5) band (V3 bxor V5) band 128
                                  =/=
                                  0)
                              band
                              1
                              bsl
                              6)},
                S22 =
                    S21#s{p = S21#s.p band 254
                              bor
                              (b2i(V5 > 255) band 1 bsl 0)},
                S23 = S22#s{a = V5 band 255 band 255},
                V24 = S23#s.a,
                S25 =
                    S23#s{p = S23#s.p band 127
                              bor
                              ((V24 bsr 7) band 1 band 1 bsl 7)},
                {V26, V27} =
                    case V24 =:= 0 of
                        true ->
                            {S25, 1};
                        false ->
                            {S25, 0}
                    end,
                S28 = V26#s{p = V26#s.p band 253 bor (V27 band 1 bsl 1)},
                {S28}
        end,
    {ok, V29}.
i46_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    V6 = S5#s.a + V4 + (S5#s.p bsr 0) band 1,
    {V30} =
        case (S5#s.p bsr 3) band 1 =:= 1 of
            true ->
                V7 = S5#s.a band 15 + V4 band 15 + (S5#s.p bsr 0) band 1,
                {V9, V10} =
                    case V7 > 9 of
                        true ->
                            V8 = (V7 + 6) band 15 + 16,
                            {S5, V8};
                        false ->
                            {S5, V7}
                    end,
                V11 = V9#s.a band 240 + V4 band 240 + V10,
                S12 =
                    V9#s{p = V9#s.p band 127
                             bor
                             ((V11 bsr 7) band 1 band 1 bsl 7)},
                S13 =
                    S12#s{p = S12#s.p band 253
                              bor
                              (b2i(V6 band 255 =:= 0) band 1 bsl 1)},
                V14 = S13#s.a,
                S15 =
                    S13#s{p = S13#s.p band 191
                              bor
                              (b2i((V14 bxor V11) band (V4 bxor V11) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V17, V18} =
                    case V11 > 159 of
                        true ->
                            V16 = V11 + 96,
                            {S15, V16};
                        false ->
                            {S15, V11}
                    end,
                S19 =
                    V17#s{p = V17#s.p band 254
                              bor
                              (b2i(V18 > 255) band 1 bsl 0)},
                S20 = S19#s{a = V18 band 255 band 255},
                {S20};
            false ->
                V21 = S5#s.a,
                S22 =
                    S5#s{p = S5#s.p band 191
                             bor
                             (b2i((V21 bxor V6) band (V4 bxor V6) band 128
                                  =/=
                                  0)
                              band
                              1
                              bsl
                              6)},
                S23 =
                    S22#s{p = S22#s.p band 254
                              bor
                              (b2i(V6 > 255) band 1 bsl 0)},
                S24 = S23#s{a = V6 band 255 band 255},
                V25 = S24#s.a,
                S26 =
                    S24#s{p = S24#s.p band 127
                              bor
                              ((V25 bsr 7) band 1 band 1 bsl 7)},
                {V27, V28} =
                    case V25 =:= 0 of
                        true ->
                            {S26, 1};
                        false ->
                            {S26, 0}
                    end,
                S29 = V27#s{p = V27#s.p band 253 bor (V28 band 1 bsl 1)},
                {S29}
        end,
    {ok, V30}.
i47_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    V6 = S5#s.a + V4 + (S5#s.p bsr 0) band 1,
    {V30} =
        case (S5#s.p bsr 3) band 1 =:= 1 of
            true ->
                V7 = S5#s.a band 15 + V4 band 15 + (S5#s.p bsr 0) band 1,
                {V9, V10} =
                    case V7 > 9 of
                        true ->
                            V8 = (V7 + 6) band 15 + 16,
                            {S5, V8};
                        false ->
                            {S5, V7}
                    end,
                V11 = V9#s.a band 240 + V4 band 240 + V10,
                S12 =
                    V9#s{p = V9#s.p band 127
                             bor
                             ((V11 bsr 7) band 1 band 1 bsl 7)},
                S13 =
                    S12#s{p = S12#s.p band 253
                              bor
                              (b2i(V6 band 255 =:= 0) band 1 bsl 1)},
                V14 = S13#s.a,
                S15 =
                    S13#s{p = S13#s.p band 191
                              bor
                              (b2i((V14 bxor V11) band (V4 bxor V11) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V17, V18} =
                    case V11 > 159 of
                        true ->
                            V16 = V11 + 96,
                            {S15, V16};
                        false ->
                            {S15, V11}
                    end,
                S19 =
                    V17#s{p = V17#s.p band 254
                              bor
                              (b2i(V18 > 255) band 1 bsl 0)},
                S20 = S19#s{a = V18 band 255 band 255},
                {S20};
            false ->
                V21 = S5#s.a,
                S22 =
                    S5#s{p = S5#s.p band 191
                             bor
                             (b2i((V21 bxor V6) band (V4 bxor V6) band 128
                                  =/=
                                  0)
                              band
                              1
                              bsl
                              6)},
                S23 =
                    S22#s{p = S22#s.p band 254
                              bor
                              (b2i(V6 > 255) band 1 bsl 0)},
                S24 = S23#s{a = V6 band 255 band 255},
                V25 = S24#s.a,
                S26 =
                    S24#s{p = S24#s.p band 127
                              bor
                              ((V25 bsr 7) band 1 band 1 bsl 7)},
                {V27, V28} =
                    case V25 =:= 0 of
                        true ->
                            {S26, 1};
                        false ->
                            {S26, 0}
                    end,
                S29 = V27#s{p = V27#s.p band 253 bor (V28 band 1 bsl 1)},
                {S29}
        end,
    {ok, V30}.
i48_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    {V9, S10} = rd8(V7, S8),
    V11 = S10#s.a + V9 + (S10#s.p bsr 0) band 1,
    {V35} =
        case (S10#s.p bsr 3) band 1 =:= 1 of
            true ->
                V12 = S10#s.a band 15 + V9 band 15 + (S10#s.p bsr 0) band 1,
                {V14, V15} =
                    case V12 > 9 of
                        true ->
                            V13 = (V12 + 6) band 15 + 16,
                            {S10, V13};
                        false ->
                            {S10, V12}
                    end,
                V16 = V14#s.a band 240 + V9 band 240 + V15,
                S17 =
                    V14#s{p = V14#s.p band 127
                              bor
                              ((V16 bsr 7) band 1 band 1 bsl 7)},
                S18 =
                    S17#s{p = S17#s.p band 253
                              bor
                              (b2i(V11 band 255 =:= 0) band 1 bsl 1)},
                V19 = S18#s.a,
                S20 =
                    S18#s{p = S18#s.p band 191
                              bor
                              (b2i((V19 bxor V16) band (V9 bxor V16) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V22, V23} =
                    case V16 > 159 of
                        true ->
                            V21 = V16 + 96,
                            {S20, V21};
                        false ->
                            {S20, V16}
                    end,
                S24 =
                    V22#s{p = V22#s.p band 254
                              bor
                              (b2i(V23 > 255) band 1 bsl 0)},
                S25 = S24#s{a = V23 band 255 band 255},
                {S25};
            false ->
                V26 = S10#s.a,
                S27 =
                    S10#s{p = S10#s.p band 191
                              bor
                              (b2i((V26 bxor V11) band (V9 bxor V11) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                S28 =
                    S27#s{p = S27#s.p band 254
                              bor
                              (b2i(V11 > 255) band 1 bsl 0)},
                S29 = S28#s{a = V11 band 255 band 255},
                V30 = S29#s.a,
                S31 =
                    S29#s{p = S29#s.p band 127
                              bor
                              ((V30 bsr 7) band 1 band 1 bsl 7)},
                {V32, V33} =
                    case V30 =:= 0 of
                        true ->
                            {S31, 1};
                        false ->
                            {S31, 0}
                    end,
                S34 = V32#s{p = V32#s.p band 253 bor (V33 band 1 bsl 1)},
                {S34}
        end,
    {ok, V35}.
i49_adc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    {V9, S10} = rd8(V6, S8),
    V11 = S10#s.a + V9 + (S10#s.p bsr 0) band 1,
    {V35} =
        case (S10#s.p bsr 3) band 1 =:= 1 of
            true ->
                V12 = S10#s.a band 15 + V9 band 15 + (S10#s.p bsr 0) band 1,
                {V14, V15} =
                    case V12 > 9 of
                        true ->
                            V13 = (V12 + 6) band 15 + 16,
                            {S10, V13};
                        false ->
                            {S10, V12}
                    end,
                V16 = V14#s.a band 240 + V9 band 240 + V15,
                S17 =
                    V14#s{p = V14#s.p band 127
                              bor
                              ((V16 bsr 7) band 1 band 1 bsl 7)},
                S18 =
                    S17#s{p = S17#s.p band 253
                              bor
                              (b2i(V11 band 255 =:= 0) band 1 bsl 1)},
                V19 = S18#s.a,
                S20 =
                    S18#s{p = S18#s.p band 191
                              bor
                              (b2i((V19 bxor V16) band (V9 bxor V16) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                {V22, V23} =
                    case V16 > 159 of
                        true ->
                            V21 = V16 + 96,
                            {S20, V21};
                        false ->
                            {S20, V16}
                    end,
                S24 =
                    V22#s{p = V22#s.p band 254
                              bor
                              (b2i(V23 > 255) band 1 bsl 0)},
                S25 = S24#s{a = V23 band 255 band 255},
                {S25};
            false ->
                V26 = S10#s.a,
                S27 =
                    S10#s{p = S10#s.p band 191
                              bor
                              (b2i((V26 bxor V11) band (V9 bxor V11) band 128
                                   =/=
                                   0)
                               band
                               1
                               bsl
                               6)},
                S28 =
                    S27#s{p = S27#s.p band 254
                              bor
                              (b2i(V11 > 255) band 1 bsl 0)},
                S29 = S28#s{a = V11 band 255 band 255},
                V30 = S29#s.a,
                S31 =
                    S29#s{p = S29#s.p band 127
                              bor
                              ((V30 bsr 7) band 1 band 1 bsl 7)},
                {V32, V33} =
                    case V30 =:= 0 of
                        true ->
                            {S31, 1};
                        false ->
                            {S31, 0}
                    end,
                S34 = V32#s{p = V32#s.p band 253 bor (V33 band 1 bsl 1)},
                {S34}
        end,
    {ok, V35}.
i50_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = S2#s.a - V1 - (1 - (S2#s.p bsr 0) band 1),
    {V12, V13} =
        case (S2#s.p bsr 3) band 1 =:= 1 of
            true ->
                V4 = S2#s.a band 15 - V1 band 15 - (1 - (S2#s.p bsr 0) band 1),
                {V6, V7} =
                    case V4 < 0 of
                        true ->
                            V5 = (V4 - 6) band 15 - 16,
                            {S2, V5};
                        false ->
                            {S2, V4}
                    end,
                V8 = V6#s.a band 240 - V1 band 240 + V7,
                {V10, V11} =
                    case V8 < 0 of
                        true ->
                            V9 = V8 - 96,
                            {V6, V9};
                        false ->
                            {V6, V8}
                    end,
                {V10, V11};
            false ->
                {S2, V3}
        end,
    V14 = V12#s.a,
    S15 =
        V12#s{p = V12#s.p band 191
                  bor
                  (b2i((V14 bxor V1) band (V14 bxor V3) band 128 =/= 0) band 1
                   bsl
                   6)},
    S16 = S15#s{p = S15#s.p band 254 bor (b2i(V3 >= 0) band 1 bsl 0)},
    V17 = V3 band 255,
    S18 = S16#s{p = S16#s.p band 127 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{p = V19#s.p band 253 bor (V20 band 1 bsl 1)},
    S22 = S21#s{a = V13 band 255 band 255},
    {ok, S22}.
i51_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    V5 = S4#s.a - V3 - (1 - (S4#s.p bsr 0) band 1),
    {V14, V15} =
        case (S4#s.p bsr 3) band 1 =:= 1 of
            true ->
                V6 = S4#s.a band 15 - V3 band 15 - (1 - (S4#s.p bsr 0) band 1),
                {V8, V9} =
                    case V6 < 0 of
                        true ->
                            V7 = (V6 - 6) band 15 - 16,
                            {S4, V7};
                        false ->
                            {S4, V6}
                    end,
                V10 = V8#s.a band 240 - V3 band 240 + V9,
                {V12, V13} =
                    case V10 < 0 of
                        true ->
                            V11 = V10 - 96,
                            {V8, V11};
                        false ->
                            {V8, V10}
                    end,
                {V12, V13};
            false ->
                {S4, V5}
        end,
    V16 = V14#s.a,
    S17 =
        V14#s{p = V14#s.p band 191
                  bor
                  (b2i((V16 bxor V3) band (V16 bxor V5) band 128 =/= 0) band 1
                   bsl
                   6)},
    S18 = S17#s{p = S17#s.p band 254 bor (b2i(V5 >= 0) band 1 bsl 0)},
    V19 = V5 band 255,
    S20 = S18#s{p = S18#s.p band 127 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{p = V21#s.p band 253 bor (V22 band 1 bsl 1)},
    S24 = S23#s{a = V15 band 255 band 255},
    {ok, S24}.
i52_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    V5 = S4#s.a - V3 - (1 - (S4#s.p bsr 0) band 1),
    {V14, V15} =
        case (S4#s.p bsr 3) band 1 =:= 1 of
            true ->
                V6 = S4#s.a band 15 - V3 band 15 - (1 - (S4#s.p bsr 0) band 1),
                {V8, V9} =
                    case V6 < 0 of
                        true ->
                            V7 = (V6 - 6) band 15 - 16,
                            {S4, V7};
                        false ->
                            {S4, V6}
                    end,
                V10 = V8#s.a band 240 - V3 band 240 + V9,
                {V12, V13} =
                    case V10 < 0 of
                        true ->
                            V11 = V10 - 96,
                            {V8, V11};
                        false ->
                            {V8, V10}
                    end,
                {V12, V13};
            false ->
                {S4, V5}
        end,
    V16 = V14#s.a,
    S17 =
        V14#s{p = V14#s.p band 191
                  bor
                  (b2i((V16 bxor V3) band (V16 bxor V5) band 128 =/= 0) band 1
                   bsl
                   6)},
    S18 = S17#s{p = S17#s.p band 254 bor (b2i(V5 >= 0) band 1 bsl 0)},
    V19 = V5 band 255,
    S20 = S18#s{p = S18#s.p band 127 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{p = V21#s.p band 253 bor (V22 band 1 bsl 1)},
    S24 = S23#s{a = V15 band 255 band 255},
    {ok, S24}.
i53_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    V5 = S4#s.a - V3 - (1 - (S4#s.p bsr 0) band 1),
    {V14, V15} =
        case (S4#s.p bsr 3) band 1 =:= 1 of
            true ->
                V6 = S4#s.a band 15 - V3 band 15 - (1 - (S4#s.p bsr 0) band 1),
                {V8, V9} =
                    case V6 < 0 of
                        true ->
                            V7 = (V6 - 6) band 15 - 16,
                            {S4, V7};
                        false ->
                            {S4, V6}
                    end,
                V10 = V8#s.a band 240 - V3 band 240 + V9,
                {V12, V13} =
                    case V10 < 0 of
                        true ->
                            V11 = V10 - 96,
                            {V8, V11};
                        false ->
                            {V8, V10}
                    end,
                {V12, V13};
            false ->
                {S4, V5}
        end,
    V16 = V14#s.a,
    S17 =
        V14#s{p = V14#s.p band 191
                  bor
                  (b2i((V16 bxor V3) band (V16 bxor V5) band 128 =/= 0) band 1
                   bsl
                   6)},
    S18 = S17#s{p = S17#s.p band 254 bor (b2i(V5 >= 0) band 1 bsl 0)},
    V19 = V5 band 255,
    S20 = S18#s{p = S18#s.p band 127 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{p = V21#s.p band 253 bor (V22 band 1 bsl 1)},
    S24 = S23#s{a = V15 band 255 band 255},
    {ok, S24}.
i54_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    V6 = S5#s.a - V4 - (1 - (S5#s.p bsr 0) band 1),
    {V15, V16} =
        case (S5#s.p bsr 3) band 1 =:= 1 of
            true ->
                V7 = S5#s.a band 15 - V4 band 15 - (1 - (S5#s.p bsr 0) band 1),
                {V9, V10} =
                    case V7 < 0 of
                        true ->
                            V8 = (V7 - 6) band 15 - 16,
                            {S5, V8};
                        false ->
                            {S5, V7}
                    end,
                V11 = V9#s.a band 240 - V4 band 240 + V10,
                {V13, V14} =
                    case V11 < 0 of
                        true ->
                            V12 = V11 - 96,
                            {V9, V12};
                        false ->
                            {V9, V11}
                    end,
                {V13, V14};
            false ->
                {S5, V6}
        end,
    V17 = V15#s.a,
    S18 =
        V15#s{p = V15#s.p band 191
                  bor
                  (b2i((V17 bxor V4) band (V17 bxor V6) band 128 =/= 0) band 1
                   bsl
                   6)},
    S19 = S18#s{p = S18#s.p band 254 bor (b2i(V6 >= 0) band 1 bsl 0)},
    V20 = V6 band 255,
    S21 = S19#s{p = S19#s.p band 127 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{p = V22#s.p band 253 bor (V23 band 1 bsl 1)},
    S25 = S24#s{a = V16 band 255 band 255},
    {ok, S25}.
i55_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    V6 = S5#s.a - V4 - (1 - (S5#s.p bsr 0) band 1),
    {V15, V16} =
        case (S5#s.p bsr 3) band 1 =:= 1 of
            true ->
                V7 = S5#s.a band 15 - V4 band 15 - (1 - (S5#s.p bsr 0) band 1),
                {V9, V10} =
                    case V7 < 0 of
                        true ->
                            V8 = (V7 - 6) band 15 - 16,
                            {S5, V8};
                        false ->
                            {S5, V7}
                    end,
                V11 = V9#s.a band 240 - V4 band 240 + V10,
                {V13, V14} =
                    case V11 < 0 of
                        true ->
                            V12 = V11 - 96,
                            {V9, V12};
                        false ->
                            {V9, V11}
                    end,
                {V13, V14};
            false ->
                {S5, V6}
        end,
    V17 = V15#s.a,
    S18 =
        V15#s{p = V15#s.p band 191
                  bor
                  (b2i((V17 bxor V4) band (V17 bxor V6) band 128 =/= 0) band 1
                   bsl
                   6)},
    S19 = S18#s{p = S18#s.p band 254 bor (b2i(V6 >= 0) band 1 bsl 0)},
    V20 = V6 band 255,
    S21 = S19#s{p = S19#s.p band 127 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{p = V22#s.p band 253 bor (V23 band 1 bsl 1)},
    S25 = S24#s{a = V16 band 255 band 255},
    {ok, S25}.
i56_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    {V9, S10} = rd8(V7, S8),
    V11 = S10#s.a - V9 - (1 - (S10#s.p bsr 0) band 1),
    {V20, V21} =
        case (S10#s.p bsr 3) band 1 =:= 1 of
            true ->
                V12 =
                    S10#s.a band 15 - V9 band 15
                    -
                    (1 - (S10#s.p bsr 0) band 1),
                {V14, V15} =
                    case V12 < 0 of
                        true ->
                            V13 = (V12 - 6) band 15 - 16,
                            {S10, V13};
                        false ->
                            {S10, V12}
                    end,
                V16 = V14#s.a band 240 - V9 band 240 + V15,
                {V18, V19} =
                    case V16 < 0 of
                        true ->
                            V17 = V16 - 96,
                            {V14, V17};
                        false ->
                            {V14, V16}
                    end,
                {V18, V19};
            false ->
                {S10, V11}
        end,
    V22 = V20#s.a,
    S23 =
        V20#s{p = V20#s.p band 191
                  bor
                  (b2i((V22 bxor V9) band (V22 bxor V11) band 128 =/= 0)
                   band
                   1
                   bsl
                   6)},
    S24 = S23#s{p = S23#s.p band 254 bor (b2i(V11 >= 0) band 1 bsl 0)},
    V25 = V11 band 255,
    S26 = S24#s{p = S24#s.p band 127 bor ((V25 bsr 7) band 1 band 1 bsl 7)},
    {V27, V28} =
        case V25 =:= 0 of
            true ->
                {S26, 1};
            false ->
                {S26, 0}
        end,
    S29 = V27#s{p = V27#s.p band 253 bor (V28 band 1 bsl 1)},
    S30 = S29#s{a = V21 band 255 band 255},
    {ok, S30}.
i57_sbc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    {V9, S10} = rd8(V6, S8),
    V11 = S10#s.a - V9 - (1 - (S10#s.p bsr 0) band 1),
    {V20, V21} =
        case (S10#s.p bsr 3) band 1 =:= 1 of
            true ->
                V12 =
                    S10#s.a band 15 - V9 band 15
                    -
                    (1 - (S10#s.p bsr 0) band 1),
                {V14, V15} =
                    case V12 < 0 of
                        true ->
                            V13 = (V12 - 6) band 15 - 16,
                            {S10, V13};
                        false ->
                            {S10, V12}
                    end,
                V16 = V14#s.a band 240 - V9 band 240 + V15,
                {V18, V19} =
                    case V16 < 0 of
                        true ->
                            V17 = V16 - 96,
                            {V14, V17};
                        false ->
                            {V14, V16}
                    end,
                {V18, V19};
            false ->
                {S10, V11}
        end,
    V22 = V20#s.a,
    S23 =
        V20#s{p = V20#s.p band 191
                  bor
                  (b2i((V22 bxor V9) band (V22 bxor V11) band 128 =/= 0)
                   band
                   1
                   bsl
                   6)},
    S24 = S23#s{p = S23#s.p band 254 bor (b2i(V11 >= 0) band 1 bsl 0)},
    V25 = V11 band 255,
    S26 = S24#s{p = S24#s.p band 127 bor ((V25 bsr 7) band 1 band 1 bsl 7)},
    {V27, V28} =
        case V25 =:= 0 of
            true ->
                {S26, 1};
            false ->
                {S26, 0}
        end,
    S29 = V27#s{p = V27#s.p band 253 bor (V28 band 1 bsl 1)},
    S30 = S29#s{a = V21 band 255 band 255},
    {ok, S30}.
i58_inx(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{x = (S1#s.x + 1) band 255 band 255},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i59_iny(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{y = (S1#s.y + 1) band 255 band 255},
    V3 = S2#s.y,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i60_dex(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{x = (S1#s.x - 1) band 255 band 255},
    V3 = S2#s.x,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i61_dey(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{y = (S1#s.y - 1) band 255 band 255},
    V3 = S2#s.y,
    S4 = S2#s{p = S2#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    {V5, V6} =
        case V3 =:= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 0}
        end,
    S7 = V5#s{p = V5#s.p band 253 bor (V6 band 1 bsl 1)},
    {ok, S7}.
i62_inc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 + 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i63_inc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 + 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i64_inc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 + 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i65_inc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 + 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i66_dec(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 - 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i67_dec(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 - 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i68_dec(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 - 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i69_dec(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = (V3 - 1) band 255,
    S6 = wr8(V1, V5, S4),
    S7 = S6#s{p = S6#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V5 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i70_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    S3 = S2#s{a = S2#s.a band V1 band 255},
    V4 = S3#s.a,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i71_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = S2#s.a band V3 band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i72_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = S2#s.a band V3 band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i73_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = S2#s.a band V3 band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i74_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = S3#s.a band V4 band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i75_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = S3#s.a band V4 band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i76_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    {V9, S10} = rd8(V7, S8),
    S11 = S10#s{a = S8#s.a band V9 band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i77_and(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    {V9, S10} = rd8(V6, S8),
    S11 = S10#s{a = S8#s.a band V9 band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i78_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    S3 = S2#s{a = (S2#s.a bor V1) band 255},
    V4 = S3#s.a,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i79_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = (S2#s.a bor V3) band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i80_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = (S2#s.a bor V3) band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i81_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = (S2#s.a bor V3) band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i82_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = (S3#s.a bor V4) band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i83_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = (S3#s.a bor V4) band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i84_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    {V9, S10} = rd8(V7, S8),
    S11 = S10#s{a = (S8#s.a bor V9) band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i85_ora(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    {V9, S10} = rd8(V6, S8),
    S11 = S10#s{a = (S8#s.a bor V9) band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i86_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    S3 = S2#s{a = (S2#s.a bxor V1) band 255},
    V4 = S3#s.a,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i87_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = (S2#s.a bxor V3) band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i88_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = (S2#s.a bxor V3) band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i89_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{a = (S2#s.a bxor V3) band 255},
    V6 = S5#s.a,
    S7 = S5#s{p = S5#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V8, V9} =
        case V6 =:= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 0}
        end,
    S10 = V8#s{p = V8#s.p band 253 bor (V9 band 1 bsl 1)},
    {ok, S10}.
i90_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = (S3#s.a bxor V4) band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i91_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    {V4, S5} = rd8(V1, S3),
    S6 = S5#s{a = (S3#s.a bxor V4) band 255},
    V7 = S6#s.a,
    S8 = S6#s{p = S6#s.p band 127 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V7 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i92_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    {V9, S10} = rd8(V7, S8),
    S11 = S10#s{a = (S8#s.a bxor V9) band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i93_eor(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    {V9, S10} = rd8(V6, S8),
    S11 = S10#s{a = (S8#s.a bxor V9) band 255},
    V12 = S11#s.a,
    S13 = S11#s{p = S11#s.p band 127 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    {V14, V15} =
        case V12 =:= 0 of
            true ->
                {S13, 1};
            false ->
                {S13, 0}
        end,
    S16 = V14#s{p = V14#s.p band 253 bor (V15 band 1 bsl 1)},
    {ok, S16}.
i94_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = S2#s.a,
    V4 = V3 - V1,
    {V5, V6} =
        case V3 >= V1 of
            true ->
                {S2, 1};
            false ->
                {S2, 0}
        end,
    S7 = V5#s{p = V5#s.p band 254 bor (V6 band 1 bsl 0)},
    V8 = V4 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i95_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = S2#s.a,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i96_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = S2#s.a,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i97_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = S2#s.a,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i98_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    V2 = V1 - S#s.x,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    V4 = S3#s.a,
    {V5, S6} = rd8(V1, S3),
    V7 = V4 - V5,
    {V8, V9} =
        case V4 >= V5 of
            true ->
                {S6, 1};
            false ->
                {S6, 0}
        end,
    S10 = V8#s{p = V8#s.p band 254 bor (V9 band 1 bsl 0)},
    V11 = V7 band 255,
    S12 = S10#s{p = S10#s.p band 127 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{p = V13#s.p band 253 bor (V14 band 1 bsl 1)},
    {ok, S15}.
i99_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.y) band 65535,
    V2 = V1 - S#s.y,
    S3 = S#s{cycles = S#s.cycles + (4 + b2i(V2 band 65280 =/= V1 band 65280))},
    V4 = S3#s.a,
    {V5, S6} = rd8(V1, S3),
    V7 = V4 - V5,
    {V8, V9} =
        case V4 >= V5 of
            true ->
                {S6, 1};
            false ->
                {S6, 0}
        end,
    S10 = V8#s{p = V8#s.p band 254 bor (V9 band 1 bsl 0)},
    V11 = V7 band 255,
    S12 = S10#s{p = S10#s.p band 127 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{p = V13#s.p band 253 bor (V14 band 1 bsl 1)},
    {ok, S15}.
i100_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255,
    V2 = V1 band 65280 bor (V1 + 1) band 255,
    {V3, S4} = rd8(V2, S),
    {V5, S6} = rd8(V1, S4),
    V7 = (V3 bsl 8 bor V5) band 65535,
    S8 = S6#s{cycles = S6#s.cycles + 6},
    V9 = S8#s.a,
    {V10, S11} = rd8(V7, S8),
    V12 = V9 - V10,
    {V13, V14} =
        case V9 >= V10 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S15 = V13#s{p = V13#s.p band 254 bor (V14 band 1 bsl 0)},
    V16 = V12 band 255,
    S17 = S15#s{p = S15#s.p band 127 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{p = V18#s.p band 253 bor (V19 band 1 bsl 1)},
    {ok, S20}.
i101_cmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4 + S5#s.y) band 65535,
    V7 = V6 - S5#s.y,
    S8 =
        S5#s{cycles = S5#s.cycles + (5 + b2i(V7 band 65280 =/= V6 band 65280))},
    V9 = S8#s.a,
    {V10, S11} = rd8(V6, S8),
    V12 = V9 - V10,
    {V13, V14} =
        case V9 >= V10 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S15 = V13#s{p = V13#s.p band 254 bor (V14 band 1 bsl 0)},
    V16 = V12 band 255,
    S17 = S15#s{p = S15#s.p band 127 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{p = V18#s.p band 253 bor (V19 band 1 bsl 1)},
    {ok, S20}.
i102_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = S2#s.x,
    V4 = V3 - V1,
    {V5, V6} =
        case V3 >= V1 of
            true ->
                {S2, 1};
            false ->
                {S2, 0}
        end,
    S7 = V5#s{p = V5#s.p band 254 bor (V6 band 1 bsl 0)},
    V8 = V4 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i103_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = S2#s.x,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i104_cpx(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = S2#s.x,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i105_cpy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 2},
    V3 = S2#s.y,
    V4 = V3 - V1,
    {V5, V6} =
        case V3 >= V1 of
            true ->
                {S2, 1};
            false ->
                {S2, 0}
        end,
    S7 = V5#s{p = V5#s.p band 254 bor (V6 band 1 bsl 0)},
    V8 = V4 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i106_cpy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    V3 = S2#s.y,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i107_cpy(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    V3 = S2#s.y,
    {V4, S5} = rd8(V1, S2),
    V6 = V3 - V4,
    {V7, V8} =
        case V3 >= V4 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S9 = V7#s{p = V7#s.p band 254 bor (V8 band 1 bsl 0)},
    V10 = V6 band 255,
    S11 = S9#s{p = S9#s.p band 127 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V12, V13} =
        case V10 =:= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 0}
        end,
    S14 = V12#s{p = V12#s.p band 253 bor (V13 band 1 bsl 1)},
    {ok, S14}.
i108_asl(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 254 bor ((S1#s.a bsr 7) band 1 band 1 bsl 0)},
    S3 = S2#s{a = (S2#s.a bsl 1) band 255 band 255},
    V4 = S3#s.a,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i109_asl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    V6 = (V3 bsl 1) band 255,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i110_asl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    V6 = (V3 bsl 1) band 255,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i111_asl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    V6 = (V3 bsl 1) band 255,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i112_asl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    V6 = (V3 bsl 1) band 255,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i113_lsr(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 254 bor (S1#s.a band 1 band 1 bsl 0)},
    S3 = S2#s{a = (S2#s.a bsr 1) band 255},
    V4 = S3#s.a,
    S5 = S3#s{p = S3#s.p band 127 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    {V6, V7} =
        case V4 =:= 0 of
            true ->
                {S5, 1};
            false ->
                {S5, 0}
        end,
    S8 = V6#s{p = V6#s.p band 253 bor (V7 band 1 bsl 1)},
    {ok, S8}.
i114_lsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    V6 = V3 bsr 1,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i115_lsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    V6 = V3 bsr 1,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i116_lsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    V6 = V3 bsr 1,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i117_lsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    S5 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    V6 = V3 bsr 1,
    S7 = wr8(V1, V6, S5),
    S8 = S7#s{p = S7#s.p band 127 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V6 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i118_rol(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = S1#s.a bsl 1 bor (S1#s.p bsr 0) band 1,
    S3 = S1#s{p = S1#s.p band 254 bor ((S1#s.a bsr 7) band 1 band 1 bsl 0)},
    S4 = S3#s{a = V2 band 255 band 255},
    V5 = S4#s.a,
    S6 = S4#s{p = S4#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V7, V8} =
        case V5 =:= 0 of
            true ->
                {S6, 1};
            false ->
                {S6, 0}
        end,
    S9 = V7#s{p = V7#s.p band 253 bor (V8 band 1 bsl 1)},
    {ok, S9}.
i119_rol(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1 bor (S4#s.p bsr 0) band 1,
    S6 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5 band 255, S6),
    V8 = V5 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i120_rol(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1 bor (S4#s.p bsr 0) band 1,
    S6 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5 band 255, S6),
    V8 = V5 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i121_rol(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1 bor (S4#s.p bsr 0) band 1,
    S6 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5 band 255, S6),
    V8 = V5 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i122_rol(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = V3 bsl 1 bor (S4#s.p bsr 0) band 1,
    S6 = S4#s{p = S4#s.p band 254 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5 band 255, S6),
    V8 = V5 band 255,
    S9 = S7#s{p = S7#s.p band 127 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    {V10, V11} =
        case V8 =:= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 0}
        end,
    S12 = V10#s{p = V10#s.p band 253 bor (V11 band 1 bsl 1)},
    {ok, S12}.
i123_ror(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    V2 = (S1#s.p bsr 0) band 1 bsl 7 bor (S1#s.a bsr 1),
    S3 = S1#s{p = S1#s.p band 254 bor (S1#s.a band 1 band 1 bsl 0)},
    S4 = S3#s{a = V2 band 255},
    V5 = S4#s.a,
    S6 = S4#s{p = S4#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V7, V8} =
        case V5 =:= 0 of
            true ->
                {S6, 1};
            false ->
                {S6, 0}
        end,
    S9 = V7#s{p = V7#s.p band 253 bor (V8 band 1 bsl 1)},
    {ok, S9}.
i124_ror(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 5},
    {V3, S4} = rd8(V1, S2),
    V5 = (S4#s.p bsr 0) band 1 bsl 7 bor (V3 bsr 1),
    S6 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5, S6),
    S8 = S7#s{p = S7#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V5 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i125_ror(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (F_m_v + S#s.x) band 255 band 255,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = (S4#s.p bsr 0) band 1 bsl 7 bor (V3 bsr 1),
    S6 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5, S6),
    S8 = S7#s{p = S7#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V5 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i126_ror(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    {V3, S4} = rd8(V1, S2),
    V5 = (S4#s.p bsr 0) band 1 bsl 7 bor (V3 bsr 1),
    S6 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5, S6),
    S8 = S7#s{p = S7#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V5 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i127_ror(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = (F_m_v + S#s.x) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    {V3, S4} = rd8(V1, S2),
    V5 = (S4#s.p bsr 0) band 1 bsl 7 bor (V3 bsr 1),
    S6 = S4#s{p = S4#s.p band 254 bor (V3 band 1 band 1 bsl 0)},
    S7 = wr8(V1, V5, S6),
    S8 = S7#s{p = S7#s.p band 127 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    {V9, V10} =
        case V5 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    S11 = V9#s{p = V9#s.p band 253 bor (V10 band 1 bsl 1)},
    {ok, S11}.
i128_bit(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_v band 255,
    S2 = S#s{cycles = S#s.cycles + 3},
    {V3, S4} = rd8(V1, S2),
    S5 =
        S4#s{p = S4#s.p band 253 bor (b2i(S4#s.a band V3 =:= 0) band 1 bsl 1)},
    S6 = S5#s{p = S5#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S7 = S6#s{p = S6#s.p band 191 bor ((V3 bsr 6) band 1 band 1 bsl 6)},
    {ok, S7}.
i129_bit(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 4},
    {V3, S4} = rd8(V1, S2),
    S5 =
        S4#s{p = S4#s.p band 253 bor (b2i(S4#s.a band V3 =:= 0) band 1 bsl 1)},
    S6 = S5#s{p = S5#s.p band 127 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S7 = S6#s{p = S6#s.p band 191 bor ((V3 bsr 6) band 1 band 1 bsl 6)},
    {ok, S7}.
i130_bpl(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 7) band 1 =:= 0),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i131_bmi(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 7) band 1 =:= 1),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i132_bvc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 6) band 1 =:= 0),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i133_bvs(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 6) band 1 =:= 1),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i134_bcc(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 0) band 1 =:= 0),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i135_bcs(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 0) band 1 =:= 1),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i136_bne(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 1) band 1 =:= 0),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i137_beq(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = sext(F_m_v, 8),
    V2 = (S#s.pc + F_m_v + 2) band 65535,
    S3 = S#s{cycles = S#s.cycles + 2},
    V4 = b2i((S3#s.p bsr 1) band 1 =:= 1),
    {V8} =
        case V4 =/= 0 of
            true ->
                V5 = S3#s.pc + 2,
                S6 =
                    S3#s{cycles =
                             S3#s.cycles + 1
                             +
                             b2i(V5 band 65280 =/= V2 band 65280)},
                S7 = S6#s{npc = V2 band 65535},
                {S7};
            false ->
                {S3}
        end,
    {ok, V8}.
i138_jmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 3},
    S3 = S2#s{npc = V1 band 65535},
    {ok, S3}.
i139_jmp(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65280 bor (F_m_v + 1) band 255,
    {V2, S3} = rd8(V1, S),
    {V4, S5} = rd8(F_m_v, S3),
    V6 = (V2 bsl 8 bor V4) band 65535,
    S7 = S5#s{cycles = S5#s.cycles + 5},
    S8 = S7#s{npc = V6 band 65535},
    {ok, S8}.
i140_jsr(F_m_v, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_v band 65535,
    S2 = S#s{cycles = S#s.cycles + 6},
    V3 = S2#s.pc + 2,
    V4 = (V3 bsr 8) band 255,
    V5 = 256 + S2#s.sp,
    S6 = wr8(V5, V4, S2),
    S7 = S6#s{sp = (S6#s.sp - 1) band 255 band 255},
    V8 = V3 band 255,
    V9 = 256 + S7#s.sp,
    S10 = wr8(V9, V8, S7),
    S11 = S10#s{sp = (S10#s.sp - 1) band 255 band 255},
    S12 = S11#s{npc = V1 band 65535},
    {ok, S12}.
i141_rts(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 6},
    S2 = S1#s{sp = (S1#s.sp + 1) band 255 band 255},
    V3 = 256 + S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{sp = (S5#s.sp + 1) band 255 band 255},
    V7 = 256 + S6#s.sp,
    {V8, S9} = rd8(V7, S6),
    S10 = S9#s{npc = (V8 bsl 8 bor V4 + 1) band 65535},
    {ok, S10}.
i142_rti(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 6},
    S2 = S1#s{sp = (S1#s.sp + 1) band 255 band 255},
    V3 = 256 + S2#s.sp,
    {V4, S5} = rd8(V3, S2),
    S6 = S5#s{p = V4 band 207 band 255},
    S7 = S6#s{sp = (S6#s.sp + 1) band 255 band 255},
    V8 = 256 + S7#s.sp,
    {V9, S10} = rd8(V8, S7),
    S11 = S10#s{sp = (S10#s.sp + 1) band 255 band 255},
    V12 = 256 + S11#s.sp,
    {V13, S14} = rd8(V12, S11),
    S15 = S14#s{npc = (V13 bsl 8 bor V9) band 65535},
    {ok, S15}.
i143_clc(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 254 bor (0 band 1 bsl 0)},
    {ok, S2}.
i144_sec(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 254 bor (1 band 1 bsl 0)},
    {ok, S2}.
i145_cli(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 251 bor (0 band 1 bsl 2)},
    {ok, S2}.
i146_sei(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 251 bor (1 band 1 bsl 2)},
    {ok, S2}.
i147_clv(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 191 bor (0 band 1 bsl 6)},
    {ok, S2}.
i148_cld(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 247 bor (0 band 1 bsl 3)},
    {ok, S2}.
i149_sed(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    S2 = S1#s{p = S1#s.p band 247 bor (1 band 1 bsl 3)},
    {ok, S2}.
i150_nop(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 2},
    {ok, S1}.
i151_brk(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 7},
    V2 = S1#s.pc + 2,
    V3 = (V2 bsr 8) band 255,
    V4 = 256 + S1#s.sp,
    S5 = wr8(V4, V3, S1),
    S6 = S5#s{sp = (S5#s.sp - 1) band 255 band 255},
    V7 = V2 band 255,
    V8 = 256 + S6#s.sp,
    S9 = wr8(V8, V7, S6),
    S10 = S9#s{sp = (S9#s.sp - 1) band 255 band 255},
    V11 = S10#s.p bor 48,
    V12 = 256 + S10#s.sp,
    S13 = wr8(V12, V11, S10),
    S14 = S13#s{sp = (S13#s.sp - 1) band 255 band 255},
    S15 = S14#s{p = S14#s.p band 251 bor (1 band 1 bsl 2)},
    {V16, S17} = rd16(65534, S15),
    S18 = S17#s{npc = V16 band 65535},
    {ok, S18}.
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
    {L, S1} = rd8(A, S),
    {H, S2} = rd8(A + 1, S1),
    {H bsl 8 bor L, S2}.
wr16(A, V, S) ->
    wr8(A + 1, V bsr 8, wr8(A, V, S)).
rd32(A, S) ->
    {L, S1} = rd16(A, S),
    {H, S2} = rd16(A + 2, S1),
    {H bsl 16 bor L, S2}.
wr32(A, V, S) ->
    wr16(A + 2, V bsr 16, wr16(A, V, S)).
