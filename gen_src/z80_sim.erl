%%% Generated from the z80 description by isa_sim_generate. Do not edit
-module(z80_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{af = 0,
           bc = 0,
           de = 0,
           hl = 0,
           ix = 0,
           iy = 0,
           sp = 0,
           pc = 0,
           af_s = 0,
           bc_s = 0,
           de_s = 0,
           hl_s = 0,
           i = 0,
           refresh = 0,
           wz = 0,
           q = 0,
           q_last = 0,
           iff1 = 0,
           iff2 = 0,
           im = 0,
           halted = 0,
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
    case exec(code(PC, 4, S), S#s{writes = []}) of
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
         R <-
             [af, bc, de, hl, ix, iy, sp, pc, af_s, bc_s, de_s, hl_s, i,
              refresh, wz, q, q_last, iff1, iff2, im, halted]
    ].
reg(af, S) ->
    S#s.af;
reg(bc, S) ->
    S#s.bc;
reg(de, S) ->
    S#s.de;
reg(hl, S) ->
    S#s.hl;
reg(ix, S) ->
    S#s.ix;
reg(iy, S) ->
    S#s.iy;
reg(sp, S) ->
    S#s.sp;
reg(pc, S) ->
    S#s.pc;
reg(af_s, S) ->
    S#s.af_s;
reg(bc_s, S) ->
    S#s.bc_s;
reg(de_s, S) ->
    S#s.de_s;
reg(hl_s, S) ->
    S#s.hl_s;
reg(i, S) ->
    S#s.i;
reg(refresh, S) ->
    S#s.refresh;
reg(wz, S) ->
    S#s.wz;
reg(q, S) ->
    S#s.q;
reg(q_last, S) ->
    S#s.q_last;
reg(iff1, S) ->
    S#s.iff1;
reg(iff2, S) ->
    S#s.iff2;
reg(im, S) ->
    S#s.im;
reg(halted, S) ->
    S#s.halted;
reg('C', S) ->
    (S#s.af bsr 0) band 1;
reg('F3', S) ->
    (S#s.af bsr 3) band 1;
reg('F5', S) ->
    (S#s.af bsr 5) band 1;
reg('H', S) ->
    (S#s.af bsr 4) band 1;
reg('N', S) ->
    (S#s.af bsr 1) band 1;
reg('P', S) ->
    (S#s.af bsr 2) band 1;
reg('S', S) ->
    (S#s.af bsr 7) band 1;
reg('V', S) ->
    (S#s.af bsr 2) band 1;
reg('Z', S) ->
    (S#s.af bsr 6) band 1;
reg(a, S) ->
    (S#s.af bsr 8) band 255;
reg(b, S) ->
    (S#s.bc bsr 8) band 255;
reg(c, S) ->
    (S#s.bc bsr 0) band 255;
reg(d, S) ->
    (S#s.de bsr 8) band 255;
reg(e, S) ->
    (S#s.de bsr 0) band 255;
reg(h, S) ->
    (S#s.hl bsr 8) band 255;
reg(ixh, S) ->
    (S#s.ix bsr 8) band 255;
reg(ixl, S) ->
    (S#s.ix bsr 0) band 255;
reg(iyh, S) ->
    (S#s.iy bsr 8) band 255;
reg(iyl, S) ->
    (S#s.iy bsr 0) band 255;
reg(l, S) ->
    (S#s.hl bsr 0) band 255.
set(af, V, S) ->
    S#s{af = V band 65535};
set(bc, V, S) ->
    S#s{bc = V band 65535};
set(de, V, S) ->
    S#s{de = V band 65535};
set(hl, V, S) ->
    S#s{hl = V band 65535};
set(ix, V, S) ->
    S#s{ix = V band 65535};
set(iy, V, S) ->
    S#s{iy = V band 65535};
set(sp, V, S) ->
    S#s{sp = V band 65535};
set(pc, V, S) ->
    S#s{pc = V band 65535};
set(af_s, V, S) ->
    S#s{af_s = V band 65535};
set(bc_s, V, S) ->
    S#s{bc_s = V band 65535};
set(de_s, V, S) ->
    S#s{de_s = V band 65535};
set(hl_s, V, S) ->
    S#s{hl_s = V band 65535};
set(i, V, S) ->
    S#s{i = V band 255};
set(refresh, V, S) ->
    S#s{refresh = V band 255};
set(wz, V, S) ->
    S#s{wz = V band 65535};
set(q, V, S) ->
    S#s{q = V band 1};
set(q_last, V, S) ->
    S#s{q_last = V band 1};
set(iff1, V, S) ->
    S#s{iff1 = V band 1};
set(iff2, V, S) ->
    S#s{iff2 = V band 1};
set(im, V, S) ->
    S#s{im = V band 3};
set(halted, V, S) ->
    S#s{halted = V band 1};
set('C', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 0) bor (V band 1 bsl 0)};
set('F3', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 3) bor (V band 1 bsl 3)};
set('F5', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 5) bor (V band 1 bsl 5)};
set('H', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 4) bor (V band 1 bsl 4)};
set('N', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 1) bor (V band 1 bsl 1)};
set('P', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 2) bor (V band 1 bsl 2)};
set('S', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 7) bor (V band 1 bsl 7)};
set('V', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 2) bor (V band 1 bsl 2)};
set('Z', V, S) ->
    S#s{af = S#s.af band bnot (1 bsl 6) bor (V band 1 bsl 6)};
set(a, V, S) ->
    S#s{af = S#s.af band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(b, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(c, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(d, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(e, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(h, V, S) ->
    S#s{hl = S#s.hl band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(ixh, V, S) ->
    S#s{ix = S#s.ix band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(ixl, V, S) ->
    S#s{ix = S#s.ix band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(iyh, V, S) ->
    S#s{iy = S#s.iy band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(iyl, V, S) ->
    S#s{iy = S#s.iy band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(l, V, S) ->
    S#s{hl = S#s.hl band bnot (255 bsl 0) bor (V band 255 bsl 0)}.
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
rt_cc(3, S) ->
    (S#s.bc bsr 0) band 255;
rt_cc(_, _) ->
    0.
wt_cc(3, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_cc(_, _, S) ->
    S.
rt_reg16(0, S) ->
    S#s.bc;
rt_reg16(1, S) ->
    S#s.de;
rt_reg16(2, S) ->
    S#s.hl;
rt_reg16(3, S) ->
    S#s.sp;
rt_reg16(_, _) ->
    0.
wt_reg16(0, V, S) ->
    S#s{bc = V band 65535};
wt_reg16(1, V, S) ->
    S#s{de = V band 65535};
wt_reg16(2, V, S) ->
    S#s{hl = V band 65535};
wt_reg16(3, V, S) ->
    S#s{sp = V band 65535};
wt_reg16(_, _, S) ->
    S.
rt_reg16_af(0, S) ->
    S#s.bc;
rt_reg16_af(1, S) ->
    S#s.de;
rt_reg16_af(2, S) ->
    S#s.hl;
rt_reg16_af(3, S) ->
    S#s.af;
rt_reg16_af(_, _) ->
    0.
wt_reg16_af(0, V, S) ->
    S#s{bc = V band 65535};
wt_reg16_af(1, V, S) ->
    S#s{de = V band 65535};
wt_reg16_af(2, V, S) ->
    S#s{hl = V band 65535};
wt_reg16_af(3, V, S) ->
    S#s{af = V band 65535};
wt_reg16_af(_, _, S) ->
    S.
rt_reg16_ix(0, S) ->
    S#s.bc;
rt_reg16_ix(1, S) ->
    S#s.de;
rt_reg16_ix(2, S) ->
    S#s.ix;
rt_reg16_ix(3, S) ->
    S#s.sp;
rt_reg16_ix(_, _) ->
    0.
wt_reg16_ix(0, V, S) ->
    S#s{bc = V band 65535};
wt_reg16_ix(1, V, S) ->
    S#s{de = V band 65535};
wt_reg16_ix(2, V, S) ->
    S#s{ix = V band 65535};
wt_reg16_ix(3, V, S) ->
    S#s{sp = V band 65535};
wt_reg16_ix(_, _, S) ->
    S.
rt_reg16_iy(0, S) ->
    S#s.bc;
rt_reg16_iy(1, S) ->
    S#s.de;
rt_reg16_iy(2, S) ->
    S#s.iy;
rt_reg16_iy(3, S) ->
    S#s.sp;
rt_reg16_iy(_, _) ->
    0.
wt_reg16_iy(0, V, S) ->
    S#s{bc = V band 65535};
wt_reg16_iy(1, V, S) ->
    S#s{de = V band 65535};
wt_reg16_iy(2, V, S) ->
    S#s{iy = V band 65535};
wt_reg16_iy(3, V, S) ->
    S#s{sp = V band 65535};
wt_reg16_iy(_, _, S) ->
    S.
rt_reg8(0, S) ->
    (S#s.bc bsr 8) band 255;
rt_reg8(1, S) ->
    (S#s.bc bsr 0) band 255;
rt_reg8(2, S) ->
    (S#s.de bsr 8) band 255;
rt_reg8(3, S) ->
    (S#s.de bsr 0) band 255;
rt_reg8(4, S) ->
    (S#s.hl bsr 8) band 255;
rt_reg8(5, S) ->
    (S#s.hl bsr 0) band 255;
rt_reg8(7, S) ->
    (S#s.af bsr 8) band 255;
rt_reg8(_, _) ->
    0.
wt_reg8(0, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8(1, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8(2, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8(3, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8(4, V, S) ->
    S#s{hl = S#s.hl band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8(5, V, S) ->
    S#s{hl = S#s.hl band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8(7, V, S) ->
    S#s{af = S#s.af band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8(_, _, S) ->
    S.
rt_reg8_ix(0, S) ->
    (S#s.bc bsr 8) band 255;
rt_reg8_ix(1, S) ->
    (S#s.bc bsr 0) band 255;
rt_reg8_ix(2, S) ->
    (S#s.de bsr 8) band 255;
rt_reg8_ix(3, S) ->
    (S#s.de bsr 0) band 255;
rt_reg8_ix(4, S) ->
    (S#s.ix bsr 8) band 255;
rt_reg8_ix(5, S) ->
    (S#s.ix bsr 0) band 255;
rt_reg8_ix(7, S) ->
    (S#s.af bsr 8) band 255;
rt_reg8_ix(_, _) ->
    0.
wt_reg8_ix(0, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_ix(1, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8_ix(2, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_ix(3, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8_ix(4, V, S) ->
    S#s{ix = S#s.ix band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_ix(5, V, S) ->
    S#s{ix = S#s.ix band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8_ix(7, V, S) ->
    S#s{af = S#s.af band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_ix(_, _, S) ->
    S.
rt_reg8_iy(0, S) ->
    (S#s.bc bsr 8) band 255;
rt_reg8_iy(1, S) ->
    (S#s.bc bsr 0) band 255;
rt_reg8_iy(2, S) ->
    (S#s.de bsr 8) band 255;
rt_reg8_iy(3, S) ->
    (S#s.de bsr 0) band 255;
rt_reg8_iy(4, S) ->
    (S#s.iy bsr 8) band 255;
rt_reg8_iy(5, S) ->
    (S#s.iy bsr 0) band 255;
rt_reg8_iy(7, S) ->
    (S#s.af bsr 8) band 255;
rt_reg8_iy(_, _) ->
    0.
wt_reg8_iy(0, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_iy(1, V, S) ->
    S#s{bc = S#s.bc band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8_iy(2, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_iy(3, V, S) ->
    S#s{de = S#s.de band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8_iy(4, V, S) ->
    S#s{iy = S#s.iy band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_iy(5, V, S) ->
    S#s{iy = S#s.iy band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_reg8_iy(7, V, S) ->
    S#s{af = S#s.af band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_reg8_iy(_, _, S) ->
    S.
rt_xh(0, S) ->
    (S#s.ix bsr 8) band 255;
rt_xh(1, S) ->
    (S#s.ix bsr 0) band 255;
rt_xh(_, _) ->
    0.
wt_xh(0, V, S) ->
    S#s{ix = S#s.ix band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_xh(1, V, S) ->
    S#s{ix = S#s.ix band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_xh(_, _, S) ->
    S.
rt_xy(0, S) ->
    S#s.ix;
rt_xy(1, S) ->
    S#s.iy;
rt_xy(_, _) ->
    0.
wt_xy(0, V, S) ->
    S#s{ix = V band 65535};
wt_xy(1, V, S) ->
    S#s{iy = V band 65535};
wt_xy(_, _, S) ->
    S.
rt_yh(0, S) ->
    (S#s.iy bsr 8) band 255;
rt_yh(1, S) ->
    (S#s.iy bsr 0) band 255;
rt_yh(_, _) ->
    0.
wt_yh(0, V, S) ->
    S#s{iy = S#s.iy band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_yh(1, V, S) ->
    S#s{iy = S#s.iy band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_yh(_, _, S) ->
    S.
zext(V, N) ->
    V band (1 bsl N - 1).
b2i(true) ->
    1;
b2i(false) ->
    0.
sext(V, N) ->
    V band (1 bsl N - 1) bxor (1 bsl (N - 1)) - (1 bsl (N - 1)).
exec(<<118:8,_/binary>>, S0) ->
    i1_halt(S0);
exec(<<1:2,6:3,F_from_r:3,_/binary>>, S0)
    when F_from_r =/= 6, not (F_from_r =:= 6), F_from_r =/= 6 ->
    i2_ld(F_from_r, S0);
exec(<<1:2,F_to_r:3,6:3,_/binary>>, S0)
    when F_to_r =/= 6, not (F_to_r =:= 6), F_to_r =/= 6 ->
    i3_ld(F_to_r, S0);
exec(<<1:2,F_to_r:3,F_from_r:3,_/binary>>, S0)
    when
        F_to_r =/= 6,
        not (F_to_r =:= 6),
        F_from_r =/= 6,
        not (F_from_r =:= 6),
        F_to_r =/= 6
        orelse
        F_from_r =/= 6 ->
    i4_ld(F_to_r, F_from_r, S0);
exec(<<0:2,6:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i5_ld(F_m_n, S0);
exec(<<0:2,F_to_r:3,6:3,F_m_n:8,_/binary>>, S0)
    when F_to_r =/= 6, not (F_to_r =:= 6) ->
    i6_ld(F_to_r, F_m_n, S0);
exec(<<0:3,F_rr:1,10:4,_/binary>>, S0) ->
    i7_ld(F_rr, S0);
exec(<<0:3,F_rr:1,2:4,_/binary>>, S0) ->
    i8_ld(F_rr, S0);
exec(<<58:8,F_m_nn:16/little,_/binary>>, S0) ->
    i9_ld(F_m_nn, S0);
exec(<<50:8,F_m_nn:16/little,_/binary>>, S0) ->
    i10_ld(F_m_nn, S0);
exec(<<237:8,87:8,_/binary>>, S0) ->
    i11_ld(S0);
exec(<<237:8,95:8,_/binary>>, S0) ->
    i12_ld(S0);
exec(<<237:8,71:8,_/binary>>, S0) ->
    i13_ld(S0);
exec(<<237:8,79:8,_/binary>>, S0) ->
    i14_ld(S0);
exec(<<3:2,F_y:1,29:5,1:2,F_r:3,6:3,F_d:8/signed,_/binary>>, S0)
    when F_r =/= 6 ->
    i15_ld(F_y, F_r, F_d, S0);
exec(<<3:2,F_y:1,29:5,14:5,F_r:3,F_d:8/signed,_/binary>>, S0) when F_r =/= 6 ->
    i16_ld(F_y, F_r, F_d, S0);
exec(<<3:2,F_y:1,29:5,54:8,F_d:8/signed,F_m_n:8,_/binary>>, S0) ->
    i17_ld(F_y, F_d, F_m_n, S0);
exec(<<221:8,1:2,F_r:3,F_s:3,_/binary>>, S0)
    when
        (F_r =/= 6
         andalso
         F_s =/= 6)
        andalso
        (((F_r =:= 4
           orelse
           F_r =:= 5)
          orelse
          F_s =:= 4)
         orelse
         F_s =:= 5) ->
    i18_ld(F_r, F_s, S0);
exec(<<253:8,1:2,F_r:3,F_s:3,_/binary>>, S0)
    when
        (F_r =/= 6
         andalso
         F_s =/= 6)
        andalso
        (((F_r =:= 4
           orelse
           F_r =:= 5)
          orelse
          F_s =:= 4)
         orelse
         F_s =:= 5) ->
    i19_ld(F_r, F_s, S0);
exec(<<221:8,0:2,F_r:3,6:3,F_m_n:8,_/binary>>, S0)
    when
        F_r =:= 4
        orelse
        F_r =:= 5 ->
    i20_ld(F_r, F_m_n, S0);
exec(<<253:8,0:2,F_r:3,6:3,F_m_n:8,_/binary>>, S0)
    when
        F_r =:= 4
        orelse
        F_r =:= 5 ->
    i21_ld(F_r, F_m_n, S0);
exec(<<0:2,F_dd:2,1:4,F_m_nn:16/little,_/binary>>, S0) ->
    i22_ld(F_dd, F_m_nn, S0);
exec(<<3:2,F_y:1,29:5,33:8,F_m_nn:16/little,_/binary>>, S0) ->
    i23_ld(F_y, F_m_nn, S0);
exec(<<42:8,F_m_nn:16/little,_/binary>>, S0) ->
    i24_ld(F_m_nn, S0);
exec(<<237:8,1:2,F_dd:2,11:4,F_m_nn:16/little,_/binary>>, S0) ->
    i25_ld(F_dd, F_m_nn, S0);
exec(<<3:2,F_y:1,29:5,42:8,F_m_nn:16/little,_/binary>>, S0) ->
    i26_ld(F_y, F_m_nn, S0);
exec(<<34:8,F_m_nn:16/little,_/binary>>, S0) ->
    i27_ld(F_m_nn, S0);
exec(<<237:8,1:2,F_dd:2,3:4,F_m_nn:16/little,_/binary>>, S0) ->
    i28_ld(F_dd, F_m_nn, S0);
exec(<<3:2,F_y:1,29:5,34:8,F_m_nn:16/little,_/binary>>, S0) ->
    i29_ld(F_y, F_m_nn, S0);
exec(<<249:8,_/binary>>, S0) ->
    i30_ld(S0);
exec(B, S) ->
    exec_2(B, S).
exec_2(<<3:2,F_y:1,29:5,249:8,_/binary>>, S0) ->
    i31_ld(F_y, S0);
exec_2(<<3:2,F_qq:2,5:4,_/binary>>, S0) ->
    i32_push(F_qq, S0);
exec_2(<<3:2,F_y:1,29:5,229:8,_/binary>>, S0) ->
    i33_push(F_y, S0);
exec_2(<<3:2,F_qq:2,1:4,_/binary>>, S0) ->
    i34_pop(F_qq, S0);
exec_2(<<3:2,F_y:1,29:5,225:8,_/binary>>, S0) ->
    i35_pop(F_y, S0);
exec_2(<<235:8,_/binary>>, S0) ->
    i36_ex(S0);
exec_2(<<8:8,_/binary>>, S0) ->
    i37_ex(S0);
exec_2(<<217:8,_/binary>>, S0) ->
    i38_exx(S0);
exec_2(<<227:8,_/binary>>, S0) ->
    i39_ex(S0);
exec_2(<<3:2,F_y:1,29:5,227:8,_/binary>>, S0) ->
    i40_ex(F_y, S0);
exec_2(<<2:2,0:3,6:3,_/binary>>, S0) ->
    i41_add(S0);
exec_2(<<2:2,1:3,6:3,_/binary>>, S0) ->
    i42_adc(S0);
exec_2(<<2:2,3:3,6:3,_/binary>>, S0) ->
    i43_sbc(S0);
exec_2(<<2:2,0:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i44_add(F_m_r, S0);
exec_2(<<2:2,1:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i45_adc(F_m_r, S0);
exec_2(<<2:2,3:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i46_sbc(F_m_r, S0);
exec_2(<<2:2,2:3,6:3,_/binary>>, S0) ->
    i47_sub(S0);
exec_2(<<2:2,4:3,6:3,_/binary>>, S0) ->
    i48_and(S0);
exec_2(<<2:2,5:3,6:3,_/binary>>, S0) ->
    i49_xor(S0);
exec_2(<<2:2,6:3,6:3,_/binary>>, S0) ->
    i50_or(S0);
exec_2(<<2:2,7:3,6:3,_/binary>>, S0) ->
    i51_cp(S0);
exec_2(<<2:2,2:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i52_sub(F_m_r, S0);
exec_2(<<2:2,4:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i53_and(F_m_r, S0);
exec_2(<<2:2,5:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i54_xor(F_m_r, S0);
exec_2(<<2:2,6:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i55_or(F_m_r, S0);
exec_2(<<2:2,7:3,F_m_r:3,_/binary>>, S0) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i56_cp(F_m_r, S0);
exec_2(<<3:2,0:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i57_add(F_m_n, S0);
exec_2(<<3:2,1:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i58_adc(F_m_n, S0);
exec_2(<<3:2,3:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i59_sbc(F_m_n, S0);
exec_2(<<3:2,2:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i60_sub(F_m_n, S0);
exec_2(B, S) ->
    exec_3(B, S).
exec_3(<<3:2,4:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i61_and(F_m_n, S0);
exec_3(<<3:2,5:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i62_xor(F_m_n, S0);
exec_3(<<3:2,6:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i63_or(F_m_n, S0);
exec_3(<<3:2,7:3,6:3,F_m_n:8,_/binary>>, S0) ->
    i64_cp(F_m_n, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,0:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i65_add(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,1:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i66_adc(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,3:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i67_sbc(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,2:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i68_sub(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,4:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i69_and(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,5:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i70_xor(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,6:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i71_or(F_y, F_d, S0);
exec_3(<<3:2,F_y:1,29:5,2:2,7:3,6:3,F_d:8/signed,_/binary>>, S0) ->
    i72_cp(F_y, F_d, S0);
exec_3(<<221:8,2:2,0:3,2:2,F_r:1,_/binary>>, S0) ->
    i73_add(F_r, S0);
exec_3(<<221:8,2:2,1:3,2:2,F_r:1,_/binary>>, S0) ->
    i74_adc(F_r, S0);
exec_3(<<221:8,2:2,3:3,2:2,F_r:1,_/binary>>, S0) ->
    i75_sbc(F_r, S0);
exec_3(<<221:8,2:2,2:3,2:2,F_r:1,_/binary>>, S0) ->
    i76_sub(F_r, S0);
exec_3(<<221:8,2:2,4:3,2:2,F_r:1,_/binary>>, S0) ->
    i77_and(F_r, S0);
exec_3(<<221:8,2:2,5:3,2:2,F_r:1,_/binary>>, S0) ->
    i78_xor(F_r, S0);
exec_3(<<221:8,2:2,6:3,2:2,F_r:1,_/binary>>, S0) ->
    i79_or(F_r, S0);
exec_3(<<221:8,2:2,7:3,2:2,F_r:1,_/binary>>, S0) ->
    i80_cp(F_r, S0);
exec_3(<<253:8,2:2,0:3,2:2,F_r:1,_/binary>>, S0) ->
    i81_add(F_r, S0);
exec_3(<<253:8,2:2,1:3,2:2,F_r:1,_/binary>>, S0) ->
    i82_adc(F_r, S0);
exec_3(<<253:8,2:2,3:3,2:2,F_r:1,_/binary>>, S0) ->
    i83_sbc(F_r, S0);
exec_3(<<253:8,2:2,2:3,2:2,F_r:1,_/binary>>, S0) ->
    i84_sub(F_r, S0);
exec_3(<<253:8,2:2,4:3,2:2,F_r:1,_/binary>>, S0) ->
    i85_and(F_r, S0);
exec_3(<<253:8,2:2,5:3,2:2,F_r:1,_/binary>>, S0) ->
    i86_xor(F_r, S0);
exec_3(<<253:8,2:2,6:3,2:2,F_r:1,_/binary>>, S0) ->
    i87_or(F_r, S0);
exec_3(<<253:8,2:2,7:3,2:2,F_r:1,_/binary>>, S0) ->
    i88_cp(F_r, S0);
exec_3(<<0:2,6:3,2:2,0:1,_/binary>>, S0) ->
    i89_inc(S0);
exec_3(<<0:2,6:3,2:2,1:1,_/binary>>, S0) ->
    i90_dec(S0);
exec_3(B, S) ->
    exec_4(B, S).
exec_4(<<0:2,F_m_r:3,2:2,0:1,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i91_inc(F_m_r, S0);
exec_4(<<0:2,F_m_r:3,2:2,1:1,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i92_dec(F_m_r, S0);
exec_4(<<3:2,F_y:1,29:5,26:7,0:1,F_d:8/signed,_/binary>>, S0) ->
    i93_inc(F_y, F_d, S0);
exec_4(<<3:2,F_y:1,29:5,26:7,1:1,F_d:8/signed,_/binary>>, S0) ->
    i94_dec(F_y, F_d, S0);
exec_4(<<221:8,2:4,F_r:1,2:2,0:1,_/binary>>, S0) ->
    i95_inc(F_r, S0);
exec_4(<<221:8,2:4,F_r:1,2:2,1:1,_/binary>>, S0) ->
    i96_dec(F_r, S0);
exec_4(<<253:8,2:4,F_r:1,2:2,0:1,_/binary>>, S0) ->
    i97_inc(F_r, S0);
exec_4(<<253:8,2:4,F_r:1,2:2,1:1,_/binary>>, S0) ->
    i98_dec(F_r, S0);
exec_4(<<0:2,F_ss:2,9:4,_/binary>>, S0) ->
    i99_add(F_ss, S0);
exec_4(<<237:8,1:2,F_ss:2,10:4,_/binary>>, S0) ->
    i100_adc(F_ss, S0);
exec_4(<<237:8,1:2,F_ss:2,2:4,_/binary>>, S0) ->
    i101_sbc(F_ss, S0);
exec_4(<<221:8,0:2,F_ss:2,9:4,_/binary>>, S0) ->
    i102_add(F_ss, S0);
exec_4(<<253:8,0:2,F_ss:2,9:4,_/binary>>, S0) ->
    i103_add(F_ss, S0);
exec_4(<<0:2,F_ss:2,0:1,3:3,_/binary>>, S0) ->
    i104_inc(F_ss, S0);
exec_4(<<0:2,F_ss:2,1:1,3:3,_/binary>>, S0) ->
    i105_dec(F_ss, S0);
exec_4(<<3:2,F_y:1,29:5,2:4,0:1,3:3,_/binary>>, S0) ->
    i106_inc(F_y, S0);
exec_4(<<3:2,F_y:1,29:5,2:4,1:1,3:3,_/binary>>, S0) ->
    i107_dec(F_y, S0);
exec_4(<<39:8,_/binary>>, S0) ->
    i108_daa(S0);
exec_4(<<47:8,_/binary>>, S0) ->
    i109_cpl(S0);
exec_4(<<237:8,68:8,_/binary>>, S0) ->
    i110_neg(S0);
exec_4(<<63:8,_/binary>>, S0) ->
    i111_ccf(S0);
exec_4(<<55:8,_/binary>>, S0) ->
    i112_scf(S0);
exec_4(<<0:8,_/binary>>, S0) ->
    i113_nop(S0);
exec_4(<<243:8,_/binary>>, S0) ->
    i114_di(S0);
exec_4(<<251:8,_/binary>>, S0) ->
    i115_ei(S0);
exec_4(<<237:8,70:8,_/binary>>, S0) ->
    i116_im(S0);
exec_4(<<237:8,86:8,_/binary>>, S0) ->
    i117_im(S0);
exec_4(<<237:8,94:8,_/binary>>, S0) ->
    i118_im(S0);
exec_4(<<7:8,_/binary>>, S0) ->
    i119_rlca(S0);
exec_4(<<15:8,_/binary>>, S0) ->
    i120_rrca(S0);
exec_4(B, S) ->
    exec_5(B, S).
exec_5(<<23:8,_/binary>>, S0) ->
    i121_rla(S0);
exec_5(<<31:8,_/binary>>, S0) ->
    i122_rra(S0);
exec_5(<<203:8,0:2,0:3,6:3,_/binary>>, S0) ->
    i123_rlc(S0);
exec_5(<<203:8,0:2,1:3,6:3,_/binary>>, S0) ->
    i124_rrc(S0);
exec_5(<<203:8,0:2,2:3,6:3,_/binary>>, S0) ->
    i125_rl(S0);
exec_5(<<203:8,0:2,3:3,6:3,_/binary>>, S0) ->
    i126_rr(S0);
exec_5(<<203:8,0:2,4:3,6:3,_/binary>>, S0) ->
    i127_sla(S0);
exec_5(<<203:8,0:2,5:3,6:3,_/binary>>, S0) ->
    i128_sra(S0);
exec_5(<<203:8,0:2,6:3,6:3,_/binary>>, S0) ->
    i129_sll(S0);
exec_5(<<203:8,0:2,7:3,6:3,_/binary>>, S0) ->
    i130_srl(S0);
exec_5(<<203:8,0:2,0:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i131_rlc(F_m_r, S0);
exec_5(<<203:8,0:2,1:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i132_rrc(F_m_r, S0);
exec_5(<<203:8,0:2,2:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i133_rl(F_m_r, S0);
exec_5(<<203:8,0:2,3:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i134_rr(F_m_r, S0);
exec_5(<<203:8,0:2,4:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i135_sla(F_m_r, S0);
exec_5(<<203:8,0:2,5:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i136_sra(F_m_r, S0);
exec_5(<<203:8,0:2,6:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i137_sll(F_m_r, S0);
exec_5(<<203:8,0:2,7:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i138_srl(F_m_r, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,0:3,6:3,_/binary>>, S0) ->
    i139_rlc(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,1:3,6:3,_/binary>>, S0) ->
    i140_rrc(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,2:3,6:3,_/binary>>, S0) ->
    i141_rl(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,3:3,6:3,_/binary>>, S0) ->
    i142_rr(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,4:3,6:3,_/binary>>, S0) ->
    i143_sla(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,5:3,6:3,_/binary>>, S0) ->
    i144_sra(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,6:3,6:3,_/binary>>, S0) ->
    i145_sll(F_y, F_d, S0);
exec_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,7:3,6:3,_/binary>>, S0) ->
    i146_srl(F_y, F_d, S0);
exec_5(<<237:8,111:8,_/binary>>, S0) ->
    i147_rld(S0);
exec_5(<<237:8,103:8,_/binary>>, S0) ->
    i148_rrd(S0);
exec_5(<<203:8,1:2,F_n:3,6:3,_/binary>>, S0) ->
    i149_bit(F_n, S0);
exec_5(<<203:8,1:2,F_n:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i150_bit(F_n, F_m_r, S0);
exec_5(B, S) ->
    exec_6(B, S).
exec_6(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,1:2,F_n:3,6:3,_/binary>>, S0) ->
    i151_bit(F_y, F_d, F_n, S0);
exec_6(<<203:8,2:2,F_n:3,6:3,_/binary>>, S0) ->
    i152_res(F_n, S0);
exec_6(<<203:8,3:2,F_n:3,6:3,_/binary>>, S0) ->
    i153_set(F_n, S0);
exec_6(<<203:8,2:2,F_n:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i154_res(F_n, F_m_r, S0);
exec_6(<<203:8,3:2,F_n:3,F_m_r:3,_/binary>>, S0)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    i155_set(F_n, F_m_r, S0);
exec_6(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,2:2,F_n:3,6:3,_/binary>>, S0) ->
    i156_res(F_y, F_d, F_n, S0);
exec_6(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,3:2,F_n:3,6:3,_/binary>>, S0) ->
    i157_set(F_y, F_d, F_n, S0);
exec_6(<<195:8,F_m_nn:16/little,_/binary>>, S0) ->
    i158_jp(F_m_nn, S0);
exec_6(<<3:2,F_cc:3,2:3,F_m_nn:16/little,_/binary>>, S0) ->
    i159_jp(F_cc, F_m_nn, S0);
exec_6(<<24:8,F_m_d:8/signed,_/binary>>, S0) ->
    i160_jr(F_m_d, S0);
exec_6(<<1:3,F_cc:2,0:3,F_m_d:8/signed,_/binary>>, S0) ->
    i161_jr(F_cc, F_m_d, S0);
exec_6(<<233:8,_/binary>>, S0) ->
    i162_jp(S0);
exec_6(<<3:2,F_y:1,29:5,233:8,_/binary>>, S0) ->
    i163_jp(F_y, S0);
exec_6(<<16:8,F_m_d:8/signed,_/binary>>, S0) ->
    i164_djnz(F_m_d, S0);
exec_6(<<205:8,F_m_nn:16/little,_/binary>>, S0) ->
    i165_call(F_m_nn, S0);
exec_6(<<3:2,F_cc:3,4:3,F_m_nn:16/little,_/binary>>, S0) ->
    i166_call(F_cc, F_m_nn, S0);
exec_6(<<201:8,_/binary>>, S0) ->
    i167_ret(S0);
exec_6(<<3:2,F_cc:3,0:3,_/binary>>, S0) ->
    i168_ret(F_cc, S0);
exec_6(<<237:8,77:8,_/binary>>, S0) ->
    i169_reti(S0);
exec_6(<<237:8,69:8,_/binary>>, S0) ->
    i170_retn(S0);
exec_6(<<3:2,F_p:3,7:3,_/binary>>, S0) ->
    i171_rst(F_p, S0);
exec_6(<<219:8,F_n:8,_/binary>>, S0) ->
    i172_in(F_n, S0);
exec_6(<<237:8,1:2,F_r:3,0:3,_/binary>>, S0) when F_r =/= 6 ->
    i173_in(F_r, S0);
exec_6(<<211:8,F_n:8,_/binary>>, S0) ->
    i174_out(F_n, S0);
exec_6(<<237:8,1:2,F_r:3,1:3,_/binary>>, S0) when F_r =/= 6 ->
    i175_out(F_r, S0);
exec_6(<<237:8,160:8,_/binary>>, S0) ->
    i176_ldi(S0);
exec_6(<<237:8,176:8,_/binary>>, S0) ->
    i177_ldir(S0);
exec_6(<<237:8,168:8,_/binary>>, S0) ->
    i178_ldd(S0);
exec_6(<<237:8,184:8,_/binary>>, S0) ->
    i179_lddr(S0);
exec_6(<<237:8,161:8,_/binary>>, S0) ->
    i180_cpi(S0);
exec_6(B, S) ->
    exec_7(B, S).
exec_7(<<237:8,177:8,_/binary>>, S0) ->
    i181_cpir(S0);
exec_7(<<237:8,169:8,_/binary>>, S0) ->
    i182_cpd(S0);
exec_7(<<237:8,185:8,_/binary>>, S0) ->
    i183_cpdr(S0);
exec_7(<<237:8,162:8,_/binary>>, S0) ->
    i184_ini(S0);
exec_7(<<237:8,178:8,_/binary>>, S0) ->
    i185_inir(S0);
exec_7(<<237:8,170:8,_/binary>>, S0) ->
    i186_ind(S0);
exec_7(<<237:8,186:8,_/binary>>, S0) ->
    i187_indr(S0);
exec_7(<<237:8,163:8,_/binary>>, S0) ->
    i188_outi(S0);
exec_7(<<237:8,179:8,_/binary>>, S0) ->
    i189_otir(S0);
exec_7(<<237:8,171:8,_/binary>>, S0) ->
    i190_outd(S0);
exec_7(<<237:8,187:8,_/binary>>, S0) ->
    i191_otdr(S0);
exec_7(B, S) ->
    illegal.
i1_halt(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{halted = 1 band 1},
    {ok, S10}.
i2_ld(F_from_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wr8(V1, rt_reg8(F_from_r, S10), S10),
    {ok, S11}.
i3_ld(F_to_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    {V2, V3} =
        case
            F_to_r =:= 6
            orelse
            true
        of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S4 = V2#s{cycles = V2#s.cycles + V3},
    V5 = S4#s.pc,
    {V6, S7} = rd8(V5, S4),
    {V8, V9} =
        case
            ((V6 =:= 203
              orelse
              V6 =:= 221)
             orelse
             V6 =:= 237)
            orelse
            V6 =:= 253
        of
            true ->
                {S7, 2};
            false ->
                {S7, 1}
        end,
    S10 =
        V8#s{refresh =
                 (V8#s.refresh band 128 bor (V8#s.refresh + V9) band 127)
                 band
                 255},
    S11 = S10#s{q_last = S10#s.q band 1},
    S12 = S11#s{q = 0 band 1},
    {V13, S14} = rd8(V1, S12),
    S15 = wt_reg8(F_to_r, V13, S14),
    {ok, S15}.
i4_ld(F_to_r, F_from_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case
            F_to_r =:= 6
            orelse
            F_from_r =:= 6
        of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    S12 = wt_reg8(F_to_r, rt_reg8(F_from_r, S11), S11),
    {ok, S12}.
i5_ld(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    V2 = F_m_n band 255,
    S3 = S#s{cycles = S#s.cycles + 10},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    S12 = wr8(V1, V2, S11),
    {ok, S12}.
i6_ld(F_to_r, F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    {V2, V3} =
        case F_to_r =:= 6 of
            true ->
                {S, 10};
            false ->
                {S, 7}
        end,
    S4 = V2#s{cycles = V2#s.cycles + V3},
    V5 = S4#s.pc,
    {V6, S7} = rd8(V5, S4),
    {V8, V9} =
        case
            ((V6 =:= 203
              orelse
              V6 =:= 221)
             orelse
             V6 =:= 237)
            orelse
            V6 =:= 253
        of
            true ->
                {S7, 2};
            false ->
                {S7, 1}
        end,
    S10 =
        V8#s{refresh =
                 (V8#s.refresh band 128 bor (V8#s.refresh + V9) band 127)
                 band
                 255},
    S11 = S10#s{q_last = S10#s.q band 1},
    S12 = S11#s{q = 0 band 1},
    S13 = wt_reg8(F_to_r, V1, S12),
    {ok, S13}.
i7_ld(F_rr, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 7},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_reg16(F_rr, S9),
    {V11, S12} = rd8(V10, S9),
    S13 = S12#s{af = S12#s.af band 255 bor (V11 band 255 bsl 8)},
    S14 = S13#s{wz = (rt_reg16(F_rr, S13) + 1) band 65535},
    {ok, S14}.
i8_ld(F_rr, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 7},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_reg16(F_rr, S9),
    S11 = wr8(V10, (S9#s.af bsr 8) band 255, S9),
    S12 =
        S11#s{wz =
                  ((S11#s.af bsr 8) band 255 bsl 8
                   bor
                   (rt_reg16(F_rr, S11) + 1) band 255)
                  band
                  65535},
    {ok, S12}.
i9_ld(F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 13},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    S13 = S12#s{af = S12#s.af band 255 bor (V11 band 255 bsl 8)},
    S14 = S13#s{wz = (V1 + 1) band 65535},
    {ok, S14}.
i10_ld(F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 13},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wr8(V1, (S10#s.af bsr 8) band 255, S10),
    S12 =
        S11#s{wz =
                  ((S11#s.af bsr 8) band 255 bsl 8 bor (V1 + 1) band 255)
                  band
                  65535},
    {ok, S12}.
i11_ld(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 9},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.i,
    S11 = S9#s{af = S9#s.af band 255 bor (V10 band 255 bsl 8)},
    S12 =
        S11#s{af = S11#s.af band 65407 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V10 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V10 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V10 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    S19 = S18#s{af = S18#s.af band 65519 bor (0 band 1 bsl 4)},
    S20 = S19#s{af = S19#s.af band 65533 bor (0 band 1 bsl 1)},
    S21 = S20#s{af = S20#s.af band 65531 bor (S20#s.iff2 band 1 bsl 2)},
    {ok, S21}.
i12_ld(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 9},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.refresh,
    S11 = S9#s{af = S9#s.af band 255 bor (V10 band 255 bsl 8)},
    S12 =
        S11#s{af = S11#s.af band 65407 bor ((V10 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V10 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V10 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V10 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    S19 = S18#s{af = S18#s.af band 65519 bor (0 band 1 bsl 4)},
    S20 = S19#s{af = S19#s.af band 65533 bor (0 band 1 bsl 1)},
    S21 = S20#s{af = S20#s.af band 65531 bor (S20#s.iff2 band 1 bsl 2)},
    {ok, S21}.
i13_ld(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 9},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{i = (S9#s.af bsr 8) band 255 band 255},
    {ok, S10}.
i14_ld(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 9},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{refresh = (S9#s.af bsr 8) band 255 band 255},
    {ok, S10}.
i15_ld(F_y, F_r, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    S14 = wt_reg8(F_r, V12, S13),
    {ok, S14}.
i16_ld(F_y, F_r, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    S12 = wr8(V11, rt_reg8(F_r, S10), S10),
    {ok, S12}.
i17_ld(F_y, F_d, F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 19},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = S10#s{wz = (rt_xy(F_y, S10) + F_d) band 65535},
    V12 = S11#s.wz,
    S13 = wr8(V12, V1, S11),
    {ok, S13}.
i18_ld(F_r, F_s, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = wt_reg8_ix(F_r, rt_reg8_ix(F_s, S9), S9),
    {ok, S10}.
i19_ld(F_r, F_s, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = wt_reg8_iy(F_r, rt_reg8_iy(F_s, S9), S9),
    {ok, S10}.
i20_ld(F_r, F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 11},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wt_reg8_ix(F_r, V1, S10),
    {ok, S11}.
i21_ld(F_r, F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 11},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wt_reg8_iy(F_r, V1, S10),
    {ok, S11}.
i22_ld(F_dd, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 10},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wt_reg16(F_dd, V1, S10),
    {ok, S11}.
i23_ld(F_y, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 14},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wt_xy(F_y, V1, S10),
    {ok, S11}.
i24_ld(F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 16},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd16(V1, S10),
    S13 = S12#s{hl = V11 band 65535},
    S14 = S13#s{wz = (V1 + 1) band 65535},
    {ok, S14}.
i25_ld(F_dd, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 20},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd16(V1, S10),
    S13 = wt_reg16(F_dd, V11, S12),
    S14 = S13#s{wz = (V1 + 1) band 65535},
    {ok, S14}.
i26_ld(F_y, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 20},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd16(V1, S10),
    S13 = wt_xy(F_y, V11, S12),
    S14 = S13#s{wz = (V1 + 1) band 65535},
    {ok, S14}.
i27_ld(F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 16},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wr16(V1, S10#s.hl, S10),
    S12 = S11#s{wz = (V1 + 1) band 65535},
    {ok, S12}.
i28_ld(F_dd, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 20},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wr16(V1, rt_reg16(F_dd, S10), S10),
    S12 = S11#s{wz = (V1 + 1) band 65535},
    {ok, S12}.
i29_ld(F_y, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 20},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = wr16(V1, rt_xy(F_y, S10), S10),
    S12 = S11#s{wz = (V1 + 1) band 65535},
    {ok, S12}.
i30_ld(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 6},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{sp = S9#s.hl band 65535},
    {ok, S10}.
i31_ld(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 10},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{sp = rt_xy(F_y, S9) band 65535},
    {ok, S10}.
i32_push(F_qq, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 11},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_reg16_af(F_qq, S9),
    S11 = S9#s{sp = (S9#s.sp - 1) band 65535 band 65535},
    V12 = S11#s.sp,
    S13 = wr8(V12, (V10 bsr 8) band 255, S11),
    S14 = S13#s{sp = (S13#s.sp - 1) band 65535 band 65535},
    V15 = S14#s.sp,
    S16 = wr8(V15, V10 band 255, S14),
    {ok, S16}.
i33_push(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 15},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xy(F_y, S9),
    S11 = S9#s{sp = (S9#s.sp - 1) band 65535 band 65535},
    V12 = S11#s.sp,
    S13 = wr8(V12, (V10 bsr 8) band 255, S11),
    S14 = S13#s{sp = (S13#s.sp - 1) band 65535 band 65535},
    V15 = S14#s.sp,
    S16 = wr8(V15, V10 band 255, S14),
    {ok, S16}.
i34_pop(F_qq, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 10},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd8(V10, S9),
    S13 = S12#s{sp = (S12#s.sp + 1) band 65535 band 65535},
    V14 = S13#s.sp,
    {V15, S16} = rd8(V14, S13),
    S17 = S16#s{sp = (S16#s.sp + 1) band 65535 band 65535},
    S18 = wt_reg16_af(F_qq, V15 bsl 8 bor V11, S17),
    {ok, S18}.
i35_pop(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 14},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd8(V10, S9),
    S13 = S12#s{sp = (S12#s.sp + 1) band 65535 band 65535},
    V14 = S13#s.sp,
    {V15, S16} = rd8(V14, S13),
    S17 = S16#s{sp = (S16#s.sp + 1) band 65535 band 65535},
    S18 = wt_xy(F_y, V15 bsl 8 bor V11, S17),
    {ok, S18}.
i36_ex(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.de,
    S11 = S9#s{de = S9#s.hl band 65535},
    S12 = S11#s{hl = V10 band 65535},
    {ok, S12}.
i37_ex(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.af,
    S11 = S9#s{af = S9#s.af_s band 65535},
    S12 = S11#s{af_s = V10 band 65535},
    {ok, S12}.
i38_exx(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    S11 = S9#s{bc = S9#s.bc_s band 65535},
    S12 = S11#s{bc_s = V10 band 65535},
    V13 = S12#s.de,
    S14 = S12#s{de = S12#s.de_s band 65535},
    S15 = S14#s{de_s = V13 band 65535},
    V16 = S15#s.hl,
    S17 = S15#s{hl = S15#s.hl_s band 65535},
    S18 = S17#s{hl_s = V16 band 65535},
    {ok, S18}.
i39_ex(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd16(V10, S9),
    V13 = S12#s.sp,
    S14 = wr16(V13, S12#s.hl, S12),
    S15 = S14#s{hl = V11 band 65535},
    S16 = S15#s{wz = V11 band 65535},
    {ok, S16}.
i40_ex(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd16(V10, S9),
    V13 = S12#s.sp,
    S14 = wr16(V13, rt_xy(F_y, S12), S12),
    S15 = wt_xy(F_y, V11, S14),
    S16 = S15#s{wz = V11 band 65535},
    {ok, S16}.
i41_add(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255,
    V14 = V13 + V11 + 0,
    S15 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V13 band 15 + V11 band 15 + 0 > 15) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65534 bor (b2i(V14 > 255) band 1 bsl 0)},
    S17 =
        S16#s{af =
                  S16#s.af band 65531
                  bor
                  (b2i((V13 bxor V14) band (V11 bxor V14) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S18 = S17#s{af = S17#s.af band 65533 bor (0 band 1 bsl 1)},
    V19 = V14 band 255,
    S20 =
        S18#s{af = S18#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 255 bor (V14 band 255 band 255 bsl 8)},
    {ok, S27}.
i42_adc(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255,
    V14 = (S12#s.af bsr 0) band 1,
    V15 = V13 + V11 + V14,
    S16 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V13 band 15 + V11 band 15 + V14 > 15) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 > 255) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V13 bxor V15) band (V11 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    S28 = S27#s{af = S27#s.af band 255 bor (V15 band 255 band 255 bsl 8)},
    {ok, S28}.
i43_sbc(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255,
    V14 = (S12#s.af bsr 0) band 1,
    V15 = V13 - V11 - V14,
    S16 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V13 band 15 < V11 band 15 + V14) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V13 bxor V11) band (V13 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (1 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    S28 = S27#s{af = S27#s.af band 255 bor (V15 band 255 band 255 bsl 8)},
    {ok, S28}.
i44_add(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255,
    V14 = V13 + V12 + 0,
    S15 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V13 band 15 + V12 band 15 + 0 > 15) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65534 bor (b2i(V14 > 255) band 1 bsl 0)},
    S17 =
        S16#s{af =
                  S16#s.af band 65531
                  bor
                  (b2i((V13 bxor V14) band (V12 bxor V14) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S18 = S17#s{af = S17#s.af band 65533 bor (0 band 1 bsl 1)},
    V19 = V14 band 255,
    S20 =
        S18#s{af = S18#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 255 bor (V14 band 255 band 255 bsl 8)},
    {ok, S27}.
i45_adc(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255,
    V14 = (S11#s.af bsr 0) band 1,
    V15 = V13 + V12 + V14,
    S16 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V13 band 15 + V12 band 15 + V14 > 15) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 > 255) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V13 bxor V15) band (V12 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    S28 = S27#s{af = S27#s.af band 255 bor (V15 band 255 band 255 bsl 8)},
    {ok, S28}.
i46_sbc(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255,
    V14 = (S11#s.af bsr 0) band 1,
    V15 = V13 - V12 - V14,
    S16 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V13 band 15 < V12 band 15 + V14) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V13 bxor V12) band (V13 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (1 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    S28 = S27#s{af = S27#s.af band 255 bor (V15 band 255 band 255 bsl 8)},
    {ok, S28}.
i47_sub(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255,
    V14 = V13 - V11 - 0,
    S15 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V13 band 15 < V11 band 15 + 0) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65534 bor (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{af =
                  S16#s.af band 65531
                  bor
                  (b2i((V13 bxor V11) band (V13 bxor V14) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    V19 = V14 band 255,
    S20 =
        S18#s{af = S18#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 255 bor (V14 band 255 band 255 bsl 8)},
    {ok, S27}.
i48_and(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255 band V11,
    S14 =
        S12#s{af = S12#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V13 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V13 bxor (V13 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (1 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = S26#s{af = S26#s.af band 65534 bor (0 band 1 bsl 0)},
    S28 = S27#s{af = S27#s.af band 255 bor (V13 band 255 bsl 8)},
    {ok, S28}.
i49_xor(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255 bxor V11,
    S14 =
        S12#s{af = S12#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V13 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V13 bxor (V13 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (0 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = S26#s{af = S26#s.af band 65534 bor (0 band 1 bsl 0)},
    S28 = S27#s{af = S27#s.af band 255 bor (V13 band 255 bsl 8)},
    {ok, S28}.
i50_or(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255 bor V11,
    S14 =
        S12#s{af = S12#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V13 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V13 bxor (V13 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (0 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = S26#s{af = S26#s.af band 65534 bor (0 band 1 bsl 0)},
    S28 = S27#s{af = S27#s.af band 255 bor (V13 band 255 bsl 8)},
    {ok, S28}.
i51_cp(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 8) band 255,
    V14 = V13 - V11 - 0,
    S15 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V13 band 15 < V11 band 15 + 0) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65534 bor (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{af =
                  S16#s.af band 65531
                  bor
                  (b2i((V13 bxor V11) band (V13 bxor V14) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    V19 = V14 band 255,
    S20 =
        S18#s{af = S18#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    V27 = V14 band 255,
    S28 =
        S26#s{af = S26#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S29 =
        S28#s{af = S28#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S30 = S29#s{q = 1 band 1},
    {ok, S30}.
i52_sub(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255,
    V14 = V13 - V12 - 0,
    S15 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V13 band 15 < V12 band 15 + 0) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65534 bor (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{af =
                  S16#s.af band 65531
                  bor
                  (b2i((V13 bxor V12) band (V13 bxor V14) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    V19 = V14 band 255,
    S20 =
        S18#s{af = S18#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 255 bor (V14 band 255 band 255 bsl 8)},
    {ok, S27}.
i53_and(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255 band V12,
    S14 =
        S11#s{af = S11#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V13 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V13 bxor (V13 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (1 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = S26#s{af = S26#s.af band 65534 bor (0 band 1 bsl 0)},
    S28 = S27#s{af = S27#s.af band 255 bor (V13 band 255 bsl 8)},
    {ok, S28}.
i54_xor(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255 bxor V12,
    S14 =
        S11#s{af = S11#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V13 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V13 bxor (V13 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (0 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = S26#s{af = S26#s.af band 65534 bor (0 band 1 bsl 0)},
    S28 = S27#s{af = S27#s.af band 255 bor (V13 band 255 bsl 8)},
    {ok, S28}.
i55_or(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255 bor V12,
    S14 =
        S11#s{af = S11#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V13 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V13 bxor (V13 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (0 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = S26#s{af = S26#s.af band 65534 bor (0 band 1 bsl 0)},
    S28 = S27#s{af = S27#s.af band 255 bor (V13 band 255 bsl 8)},
    {ok, S28}.
i56_cp(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 7};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 8) band 255,
    V14 = V13 - V12 - 0,
    S15 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V13 band 15 < V12 band 15 + 0) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65534 bor (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{af =
                  S16#s.af band 65531
                  bor
                  (b2i((V13 bxor V12) band (V13 bxor V14) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    V19 = V14 band 255,
    S20 =
        S18#s{af = S18#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    V27 = V14 band 255,
    S28 =
        S26#s{af = S26#s.af band 65503 bor ((V12 bsr 5) band 1 band 1 bsl 5)},
    S29 =
        S28#s{af = S28#s.af band 65527 bor ((V12 bsr 3) band 1 band 1 bsl 3)},
    S30 = S29#s{q = 1 band 1},
    {ok, S30}.
i57_add(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255,
    V12 = V11 + V1 + 0,
    S13 =
        S10#s{af =
                  S10#s.af band 65519
                  bor
                  (b2i(V11 band 15 + V1 band 15 + 0 > 15) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 255) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V12) band (V1 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (0 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 = S24#s{af = S24#s.af band 255 bor (V12 band 255 band 255 bsl 8)},
    {ok, S25}.
i58_adc(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255,
    V12 = (S10#s.af bsr 0) band 1,
    V13 = V11 + V1 + V12,
    S14 =
        S10#s{af =
                  S10#s.af band 65519
                  bor
                  (b2i(V11 band 15 + V1 band 15 + V12 > 15) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65534 bor (b2i(V13 > 255) band 1 bsl 0)},
    S16 =
        S15#s{af =
                  S15#s.af band 65531
                  bor
                  (b2i((V11 bxor V13) band (V1 bxor V13) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (0 band 1 bsl 1)},
    V18 = V13 band 255,
    S19 =
        S17#s{af = S17#s.af band 65407 bor ((V18 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V18 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V18 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V18 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 = S25#s{af = S25#s.af band 255 bor (V13 band 255 band 255 bsl 8)},
    {ok, S26}.
i59_sbc(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255,
    V12 = (S10#s.af bsr 0) band 1,
    V13 = V11 - V1 - V12,
    S14 =
        S10#s{af =
                  S10#s.af band 65519
                  bor
                  (b2i(V11 band 15 < V1 band 15 + V12) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65534 bor (b2i(V13 < 0) band 1 bsl 0)},
    S16 =
        S15#s{af =
                  S15#s.af band 65531
                  bor
                  (b2i((V11 bxor V1) band (V11 bxor V13) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (1 band 1 bsl 1)},
    V18 = V13 band 255,
    S19 =
        S17#s{af = S17#s.af band 65407 bor ((V18 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V18 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V18 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V18 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 = S25#s{af = S25#s.af band 255 bor (V13 band 255 band 255 bsl 8)},
    {ok, S26}.
i60_sub(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255,
    V12 = V11 - V1 - 0,
    S13 =
        S10#s{af =
                  S10#s.af band 65519
                  bor
                  (b2i(V11 band 15 < V1 band 15 + 0) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V1) band (V11 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 = S24#s{af = S24#s.af band 255 bor (V12 band 255 band 255 bsl 8)},
    {ok, S25}.
i61_and(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255 band V1,
    S12 =
        S10#s{af = S10#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (1 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i62_xor(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255 bxor V1,
    S12 =
        S10#s{af = S10#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (0 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i63_or(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255 bor V1,
    S12 =
        S10#s{af = S10#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (0 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i64_cp(F_m_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = F_m_n band 255,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = (S10#s.af bsr 8) band 255,
    V12 = V11 - V1 - 0,
    S13 =
        S10#s{af =
                  S10#s.af band 65519
                  bor
                  (b2i(V11 band 15 < V1 band 15 + 0) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V1) band (V11 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    V25 = V12 band 255,
    S26 = S24#s{af = S24#s.af band 65503 bor ((V1 bsr 5) band 1 band 1 bsl 5)},
    S27 = S26#s{af = S26#s.af band 65527 bor ((V1 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    {ok, S28}.
i65_add(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255,
    V15 = V14 + V12 + 0,
    S16 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V14 band 15 + V12 band 15 + 0 > 15) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 > 255) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V14 bxor V15) band (V12 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    S28 = S27#s{af = S27#s.af band 255 bor (V15 band 255 band 255 bsl 8)},
    {ok, S28}.
i66_adc(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255,
    V15 = (S13#s.af bsr 0) band 1,
    V16 = V14 + V12 + V15,
    S17 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V14 band 15 + V12 band 15 + V15 > 15) band 1 bsl 4)},
    S18 = S17#s{af = S17#s.af band 65534 bor (b2i(V16 > 255) band 1 bsl 0)},
    S19 =
        S18#s{af =
                  S18#s.af band 65531
                  bor
                  (b2i((V14 bxor V16) band (V12 bxor V16) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S20 = S19#s{af = S19#s.af band 65533 bor (0 band 1 bsl 1)},
    V21 = V16 band 255,
    S22 =
        S20#s{af = S20#s.af band 65407 bor ((V21 bsr 7) band 1 band 1 bsl 7)},
    {V23, V24} =
        case V21 =:= 0 of
            true ->
                {S22, 1};
            false ->
                {S22, 0}
        end,
    S25 = V23#s{af = V23#s.af band 65471 bor (V24 band 1 bsl 6)},
    S26 =
        S25#s{af = S25#s.af band 65503 bor ((V21 bsr 5) band 1 band 1 bsl 5)},
    S27 =
        S26#s{af = S26#s.af band 65527 bor ((V21 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    S29 = S28#s{af = S28#s.af band 255 bor (V16 band 255 band 255 bsl 8)},
    {ok, S29}.
i67_sbc(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255,
    V15 = (S13#s.af bsr 0) band 1,
    V16 = V14 - V12 - V15,
    S17 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V14 band 15 < V12 band 15 + V15) band 1 bsl 4)},
    S18 = S17#s{af = S17#s.af band 65534 bor (b2i(V16 < 0) band 1 bsl 0)},
    S19 =
        S18#s{af =
                  S18#s.af band 65531
                  bor
                  (b2i((V14 bxor V12) band (V14 bxor V16) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S20 = S19#s{af = S19#s.af band 65533 bor (1 band 1 bsl 1)},
    V21 = V16 band 255,
    S22 =
        S20#s{af = S20#s.af band 65407 bor ((V21 bsr 7) band 1 band 1 bsl 7)},
    {V23, V24} =
        case V21 =:= 0 of
            true ->
                {S22, 1};
            false ->
                {S22, 0}
        end,
    S25 = V23#s{af = V23#s.af band 65471 bor (V24 band 1 bsl 6)},
    S26 =
        S25#s{af = S25#s.af band 65503 bor ((V21 bsr 5) band 1 band 1 bsl 5)},
    S27 =
        S26#s{af = S26#s.af band 65527 bor ((V21 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    S29 = S28#s{af = S28#s.af band 255 bor (V16 band 255 band 255 bsl 8)},
    {ok, S29}.
i68_sub(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255,
    V15 = V14 - V12 - 0,
    S16 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V14 band 15 < V12 band 15 + 0) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V14 bxor V12) band (V14 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (1 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    S28 = S27#s{af = S27#s.af band 255 bor (V15 band 255 band 255 bsl 8)},
    {ok, S28}.
i69_and(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255 band V12,
    S15 =
        S13#s{af = S13#s.af band 65407 bor ((V14 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V14 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    V22 = V14 bxor (V14 bsr 4),
    V23 = V22 bxor (V22 bsr 2),
    V24 = V23 bxor (V23 bsr 1),
    S25 =
        S21#s{af =
                  S21#s.af band 65531 bor (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
    S26 = S25#s{af = S25#s.af band 65519 bor (1 band 1 bsl 4)},
    S27 = S26#s{af = S26#s.af band 65533 bor (0 band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (0 band 1 bsl 0)},
    S29 = S28#s{af = S28#s.af band 255 bor (V14 band 255 bsl 8)},
    {ok, S29}.
i70_xor(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255 bxor V12,
    S15 =
        S13#s{af = S13#s.af band 65407 bor ((V14 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V14 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    V22 = V14 bxor (V14 bsr 4),
    V23 = V22 bxor (V22 bsr 2),
    V24 = V23 bxor (V23 bsr 1),
    S25 =
        S21#s{af =
                  S21#s.af band 65531 bor (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
    S26 = S25#s{af = S25#s.af band 65519 bor (0 band 1 bsl 4)},
    S27 = S26#s{af = S26#s.af band 65533 bor (0 band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (0 band 1 bsl 0)},
    S29 = S28#s{af = S28#s.af band 255 bor (V14 band 255 bsl 8)},
    {ok, S29}.
i71_or(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255 bor V12,
    S15 =
        S13#s{af = S13#s.af band 65407 bor ((V14 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V14 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    V22 = V14 bxor (V14 bsr 4),
    V23 = V22 bxor (V22 bsr 2),
    V24 = V23 bxor (V23 bsr 1),
    S25 =
        S21#s{af =
                  S21#s.af band 65531 bor (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
    S26 = S25#s{af = S25#s.af band 65519 bor (0 band 1 bsl 4)},
    S27 = S26#s{af = S26#s.af band 65533 bor (0 band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (0 band 1 bsl 0)},
    S29 = S28#s{af = S28#s.af band 255 bor (V14 band 255 bsl 8)},
    {ok, S29}.
i72_cp(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 19},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 8) band 255,
    V15 = V14 - V12 - 0,
    S16 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V14 band 15 < V12 band 15 + 0) band 1 bsl 4)},
    S17 = S16#s{af = S16#s.af band 65534 bor (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{af =
                  S17#s.af band 65531
                  bor
                  (b2i((V14 bxor V12) band (V14 bxor V15) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S19 = S18#s{af = S18#s.af band 65533 bor (1 band 1 bsl 1)},
    V20 = V15 band 255,
    S21 =
        S19#s{af = S19#s.af band 65407 bor ((V20 bsr 7) band 1 band 1 bsl 7)},
    {V22, V23} =
        case V20 =:= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 0}
        end,
    S24 = V22#s{af = V22#s.af band 65471 bor (V23 band 1 bsl 6)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V20 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V20 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    V28 = V15 band 255,
    S29 =
        S27#s{af = S27#s.af band 65503 bor ((V12 bsr 5) band 1 band 1 bsl 5)},
    S30 =
        S29#s{af = S29#s.af band 65527 bor ((V12 bsr 3) band 1 band 1 bsl 3)},
    S31 = S30#s{q = 1 band 1},
    {ok, S31}.
i73_add(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = V11 + V10 + 0,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 + V10 band 15 + 0 > 15) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 255) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V12) band (V10 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (0 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 = S24#s{af = S24#s.af band 255 bor (V12 band 255 band 255 bsl 8)},
    {ok, S25}.
i74_adc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = (S9#s.af bsr 0) band 1,
    V13 = V11 + V10 + V12,
    S14 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 + V10 band 15 + V12 > 15) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65534 bor (b2i(V13 > 255) band 1 bsl 0)},
    S16 =
        S15#s{af =
                  S15#s.af band 65531
                  bor
                  (b2i((V11 bxor V13) band (V10 bxor V13) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (0 band 1 bsl 1)},
    V18 = V13 band 255,
    S19 =
        S17#s{af = S17#s.af band 65407 bor ((V18 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V18 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V18 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V18 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 = S25#s{af = S25#s.af band 255 bor (V13 band 255 band 255 bsl 8)},
    {ok, S26}.
i75_sbc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = (S9#s.af bsr 0) band 1,
    V13 = V11 - V10 - V12,
    S14 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 < V10 band 15 + V12) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65534 bor (b2i(V13 < 0) band 1 bsl 0)},
    S16 =
        S15#s{af =
                  S15#s.af band 65531
                  bor
                  (b2i((V11 bxor V10) band (V11 bxor V13) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (1 band 1 bsl 1)},
    V18 = V13 band 255,
    S19 =
        S17#s{af = S17#s.af band 65407 bor ((V18 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V18 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V18 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V18 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 = S25#s{af = S25#s.af band 255 bor (V13 band 255 band 255 bsl 8)},
    {ok, S26}.
i76_sub(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = V11 - V10 - 0,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 < V10 band 15 + 0) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V10) band (V11 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 = S24#s{af = S24#s.af band 255 bor (V12 band 255 band 255 bsl 8)},
    {ok, S25}.
i77_and(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255 band V10,
    S12 = S9#s{af = S9#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (1 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i78_xor(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255 bxor V10,
    S12 = S9#s{af = S9#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (0 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i79_or(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255 bor V10,
    S12 = S9#s{af = S9#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (0 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i80_cp(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = V11 - V10 - 0,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 < V10 band 15 + 0) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V10) band (V11 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    V25 = V12 band 255,
    S26 =
        S24#s{af = S24#s.af band 65503 bor ((V10 bsr 5) band 1 band 1 bsl 5)},
    S27 =
        S26#s{af = S26#s.af band 65527 bor ((V10 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    {ok, S28}.
i81_add(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = V11 + V10 + 0,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 + V10 band 15 + 0 > 15) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 255) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V12) band (V10 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (0 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 = S24#s{af = S24#s.af band 255 bor (V12 band 255 band 255 bsl 8)},
    {ok, S25}.
i82_adc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = (S9#s.af bsr 0) band 1,
    V13 = V11 + V10 + V12,
    S14 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 + V10 band 15 + V12 > 15) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65534 bor (b2i(V13 > 255) band 1 bsl 0)},
    S16 =
        S15#s{af =
                  S15#s.af band 65531
                  bor
                  (b2i((V11 bxor V13) band (V10 bxor V13) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (0 band 1 bsl 1)},
    V18 = V13 band 255,
    S19 =
        S17#s{af = S17#s.af band 65407 bor ((V18 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V18 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V18 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V18 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 = S25#s{af = S25#s.af band 255 bor (V13 band 255 band 255 bsl 8)},
    {ok, S26}.
i83_sbc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = (S9#s.af bsr 0) band 1,
    V13 = V11 - V10 - V12,
    S14 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 < V10 band 15 + V12) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65534 bor (b2i(V13 < 0) band 1 bsl 0)},
    S16 =
        S15#s{af =
                  S15#s.af band 65531
                  bor
                  (b2i((V11 bxor V10) band (V11 bxor V13) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (1 band 1 bsl 1)},
    V18 = V13 band 255,
    S19 =
        S17#s{af = S17#s.af band 65407 bor ((V18 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V18 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V18 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V18 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 = S25#s{af = S25#s.af band 255 bor (V13 band 255 band 255 bsl 8)},
    {ok, S26}.
i84_sub(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = V11 - V10 - 0,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 < V10 band 15 + 0) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V10) band (V11 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 = S24#s{af = S24#s.af band 255 bor (V12 band 255 band 255 bsl 8)},
    {ok, S25}.
i85_and(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255 band V10,
    S12 = S9#s{af = S9#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (1 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i86_xor(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255 bxor V10,
    S12 = S9#s{af = S9#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (0 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i87_or(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255 bor V10,
    S12 = S9#s{af = S9#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V13, V14} =
        case V11 =:= 0 of
            true ->
                {S12, 1};
            false ->
                {S12, 0}
        end,
    S15 = V13#s{af = V13#s.af band 65471 bor (V14 band 1 bsl 6)},
    S16 =
        S15#s{af = S15#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    V19 = V11 bxor (V11 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S18#s{af =
                  S18#s.af band 65531 bor (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (0 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 = S24#s{af = S24#s.af band 65534 bor (0 band 1 bsl 0)},
    S26 = S25#s{af = S25#s.af band 255 bor (V11 band 255 bsl 8)},
    {ok, S26}.
i88_cp(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (S9#s.af bsr 8) band 255,
    V12 = V11 - V10 - 0,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V11 band 15 < V10 band 15 + 0) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V11 bxor V10) band (V11 bxor V12) band 128 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = V12 band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    V25 = V12 band 255,
    S26 =
        S24#s{af = S24#s.af band 65503 bor ((V10 bsr 5) band 1 band 1 bsl 5)},
    S27 =
        S26#s{af = S26#s.af band 65527 bor ((V10 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    {ok, S28}.
i89_inc(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 11},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (V11 + 1) band 255,
    S14 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V11 band 15 =:= 15) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65531 bor (b2i(V11 =:= 127) band 1 bsl 2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (0 band 1 bsl 1)},
    S17 =
        S16#s{af = S16#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V13 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    S24 = wr8(V1, V13, S23),
    {ok, S24}.
i90_dec(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 11},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (V11 - 1) band 255,
    S14 =
        S12#s{af =
                  S12#s.af band 65519
                  bor
                  (b2i(V11 band 15 =:= 0) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65531 bor (b2i(V11 =:= 128) band 1 bsl 2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    S17 =
        S16#s{af = S16#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V13 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    S24 = wr8(V1, V13, S23),
    {ok, S24}.
i91_inc(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 11};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (V12 + 1) band 255,
    S14 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V12 band 15 =:= 15) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65531 bor (b2i(V12 =:= 127) band 1 bsl 2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (0 band 1 bsl 1)},
    S17 =
        S16#s{af = S16#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V13 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    S24 = wt_reg8(F_m_r, V13, S23),
    {ok, S24}.
i92_dec(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 11};
            false ->
                {S, 4}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (V12 - 1) band 255,
    S14 =
        S11#s{af =
                  S11#s.af band 65519
                  bor
                  (b2i(V12 band 15 =:= 0) band 1 bsl 4)},
    S15 = S14#s{af = S14#s.af band 65531 bor (b2i(V12 =:= 128) band 1 bsl 2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    S17 =
        S16#s{af = S16#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V13 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    S24 = wt_reg8(F_m_r, V13, S23),
    {ok, S24}.
i93_inc(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (V12 + 1) band 255,
    S15 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V12 band 15 =:= 15) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65531 bor (b2i(V12 =:= 127) band 1 bsl 2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (0 band 1 bsl 1)},
    S18 =
        S17#s{af = S17#s.af band 65407 bor ((V14 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V14 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    V25 = S24#s.wz,
    S26 = wr8(V25, V14, S24),
    {ok, S26}.
i94_dec(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (V12 - 1) band 255,
    S15 =
        S13#s{af =
                  S13#s.af band 65519
                  bor
                  (b2i(V12 band 15 =:= 0) band 1 bsl 4)},
    S16 = S15#s{af = S15#s.af band 65531 bor (b2i(V12 =:= 128) band 1 bsl 2)},
    S17 = S16#s{af = S16#s.af band 65533 bor (1 band 1 bsl 1)},
    S18 =
        S17#s{af = S17#s.af band 65407 bor ((V14 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V14 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    V25 = S24#s.wz,
    S26 = wr8(V25, V14, S24),
    {ok, S26}.
i95_inc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (V10 + 1) band 255,
    S12 =
        S9#s{af =
                 S9#s.af band 65519 bor (b2i(V10 band 15 =:= 15) band 1 bsl 4)},
    S13 = S12#s{af = S12#s.af band 65531 bor (b2i(V10 =:= 127) band 1 bsl 2)},
    S14 = S13#s{af = S13#s.af band 65533 bor (0 band 1 bsl 1)},
    S15 =
        S14#s{af = S14#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V11 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    S22 = wt_xh(F_r, V11, S21),
    {ok, S22}.
i96_dec(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_xh(F_r, S9),
    V11 = (V10 - 1) band 255,
    S12 =
        S9#s{af = S9#s.af band 65519 bor (b2i(V10 band 15 =:= 0) band 1 bsl 4)},
    S13 = S12#s{af = S12#s.af band 65531 bor (b2i(V10 =:= 128) band 1 bsl 2)},
    S14 = S13#s{af = S13#s.af band 65533 bor (1 band 1 bsl 1)},
    S15 =
        S14#s{af = S14#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V11 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    S22 = wt_xh(F_r, V11, S21),
    {ok, S22}.
i97_inc(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (V10 + 1) band 255,
    S12 =
        S9#s{af =
                 S9#s.af band 65519 bor (b2i(V10 band 15 =:= 15) band 1 bsl 4)},
    S13 = S12#s{af = S12#s.af band 65531 bor (b2i(V10 =:= 127) band 1 bsl 2)},
    S14 = S13#s{af = S13#s.af band 65533 bor (0 band 1 bsl 1)},
    S15 =
        S14#s{af = S14#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V11 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    S22 = wt_yh(F_r, V11, S21),
    {ok, S22}.
i98_dec(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = rt_yh(F_r, S9),
    V11 = (V10 - 1) band 255,
    S12 =
        S9#s{af = S9#s.af band 65519 bor (b2i(V10 band 15 =:= 0) band 1 bsl 4)},
    S13 = S12#s{af = S12#s.af band 65531 bor (b2i(V10 =:= 128) band 1 bsl 2)},
    S14 = S13#s{af = S13#s.af band 65533 bor (1 band 1 bsl 1)},
    S15 =
        S14#s{af = S14#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V11 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    S22 = wt_yh(F_r, V11, S21),
    {ok, S22}.
i99_add(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 11},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    V11 = rt_reg16(F_ss, S9),
    V12 = V10 + V11,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V10 band 4095 + V11 band 4095 > 4095) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 65535) band 1 bsl 0)},
    S15 = S14#s{af = S14#s.af band 65533 bor (0 band 1 bsl 1)},
    V16 = V12 bsr 8,
    S17 =
        S15#s{af = S15#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S18 =
        S17#s{af = S17#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S19 = S18#s{q = 1 band 1},
    S20 = S19#s{wz = (V10 + 1) band 65535},
    S21 = S20#s{hl = V12 band 65535 band 65535},
    {ok, S21}.
i100_adc(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 15},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    V11 = rt_reg16(F_ss, S9),
    V12 = V10 + V11 + (S9#s.af bsr 0) band 1,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V10 band 4095 + V11 band 4095 + (S9#s.af bsr 0) band 1
                      >
                      4095)
                  band
                  1
                  bsl
                  4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 65535) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V10 bxor V12) band (V11 bxor V12) band 32768 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (0 band 1 bsl 1)},
    V17 = (V12 bsr 8) band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 =
        S24#s{af =
                  S24#s.af band 65471
                  bor
                  (b2i(V12 band 65535 =:= 0) band 1 bsl 6)},
    S26 = S25#s{wz = (V10 + 1) band 65535},
    S27 = S26#s{hl = V12 band 65535 band 65535},
    {ok, S27}.
i101_sbc(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 15},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    V11 = rt_reg16(F_ss, S9),
    V12 = V10 - V11 - (S9#s.af bsr 0) band 1,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V10 band 4095 < V11 band 4095 + (S9#s.af bsr 0) band 1)
                  band
                  1
                  bsl
                  4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 < 0) band 1 bsl 0)},
    S15 =
        S14#s{af =
                  S14#s.af band 65531
                  bor
                  (b2i((V10 bxor V11) band (V10 bxor V12) band 32768 =/= 0)
                   band
                   1
                   bsl
                   2)},
    S16 = S15#s{af = S15#s.af band 65533 bor (1 band 1 bsl 1)},
    V17 = (V12 bsr 8) band 255,
    S18 =
        S16#s{af = S16#s.af band 65407 bor ((V17 bsr 7) band 1 band 1 bsl 7)},
    {V19, V20} =
        case V17 =:= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 0}
        end,
    S21 = V19#s{af = V19#s.af band 65471 bor (V20 band 1 bsl 6)},
    S22 =
        S21#s{af = S21#s.af band 65503 bor ((V17 bsr 5) band 1 band 1 bsl 5)},
    S23 =
        S22#s{af = S22#s.af band 65527 bor ((V17 bsr 3) band 1 band 1 bsl 3)},
    S24 = S23#s{q = 1 band 1},
    S25 =
        S24#s{af =
                  S24#s.af band 65471
                  bor
                  (b2i(V12 band 65535 =:= 0) band 1 bsl 6)},
    S26 = S25#s{wz = (V10 + 1) band 65535},
    S27 = S26#s{hl = V12 band 65535 band 65535},
    {ok, S27}.
i102_add(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 15},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.ix,
    V11 = rt_reg16_ix(F_ss, S9),
    V12 = V10 + V11,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V10 band 4095 + V11 band 4095 > 4095) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 65535) band 1 bsl 0)},
    S15 = S14#s{af = S14#s.af band 65533 bor (0 band 1 bsl 1)},
    V16 = V12 bsr 8,
    S17 =
        S15#s{af = S15#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S18 =
        S17#s{af = S17#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S19 = S18#s{q = 1 band 1},
    S20 = S19#s{wz = (V10 + 1) band 65535},
    S21 = S20#s{ix = V12 band 65535 band 65535},
    {ok, S21}.
i103_add(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 15},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.iy,
    V11 = rt_reg16_iy(F_ss, S9),
    V12 = V10 + V11,
    S13 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(V10 band 4095 + V11 band 4095 > 4095) band 1 bsl 4)},
    S14 = S13#s{af = S13#s.af band 65534 bor (b2i(V12 > 65535) band 1 bsl 0)},
    S15 = S14#s{af = S14#s.af band 65533 bor (0 band 1 bsl 1)},
    V16 = V12 bsr 8,
    S17 =
        S15#s{af = S15#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S18 =
        S17#s{af = S17#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S19 = S18#s{q = 1 band 1},
    S20 = S19#s{wz = (V10 + 1) band 65535},
    S21 = S20#s{iy = V12 band 65535 band 65535},
    {ok, S21}.
i104_inc(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 6},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = wt_reg16(F_ss, rt_reg16(F_ss, S9) + 1, S9),
    {ok, S10}.
i105_dec(F_ss, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 6},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = wt_reg16(F_ss, rt_reg16(F_ss, S9) - 1, S9),
    {ok, S10}.
i106_inc(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 10},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = wt_xy(F_y, rt_xy(F_y, S9) + 1, S9),
    {ok, S10}.
i107_dec(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 10},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = wt_xy(F_y, rt_xy(F_y, S9) - 1, S9),
    {ok, S10}.
i108_daa(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255 band 15,
    {V11, V12} =
        case
            (S9#s.af bsr 4) band 1 =:= 1
            orelse
            V10 > 9
        of
            true ->
                {S9, 6};
            false ->
                {S9, 0}
        end,
    {V15, V16} =
        case
            (V11#s.af bsr 0) band 1 =:= 1
            orelse
            (V11#s.af bsr 8) band 255 > 153
        of
            true ->
                V13 = V12 bor 96,
                S14 = V11#s{af = V11#s.af band 65534 bor (1 band 1 bsl 0)},
                {S14, V13};
            false ->
                {V11, V12}
        end,
    {V21} =
        case (V15#s.af bsr 1) band 1 =:= 1 of
            true ->
                S17 =
                    V15#s{af =
                              V15#s.af band 65519
                              bor
                              (b2i((V15#s.af bsr 4) band 1 =:= 1
                                   andalso
                                   V10 < 6)
                               band
                               1
                               bsl
                               4)},
                S18 =
                    S17#s{af =
                              S17#s.af band 255
                              bor
                              (((S17#s.af bsr 8) band 255 - V16) band 255
                               bsl
                               8)},
                {S18};
            false ->
                S19 =
                    V15#s{af =
                              V15#s.af band 65519
                              bor
                              (b2i(V10 > 9) band 1 bsl 4)},
                S20 =
                    S19#s{af =
                              S19#s.af band 255
                              bor
                              (((S19#s.af bsr 8) band 255 + V16) band 255
                               bsl
                               8)},
                {S20}
        end,
    V22 = (V21#s.af bsr 8) band 255,
    S23 =
        V21#s{af = V21#s.af band 65407 bor ((V22 bsr 7) band 1 band 1 bsl 7)},
    {V24, V25} =
        case V22 =:= 0 of
            true ->
                {S23, 1};
            false ->
                {S23, 0}
        end,
    S26 = V24#s{af = V24#s.af band 65471 bor (V25 band 1 bsl 6)},
    S27 =
        S26#s{af = S26#s.af band 65503 bor ((V22 bsr 5) band 1 band 1 bsl 5)},
    S28 =
        S27#s{af = S27#s.af band 65527 bor ((V22 bsr 3) band 1 band 1 bsl 3)},
    S29 = S28#s{q = 1 band 1},
    V30 = V22 bxor (V22 bsr 4),
    V31 = V30 bxor (V30 bsr 2),
    V32 = V31 bxor (V31 bsr 1),
    S33 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V32 band 1 =:= 0) band 1 bsl 2)},
    {ok, S33}.
i109_cpl(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 =
        S9#s{af =
                 S9#s.af band 255
                 bor
                 (((S9#s.af bsr 8) band 255 bxor 255) band 255 bsl 8)},
    S11 = S10#s{af = S10#s.af band 65519 bor (1 band 1 bsl 4)},
    S12 = S11#s{af = S11#s.af band 65533 bor (1 band 1 bsl 1)},
    V13 = (S12#s.af bsr 8) band 255,
    S14 =
        S12#s{af = S12#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S15 =
        S14#s{af = S14#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S16 = S15#s{q = 1 band 1},
    {ok, S16}.
i110_neg(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255,
    V11 = 0 - V10 - 0,
    S12 =
        S9#s{af =
                 S9#s.af band 65519
                 bor
                 (b2i(0 < V10 band 15 + 0) band 1 bsl 4)},
    S13 = S12#s{af = S12#s.af band 65534 bor (b2i(V11 < 0) band 1 bsl 0)},
    S14 =
        S13#s{af =
                  S13#s.af band 65531
                  bor
                  (b2i((0 bxor V10) band (0 bxor V11) band 128 =/= 0) band 1
                   bsl
                   2)},
    S15 = S14#s{af = S14#s.af band 65533 bor (1 band 1 bsl 1)},
    V16 = V11 band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    S24 = S23#s{af = S23#s.af band 255 bor (V11 band 255 band 255 bsl 8)},
    {ok, S24}.
i111_ccf(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 =
        S9#s{af = S9#s.af band 65519 bor ((S9#s.af bsr 0) band 1 band 1 bsl 4)},
    S11 =
        S10#s{af =
                  S10#s.af band 65534
                  bor
                  (((S10#s.af bsr 0) band 1 bxor 1) band 1 bsl 0)},
    S12 = S11#s{af = S11#s.af band 65533 bor (0 band 1 bsl 1)},
    {V13, V14} =
        case S12#s.q_last =:= 1 of
            true ->
                {S12, 0};
            false ->
                {S12, S12#s.af band 255}
        end,
    V15 = (S12#s.af bsr 8) band 255 bor V14,
    S16 =
        V13#s{af = V13#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    {ok, S18}.
i112_scf(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{af = S9#s.af band 65534 bor (1 band 1 bsl 0)},
    S11 = S10#s{af = S10#s.af band 65519 bor (0 band 1 bsl 4)},
    S12 = S11#s{af = S11#s.af band 65533 bor (0 band 1 bsl 1)},
    {V13, V14} =
        case S12#s.q_last =:= 1 of
            true ->
                {S12, 0};
            false ->
                {S12, S12#s.af band 255}
        end,
    V15 = (S12#s.af bsr 8) band 255 bor V14,
    S16 =
        V13#s{af = V13#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S17 =
        S16#s{af = S16#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S18 = S17#s{q = 1 band 1},
    {ok, S18}.
i113_nop(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    {ok, S9}.
i114_di(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{iff1 = 0 band 1},
    S11 = S10#s{iff2 = 0 band 1},
    {ok, S11}.
i115_ei(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{iff1 = 1 band 1},
    S11 = S10#s{iff2 = 1 band 1},
    {ok, S11}.
i116_im(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{im = 0 band 3},
    {ok, S10}.
i117_im(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{im = 1 band 3},
    {ok, S10}.
i118_im(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{im = 2 band 3},
    {ok, S10}.
i119_rlca(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255,
    V11 = (S9#s.af bsr 0) band 1,
    S12 = S9#s{af = S9#s.af band 65534 bor ((V10 bsr 7) band 1 bsl 0)},
    S13 =
        S12#s{af =
                  S12#s.af band 255
                  bor
                  ((V10 bsl 1 bor (V10 bsr 7)) band 255 band 255 bsl 8)},
    V14 = (S13#s.af bsr 8) band 255,
    S15 =
        S13#s{af = S13#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S16 =
        S15#s{af = S15#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S17 = S16#s{q = 1 band 1},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    {ok, S19}.
i120_rrca(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255,
    V11 = (S9#s.af bsr 0) band 1,
    S12 = S9#s{af = S9#s.af band 65534 bor (V10 band 1 band 1 bsl 0)},
    S13 =
        S12#s{af =
                  S12#s.af band 255
                  bor
                  ((V10 bsr 1 bor (V10 bsl 7)) band 255 band 255 bsl 8)},
    V14 = (S13#s.af bsr 8) band 255,
    S15 =
        S13#s{af = S13#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S16 =
        S15#s{af = S15#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S17 = S16#s{q = 1 band 1},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    {ok, S19}.
i121_rla(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255,
    V11 = (S9#s.af bsr 0) band 1,
    S12 = S9#s{af = S9#s.af band 65534 bor ((V10 bsr 7) band 1 bsl 0)},
    S13 =
        S12#s{af =
                  S12#s.af band 255
                  bor
                  ((V10 bsl 1 bor V11) band 255 band 255 bsl 8)},
    V14 = (S13#s.af bsr 8) band 255,
    S15 =
        S13#s{af = S13#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S16 =
        S15#s{af = S15#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S17 = S16#s{q = 1 band 1},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    {ok, S19}.
i122_rra(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255,
    V11 = (S9#s.af bsr 0) band 1,
    S12 = S9#s{af = S9#s.af band 65534 bor (V10 band 1 band 1 bsl 0)},
    S13 =
        S12#s{af =
                  S12#s.af band 255
                  bor
                  ((V10 bsr 1 bor (V11 bsl 7)) band 255 bsl 8)},
    V14 = (S13#s.af bsr 8) band 255,
    S15 =
        S13#s{af = S13#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S16 =
        S15#s{af = S15#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S17 = S16#s{q = 1 band 1},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    {ok, S19}.
i123_rlc(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor ((V11 bsr 7) band 1 bsl 0)},
    V15 = (V11 bsl 1 bor (V11 bsr 7)) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i124_rrc(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor (V11 band 1 band 1 bsl 0)},
    V15 = (V11 bsr 1 bor (V11 bsl 7)) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i125_rl(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor ((V11 bsr 7) band 1 bsl 0)},
    V15 = (V11 bsl 1 bor V13) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i126_rr(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor (V11 band 1 band 1 bsl 0)},
    V15 = V11 bsr 1 bor (V13 bsl 7),
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i127_sla(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor ((V11 bsr 7) band 1 bsl 0)},
    V15 = (V11 bsl 1) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i128_sra(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor (V11 band 1 band 1 bsl 0)},
    V15 = V11 bsr 1 bor V11 band 128,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i129_sll(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor ((V11 bsr 7) band 1 bsl 0)},
    V15 = (V11 bsl 1 bor 1) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i130_srl(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = (S12#s.af bsr 0) band 1,
    S14 = S12#s{af = S12#s.af band 65534 bor (V11 band 1 band 1 bsl 0)},
    V15 = V11 bsr 1,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wr8(V1, V15, S28),
    {ok, S29}.
i131_rlc(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V15 = (V12 bsl 1 bor (V12 bsr 7)) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i132_rrc(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V15 = (V12 bsr 1 bor (V12 bsl 7)) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i133_rl(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V15 = (V12 bsl 1 bor V13) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i134_rr(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V15 = V12 bsr 1 bor (V13 bsl 7),
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i135_sla(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V15 = (V12 bsl 1) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i136_sra(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V15 = V12 bsr 1 bor V12 band 128,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i137_sll(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V15 = (V12 bsl 1 bor 1) band 255,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i138_srl(F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    V13 = (S11#s.af bsr 0) band 1,
    S14 = S11#s{af = S11#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V15 = V12 bsr 1,
    S16 =
        S14#s{af = S14#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    V23 = V15 bxor (V15 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S22#s{af =
                  S22#s.af band 65531 bor (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = S26#s{af = S26#s.af band 65519 bor (0 band 1 bsl 4)},
    S28 = S27#s{af = S27#s.af band 65533 bor (0 band 1 bsl 1)},
    S29 = wt_reg8(F_m_r, V15, S28),
    {ok, S29}.
i139_rlc(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V16 = (V12 bsl 1 bor (V12 bsr 7)) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i140_rrc(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V16 = (V12 bsr 1 bor (V12 bsl 7)) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i141_rl(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V16 = (V12 bsl 1 bor V14) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i142_rr(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V16 = V12 bsr 1 bor (V14 bsl 7),
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i143_sla(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V16 = (V12 bsl 1) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i144_sra(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V16 = V12 bsr 1 bor V12 band 128,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i145_sll(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor ((V12 bsr 7) band 1 bsl 0)},
    V16 = (V12 bsl 1 bor 1) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i146_srl(F_y, F_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = (S13#s.af bsr 0) band 1,
    S15 = S13#s{af = S13#s.af band 65534 bor (V12 band 1 band 1 bsl 0)},
    V16 = V12 bsr 1,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    V30 = S29#s.wz,
    S31 = wr8(V30, V16, S29),
    {ok, S31}.
i147_rld(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 18},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = S12#s.hl,
    S14 =
        wr8(V13,
            (V11 bsl 4 bor (S12#s.af bsr 8) band 255 band 15) band 255,
            S12),
    S15 =
        S14#s{af =
                  S14#s.af band 255
                  bor
                  (((S14#s.af bsr 8) band 255 band 240 bor (V11 bsr 4))
                   band
                   255
                   bsl
                   8)},
    V16 = (S15#s.af bsr 8) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    S30 = S29#s{wz = (S29#s.hl + 1) band 65535},
    {ok, S30}.
i148_rrd(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 18},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = S12#s.hl,
    S14 =
        wr8(V13,
            ((S12#s.af bsr 8) band 255 bsl 4 bor (V11 bsr 4)) band 255,
            S12),
    S15 =
        S14#s{af =
                  S14#s.af band 255
                  bor
                  (((S14#s.af bsr 8) band 255 band 240 bor V11 band 15)
                   band
                   255
                   bsl
                   8)},
    V16 = (S15#s.af bsr 8) band 255,
    S17 =
        S15#s{af = S15#s.af band 65407 bor ((V16 bsr 7) band 1 band 1 bsl 7)},
    {V18, V19} =
        case V16 =:= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 0}
        end,
    S20 = V18#s{af = V18#s.af band 65471 bor (V19 band 1 bsl 6)},
    S21 =
        S20#s{af = S20#s.af band 65503 bor ((V16 bsr 5) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af = S21#s.af band 65527 bor ((V16 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    V24 = V16 bxor (V16 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S23#s{af =
                  S23#s.af band 65531 bor (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = S27#s{af = S27#s.af band 65519 bor (0 band 1 bsl 4)},
    S29 = S28#s{af = S28#s.af band 65533 bor (0 band 1 bsl 1)},
    S30 = S29#s{wz = (S29#s.hl + 1) band 65535},
    {ok, S30}.
i149_bit(F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 12},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    V13 = S12#s.wz bsr 8,
    V14 = V11 band (1 bsl F_n),
    S15 =
        S12#s{af = S12#s.af band 65407 bor ((V14 bsr 7) band 1 band 1 bsl 7)},
    {V16, V17} =
        case V14 =:= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 0}
        end,
    S18 = V16#s{af = V16#s.af band 65471 bor (V17 band 1 bsl 6)},
    S19 =
        S18#s{af = S18#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S20 =
        S19#s{af = S19#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S21 = S20#s{q = 1 band 1},
    S22 =
        S21#s{af =
                  S21#s.af band 65531
                  bor
                  ((S21#s.af bsr 6) band 1 band 1 bsl 2)},
    S23 = S22#s{af = S22#s.af band 65519 bor (1 band 1 bsl 4)},
    S24 = S23#s{af = S23#s.af band 65533 bor (0 band 1 bsl 1)},
    S25 =
        S24#s{af = S24#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S26 =
        S25#s{af = S25#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S27 = S26#s{q = 1 band 1},
    {ok, S27}.
i150_bit(F_n, F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 12};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    {V13, V14} =
        case F_m_r =:= 6 of
            true ->
                {S11, S11#s.wz bsr 8};
            false ->
                {S11, V12}
        end,
    V15 = V12 band (1 bsl F_n),
    S16 =
        V13#s{af = V13#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    S23 =
        S22#s{af =
                  S22#s.af band 65531
                  bor
                  ((S22#s.af bsr 6) band 1 band 1 bsl 2)},
    S24 = S23#s{af = S23#s.af band 65519 bor (1 band 1 bsl 4)},
    S25 = S24#s{af = S24#s.af band 65533 bor (0 band 1 bsl 1)},
    S26 =
        S25#s{af = S25#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S27 =
        S26#s{af = S26#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    {ok, S28}.
i151_bit(F_y, F_d, F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 20},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = S13#s.wz bsr 8,
    V15 = V12 band (1 bsl F_n),
    S16 =
        S13#s{af = S13#s.af band 65407 bor ((V15 bsr 7) band 1 band 1 bsl 7)},
    {V17, V18} =
        case V15 =:= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 0}
        end,
    S19 = V17#s{af = V17#s.af band 65471 bor (V18 band 1 bsl 6)},
    S20 =
        S19#s{af = S19#s.af band 65503 bor ((V15 bsr 5) band 1 band 1 bsl 5)},
    S21 =
        S20#s{af = S20#s.af band 65527 bor ((V15 bsr 3) band 1 band 1 bsl 3)},
    S22 = S21#s{q = 1 band 1},
    S23 =
        S22#s{af =
                  S22#s.af band 65531
                  bor
                  ((S22#s.af bsr 6) band 1 band 1 bsl 2)},
    S24 = S23#s{af = S23#s.af band 65519 bor (1 band 1 bsl 4)},
    S25 = S24#s{af = S24#s.af band 65533 bor (0 band 1 bsl 1)},
    S26 =
        S25#s{af = S25#s.af band 65503 bor ((V14 bsr 5) band 1 band 1 bsl 5)},
    S27 =
        S26#s{af = S26#s.af band 65527 bor ((V14 bsr 3) band 1 band 1 bsl 3)},
    S28 = S27#s{q = 1 band 1},
    {ok, S28}.
i152_res(F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    S13 = wr8(V1, V11 band bnot (1 bsl F_n), S12),
    {ok, S13}.
i153_set(F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = S#s.hl,
    S2 = S#s{cycles = S#s.cycles + 15},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, S12} = rd8(V1, S10),
    S13 = wr8(V1, V11 bor (1 bsl F_n), S12),
    {ok, S13}.
i154_res(F_n, F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    S13 = wt_reg8(F_m_r, V12 band bnot (1 bsl F_n), S11),
    {ok, S13}.
i155_set(F_n, F_m_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    {V1, V2} =
        case F_m_r =:= 6 of
            true ->
                {S, 15};
            false ->
                {S, 8}
        end,
    S3 = V1#s{cycles = V1#s.cycles + V2},
    V4 = S3#s.pc,
    {V5, S6} = rd8(V4, S3),
    {V7, V8} =
        case
            ((V5 =:= 203
              orelse
              V5 =:= 221)
             orelse
             V5 =:= 237)
            orelse
            V5 =:= 253
        of
            true ->
                {S6, 2};
            false ->
                {S6, 1}
        end,
    S9 =
        V7#s{refresh =
                 (V7#s.refresh band 128 bor (V7#s.refresh + V8) band 127)
                 band
                 255},
    S10 = S9#s{q_last = S9#s.q band 1},
    S11 = S10#s{q = 0 band 1},
    V12 = rt_reg8(F_m_r, S11),
    S13 = wt_reg8(F_m_r, V12 bor (1 bsl F_n), S11),
    {ok, S13}.
i156_res(F_y, F_d, F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = S13#s.wz,
    S15 = wr8(V14, V12 band bnot (1 bsl F_n), S13),
    {ok, S15}.
i157_set(F_y, F_d, F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 65535},
    S1 = S#s{cycles = S#s.cycles + 23},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = (rt_xy(F_y, S9) + F_d) band 65535},
    V11 = S10#s.wz,
    {V12, S13} = rd8(V11, S10),
    V14 = S13#s.wz,
    S15 = wr8(V14, V12 bor (1 bsl F_n), S13),
    {ok, S15}.
i158_jp(F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 10},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = S10#s{npc = V1 band 65535},
    S12 = S11#s{wz = V1 band 65535},
    {ok, S12}.
i159_jp(F_cc, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 10},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = S10#s{wz = V1 band 65535},
    {V12, V13} =
        case F_cc of
            0 ->
                {S11, b2i((S11#s.af bsr 6) band 1 =:= 0)};
            1 ->
                {S11, b2i((S11#s.af bsr 6) band 1 =:= 1)};
            2 ->
                {S11, b2i((S11#s.af bsr 0) band 1 =:= 0)};
            3 ->
                {S11, b2i((S11#s.af bsr 0) band 1 =:= 1)};
            4 ->
                {S11, b2i((S11#s.af bsr 2) band 1 =:= 0)};
            5 ->
                {S11, b2i((S11#s.af bsr 2) band 1 =:= 1)};
            6 ->
                {S11, b2i((S11#s.af bsr 7) band 1 =:= 0)};
            7 ->
                {S11, b2i((S11#s.af bsr 7) band 1 =:= 1)};
            _ ->
                {S11, 0}
        end,
    {V15} =
        case V13 =/= 0 of
            true ->
                S14 = V12#s{npc = V1 band 65535},
                {S14};
            false ->
                {V12}
        end,
    {ok, V15}.
i160_jr(F_m_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_d + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = S10#s{npc = V1 band 65535},
    S12 = S11#s{wz = V1 band 65535},
    S13 = S12#s{cycles = S12#s.cycles + 5},
    {ok, S13}.
i161_jr(F_cc, F_m_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_d + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 7},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    {V11, V12} =
        case F_cc of
            0 ->
                {S10, b2i((S10#s.af bsr 6) band 1 =:= 0)};
            1 ->
                {S10, b2i((S10#s.af bsr 6) band 1 =:= 1)};
            2 ->
                {S10, b2i((S10#s.af bsr 0) band 1 =:= 0)};
            3 ->
                {S10, b2i((S10#s.af bsr 0) band 1 =:= 1)};
            4 ->
                {S10, b2i((S10#s.af bsr 2) band 1 =:= 0)};
            5 ->
                {S10, b2i((S10#s.af bsr 2) band 1 =:= 1)};
            6 ->
                {S10, b2i((S10#s.af bsr 7) band 1 =:= 0)};
            7 ->
                {S10, b2i((S10#s.af bsr 7) band 1 =:= 1)};
            _ ->
                {S10, 0}
        end,
    {V16} =
        case V12 =/= 0 of
            true ->
                S13 = V11#s{npc = V1 band 65535},
                S14 = S13#s{wz = V1 band 65535},
                S15 = S14#s{cycles = S14#s.cycles + 5},
                {S15};
            false ->
                {V11}
        end,
    {ok, V16}.
i162_jp(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 4},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{npc = S9#s.hl band 65535},
    {ok, S10}.
i163_jp(F_y, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 8},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{npc = rt_xy(F_y, S9) band 65535},
    {ok, S10}.
i164_djnz(F_m_d, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    V1 = (S#s.pc + F_m_d + 2) band 65535,
    S2 = S#s{cycles = S#s.cycles + 8},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 =
        S10#s{bc =
                  S10#s.bc band 255
                  bor
                  (((S10#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    {V15} =
        case (S11#s.bc bsr 8) band 255 =/= 0 of
            true ->
                S12 = S11#s{npc = V1 band 65535},
                S13 = S12#s{wz = V1 band 65535},
                S14 = S13#s{cycles = S13#s.cycles + 5},
                {S14};
            false ->
                {S11}
        end,
    {ok, V15}.
i165_call(F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 17},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = S10#s.pc + 3,
    S12 = S10#s{sp = (S10#s.sp - 1) band 65535 band 65535},
    V13 = S12#s.sp,
    S14 = wr8(V13, (V11 bsr 8) band 255, S12),
    S15 = S14#s{sp = (S14#s.sp - 1) band 65535 band 65535},
    V16 = S15#s.sp,
    S17 = wr8(V16, V11 band 255, S15),
    S18 = S17#s{npc = V1 band 65535},
    S19 = S18#s{wz = V1 band 65535},
    {ok, S19}.
i166_call(F_cc, F_m_nn, S0) ->
    S = S0#s{npc = (S0#s.pc + 3) band 65535},
    V1 = F_m_nn band 65535,
    S2 = S#s{cycles = S#s.cycles + 10},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    S11 = S10#s{wz = V1 band 65535},
    {V12, V13} =
        case F_cc of
            0 ->
                {S11, b2i((S11#s.af bsr 6) band 1 =:= 0)};
            1 ->
                {S11, b2i((S11#s.af bsr 6) band 1 =:= 1)};
            2 ->
                {S11, b2i((S11#s.af bsr 0) band 1 =:= 0)};
            3 ->
                {S11, b2i((S11#s.af bsr 0) band 1 =:= 1)};
            4 ->
                {S11, b2i((S11#s.af bsr 2) band 1 =:= 0)};
            5 ->
                {S11, b2i((S11#s.af bsr 2) band 1 =:= 1)};
            6 ->
                {S11, b2i((S11#s.af bsr 7) band 1 =:= 0)};
            7 ->
                {S11, b2i((S11#s.af bsr 7) band 1 =:= 1)};
            _ ->
                {S11, 0}
        end,
    {V23} =
        case V13 =/= 0 of
            true ->
                V14 = V12#s.pc + 3,
                S15 = V12#s{sp = (V12#s.sp - 1) band 65535 band 65535},
                V16 = S15#s.sp,
                S17 = wr8(V16, (V14 bsr 8) band 255, S15),
                S18 = S17#s{sp = (S17#s.sp - 1) band 65535 band 65535},
                V19 = S18#s.sp,
                S20 = wr8(V19, V14 band 255, S18),
                S21 = S20#s{npc = V1 band 65535},
                S22 = S21#s{cycles = S21#s.cycles + 7},
                {S22};
            false ->
                {V12}
        end,
    {ok, V23}.
i167_ret(S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 10},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd8(V10, S9),
    S13 = S12#s{sp = (S12#s.sp + 1) band 65535 band 65535},
    V14 = S13#s.sp,
    {V15, S16} = rd8(V14, S13),
    S17 = S16#s{sp = (S16#s.sp + 1) band 65535 band 65535},
    S18 = S17#s{wz = (V15 bsl 8 bor V11) band 65535},
    S19 = S18#s{npc = S18#s.wz band 65535},
    {ok, S19}.
i168_ret(F_cc, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    S1 = S#s{cycles = S#s.cycles + 5},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    {V10, V11} =
        case F_cc of
            0 ->
                {S9, b2i((S9#s.af bsr 6) band 1 =:= 0)};
            1 ->
                {S9, b2i((S9#s.af bsr 6) band 1 =:= 1)};
            2 ->
                {S9, b2i((S9#s.af bsr 0) band 1 =:= 0)};
            3 ->
                {S9, b2i((S9#s.af bsr 0) band 1 =:= 1)};
            4 ->
                {S9, b2i((S9#s.af bsr 2) band 1 =:= 0)};
            5 ->
                {S9, b2i((S9#s.af bsr 2) band 1 =:= 1)};
            6 ->
                {S9, b2i((S9#s.af bsr 7) band 1 =:= 0)};
            7 ->
                {S9, b2i((S9#s.af bsr 7) band 1 =:= 1)};
            _ ->
                {S9, 0}
        end,
    {V23} =
        case V11 =/= 0 of
            true ->
                V12 = V10#s.sp,
                {V13, S14} = rd8(V12, V10),
                S15 = S14#s{sp = (S14#s.sp + 1) band 65535 band 65535},
                V16 = S15#s.sp,
                {V17, S18} = rd8(V16, S15),
                S19 = S18#s{sp = (S18#s.sp + 1) band 65535 band 65535},
                S20 = S19#s{wz = (V17 bsl 8 bor V13) band 65535},
                S21 = S20#s{npc = S20#s.wz band 65535},
                S22 = S21#s{cycles = S21#s.cycles + 6},
                {S22};
            false ->
                {V10}
        end,
    {ok, V23}.
i169_reti(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 14},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd8(V10, S9),
    S13 = S12#s{sp = (S12#s.sp + 1) band 65535 band 65535},
    V14 = S13#s.sp,
    {V15, S16} = rd8(V14, S13),
    S17 = S16#s{sp = (S16#s.sp + 1) band 65535 band 65535},
    S18 = S17#s{wz = (V15 bsl 8 bor V11) band 65535},
    S19 = S18#s{npc = S18#s.wz band 65535},
    S20 = S19#s{iff1 = S19#s.iff2 band 1},
    {ok, S20}.
i170_retn(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 14},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.sp,
    {V11, S12} = rd8(V10, S9),
    S13 = S12#s{sp = (S12#s.sp + 1) band 65535 band 65535},
    V14 = S13#s.sp,
    {V15, S16} = rd8(V14, S13),
    S17 = S16#s{sp = (S16#s.sp + 1) band 65535 band 65535},
    S18 = S17#s{wz = (V15 bsl 8 bor V11) band 65535},
    S19 = S18#s{npc = S18#s.wz band 65535},
    S20 = S19#s{iff1 = S19#s.iff2 band 1},
    {ok, S20}.
i171_rst(F_p, S0) ->
    S = S0#s{npc = (S0#s.pc + 1) band 65535},
    V1 = F_p * 8 band 65535,
    S2 = S#s{cycles = S#s.cycles + 11},
    V3 = S2#s.pc,
    {V4, S5} = rd8(V3, S2),
    {V6, V7} =
        case
            ((V4 =:= 203
              orelse
              V4 =:= 221)
             orelse
             V4 =:= 237)
            orelse
            V4 =:= 253
        of
            true ->
                {S5, 2};
            false ->
                {S5, 1}
        end,
    S8 =
        V6#s{refresh =
                 (V6#s.refresh band 128 bor (V6#s.refresh + V7) band 127)
                 band
                 255},
    S9 = S8#s{q_last = S8#s.q band 1},
    S10 = S9#s{q = 0 band 1},
    V11 = S10#s.pc + 1,
    S12 = S10#s{sp = (S10#s.sp - 1) band 65535 band 65535},
    V13 = S12#s.sp,
    S14 = wr8(V13, (V11 bsr 8) band 255, S12),
    S15 = S14#s{sp = (S14#s.sp - 1) band 65535 band 65535},
    V16 = S15#s.sp,
    S17 = wr8(V16, V11 band 255, S15),
    S18 = S17#s{npc = V1 band 65535},
    S19 = S18#s{wz = V1 band 65535},
    {ok, S19}.
i172_in(F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 11},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    S10 = S9#s{wz = ((S9#s.af bsr 8) band 255 bsl 8 bor F_n + 1) band 65535},
    V11 = (S10#s.af bsr 8) band 255 bsl 8 bor F_n,
    {V12, S13} = in8(V11, S10),
    S14 = S13#s{af = S13#s.af band 255 bor (V12 band 255 bsl 8)},
    {ok, S14}.
i173_in(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 12},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    {V11, S12} = in8(V10, S9),
    S13 = S12#s{wz = (S12#s.bc + 1) band 65535},
    S14 =
        S13#s{af = S13#s.af band 65407 bor ((V11 bsr 7) band 1 band 1 bsl 7)},
    {V15, V16} =
        case V11 =:= 0 of
            true ->
                {S14, 1};
            false ->
                {S14, 0}
        end,
    S17 = V15#s{af = V15#s.af band 65471 bor (V16 band 1 bsl 6)},
    S18 =
        S17#s{af = S17#s.af band 65503 bor ((V11 bsr 5) band 1 band 1 bsl 5)},
    S19 =
        S18#s{af = S18#s.af band 65527 bor ((V11 bsr 3) band 1 band 1 bsl 3)},
    S20 = S19#s{q = 1 band 1},
    V21 = V11 bxor (V11 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S20#s{af =
                  S20#s.af band 65531 bor (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = S24#s{af = S24#s.af band 65519 bor (0 band 1 bsl 4)},
    S26 = S25#s{af = S25#s.af band 65533 bor (0 band 1 bsl 1)},
    S27 = wt_reg8(F_r, V11, S26),
    {ok, S27}.
i174_out(F_n, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 11},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = (S9#s.af bsr 8) band 255 bsl 8 bor F_n,
    V11 = (S9#s.af bsr 8) band 255,
    S12 = out8(V10, V11, S9),
    S13 =
        S12#s{wz =
                  ((S12#s.af bsr 8) band 255 bsl 8 bor (F_n + 1) band 255)
                  band
                  65535},
    {ok, S13}.
i175_out(F_r, S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 12},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    V11 = rt_reg8(F_r, S9),
    S12 = out8(V10, V11, S9),
    S13 = S12#s{wz = (S12#s.bc + 1) band 65535},
    {ok, S13}.
i176_ldi(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = S12#s.de,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{de = (S14#s.de + 1) band 65535},
    S16 = S15#s{hl = (S15#s.hl + 1) band 65535},
    S17 = S16#s{bc = (S16#s.bc - 1) band 65535},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    S20 =
        S19#s{af = S19#s.af band 65531 bor (b2i(S19#s.bc =/= 0) band 1 bsl 2)},
    S21 =
        S20#s{af =
                  S20#s.af band 65503
                  bor
                  (((S20#s.af bsr 8) band 255 + V11 bsr 1) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af =
                  S21#s.af band 65527
                  bor
                  (((S21#s.af bsr 8) band 255 + V11 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    {ok, S23}.
i177_ldir(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = S12#s.de,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{de = (S14#s.de + 1) band 65535},
    S16 = S15#s{hl = (S15#s.hl + 1) band 65535},
    S17 = S16#s{bc = (S16#s.bc - 1) band 65535},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    S20 =
        S19#s{af = S19#s.af band 65531 bor (b2i(S19#s.bc =/= 0) band 1 bsl 2)},
    S21 =
        S20#s{af =
                  S20#s.af band 65503
                  bor
                  (((S20#s.af bsr 8) band 255 + V11 bsr 1) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af =
                  S21#s.af band 65527
                  bor
                  (((S21#s.af bsr 8) band 255 + V11 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    {V31} =
        case S23#s.bc =/= 0 of
            true ->
                S24 = S23#s{npc = S23#s.pc band 65535},
                S25 = S24#s{cycles = S24#s.cycles + 5},
                S26 = S25#s{wz = (S25#s.pc + 1) band 65535},
                V27 = S26#s.pc bsr 8,
                S28 =
                    S26#s{af =
                              S26#s.af band 65503
                              bor
                              ((V27 bsr 5) band 1 band 1 bsl 5)},
                S29 =
                    S28#s{af =
                              S28#s.af band 65527
                              bor
                              ((V27 bsr 3) band 1 band 1 bsl 3)},
                S30 = S29#s{q = 1 band 1},
                {S30};
            false ->
                {S23}
        end,
    {ok, V31}.
i178_ldd(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = S12#s.de,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{de = (S14#s.de + -1) band 65535},
    S16 = S15#s{hl = (S15#s.hl + -1) band 65535},
    S17 = S16#s{bc = (S16#s.bc - 1) band 65535},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    S20 =
        S19#s{af = S19#s.af band 65531 bor (b2i(S19#s.bc =/= 0) band 1 bsl 2)},
    S21 =
        S20#s{af =
                  S20#s.af band 65503
                  bor
                  (((S20#s.af bsr 8) band 255 + V11 bsr 1) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af =
                  S21#s.af band 65527
                  bor
                  (((S21#s.af bsr 8) band 255 + V11 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    {ok, S23}.
i179_lddr(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = S12#s.de,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{de = (S14#s.de + -1) band 65535},
    S16 = S15#s{hl = (S15#s.hl + -1) band 65535},
    S17 = S16#s{bc = (S16#s.bc - 1) band 65535},
    S18 = S17#s{af = S17#s.af band 65519 bor (0 band 1 bsl 4)},
    S19 = S18#s{af = S18#s.af band 65533 bor (0 band 1 bsl 1)},
    S20 =
        S19#s{af = S19#s.af band 65531 bor (b2i(S19#s.bc =/= 0) band 1 bsl 2)},
    S21 =
        S20#s{af =
                  S20#s.af band 65503
                  bor
                  (((S20#s.af bsr 8) band 255 + V11 bsr 1) band 1 band 1 bsl 5)},
    S22 =
        S21#s{af =
                  S21#s.af band 65527
                  bor
                  (((S21#s.af bsr 8) band 255 + V11 bsr 3) band 1 band 1 bsl 3)},
    S23 = S22#s{q = 1 band 1},
    {V31} =
        case S23#s.bc =/= 0 of
            true ->
                S24 = S23#s{npc = S23#s.pc band 65535},
                S25 = S24#s{cycles = S24#s.cycles + 5},
                S26 = S25#s{wz = (S25#s.pc + 1) band 65535},
                V27 = S26#s.pc bsr 8,
                S28 =
                    S26#s{af =
                              S26#s.af band 65503
                              bor
                              ((V27 bsr 5) band 1 band 1 bsl 5)},
                S29 =
                    S28#s{af =
                              S28#s.af band 65527
                              bor
                              ((V27 bsr 3) band 1 band 1 bsl 3)},
                S30 = S29#s{q = 1 band 1},
                {S30};
            false ->
                {S23}
        end,
    {ok, V31}.
i180_cpi(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = ((S12#s.af bsr 8) band 255 - V11) band 255,
    S14 = S12#s{hl = (S12#s.hl + 1) band 65535},
    S15 = S14#s{bc = (S14#s.bc - 1) band 65535},
    S16 = S15#s{wz = (S15#s.wz + 1) band 65535},
    S17 =
        S16#s{af =
                  S16#s.af band 65519
                  bor
                  (b2i((S16#s.af bsr 8) band 255 band 15 < V11 band 15) band 1
                   bsl
                   4)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    S19 =
        S18#s{af = S18#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V13 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 =
        S25#s{af = S25#s.af band 65531 bor (b2i(S25#s.bc =/= 0) band 1 bsl 2)},
    S27 =
        S26#s{af =
                  S26#s.af band 65503
                  bor
                  ((V13 - (S26#s.af bsr 4) band 1 bsr 1) band 1 band 1 bsl 5)},
    S28 =
        S27#s{af =
                  S27#s.af band 65527
                  bor
                  ((V13 - (S27#s.af bsr 4) band 1 bsr 3) band 1 band 1 bsl 3)},
    {ok, S28}.
i181_cpir(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = ((S12#s.af bsr 8) band 255 - V11) band 255,
    S14 = S12#s{hl = (S12#s.hl + 1) band 65535},
    S15 = S14#s{bc = (S14#s.bc - 1) band 65535},
    S16 = S15#s{wz = (S15#s.wz + 1) band 65535},
    S17 =
        S16#s{af =
                  S16#s.af band 65519
                  bor
                  (b2i((S16#s.af bsr 8) band 255 band 15 < V11 band 15) band 1
                   bsl
                   4)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    S19 =
        S18#s{af = S18#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V13 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 =
        S25#s{af = S25#s.af band 65531 bor (b2i(S25#s.bc =/= 0) band 1 bsl 2)},
    S27 =
        S26#s{af =
                  S26#s.af band 65503
                  bor
                  ((V13 - (S26#s.af bsr 4) band 1 bsr 1) band 1 band 1 bsl 5)},
    S28 =
        S27#s{af =
                  S27#s.af band 65527
                  bor
                  ((V13 - (S27#s.af bsr 4) band 1 bsr 3) band 1 band 1 bsl 3)},
    {V36} =
        case
            S28#s.bc =/= 0
            andalso
            (S28#s.af bsr 6) band 1 =:= 0
        of
            true ->
                S29 = S28#s{npc = S28#s.pc band 65535},
                S30 = S29#s{cycles = S29#s.cycles + 5},
                S31 = S30#s{wz = (S30#s.pc + 1) band 65535},
                V32 = S31#s.pc bsr 8,
                S33 =
                    S31#s{af =
                              S31#s.af band 65503
                              bor
                              ((V32 bsr 5) band 1 band 1 bsl 5)},
                S34 =
                    S33#s{af =
                              S33#s.af band 65527
                              bor
                              ((V32 bsr 3) band 1 band 1 bsl 3)},
                S35 = S34#s{q = 1 band 1},
                {S35};
            false ->
                {S28}
        end,
    {ok, V36}.
i182_cpd(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = ((S12#s.af bsr 8) band 255 - V11) band 255,
    S14 = S12#s{hl = (S12#s.hl + -1) band 65535},
    S15 = S14#s{bc = (S14#s.bc - 1) band 65535},
    S16 = S15#s{wz = (S15#s.wz + -1) band 65535},
    S17 =
        S16#s{af =
                  S16#s.af band 65519
                  bor
                  (b2i((S16#s.af bsr 8) band 255 band 15 < V11 band 15) band 1
                   bsl
                   4)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    S19 =
        S18#s{af = S18#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V13 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 =
        S25#s{af = S25#s.af band 65531 bor (b2i(S25#s.bc =/= 0) band 1 bsl 2)},
    S27 =
        S26#s{af =
                  S26#s.af band 65503
                  bor
                  ((V13 - (S26#s.af bsr 4) band 1 bsr 1) band 1 band 1 bsl 5)},
    S28 =
        S27#s{af =
                  S27#s.af band 65527
                  bor
                  ((V13 - (S27#s.af bsr 4) band 1 bsr 3) band 1 band 1 bsl 3)},
    {ok, S28}.
i183_cpdr(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    V13 = ((S12#s.af bsr 8) band 255 - V11) band 255,
    S14 = S12#s{hl = (S12#s.hl + -1) band 65535},
    S15 = S14#s{bc = (S14#s.bc - 1) band 65535},
    S16 = S15#s{wz = (S15#s.wz + -1) band 65535},
    S17 =
        S16#s{af =
                  S16#s.af band 65519
                  bor
                  (b2i((S16#s.af bsr 8) band 255 band 15 < V11 band 15) band 1
                   bsl
                   4)},
    S18 = S17#s{af = S17#s.af band 65533 bor (1 band 1 bsl 1)},
    S19 =
        S18#s{af = S18#s.af band 65407 bor ((V13 bsr 7) band 1 band 1 bsl 7)},
    {V20, V21} =
        case V13 =:= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 0}
        end,
    S22 = V20#s{af = V20#s.af band 65471 bor (V21 band 1 bsl 6)},
    S23 =
        S22#s{af = S22#s.af band 65503 bor ((V13 bsr 5) band 1 band 1 bsl 5)},
    S24 =
        S23#s{af = S23#s.af band 65527 bor ((V13 bsr 3) band 1 band 1 bsl 3)},
    S25 = S24#s{q = 1 band 1},
    S26 =
        S25#s{af = S25#s.af band 65531 bor (b2i(S25#s.bc =/= 0) band 1 bsl 2)},
    S27 =
        S26#s{af =
                  S26#s.af band 65503
                  bor
                  ((V13 - (S26#s.af bsr 4) band 1 bsr 1) band 1 band 1 bsl 5)},
    S28 =
        S27#s{af =
                  S27#s.af band 65527
                  bor
                  ((V13 - (S27#s.af bsr 4) band 1 bsr 3) band 1 band 1 bsl 3)},
    {V36} =
        case
            S28#s.bc =/= 0
            andalso
            (S28#s.af bsr 6) band 1 =:= 0
        of
            true ->
                S29 = S28#s{npc = S28#s.pc band 65535},
                S30 = S29#s{cycles = S29#s.cycles + 5},
                S31 = S30#s{wz = (S30#s.pc + 1) band 65535},
                V32 = S31#s.pc bsr 8,
                S33 =
                    S31#s{af =
                              S31#s.af band 65503
                              bor
                              ((V32 bsr 5) band 1 band 1 bsl 5)},
                S34 =
                    S33#s{af =
                              S33#s.af band 65527
                              bor
                              ((V32 bsr 3) band 1 band 1 bsl 3)},
                S35 = S34#s{q = 1 band 1},
                {S35};
            false ->
                {S28}
        end,
    {ok, V36}.
i184_ini(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    {V11, S12} = in8(V10, S9),
    V13 = S12#s.hl,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{wz = (S14#s.bc + 1) band 65535},
    S16 =
        S15#s{bc =
                  S15#s.bc band 255
                  bor
                  (((S15#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    S17 = S16#s{hl = (S16#s.hl + 1) band 65535},
    V18 = V11 + ((S17#s.bc bsr 0) band 255 + 1) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {ok, S34}.
i185_inir(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    {V11, S12} = in8(V10, S9),
    V13 = S12#s.hl,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{wz = (S14#s.bc + 1) band 65535},
    S16 =
        S15#s{bc =
                  S15#s.bc band 255
                  bor
                  (((S15#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    S17 = S16#s{hl = (S16#s.hl + 1) band 65535},
    V18 = V11 + ((S17#s.bc bsr 0) band 255 + 1) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {V61} =
        case (S34#s.bc bsr 8) band 255 =/= 0 of
            true ->
                S35 = S34#s{npc = S34#s.pc band 65535},
                S36 = S35#s{cycles = S35#s.cycles + 5},
                S37 = S36#s{wz = (S36#s.pc + 1) band 65535},
                V38 = S37#s.pc bsr 8,
                S39 =
                    S37#s{af =
                              S37#s.af band 65503
                              bor
                              ((V38 bsr 5) band 1 band 1 bsl 5)},
                S40 =
                    S39#s{af =
                              S39#s.af band 65527
                              bor
                              ((V38 bsr 3) band 1 band 1 bsl 3)},
                S41 = S40#s{q = 1 band 1},
                {V60} =
                    case (S41#s.af bsr 0) band 1 =:= 1 of
                        true ->
                            {V54} =
                                case (S41#s.af bsr 1) band 1 =:= 1 of
                                    true ->
                                        V42 =
                                            ((S41#s.bc bsr 8) band 255 - 1)
                                            band
                                            7,
                                        V43 = V42 bxor (V42 bsr 4),
                                        V44 = V43 bxor (V43 bsr 2),
                                        V45 = V44 bxor (V44 bsr 1),
                                        S46 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V45 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S47 =
                                            S46#s{af =
                                                      S46#s.af band 65519
                                                      bor
                                                      (b2i((S46#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           0)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S47};
                                    false ->
                                        V48 =
                                            ((S41#s.bc bsr 8) band 255 + 1)
                                            band
                                            7,
                                        V49 = V48 bxor (V48 bsr 4),
                                        V50 = V49 bxor (V49 bsr 2),
                                        V51 = V50 bxor (V50 bsr 1),
                                        S52 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V51 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S53 =
                                            S52#s{af =
                                                      S52#s.af band 65519
                                                      bor
                                                      (b2i((S52#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           15)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S53}
                                end,
                            {V54};
                        false ->
                            V55 = (S41#s.bc bsr 8) band 255 band 7,
                            V56 = V55 bxor (V55 bsr 4),
                            V57 = V56 bxor (V56 bsr 2),
                            V58 = V57 bxor (V57 bsr 1),
                            S59 =
                                S41#s{af =
                                          S41#s.af band 65531
                                          bor
                                          (((S41#s.af bsr 2) band 1
                                            bxor
                                            b2i(V58 band 1 =:= 0)
                                            bxor
                                            1)
                                           band
                                           1
                                           bsl
                                           2)},
                            {S59}
                    end,
                {V60};
            false ->
                {S34}
        end,
    {ok, V61}.
i186_ind(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    {V11, S12} = in8(V10, S9),
    V13 = S12#s.hl,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{wz = (S14#s.bc + -1) band 65535},
    S16 =
        S15#s{bc =
                  S15#s.bc band 255
                  bor
                  (((S15#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    S17 = S16#s{hl = (S16#s.hl + -1) band 65535},
    V18 = V11 + ((S17#s.bc bsr 0) band 255 + -1) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {ok, S34}.
i187_indr(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.bc,
    {V11, S12} = in8(V10, S9),
    V13 = S12#s.hl,
    S14 = wr8(V13, V11, S12),
    S15 = S14#s{wz = (S14#s.bc + -1) band 65535},
    S16 =
        S15#s{bc =
                  S15#s.bc band 255
                  bor
                  (((S15#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    S17 = S16#s{hl = (S16#s.hl + -1) band 65535},
    V18 = V11 + ((S17#s.bc bsr 0) band 255 + -1) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {V61} =
        case (S34#s.bc bsr 8) band 255 =/= 0 of
            true ->
                S35 = S34#s{npc = S34#s.pc band 65535},
                S36 = S35#s{cycles = S35#s.cycles + 5},
                S37 = S36#s{wz = (S36#s.pc + 1) band 65535},
                V38 = S37#s.pc bsr 8,
                S39 =
                    S37#s{af =
                              S37#s.af band 65503
                              bor
                              ((V38 bsr 5) band 1 band 1 bsl 5)},
                S40 =
                    S39#s{af =
                              S39#s.af band 65527
                              bor
                              ((V38 bsr 3) band 1 band 1 bsl 3)},
                S41 = S40#s{q = 1 band 1},
                {V60} =
                    case (S41#s.af bsr 0) band 1 =:= 1 of
                        true ->
                            {V54} =
                                case (S41#s.af bsr 1) band 1 =:= 1 of
                                    true ->
                                        V42 =
                                            ((S41#s.bc bsr 8) band 255 - 1)
                                            band
                                            7,
                                        V43 = V42 bxor (V42 bsr 4),
                                        V44 = V43 bxor (V43 bsr 2),
                                        V45 = V44 bxor (V44 bsr 1),
                                        S46 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V45 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S47 =
                                            S46#s{af =
                                                      S46#s.af band 65519
                                                      bor
                                                      (b2i((S46#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           0)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S47};
                                    false ->
                                        V48 =
                                            ((S41#s.bc bsr 8) band 255 + 1)
                                            band
                                            7,
                                        V49 = V48 bxor (V48 bsr 4),
                                        V50 = V49 bxor (V49 bsr 2),
                                        V51 = V50 bxor (V50 bsr 1),
                                        S52 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V51 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S53 =
                                            S52#s{af =
                                                      S52#s.af band 65519
                                                      bor
                                                      (b2i((S52#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           15)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S53}
                                end,
                            {V54};
                        false ->
                            V55 = (S41#s.bc bsr 8) band 255 band 7,
                            V56 = V55 bxor (V55 bsr 4),
                            V57 = V56 bxor (V56 bsr 2),
                            V58 = V57 bxor (V57 bsr 1),
                            S59 =
                                S41#s{af =
                                          S41#s.af band 65531
                                          bor
                                          (((S41#s.af bsr 2) band 1
                                            bxor
                                            b2i(V58 band 1 =:= 0)
                                            bxor
                                            1)
                                           band
                                           1
                                           bsl
                                           2)},
                            {S59}
                    end,
                {V60};
            false ->
                {S34}
        end,
    {ok, V61}.
i188_outi(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    S13 =
        S12#s{bc =
                  S12#s.bc band 255
                  bor
                  (((S12#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    V14 = S13#s.bc,
    S15 = out8(V14, V11, S13),
    S16 = S15#s{wz = (S15#s.bc + 1) band 65535},
    S17 = S16#s{hl = (S16#s.hl + 1) band 65535},
    V18 = V11 + (S17#s.hl bsr 0) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {ok, S34}.
i189_otir(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    S13 =
        S12#s{bc =
                  S12#s.bc band 255
                  bor
                  (((S12#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    V14 = S13#s.bc,
    S15 = out8(V14, V11, S13),
    S16 = S15#s{wz = (S15#s.bc + 1) band 65535},
    S17 = S16#s{hl = (S16#s.hl + 1) band 65535},
    V18 = V11 + (S17#s.hl bsr 0) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {V61} =
        case (S34#s.bc bsr 8) band 255 =/= 0 of
            true ->
                S35 = S34#s{npc = S34#s.pc band 65535},
                S36 = S35#s{cycles = S35#s.cycles + 5},
                S37 = S36#s{wz = (S36#s.pc + 1) band 65535},
                V38 = S37#s.pc bsr 8,
                S39 =
                    S37#s{af =
                              S37#s.af band 65503
                              bor
                              ((V38 bsr 5) band 1 band 1 bsl 5)},
                S40 =
                    S39#s{af =
                              S39#s.af band 65527
                              bor
                              ((V38 bsr 3) band 1 band 1 bsl 3)},
                S41 = S40#s{q = 1 band 1},
                {V60} =
                    case (S41#s.af bsr 0) band 1 =:= 1 of
                        true ->
                            {V54} =
                                case (S41#s.af bsr 1) band 1 =:= 1 of
                                    true ->
                                        V42 =
                                            ((S41#s.bc bsr 8) band 255 - 1)
                                            band
                                            7,
                                        V43 = V42 bxor (V42 bsr 4),
                                        V44 = V43 bxor (V43 bsr 2),
                                        V45 = V44 bxor (V44 bsr 1),
                                        S46 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V45 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S47 =
                                            S46#s{af =
                                                      S46#s.af band 65519
                                                      bor
                                                      (b2i((S46#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           0)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S47};
                                    false ->
                                        V48 =
                                            ((S41#s.bc bsr 8) band 255 + 1)
                                            band
                                            7,
                                        V49 = V48 bxor (V48 bsr 4),
                                        V50 = V49 bxor (V49 bsr 2),
                                        V51 = V50 bxor (V50 bsr 1),
                                        S52 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V51 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S53 =
                                            S52#s{af =
                                                      S52#s.af band 65519
                                                      bor
                                                      (b2i((S52#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           15)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S53}
                                end,
                            {V54};
                        false ->
                            V55 = (S41#s.bc bsr 8) band 255 band 7,
                            V56 = V55 bxor (V55 bsr 4),
                            V57 = V56 bxor (V56 bsr 2),
                            V58 = V57 bxor (V57 bsr 1),
                            S59 =
                                S41#s{af =
                                          S41#s.af band 65531
                                          bor
                                          (((S41#s.af bsr 2) band 1
                                            bxor
                                            b2i(V58 band 1 =:= 0)
                                            bxor
                                            1)
                                           band
                                           1
                                           bsl
                                           2)},
                            {S59}
                    end,
                {V60};
            false ->
                {S34}
        end,
    {ok, V61}.
i190_outd(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    S13 =
        S12#s{bc =
                  S12#s.bc band 255
                  bor
                  (((S12#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    V14 = S13#s.bc,
    S15 = out8(V14, V11, S13),
    S16 = S15#s{wz = (S15#s.bc + -1) band 65535},
    S17 = S16#s{hl = (S16#s.hl + -1) band 65535},
    V18 = V11 + (S17#s.hl bsr 0) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {ok, S34}.
i191_otdr(S0) ->
    S = S0#s{npc = (S0#s.pc + 2) band 65535},
    S1 = S#s{cycles = S#s.cycles + 16},
    V2 = S1#s.pc,
    {V3, S4} = rd8(V2, S1),
    {V5, V6} =
        case
            ((V3 =:= 203
              orelse
              V3 =:= 221)
             orelse
             V3 =:= 237)
            orelse
            V3 =:= 253
        of
            true ->
                {S4, 2};
            false ->
                {S4, 1}
        end,
    S7 =
        V5#s{refresh =
                 (V5#s.refresh band 128 bor (V5#s.refresh + V6) band 127)
                 band
                 255},
    S8 = S7#s{q_last = S7#s.q band 1},
    S9 = S8#s{q = 0 band 1},
    V10 = S9#s.hl,
    {V11, S12} = rd8(V10, S9),
    S13 =
        S12#s{bc =
                  S12#s.bc band 255
                  bor
                  (((S12#s.bc bsr 8) band 255 - 1) band 255 bsl 8)},
    V14 = S13#s.bc,
    S15 = out8(V14, V11, S13),
    S16 = S15#s{wz = (S15#s.bc + -1) band 65535},
    S17 = S16#s{hl = (S16#s.hl + -1) band 65535},
    V18 = V11 + (S17#s.hl bsr 0) band 255,
    V19 = (S17#s.bc bsr 8) band 255,
    S20 =
        S17#s{af = S17#s.af band 65407 bor ((V19 bsr 7) band 1 band 1 bsl 7)},
    {V21, V22} =
        case V19 =:= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 0}
        end,
    S23 = V21#s{af = V21#s.af band 65471 bor (V22 band 1 bsl 6)},
    S24 =
        S23#s{af = S23#s.af band 65503 bor ((V19 bsr 5) band 1 band 1 bsl 5)},
    S25 =
        S24#s{af = S24#s.af band 65527 bor ((V19 bsr 3) band 1 band 1 bsl 3)},
    S26 = S25#s{q = 1 band 1},
    S27 = S26#s{af = S26#s.af band 65533 bor ((V11 bsr 7) band 1 bsl 1)},
    S28 = S27#s{af = S27#s.af band 65534 bor (b2i(V18 > 255) band 1 bsl 0)},
    S29 =
        S28#s{af =
                  S28#s.af band 65519
                  bor
                  ((S28#s.af bsr 0) band 1 band 1 bsl 4)},
    V30 = V18 band 7 bxor (S29#s.bc bsr 8) band 255,
    V31 = V30 bxor (V30 bsr 4),
    V32 = V31 bxor (V31 bsr 2),
    V33 = V32 bxor (V32 bsr 1),
    S34 =
        S29#s{af =
                  S29#s.af band 65531 bor (b2i(V33 band 1 =:= 0) band 1 bsl 2)},
    {V61} =
        case (S34#s.bc bsr 8) band 255 =/= 0 of
            true ->
                S35 = S34#s{npc = S34#s.pc band 65535},
                S36 = S35#s{cycles = S35#s.cycles + 5},
                S37 = S36#s{wz = (S36#s.pc + 1) band 65535},
                V38 = S37#s.pc bsr 8,
                S39 =
                    S37#s{af =
                              S37#s.af band 65503
                              bor
                              ((V38 bsr 5) band 1 band 1 bsl 5)},
                S40 =
                    S39#s{af =
                              S39#s.af band 65527
                              bor
                              ((V38 bsr 3) band 1 band 1 bsl 3)},
                S41 = S40#s{q = 1 band 1},
                {V60} =
                    case (S41#s.af bsr 0) band 1 =:= 1 of
                        true ->
                            {V54} =
                                case (S41#s.af bsr 1) band 1 =:= 1 of
                                    true ->
                                        V42 =
                                            ((S41#s.bc bsr 8) band 255 - 1)
                                            band
                                            7,
                                        V43 = V42 bxor (V42 bsr 4),
                                        V44 = V43 bxor (V43 bsr 2),
                                        V45 = V44 bxor (V44 bsr 1),
                                        S46 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V45 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S47 =
                                            S46#s{af =
                                                      S46#s.af band 65519
                                                      bor
                                                      (b2i((S46#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           0)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S47};
                                    false ->
                                        V48 =
                                            ((S41#s.bc bsr 8) band 255 + 1)
                                            band
                                            7,
                                        V49 = V48 bxor (V48 bsr 4),
                                        V50 = V49 bxor (V49 bsr 2),
                                        V51 = V50 bxor (V50 bsr 1),
                                        S52 =
                                            S41#s{af =
                                                      S41#s.af band 65531
                                                      bor
                                                      (((S41#s.af bsr 2)
                                                        band
                                                        1
                                                        bxor
                                                        b2i(V51 band 1 =:= 0)
                                                        bxor
                                                        1)
                                                       band
                                                       1
                                                       bsl
                                                       2)},
                                        S53 =
                                            S52#s{af =
                                                      S52#s.af band 65519
                                                      bor
                                                      (b2i((S52#s.bc bsr 8)
                                                           band
                                                           255
                                                           band
                                                           15
                                                           =:=
                                                           15)
                                                       band
                                                       1
                                                       bsl
                                                       4)},
                                        {S53}
                                end,
                            {V54};
                        false ->
                            V55 = (S41#s.bc bsr 8) band 255 band 7,
                            V56 = V55 bxor (V55 bsr 4),
                            V57 = V56 bxor (V56 bsr 2),
                            V58 = V57 bxor (V57 bsr 1),
                            S59 =
                                S41#s{af =
                                          S41#s.af band 65531
                                          bor
                                          (((S41#s.af bsr 2) band 1
                                            bxor
                                            b2i(V58 band 1 =:= 0)
                                            bxor
                                            1)
                                           band
                                           1
                                           bsl
                                           2)},
                            {S59}
                    end,
                {V60};
            false ->
                {S34}
        end,
    {ok, V61}.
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
