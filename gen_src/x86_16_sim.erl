%%% Generated from the x86_16 description by isa_sim_generate. Do not edit
-module(x86_16_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{ax = 0,
           cx = 0,
           dx = 0,
           bx = 0,
           sp = 0,
           bp = 0,
           si = 0,
           di = 0,
           es = 0,
           cs = 0,
           ss = 0,
           ds = 0,
           pc = 0,
           flags = 0,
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
    <<(peek(A band 1048575, S)),(code(A + 1, N - 1, S))/binary>>.
regs(S) ->
    [ 
     {R, reg(R, S)} ||
         R <- [ax, cx, dx, bx, sp, bp, si, di, es, cs, ss, ds, pc, flags]
    ].
reg(ax, S) ->
    S#s.ax;
reg(cx, S) ->
    S#s.cx;
reg(dx, S) ->
    S#s.dx;
reg(bx, S) ->
    S#s.bx;
reg(sp, S) ->
    S#s.sp;
reg(bp, S) ->
    S#s.bp;
reg(si, S) ->
    S#s.si;
reg(di, S) ->
    S#s.di;
reg(es, S) ->
    S#s.es;
reg(cs, S) ->
    S#s.cs;
reg(ss, S) ->
    S#s.ss;
reg(ds, S) ->
    S#s.ds;
reg(pc, S) ->
    S#s.pc;
reg(flags, S) ->
    S#s.flags;
reg('AF', S) ->
    (S#s.flags bsr 4) band 1;
reg('CF', S) ->
    (S#s.flags bsr 0) band 1;
reg('DF', S) ->
    (S#s.flags bsr 10) band 1;
reg('IF', S) ->
    (S#s.flags bsr 9) band 1;
reg('OF', S) ->
    (S#s.flags bsr 11) band 1;
reg('PF', S) ->
    (S#s.flags bsr 2) band 1;
reg('SF', S) ->
    (S#s.flags bsr 7) band 1;
reg('TF', S) ->
    (S#s.flags bsr 8) band 1;
reg('ZF', S) ->
    (S#s.flags bsr 6) band 1;
reg(ah, S) ->
    (S#s.ax bsr 8) band 255;
reg(al, S) ->
    (S#s.ax bsr 0) band 255;
reg(bh, S) ->
    (S#s.bx bsr 8) band 255;
reg(bl, S) ->
    (S#s.bx bsr 0) band 255;
reg(ch, S) ->
    (S#s.cx bsr 8) band 255;
reg(cl, S) ->
    (S#s.cx bsr 0) band 255;
reg(dh, S) ->
    (S#s.dx bsr 8) band 255;
reg(dl, S) ->
    (S#s.dx bsr 0) band 255.
set(ax, V, S) ->
    S#s{ax = V band 65535};
set(cx, V, S) ->
    S#s{cx = V band 65535};
set(dx, V, S) ->
    S#s{dx = V band 65535};
set(bx, V, S) ->
    S#s{bx = V band 65535};
set(sp, V, S) ->
    S#s{sp = V band 65535};
set(bp, V, S) ->
    S#s{bp = V band 65535};
set(si, V, S) ->
    S#s{si = V band 65535};
set(di, V, S) ->
    S#s{di = V band 65535};
set(es, V, S) ->
    S#s{es = V band 65535};
set(cs, V, S) ->
    S#s{cs = V band 65535};
set(ss, V, S) ->
    S#s{ss = V band 65535};
set(ds, V, S) ->
    S#s{ds = V band 65535};
set(pc, V, S) ->
    S#s{pc = V band 65535};
set(flags, V, S) ->
    S#s{flags = V band 65535};
set('AF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 4) bor (V band 1 bsl 4)};
set('CF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 0) bor (V band 1 bsl 0)};
set('DF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 10) bor (V band 1 bsl 10)};
set('IF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 9) bor (V band 1 bsl 9)};
set('OF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 11) bor (V band 1 bsl 11)};
set('PF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 2) bor (V band 1 bsl 2)};
set('SF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 7) bor (V band 1 bsl 7)};
set('TF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 8) bor (V band 1 bsl 8)};
set('ZF', V, S) ->
    S#s{flags = S#s.flags band bnot (1 bsl 6) bor (V band 1 bsl 6)};
set(ah, V, S) ->
    S#s{ax = S#s.ax band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(al, V, S) ->
    S#s{ax = S#s.ax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(bh, V, S) ->
    S#s{bx = S#s.bx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(bl, V, S) ->
    S#s{bx = S#s.bx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(ch, V, S) ->
    S#s{cx = S#s.cx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(cl, V, S) ->
    S#s{cx = S#s.cx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(dh, V, S) ->
    S#s{dx = S#s.dx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(dl, V, S) ->
    S#s{dx = S#s.dx band bnot (255 bsl 0) bor (V band 255 bsl 0)}.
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
rt_ea16(4, S) ->
    S#s.si;
rt_ea16(5, S) ->
    S#s.di;
rt_ea16(6, S) ->
    S#s.bp;
rt_ea16(7, S) ->
    S#s.bx;
rt_ea16(_, _) ->
    0.
wt_ea16(4, V, S) ->
    S#s{si = V band 65535};
wt_ea16(5, V, S) ->
    S#s{di = V band 65535};
wt_ea16(6, V, S) ->
    S#s{bp = V band 65535};
wt_ea16(7, V, S) ->
    S#s{bx = V band 65535};
wt_ea16(_, _, S) ->
    S.
rt_gpr(0, S) ->
    (S#s.ax bsr 0) band 255;
rt_gpr(1, S) ->
    (S#s.cx bsr 0) band 255;
rt_gpr(2, S) ->
    (S#s.dx bsr 0) band 255;
rt_gpr(3, S) ->
    (S#s.bx bsr 0) band 255;
rt_gpr(4, S) ->
    (S#s.ax bsr 8) band 255;
rt_gpr(5, S) ->
    (S#s.cx bsr 8) band 255;
rt_gpr(6, S) ->
    (S#s.dx bsr 8) band 255;
rt_gpr(7, S) ->
    (S#s.bx bsr 8) band 255;
rt_gpr(32, S) ->
    S#s.ax;
rt_gpr(33, S) ->
    S#s.cx;
rt_gpr(34, S) ->
    S#s.dx;
rt_gpr(35, S) ->
    S#s.bx;
rt_gpr(36, S) ->
    S#s.sp;
rt_gpr(37, S) ->
    S#s.bp;
rt_gpr(38, S) ->
    S#s.si;
rt_gpr(39, S) ->
    S#s.di;
rt_gpr(_, _) ->
    0.
wt_gpr(0, V, S) ->
    S#s{ax = S#s.ax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(1, V, S) ->
    S#s{cx = S#s.cx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(2, V, S) ->
    S#s{dx = S#s.dx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(3, V, S) ->
    S#s{bx = S#s.bx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(4, V, S) ->
    S#s{ax = S#s.ax band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(5, V, S) ->
    S#s{cx = S#s.cx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(6, V, S) ->
    S#s{dx = S#s.dx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(7, V, S) ->
    S#s{bx = S#s.bx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(32, V, S) ->
    S#s{ax = V band 65535};
wt_gpr(33, V, S) ->
    S#s{cx = V band 65535};
wt_gpr(34, V, S) ->
    S#s{dx = V band 65535};
wt_gpr(35, V, S) ->
    S#s{bx = V band 65535};
wt_gpr(36, V, S) ->
    S#s{sp = V band 65535};
wt_gpr(37, V, S) ->
    S#s{bp = V band 65535};
wt_gpr(38, V, S) ->
    S#s{si = V band 65535};
wt_gpr(39, V, S) ->
    S#s{di = V band 65535};
wt_gpr(_, _, S) ->
    S.
rt_sreg(0, S) ->
    S#s.es;
rt_sreg(1, S) ->
    S#s.cs;
rt_sreg(2, S) ->
    S#s.ss;
rt_sreg(3, S) ->
    S#s.ds;
rt_sreg(_, _) ->
    0.
wt_sreg(0, V, S) ->
    S#s{es = V band 65535};
wt_sreg(1, V, S) ->
    S#s{cs = V band 65535};
wt_sreg(2, V, S) ->
    S#s{ss = V band 65535};
wt_sreg(3, V, S) ->
    S#s{ds = V band 65535};
wt_sreg(_, _, S) ->
    S.
zext(V, N) ->
    V band (1 bsl N - 1).
b2i(true) ->
    1;
b2i(false) ->
    0.
sext(V, N) ->
    V band (1 bsl N - 1) bxor (1 bsl (N - 1)) - (1 bsl (N - 1)).
step(S = #s{pc = PC}) ->
    Code = code(code_address(PC, S), 15, S),
    try exec(Code, S#s{writes = []}) of
        {ok, S1} ->
            {ok, S1#s{pc = S1#s.npc}};
        illegal ->
            {error, {illegal, PC, peek(code_address(PC, S), S)}}
    catch
        throw:{trap, N} ->
            {error, {trap, N, PC}}
    end.
trap(N) ->
    throw({trap, N}).
code_address(_, S) ->
    V1 = S#s.pc,
    S2 = S#s{cycles = S#s.cs bsl 4 + V1},
    S2#s.cycles.
exec(Code, S) ->
    {P, R} = pfx(Code, {0, 0, 0}),
    NPC = S#s.pc + byte_size(Code),
    case dec(R, P, NPC, S) of
        error ->
            alone(Code, S);
        Done ->
            Done
    end.
alone(<<38:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(<<46:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(<<54:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(<<62:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(<<242:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(<<243:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(<<240:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 65535}};
alone(_, _) ->
    illegal.
dec(<<136:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i1_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec(<<137:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i2_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec(<<138:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i3_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec(<<139:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i4_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec(<<140:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S)
    when F_m_r < 4 ->
    case dec_rms(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i5_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec(<<142:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S)
    when
        F_m_r < 4
        andalso
        F_m_r =/= 1 ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i6_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec(<<160:8,R1/bitstring>>, P = {F_seg, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i7_mov(F_m_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec(<<161:8,R1/bitstring>>, P = {F_seg, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i8_mov(F_m_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec(<<162:8,R1/bitstring>>, P = {F_seg, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i9_mov(F_m_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec(<<163:8,R1/bitstring>>, P = {F_seg, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i10_mov(F_m_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec(<<22:5,F_r:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i11_mov(F_r, F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec(<<23:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i12_mov(F_r, F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec(<<198:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i13_mov(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec(<<199:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i14_mov(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 65535,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec(<<144:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i15_nop(P, (NPC - byte_size(R1)) band 65535, S);
dec(<<18:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) when F_r =/= 0 ->
    i16_xchg(F_r, P, (NPC - byte_size(R1)) band 65535, S);
dec(<<134:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i17_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec(<<135:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i18_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec(<<141:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i19_lea(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec(<<196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i20_les(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec(<<197:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i21_lds(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec(<<215:8,R1/bitstring>>, P = {F_seg, 0, F_lock}, NPC, S) ->
    i22_xlatb(P, (NPC - byte_size(R1)) band 65535, S);
dec(<<10:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i23_push(F_r, P, (NPC - byte_size(R1)) band 65535, S);
dec(<<11:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i24_pop(F_r, P, (NPC - byte_size(R1)) band 65535, S);
dec(<<255:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmsv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i25_push(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec(<<143:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, 0, F_lock},
    NPC, S) ->
    case dec_rmsv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i26_pop(F_m_mod, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec(<<0:3,F_s:2,6:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i27_push(F_s, P, (NPC - byte_size(R1)) band 65535, S);
dec(<<0:3,F_s:2,7:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) when F_s =/= 1 ->
    i28_pop(F_s, P, (NPC - byte_size(R1)) band 65535, S);
dec(<<104:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immsv(P, R1) of
        {F_i_ext, R2} ->
            i29_push(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec(<<106:8,F_i:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i30_push(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec(R, P, NPC, S) ->
    dec_2(R, P, NPC, S).
dec_2(<<96:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i31_pusha(P, (NPC - byte_size(R1)) band 65535, S);
dec_2(<<97:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i32_popa(P, (NPC - byte_size(R1)) band 65535, S);
dec_2(<<156:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i33_pushf(P, (NPC - byte_size(R1)) band 65535, S);
dec_2(<<157:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i34_popf(P, (NPC - byte_size(R1)) band 65535, S);
dec_2(<<200:8,F_n:16/little,F_level:8,R1/bitstring>>,
      P = {0, 0, F_lock},
      NPC, S) ->
    i35_enter(F_n, F_level, P, (NPC - byte_size(R1)) band 65535, S);
dec_2(<<201:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i36_leave(P, (NPC - byte_size(R1)) band 65535, S);
dec_2(<<131:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i37_add(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i38_or(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i39_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i40_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i41_and(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i42_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i43_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i44_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i45_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i46_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i47_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i48_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i49_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i50_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i51_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i52_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i53_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i54_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i55_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i56_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i57_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i58_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i59_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i60_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_2(R, P, NPC, S) ->
    dec_3(R, P, NPC, S).
dec_3(<<0:2,0:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i61_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i62_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i63_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i64_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i65_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i66_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,6:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i67_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,7:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i68_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,0:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i69_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i70_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i71_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i72_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i73_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i74_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,6:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i75_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,7:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i76_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,0:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i77_add(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,1:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i78_or(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,2:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i79_adc(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,3:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i80_sbb(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,4:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i81_and(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,5:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i82_sub(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,6:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i83_xor(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,7:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i84_cmp(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_3(<<0:2,0:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i85_add(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i86_or(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i87_adc(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i88_sbb(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i89_and(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i90_sub(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_3(R, P, NPC, S) ->
    dec_4(R, P, NPC, S).
dec_4(<<0:2,6:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i91_xor(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_4(<<0:2,7:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i92_cmp(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i93_add(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i94_or(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 65535,
                   S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i95_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i96_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i97_and(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i98_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i99_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 65535,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i100_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i101_add(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i102_or(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 65535,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i103_adc(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i104_sbb(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i105_and(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i106_sub(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i107_xor(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i108_cmp(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 65535,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<132:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i109_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_4(<<133:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i110_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_4(<<168:8,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i111_test(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_4(<<169:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i112_test(F_i_ext, P, (NPC - byte_size(R2)) band 65535, S);
        _ ->
            error
    end;
dec_4(<<8:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i113_inc(F_r, P, (NPC - byte_size(R1)) band 65535, S);
dec_4(<<9:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i114_dec(F_r, P, (NPC - byte_size(R1)) band 65535, S);
dec_4(<<254:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i115_inc(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i116_dec(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i117_inc(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i118_dec(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i119_test(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i120_not(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_4(R, P, NPC, S) ->
    dec_5(R, P, NPC, S).
dec_5(<<246:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i121_neg(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i122_mul(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i123_imul(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i124_div(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i125_idiv(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i126_test(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                              (NPC - byte_size(R3)) band 65535,
                              S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i127_not(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i128_neg(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i129_mul(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i130_imul(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i131_div(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i132_idiv(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_5(<<105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i133_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext, P,
                              (NPC - byte_size(R3)) band 65535,
                              S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_5(<<107:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            i134_imul(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i135_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i136_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i137_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i138_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i139_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i140_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i141_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i142_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i143_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i144_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i145_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i146_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i147_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i148_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i149_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i150_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_5(R, P, NPC, S) ->
    dec_6(R, P, NPC, S).
dec_6(<<210:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i151_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i152_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i153_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i154_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i155_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i156_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i157_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i158_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i159_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i160_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i161_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i162_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i163_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i164_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i165_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i166_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i167_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i168_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i169_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i170_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i171_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i172_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i173_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i174_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i175_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            i176_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_6(<<152:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i177_cbw(P, (NPC - byte_size(R1)) band 65535, S);
dec_6(<<153:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i178_cwd(P, (NPC - byte_size(R1)) band 65535, S);
dec_6(<<39:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i179_daa(P, (NPC - byte_size(R1)) band 65535, S);
dec_6(<<47:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i180_das(P, (NPC - byte_size(R1)) band 65535, S);
dec_6(R, P, NPC, S) ->
    dec_7(R, P, NPC, S).
dec_7(<<55:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i181_aaa(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<63:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i182_aas(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<212:8,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i183_aam(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<213:8,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i184_aad(F_i, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<164:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i185_movsb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<165:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i186_movsw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<166:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i187_cmpsb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<167:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i188_cmpsw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<170:8,R1/bitstring>>, P = {0, F_rep, F_lock}, NPC, S) ->
    i189_stosb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<171:8,R1/bitstring>>, P = {0, F_rep, F_lock}, NPC, S) ->
    i190_stosw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<172:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i191_lodsb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<173:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i192_lodsw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<174:8,R1/bitstring>>, P = {0, F_rep, F_lock}, NPC, S) ->
    i193_scasb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<175:8,R1/bitstring>>, P = {0, F_rep, F_lock}, NPC, S) ->
    i194_scasw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<108:8,R1/bitstring>>, P = {0, F_rep, F_lock}, NPC, S) ->
    i195_insb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<109:8,R1/bitstring>>, P = {0, F_rep, F_lock}, NPC, S) ->
    i196_insw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<110:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i197_outsb(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<111:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}, NPC, S) ->
    i198_outsw(P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,0:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i199_jo(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,1:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i200_jno(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,2:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i201_jb(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,3:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i202_jae(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,4:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i203_je(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,5:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i204_jne(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,6:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i205_jbe(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,7:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i206_ja(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,8:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i207_js(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,9:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i208_jns(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,10:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i209_jp(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(<<7:4,11:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i210_jnp(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_7(R, P, NPC, S) ->
    dec_8(R, P, NPC, S).
dec_8(<<7:4,12:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i211_jl(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<7:4,13:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i212_jge(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<7:4,14:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i213_jle(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<7:4,15:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i214_jg(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<235:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i215_jmp(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<233:8,F_d:16/signed-little,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i216_jmp(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<232:8,F_d:16/signed-little,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i217_call(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<255:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmn(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i218_call(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_8(<<255:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_rmn(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i219_jmp(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_8(<<154:8,F_o:16/little,F_s:16/little,R1/bitstring>>,
      P = {0, 0, F_lock},
      NPC, S) ->
    i220_call(F_o, F_s, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<234:8,F_o:16/little,F_s:16/little,R1/bitstring>>,
      P = {0, 0, F_lock},
      NPC, S) ->
    i221_jmp(F_o, F_s, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<255:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_mm(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i222_call(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 65535,
                      S);
        _ ->
            error
    end;
dec_8(<<255:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_mm(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i223_jmp(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 65535,
                     S);
        _ ->
            error
    end;
dec_8(<<195:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i224_ret(P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<194:8,F_n:16/little,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i225_ret(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<203:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i226_retf(P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<202:8,F_n:16/little,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i227_retf(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<224:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i228_loopne(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<225:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i229_loope(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<226:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i230_loop(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<227:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i231_jcxz(F_d, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<204:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i232_int(P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<205:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i233_int(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<206:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i234_into(P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<207:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i235_iret(P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock},
      NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i236_bound(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 65535,
                       S);
        _ ->
            error
    end;
dec_8(<<228:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i237_in(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<229:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i238_in(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<230:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i239_out(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(<<231:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i240_out(F_n, P, (NPC - byte_size(R1)) band 65535, S);
dec_8(R, P, NPC, S) ->
    dec_9(R, P, NPC, S).
dec_9(<<236:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i241_in(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<237:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i242_in(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<238:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i243_out(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<239:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i244_out(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<158:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i245_sahf(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<159:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i246_lahf(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<245:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i247_cmc(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<248:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i248_clc(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<249:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i249_stc(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<250:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i250_cli(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<251:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i251_sti(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<252:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i252_cld(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<253:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i253_std(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<155:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i254_fwait(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(<<244:8,R1/bitstring>>, P = {0, 0, F_lock}, NPC, S) ->
    i255_hlt(P, (NPC - byte_size(R1)) band 65535, S);
dec_9(R, P, NPC, S) ->
    error.
i1_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    S2 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V1, S), S),
    {ok, S2}.
i2_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    S2 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V1, S), S),
    {ok, S2}.
i3_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    S4 = wt_gpr(V3, V1, S2),
    {ok, S4}.
i4_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    S4 = wt_gpr(V3, V1, S2),
    {ok, S4}.
i5_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rms_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                       rt_sreg(F_m_r, S),
                       S),
    {ok, S1}.
i6_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 = wt_sreg(F_m_r, V1, S2),
    {ok, S3}.
i7_mov(F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, S4} = mr_moffs_ea(P, F_m_ext, V1),
    V5 = rt_sreg(V2, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd8(V5, S4),
    S8 = S7#s{ax = S7#s.ax band 65280 bor (V6 band 255 bsl 0)},
    {ok, S8}.
i8_mov(F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, S4} = mr_moffs_ea(P, F_m_ext, V1),
    V5 = rt_sreg(V2, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    S8 = S7#s{ax = V6 band 65535},
    {ok, S8}.
i9_mov(F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, S4} = mr_moffs_ea(P, F_m_ext, V1),
    V5 = rt_sreg(V2, S4) bsl 4 + V3 band 65535,
    S6 = wr8(V5, (S#s.ax bsr 0) band 255, S4),
    {ok, S6}.
i10_mov(F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, S4} = mr_moffs_ea(P, F_m_ext, V1),
    V5 = rt_sreg(V2, S4) bsl 4 + V3 band 65535,
    V6 = S4#s.ax,
    S7 = wr16(V5, V6, S4),
    {ok, S7}.
i11_mov(F_r, F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_r,
    S2 = wt_gpr(V1, F_i, S),
    {ok, S2}.
i12_mov(F_r, F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    V3 = 32 + F_r,
    S4 = wt_gpr(V3, V1, S2),
    {ok, S4}.
i13_mov(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, F_i, S),
    {ok, S1}.
i14_mov(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    S3 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1, S2),
    {ok, S3}.
i15_nop(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i16_xchg(F_r, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    V2 = 32 + F_r,
    S3 = S#s{ax = rt_gpr(V2, S) band 65535},
    V4 = 32 + F_r,
    S5 = wt_gpr(V4, V1, S3),
    {ok, S5}.
i17_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    S4 =
        mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V3, S2), S2),
    V5 = 0 + F_m_r,
    S6 = wt_gpr(V5, V1, S4),
    {ok, S6}.
i18_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    S4 =
        mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V3, S2), S2),
    V5 = 32 + F_m_r,
    S6 = wt_gpr(V5, V1, S4),
    {ok, S6}.
i19_lea(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    S4 = wt_gpr(V3, V1 band 65535, S2),
    {ok, S4}.
i20_les(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V8, S9} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S7),
    {V10, S11} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S9),
    V12 = V10 + 2,
    V13 = rt_sreg(V8, S11) bsl 4 + V12 band 65535,
    {V14, S15} = rd16(V13, S11),
    S16 = S15#s{es = V14 band 65535},
    V17 = 32 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i21_lds(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V8, S9} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S7),
    {V10, S11} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S9),
    V12 = V10 + 2,
    V13 = rt_sreg(V8, S11) bsl 4 + V12 band 65535,
    {V14, S15} = rd16(V13, S11),
    S16 = S15#s{ds = V14 band 65535},
    V17 = 32 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i22_xlatb(P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    V3 = (V1#s.bx + (V1#s.ax bsr 0) band 255) band 65535,
    V4 = rt_sreg(V2, V1) bsl 4 + V3 band 65535,
    {V5, S6} = rd8(V4, V1),
    S7 = S6#s{ax = S6#s.ax band 65280 bor (V5 band 255 bsl 0)},
    {ok, S7}.
i23_push(F_r, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_r,
    V2 = rt_gpr(V1, S),
    V3 = (S#s.sp - 2) band 65535,
    V4 = S#s.ss bsl 4 + V3 band 65535,
    S5 = wr16(V4, V2, S),
    S6 = S5#s{sp = V3 band 65535},
    {ok, S6}.
i24_pop(F_r, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    V6 = 32 + F_r,
    S7 = wt_gpr(V6, V3, S5),
    {ok, S7}.
i25_push(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmsv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.sp - 2) band 65535,
    V4 = S2#s.ss bsl 4 + V3 band 65535,
    S5 = wr16(V4, V1, S2),
    S6 = S5#s{sp = V3 band 65535},
    {ok, S6}.
i26_pop(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = mw_rmsv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3, S5),
    {ok, S6}.
i27_push(F_s, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = rt_sreg(F_s, S),
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, V1, S),
    S5 = S4#s{sp = V2 band 65535},
    {ok, S5}.
i28_pop(F_s, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = wt_sreg(F_s, V3, S5),
    {ok, S6}.
i29_push(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immsv_value(P, F_i_ext, S),
    V3 = (S2#s.sp - 2) band 65535,
    V4 = S2#s.ss bsl 4 + V3 band 65535,
    S5 = wr16(V4, V1, S2),
    S6 = S5#s{sp = V3 band 65535},
    {ok, S6}.
i30_push(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.sp - 2) band 65535,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    S3 = wr16(V2, F_i, S),
    S4 = S3#s{sp = V1 band 65535},
    {ok, S4}.
i31_pusha(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    {S14, V15, V16} =
        fun W2(S3, V4, V5) ->
                case V4 < 8 of
                    true ->
                        {V7, V8} =
                            case V4 =:= 4 of
                                true ->
                                    {S3, V5};
                                false ->
                                    V6 = 32 + V4,
                                    {S3, rt_gpr(V6, S3)}
                            end,
                        V9 = (V7#s.sp - 2) band 65535,
                        V10 = V7#s.ss bsl 4 + V9 band 65535,
                        S11 = wr16(V10, V8, V7),
                        S12 = S11#s{sp = V9 band 65535},
                        V13 = V4 + 1,
                        W2(S12, V13, V5);
                    false ->
                        {S3, V4, V5}
                end
        end(S, 0, V1),
    {ok, S14}.
i32_popa(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {S13, V14} =
        fun W1(S2, V3) ->
                case V3 >= 0 of
                    true ->
                        V4 = S2#s.sp,
                        V5 = S2#s.ss bsl 4 + V4 band 65535,
                        {V6, S7} = rd16(V5, S2),
                        S8 = S7#s{sp = (V4 + 2) band 65535},
                        {V11} =
                            case V3 =/= 4 of
                                true ->
                                    V9 = 32 + V3,
                                    S10 = wt_gpr(V9, V6, S8),
                                    {S10};
                                false ->
                                    {S8}
                            end,
                        V12 = V3 - 1,
                        W1(V11, V12);
                    false ->
                        {S2, V3}
                end
        end(S, 7),
    {ok, S13}.
i33_pushf(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.flags band 4053 bor 2,
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, V1, S),
    S5 = S4#s{sp = V2 band 65535},
    {ok, S5}.
i34_popf(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = S5#s{flags = V3 band 4053 band 65535},
    {ok, S6}.
i35_enter(F_n, F_level, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.bp,
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, V1, S),
    S5 = S4#s{sp = V2 band 65535},
    V6 = S5#s.sp,
    V7 = F_level band 31,
    {V31, V32, V33} =
        case V7 > 0 of
            true ->
                {S23, V24, V25, V26} =
                    fun W8(S9, V10, V11, V12) ->
                            case V11 < V12 of
                                true ->
                                    V13 = (S9#s.bp - 2) band 65535,
                                    S14 = S9#s{bp = V13 band 65535},
                                    V15 = S14#s.ss bsl 4 + V13 band 65535,
                                    {V16, S17} = rd16(V15, S14),
                                    V18 = (S17#s.sp - 2) band 65535,
                                    V19 = S17#s.ss bsl 4 + V18 band 65535,
                                    S20 = wr16(V19, V16, S17),
                                    S21 = S20#s{sp = V18 band 65535},
                                    V22 = V11 + 1,
                                    W8(S21, V10, V22, V12);
                                false ->
                                    {S9, V10, V11, V12}
                            end
                    end(S5, V6, 1, V7),
                V27 = (S23#s.sp - 2) band 65535,
                V28 = S23#s.ss bsl 4 + V27 band 65535,
                S29 = wr16(V28, V24, S23),
                S30 = S29#s{sp = V27 band 65535},
                {S30, V24, V26};
            false ->
                {S5, V6, V7}
        end,
    S34 = V31#s{bp = V32 band 65535},
    S35 = S34#s{sp = (S34#s.sp - F_n) band 65535},
    {ok, S35}.
i36_leave(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{sp = S#s.bp band 65535},
    V2 = S1#s.sp,
    V3 = S1#s.ss bsl 4 + V2 band 65535,
    {V4, S5} = rd16(V3, S1),
    S6 = S5#s{sp = (V2 + 2) band 65535},
    S7 = S6#s{bp = V4 band 65535},
    {ok, S7}.
i37_add(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = V1 + V3 + 0,
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V3 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i38_or(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = V1 bor V3,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i39_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = (S2#s.flags bsr 0) band 1,
    V5 = V1 + V3 + V4,
    V6 = V5 band 65535,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V3 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 15) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i40_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = (S2#s.flags bsr 0) band 1,
    V5 = V1 - V3 - V4,
    V6 = V5 band 65535,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V3) band (V1 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 15) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i41_and(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = V1 band V3,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i42_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = V1 - V3 - 0,
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i43_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = V1 bxor V3,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i44_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 65535,
    V4 = V1 - V3 - 0,
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    {ok, S16}.
i45_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 + V5 + 0,
    V7 = V6 band 255,
    S8 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i46_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 bor V5,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i47_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = (S2#s.flags bsr 0) band 1,
    V7 = V1 + V5 + V6,
    V8 = V7 band 255,
    S9 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i48_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = (S2#s.flags bsr 0) band 1,
    V7 = V1 - V5 - V6,
    V8 = V7 band 255,
    S9 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V5) band (V1 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i49_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 band V5,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i50_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 - V5 - 0,
    V7 = V6 band 255,
    S8 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i51_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 bxor V5,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i52_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 - V5 - 0,
    V7 = V6 band 255,
    S8 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i53_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = V1 + V5 + 0,
    V7 = V6 band 65535,
    S8 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i54_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = V1 bor V5,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i55_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = (S2#s.flags bsr 0) band 1,
    V7 = V1 + V5 + V6,
    V8 = V7 band 65535,
    S9 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 15) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 15) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i56_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = (S2#s.flags bsr 0) band 1,
    V7 = V1 - V5 - V6,
    V8 = V7 band 65535,
    S9 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V5) band (V1 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 15) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 15) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i57_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = V1 band V5,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i58_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = V1 - V5 - 0,
    V7 = V6 band 65535,
    S8 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i59_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = V1 bxor V5,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i60_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 65535,
    V6 = V1 - V5 - 0,
    V7 = V6 band 65535,
    S8 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i61_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 + V5 + 0,
    V7 = V6 band 255,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = 0 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i62_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 bor V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 0 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i63_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = (S4#s.flags bsr 0) band 1,
    V7 = V2 + V5 + V6,
    V8 = V7 band 255,
    S9 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = 0 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i64_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = (S4#s.flags bsr 0) band 1,
    V7 = V2 - V5 - V6,
    V8 = V7 band 255,
    S9 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V5) band (V2 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = 0 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i65_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 band V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 0 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i66_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 - V5 - 0,
    V7 = V6 band 255,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = 0 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i67_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 bxor V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 0 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i68_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 - V5 - 0,
    V7 = V6 band 255,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i69_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = V2 + V5 + 0,
    V7 = V6 band 65535,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = 32 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i70_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = V2 bor V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 32 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i71_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = (S4#s.flags bsr 0) band 1,
    V7 = V2 + V5 + V6,
    V8 = V7 band 65535,
    S9 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 15) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 15) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = 32 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i72_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = (S4#s.flags bsr 0) band 1,
    V7 = V2 - V5 - V6,
    V8 = V7 band 65535,
    S9 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V5) band (V2 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 15) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 15) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = 32 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i73_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = V2 band V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 32 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i74_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = V2 - V5 - 0,
    V7 = V6 band 65535,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = 32 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i75_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = V2 bxor V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 32 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i76_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 65535,
    V6 = V2 - V5 - 0,
    V7 = V6 band 65535,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i77_add(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 + V2 + 0,
    V4 = V3 band 255,
    S5 = S#s{flags = S#s.flags band 65534 bor (b2i(V3 =/= V4) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 65519
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V4) band (V2 bxor V4),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{ax = S15#s.ax band 65280 bor (V4 band 255 bsl 0)},
    {ok, S16}.
i78_or(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 bor V2,
    S4 = S#s{flags = S#s.flags band 65534 bor (0 band 1 bsl 0)},
    S5 = S4#s{flags = S4#s.flags band 63487 bor (0 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = S13#s{ax = S13#s.ax band 65280 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i79_adc(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = (S#s.flags bsr 0) band 1,
    V4 = V1 + V2 + V3,
    V5 = V4 band 255,
    S6 = S#s{flags = S#s.flags band 65534 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V2 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V2 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{ax = S16#s.ax band 65280 bor (V5 band 255 bsl 0)},
    {ok, S17}.
i80_sbb(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = (S#s.flags bsr 0) band 1,
    V4 = V1 - V2 - V3,
    V5 = V4 band 255,
    S6 = S#s{flags = S#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V2 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V2) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{ax = S16#s.ax band 65280 bor (V5 band 255 bsl 0)},
    {ok, S17}.
i81_and(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 band V2,
    S4 = S#s{flags = S#s.flags band 65534 bor (0 band 1 bsl 0)},
    S5 = S4#s{flags = S4#s.flags band 63487 bor (0 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = S13#s{ax = S13#s.ax band 65280 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i82_sub(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 - V2 - 0,
    V4 = V3 band 255,
    S5 = S#s{flags = S#s.flags band 65534 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 65519
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V2) band (V1 bxor V4),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{ax = S15#s.ax band 65280 bor (V4 band 255 bsl 0)},
    {ok, S16}.
i83_xor(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 bxor V2,
    S4 = S#s{flags = S#s.flags band 65534 bor (0 band 1 bsl 0)},
    S5 = S4#s{flags = S4#s.flags band 63487 bor (0 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = S13#s{ax = S13#s.ax band 65280 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i84_cmp(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 - V2 - 0,
    V4 = V3 band 255,
    S5 = S#s{flags = S#s.flags band 65534 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 65519
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V2) band (V1 bxor V4),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    {ok, S15}.
i85_add(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = V1 + V4 + 0,
    V6 = V5 band 65535,
    S7 = S3#s{flags = S3#s.flags band 65534 bor (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V4 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V4 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 15) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = S17#s{ax = V6 band 65535},
    {ok, S18}.
i86_or(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = V1 bor V4,
    S6 = S3#s{flags = S3#s.flags band 65534 bor (0 band 1 bsl 0)},
    S7 = S6#s{flags = S6#s.flags band 63487 bor (0 band 1 bsl 11)},
    S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V11 = V5 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{ax = V5 band 65535},
    {ok, S16}.
i87_adc(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = (S3#s.flags bsr 0) band 1,
    V6 = V1 + V4 + V5,
    V7 = V6 band 65535,
    S8 = S3#s{flags = S3#s.flags band 65534 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V4 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V7) band (V4 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = S18#s{ax = V7 band 65535},
    {ok, S19}.
i88_sbb(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = (S3#s.flags bsr 0) band 1,
    V6 = V1 - V4 - V5,
    V7 = V6 band 65535,
    S8 = S3#s{flags = S3#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V4 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V4) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = S18#s{ax = V7 band 65535},
    {ok, S19}.
i89_and(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = V1 band V4,
    S6 = S3#s{flags = S3#s.flags band 65534 bor (0 band 1 bsl 0)},
    S7 = S6#s{flags = S6#s.flags band 63487 bor (0 band 1 bsl 11)},
    S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V11 = V5 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{ax = V5 band 65535},
    {ok, S16}.
i90_sub(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = V1 - V4 - 0,
    V6 = V5 band 65535,
    S7 = S3#s{flags = S3#s.flags band 65534 bor (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V4 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V4) band (V1 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 15) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = S17#s{ax = V6 band 65535},
    {ok, S18}.
i91_xor(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = V1 bxor V4,
    S6 = S3#s{flags = S3#s.flags band 65534 bor (0 band 1 bsl 0)},
    S7 = S6#s{flags = S6#s.flags band 63487 bor (0 band 1 bsl 11)},
    S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V11 = V5 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{ax = V5 band 65535},
    {ok, S16}.
i92_cmp(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {V2, S3} = mr_immv_value(P, F_i_ext, S),
    V4 = V2 band 65535,
    V5 = V1 - V4 - 0,
    V6 = V5 band 65535,
    S7 = S3#s{flags = S3#s.flags band 65534 bor (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V4 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V4) band (V1 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 15) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    {ok, S17}.
i93_add(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 + V3 + 0,
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V3 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i94_or(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 bor V3,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i95_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = (S2#s.flags bsr 0) band 1,
    V5 = V1 + V3 + V4,
    V6 = V5 band 255,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V3 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i96_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = (S2#s.flags bsr 0) band 1,
    V5 = V1 - V3 - V4,
    V6 = V5 band 255,
    S7 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V3) band (V1 bxor V6),
    S10 =
        S8#s{flags =
                 S8#s.flags band 63487 bor ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{flags =
                  S10#s.flags band 65407 bor ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{flags = S11#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{flags =
                  S12#s.flags band 65531
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i97_and(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 band V3,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i98_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 - V3 - 0,
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i99_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 bxor V3,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i100_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 - V3 - 0,
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    {ok, S16}.
i101_add(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = V1 + V5 + 0,
    V7 = V6 band 65535,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i102_or(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = V1 bor V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i103_adc(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = (S4#s.flags bsr 0) band 1,
    V7 = V1 + V5 + V6,
    V8 = V7 band 65535,
    S9 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 15) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 15) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i104_sbb(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = (S4#s.flags bsr 0) band 1,
    V7 = V1 - V5 - V6,
    V8 = V7 band 65535,
    S9 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V5) band (V1 bxor V8),
    S12 =
        S10#s{flags =
                  S10#s.flags band 63487
                  bor
                  ((V11 bsr 15) band 1 band 1 bsl 11)},
    S13 =
        S12#s{flags =
                  S12#s.flags band 65407 bor ((V8 bsr 15) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i105_and(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = V1 band V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i106_sub(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = V1 - V5 - 0,
    V7 = V6 band 65535,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i107_xor(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = V1 bxor V5,
    S7 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
    S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V6 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i108_cmp(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V3 band 65535,
    V6 = V1 - V5 - 0,
    V7 = V6 band 65535,
    S8 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65519
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{flags =
                 S9#s.flags band 63487 bor ((V10 bsr 15) band 1 band 1 bsl 11)},
    S12 =
        S11#s{flags =
                  S11#s.flags band 65407 bor ((V7 bsr 15) band 1 band 1 bsl 7)},
    S13 =
        S12#s{flags = S12#s.flags band 65471 bor (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{flags =
                  S13#s.flags band 65531
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i109_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = V1 band rt_gpr(V3, S2),
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    {ok, S14}.
i110_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 32 + F_m_r,
    V4 = V1 band rt_gpr(V3, S2),
    S5 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    {ok, S14}.
i111_test(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255 band F_i,
    S2 = S#s{flags = S#s.flags band 65534 bor (0 band 1 bsl 0)},
    S3 = S2#s{flags = S2#s.flags band 63487 bor (0 band 1 bsl 11)},
    S4 = S3#s{flags = S3#s.flags band 65519 bor (0 band 1 bsl 4)},
    S5 =
        S4#s{flags =
                 S4#s.flags band 65407 bor ((V1 bsr 7) band 1 band 1 bsl 7)},
    S6 = S5#s{flags = S5#s.flags band 65471 bor (b2i(V1 =:= 0) band 1 bsl 6)},
    V7 = V1 band 255,
    V8 = V7 bxor (V7 bsr 4),
    V9 = V8 bxor (V8 bsr 2),
    V10 = V9 bxor (V9 bsr 1),
    S11 =
        S6#s{flags =
                 S6#s.flags band 65531
                 bor
                 (b2i(V10 band 1 =:= 0) band 1 bsl 2)},
    {ok, S11}.
i112_test(F_i_ext, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    V3 = S#s.ax band V1 band 65535,
    S4 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S5 = S4#s{flags = S4#s.flags band 63487 bor (0 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 15) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    {ok, S13}.
i113_inc(F_r, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_r,
    V2 = rt_gpr(V1, S),
    V3 = (S#s.flags bsr 0) band 1,
    V4 = V2 + 1 + 0,
    V5 = V4 band 65535,
    S6 = S#s{flags = S#s.flags band 65534 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V2 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V2 bxor V5) band (1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{flags = S16#s.flags band 65534 bor (V3 band 1 bsl 0)},
    V18 = 32 + F_r,
    S19 = wt_gpr(V18, V5, S17),
    {ok, S19}.
i114_dec(F_r, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_r,
    V2 = rt_gpr(V1, S),
    V3 = (S#s.flags bsr 0) band 1,
    V4 = V2 - 1 - 0,
    V5 = V4 band 65535,
    S6 = S#s{flags = S#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V2 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V2 bxor 1) band (V2 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{flags = S16#s.flags band 65534 bor (V3 band 1 bsl 0)},
    V18 = 32 + F_r,
    S19 = wt_gpr(V18, V5, S17),
    {ok, S19}.
i115_inc(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1,
    V4 = V1 + 1 + 0,
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{flags = S16#s.flags band 65534 bor (V3 band 1 bsl 0)},
    S18 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i116_dec(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1,
    V4 = V1 - 1 - 0,
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor 1) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{flags = S16#s.flags band 65534 bor (V3 band 1 bsl 0)},
    S18 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i117_inc(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1,
    V4 = V1 + 1 + 0,
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{flags = S16#s.flags band 65534 bor (V3 band 1 bsl 0)},
    S18 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i118_dec(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1,
    V4 = V1 - 1 - 0,
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65519
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor 1) band (V1 bxor V5),
    S9 =
        S7#s{flags =
                 S7#s.flags band 63487 bor ((V8 bsr 15) band 1 band 1 bsl 11)},
    S10 =
        S9#s{flags =
                 S9#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S11 =
        S10#s{flags = S10#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{flags =
                  S11#s.flags band 65531
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{flags = S16#s.flags band 65534 bor (V3 band 1 bsl 0)},
    S18 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i119_test(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = V1 band F_i band 255,
    S4 = S2#s{flags = S2#s.flags band 65534 bor (0 band 1 bsl 0)},
    S5 = S4#s{flags = S4#s.flags band 63487 bor (0 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    {ok, S13}.
i120_not(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    S3 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, bnot V1, S2),
    {ok, S3}.
i121_neg(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = 0 - V1 - 0,
    V4 = V3 band 255,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 65519
                 bor
                 ((0 bxor V1 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (0 bxor V1) band (0 bxor V4),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V4, S15),
    {ok, S16}.
i122_mul(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ax bsr 0) band 255 * V1,
    S4 = S2#s{ax = V3 band 65535},
    S5 = S4#s{flags = S4#s.flags band 65534 bor (b2i(V3 > 255) band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (b2i(V3 > 255) band 1 bsl 11)},
    {ok, S6}.
i123_imul(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ax bsr 0) band 255,
    V4 = sext(V3, 8) * sext(V1, 8),
    S5 = S2#s{ax = V4 band 65535},
    S6 =
        S5#s{flags =
                 S5#s.flags band 65534
                 bor
                 (b2i(V4 =/= sext(V4, 8)) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 63487
                 bor
                 (b2i(V4 =/= sext(V4, 8)) band 1 bsl 11)},
    V8 = V4 band 255,
    {ok, S7}.
i124_div(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    {V3} =
        case V1 =:= 0 of
            true ->
                trap(0),
                {S2};
            false ->
                {S2}
        end,
    V4 = V3#s.ax,
    {V5} =
        case V4 div V1 > 255 of
            true ->
                trap(0),
                {V3};
            false ->
                {V3}
        end,
    V6 = V4 div V1,
    V7 = V4 rem V1,
    S8 = V5#s{ax = V5#s.ax band 65280 bor (V6 band 255 bsl 0)},
    S9 = S8#s{ax = S8#s.ax band 255 bor (V7 band 255 bsl 8)},
    {ok, S9}.
i125_idiv(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    {V3} =
        case V1 =:= 0 of
            true ->
                trap(0),
                {S2};
            false ->
                {S2}
        end,
    V4 = sext(V1, 8),
    V5 = V3#s.ax,
    V6 = sext(V5, 16),
    V7 = V6 div V4,
    {V8} =
        case V7 =/= sext(V7, 8) of
            true ->
                trap(0),
                {V3};
            false ->
                {V3}
        end,
    V9 = V6 rem V4,
    S10 = V8#s{ax = V8#s.ax band 65280 bor (V7 band 255 bsl 0)},
    S11 = S10#s{ax = S10#s.ax band 255 bor (V9 band 255 bsl 8)},
    {ok, S11}.
i126_test(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = V1 band V3 band 65535,
    S6 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
    S7 = S6#s{flags = S6#s.flags band 63487 bor (0 band 1 bsl 11)},
    S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V5 bsr 15) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V11 = V5 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    {ok, S15}.
i127_not(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    S3 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, bnot V1, S2),
    {ok, S3}.
i128_neg(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = 0 - V1 - 0,
    V4 = V3 band 65535,
    S5 = S2#s{flags = S2#s.flags band 65534 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 65519
                 bor
                 ((0 bxor V1 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (0 bxor V1) band (0 bxor V4),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 15) band 1 band 1 bsl 11)},
    S9 =
        S8#s{flags =
                 S8#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S10 = S9#s{flags = S9#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{flags =
                  S10#s.flags band 65531
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V4, S15),
    {ok, S16}.
i129_mul(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = S2#s.ax * V1,
    S4 = S2#s{ax = V3 band 65535},
    S5 = S4#s{dx = (V3 bsr 16) band 65535},
    S6 =
        S5#s{flags = S5#s.flags band 65534 bor (b2i(V3 > 65535) band 1 bsl 0)},
    S7 =
        S6#s{flags = S6#s.flags band 63487 bor (b2i(V3 > 65535) band 1 bsl 11)},
    {ok, S7}.
i130_imul(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = S2#s.ax,
    V4 = sext(V3, 16) * sext(V1, 16),
    S5 = S2#s{ax = V4 band 65535},
    S6 = S5#s{dx = (V4 bsr 16) band 65535},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65534
                 bor
                 (b2i(V4 =/= sext(V4, 16)) band 1 bsl 0)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 63487
                 bor
                 (b2i(V4 =/= sext(V4, 16)) band 1 bsl 11)},
    V9 = V4 band 65535,
    {ok, S8}.
i131_div(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    {V3} =
        case V1 =:= 0 of
            true ->
                trap(0),
                {S2};
            false ->
                {S2}
        end,
    V4 = V3#s.dx bsl 16 bor V3#s.ax,
    {V5} =
        case V4 div V1 > 65535 of
            true ->
                trap(0),
                {V3};
            false ->
                {V3}
        end,
    V6 = V4 div V1,
    V7 = V4 rem V1,
    S8 = V5#s{ax = V6 band 65535},
    S9 = S8#s{dx = V7 band 65535},
    {ok, S9}.
i132_idiv(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    {V3} =
        case V1 =:= 0 of
            true ->
                trap(0),
                {S2};
            false ->
                {S2}
        end,
    V4 = sext(V1, 16),
    V5 = V3#s.dx bsl 16 bor V3#s.ax,
    V6 = sext(V5, 32),
    V7 = V6 div V4,
    {V8} =
        case V7 =/= sext(V7, 16) of
            true ->
                trap(0),
                {V3};
            false ->
                {V3}
        end,
    V9 = V6 rem V4,
    S10 = V8#s{ax = V7 band 65535},
    S11 = S10#s{dx = V9 band 65535},
    {ok, S11}.
i133_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext,
          P = {F_seg, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_immv_value(P, F_i_ext, S2),
    V5 = sext(V1, 16) * sext(V3, 16),
    S6 =
        S4#s{flags =
                 S4#s.flags band 65534
                 bor
                 (b2i(V5 =/= sext(V5, 16)) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 63487
                 bor
                 (b2i(V5 =/= sext(V5, 16)) band 1 bsl 11)},
    V8 = 32 + F_m_r,
    S9 = wt_gpr(V8, V5 band 65535, S7),
    {ok, S9}.
i134_imul(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = sext(V1, 16) * sext(F_i, 16),
    S4 =
        S2#s{flags =
                 S2#s.flags band 65534
                 bor
                 (b2i(V3 =/= sext(V3, 16)) band 1 bsl 0)},
    S5 =
        S4#s{flags =
                 S4#s.flags band 63487
                 bor
                 (b2i(V3 =/= sext(V3, 16)) band 1 bsl 11)},
    V6 = 32 + F_m_r,
    S7 = wt_gpr(V6, V3 band 65535, S5),
    {ok, S7}.
i135_rol(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsl 1 bor (V1 bsr 7)) band 255,
    S4 = S2#s{flags = S2#s.flags band 65534 bor (V3 band 1 band 1 bsl 0)},
    S5 =
        S4#s{flags =
                 S4#s.flags band 63487
                 bor
                 (((V3 bsr 7) band 1 bxor V3 band 1) band 1 bsl 11)},
    S6 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3, S5),
    {ok, S6}.
i136_ror(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsr 1 bor (V1 bsl 7)) band 255,
    S4 =
        S2#s{flags =
                 S2#s.flags band 65534 bor ((V3 bsr 7) band 1 band 1 bsl 0)},
    V5 = V3 bxor (V3 bsl 1),
    S6 =
        S4#s{flags =
                 S4#s.flags band 63487 bor ((V5 bsr 7) band 1 band 1 bsl 11)},
    S7 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3, S6),
    {ok, S7}.
i137_rcl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1 bsl 8 bor V1,
    V4 = V3 bsl 1 bor (V3 bsr 8),
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor ((V4 bsr 8) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 63487
                 bor
                 (((V5 bsr 7) band 1 bxor (V4 bsr 8) band 1) band 1 bsl 11)},
    S8 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V5, S7),
    {ok, S8}.
i138_rcr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1 bsl 8 bor V1,
    V4 = V3 bsr 1 bor (V3 bsl 8),
    V5 = V4 band 255,
    S6 = S2#s{flags = S2#s.flags band 65534 bor ((V4 bsr 8) band 1 bsl 0)},
    V7 = V5 bxor (V5 bsl 1),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V5, S8),
    {ok, S9}.
i139_shl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsl 1,
    V4 = V3 band 255,
    S5 = S2#s{flags = S2#s.flags band 65534 bor ((V3 bsr 8) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 63487
                 bor
                 (((V4 bsr 7) band 1 bxor (V3 bsr 8) band 1) band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i140_shr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsr 1,
    S4 = S2#s{flags = S2#s.flags band 65534 bor ((V1 bsr 0) band 1 bsl 0)},
    S5 =
        S4#s{flags =
                 S4#s.flags band 63487 bor ((V1 bsr 7) band 1 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3, S13),
    {ok, S14}.
i141_sar(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = sext(V1, 8),
    V4 = (V3 bsr 1) band 255,
    S5 = S2#s{flags = S2#s.flags band 65534 bor ((V3 bsr 0) band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i142_rol(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsl 1 bor (V1 bsr 15)) band 65535,
    S4 = S2#s{flags = S2#s.flags band 65534 bor (V3 band 1 band 1 bsl 0)},
    S5 =
        S4#s{flags =
                 S4#s.flags band 63487
                 bor
                 (((V3 bsr 15) band 1 bxor V3 band 1) band 1 bsl 11)},
    S6 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3, S5),
    {ok, S6}.
i143_ror(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsr 1 bor (V1 bsl 15)) band 65535,
    S4 =
        S2#s{flags =
                 S2#s.flags band 65534 bor ((V3 bsr 15) band 1 band 1 bsl 0)},
    V5 = V3 bxor (V3 bsl 1),
    S6 =
        S4#s{flags =
                 S4#s.flags band 63487 bor ((V5 bsr 15) band 1 band 1 bsl 11)},
    S7 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3, S6),
    {ok, S7}.
i144_rcl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1 bsl 16 bor V1,
    V4 = V3 bsl 1 bor (V3 bsr 16),
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor ((V4 bsr 16) band 1 bsl 0)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 63487
                 bor
                 (((V5 bsr 15) band 1 bxor (V4 bsr 16) band 1) band 1 bsl 11)},
    S8 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V5, S7),
    {ok, S8}.
i145_rcr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.flags bsr 0) band 1 bsl 16 bor V1,
    V4 = V3 bsr 1 bor (V3 bsl 16),
    V5 = V4 band 65535,
    S6 = S2#s{flags = S2#s.flags band 65534 bor ((V4 bsr 16) band 1 bsl 0)},
    V7 = V5 bxor (V5 bsl 1),
    S8 =
        S6#s{flags =
                 S6#s.flags band 63487 bor ((V7 bsr 15) band 1 band 1 bsl 11)},
    S9 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V5, S8),
    {ok, S9}.
i146_shl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsl 1,
    V4 = V3 band 65535,
    S5 = S2#s{flags = S2#s.flags band 65534 bor ((V3 bsr 16) band 1 bsl 0)},
    S6 =
        S5#s{flags =
                 S5#s.flags band 63487
                 bor
                 (((V4 bsr 15) band 1 bxor (V3 bsr 16) band 1) band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i147_shr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsr 1,
    S4 = S2#s{flags = S2#s.flags band 65534 bor ((V1 bsr 0) band 1 bsl 0)},
    S5 =
        S4#s{flags =
                 S4#s.flags band 63487 bor ((V1 bsr 15) band 1 band 1 bsl 11)},
    S6 = S5#s{flags = S5#s.flags band 65519 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{flags =
                 S6#s.flags band 65407 bor ((V3 bsr 15) band 1 band 1 bsl 7)},
    S8 = S7#s{flags = S7#s.flags band 65471 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{flags =
                 S8#s.flags band 65531
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3, S13),
    {ok, S14}.
i148_sar(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = sext(V1, 16),
    V4 = (V3 bsr 1) band 65535,
    S5 = S2#s{flags = S2#s.flags band 65534 bor ((V3 bsr 0) band 1 bsl 0)},
    S6 = S5#s{flags = S5#s.flags band 63487 bor (0 band 1 bsl 11)},
    S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{flags =
                 S7#s.flags band 65407 bor ((V4 bsr 15) band 1 band 1 bsl 7)},
    S9 = S8#s{flags = S8#s.flags band 65471 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{flags =
                 S9#s.flags band 65531
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i149_rol(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V9, V10} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 8,
                V6 = (V1 bsl V5 bor (V1 bsr (8 - V5))) band 255,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             (V6 band 1 band 1 bsl 0)},
                S8 =
                    S7#s{flags =
                             S7#s.flags band 63487
                             bor
                             (((V6 bsr 7) band 1 bxor V6 band 1) band 1 bsl 11)},
                {S8, V6}
        end,
    S11 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i150_ror(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V10, V11} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 8,
                V6 = (V1 bsr V5 bor (V1 bsl (8 - V5))) band 255,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 0)},
                V8 = V6 bxor (V6 bsl 1),
                S9 =
                    S7#s{flags =
                             S7#s.flags band 63487
                             bor
                             ((V8 bsr 7) band 1 band 1 bsl 11)},
                {S9, V6}
        end,
    S12 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V11, V10),
    {ok, S12}.
i151_rcl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V11, V12} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 9,
                V6 = (S2#s.flags bsr 0) band 1 bsl 8 bor V1,
                V7 = V6 bsl V5 bor (V6 bsr (9 - V5)),
                V8 = V7 band 255,
                S9 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V7 bsr 8) band 1 bsl 0)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 63487
                             bor
                             (((V8 bsr 7) band 1 bxor (V7 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                {S10, V8}
        end,
    S13 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V12, V11),
    {ok, S13}.
i152_rcr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V12, V13} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 9,
                V6 = (S2#s.flags bsr 0) band 1 bsl 8 bor V1,
                V7 = V6 bsr V5 bor (V6 bsl (9 - V5)),
                V8 = V7 band 255,
                S9 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V7 bsr 8) band 1 bsl 0)},
                V10 = V8 bxor (V8 bsl 1),
                S11 =
                    S9#s{flags =
                             S9#s.flags band 63487
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 11)},
                {S11, V8}
        end,
    S14 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V13, V12),
    {ok, S14}.
i153_shl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsl V4,
                V6 = V5 band 255,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V5 bsr 8) band 1 bsl 0)},
                S8 =
                    S7#s{flags =
                             S7#s.flags band 63487
                             bor
                             (((V6 bsr 7) band 1 bxor (V5 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65407
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{flags =
                              S10#s.flags band 65471
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{flags =
                              S11#s.flags band 65531
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i154_shr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V16, V17} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsr V4,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V1 bsr (V4 - 1)) band 1 bsl 0)},
                S7 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             ((V1 bsr 7) band 1 band 1 bsl 11)},
                S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65407
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65471
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{flags =
                              S10#s.flags band 65531
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i155_sar(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = sext(V1, 8),
                V6 = (V5 bsr V4) band 255,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V5 bsr (V4 - 1)) band 1 bsl 0)},
                S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
                S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65407
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{flags =
                              S10#s.flags band 65471
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{flags =
                              S11#s.flags band 65531
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i156_rol(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V9, V10} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 16,
                V6 = (V1 bsl V5 bor (V1 bsr (16 - V5))) band 65535,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             (V6 band 1 band 1 bsl 0)},
                S8 =
                    S7#s{flags =
                             S7#s.flags band 63487
                             bor
                             (((V6 bsr 15) band 1 bxor V6 band 1) band 1
                              bsl
                              11)},
                {S8, V6}
        end,
    S11 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i157_ror(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V10, V11} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 16,
                V6 = (V1 bsr V5 bor (V1 bsl (16 - V5))) band 65535,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V6 bsr 15) band 1 band 1 bsl 0)},
                V8 = V6 bxor (V6 bsl 1),
                S9 =
                    S7#s{flags =
                             S7#s.flags band 63487
                             bor
                             ((V8 bsr 15) band 1 band 1 bsl 11)},
                {S9, V6}
        end,
    S12 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V11, V10),
    {ok, S12}.
i158_rcl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V11, V12} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 17,
                V6 = (S2#s.flags bsr 0) band 1 bsl 16 bor V1,
                V7 = V6 bsl V5 bor (V6 bsr (17 - V5)),
                V8 = V7 band 65535,
                S9 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V7 bsr 16) band 1 bsl 0)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 63487
                             bor
                             (((V8 bsr 15) band 1 bxor (V7 bsr 16) band 1)
                              band
                              1
                              bsl
                              11)},
                {S10, V8}
        end,
    S13 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V12, V11),
    {ok, S13}.
i159_rcr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V12, V13} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 17,
                V6 = (S2#s.flags bsr 0) band 1 bsl 16 bor V1,
                V7 = V6 bsr V5 bor (V6 bsl (17 - V5)),
                V8 = V7 band 65535,
                S9 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V7 bsr 16) band 1 bsl 0)},
                V10 = V8 bxor (V8 bsl 1),
                S11 =
                    S9#s{flags =
                             S9#s.flags band 63487
                             bor
                             ((V10 bsr 15) band 1 band 1 bsl 11)},
                {S11, V8}
        end,
    S14 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V13, V12),
    {ok, S14}.
i160_shl(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsl V4,
                V6 = V5 band 65535,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V5 bsr 16) band 1 bsl 0)},
                S8 =
                    S7#s{flags =
                             S7#s.flags band 63487
                             bor
                             (((V6 bsr 15) band 1 bxor (V5 bsr 16) band 1)
                              band
                              1
                              bsl
                              11)},
                S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65407
                             bor
                             ((V6 bsr 15) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{flags =
                              S10#s.flags band 65471
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{flags =
                              S11#s.flags band 65531
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i161_shr(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V16, V17} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsr V4,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V1 bsr (V4 - 1)) band 1 bsl 0)},
                S7 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             ((V1 bsr 15) band 1 band 1 bsl 11)},
                S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65407
                             bor
                             ((V5 bsr 15) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65471
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{flags =
                              S10#s.flags band 65531
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i162_sar(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.cx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = sext(V1, 16),
                V6 = (V5 bsr V4) band 65535,
                S7 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V5 bsr (V4 - 1)) band 1 bsl 0)},
                S8 = S7#s{flags = S7#s.flags band 63487 bor (0 band 1 bsl 11)},
                S9 = S8#s{flags = S8#s.flags band 65519 bor (0 band 1 bsl 4)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65407
                             bor
                             ((V6 bsr 15) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{flags =
                              S10#s.flags band 65471
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{flags =
                              S11#s.flags band 65531
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i163_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V8, V9} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 8,
                V5 = (V1 bsl V4 bor (V1 bsr (8 - V4))) band 255,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             (V5 band 1 band 1 bsl 0)},
                S7 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             (((V5 bsr 7) band 1 bxor V5 band 1) band 1 bsl 11)},
                {S7, V5}
        end,
    S10 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, V8),
    {ok, S10}.
i164_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V9, V10} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 8,
                V5 = (V1 bsr V4 bor (V1 bsl (8 - V4))) band 255,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 0)},
                V7 = V5 bxor (V5 bsl 1),
                S8 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             ((V7 bsr 7) band 1 band 1 bsl 11)},
                {S8, V5}
        end,
    S11 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i165_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V10, V11} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 9,
                V5 = (S2#s.flags bsr 0) band 1 bsl 8 bor V1,
                V6 = V5 bsl V4 bor (V5 bsr (9 - V4)),
                V7 = V6 band 255,
                S8 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V6 bsr 8) band 1 bsl 0)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 63487
                             bor
                             (((V7 bsr 7) band 1 bxor (V6 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                {S9, V7}
        end,
    S12 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V11, V10),
    {ok, S12}.
i166_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V11, V12} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 9,
                V5 = (S2#s.flags bsr 0) band 1 bsl 8 bor V1,
                V6 = V5 bsr V4 bor (V5 bsl (9 - V4)),
                V7 = V6 band 255,
                S8 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V6 bsr 8) band 1 bsl 0)},
                V9 = V7 bxor (V7 bsl 1),
                S10 =
                    S8#s{flags =
                             S8#s.flags band 63487
                             bor
                             ((V9 bsr 7) band 1 band 1 bsl 11)},
                {S10, V7}
        end,
    S13 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V12, V11),
    {ok, S13}.
i167_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V16, V17} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V1 bsl V3,
                V5 = V4 band 255,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V4 bsr 8) band 1 bsl 0)},
                S7 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             (((V5 bsr 7) band 1 bxor (V4 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65407
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65471
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{flags =
                              S10#s.flags band 65531
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i168_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V15, V16} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V1 bsr V3,
                S5 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V1 bsr (V3 - 1)) band 1 bsl 0)},
                S6 =
                    S5#s{flags =
                             S5#s.flags band 63487
                             bor
                             ((V1 bsr 7) band 1 band 1 bsl 11)},
                S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
                S8 =
                    S7#s{flags =
                             S7#s.flags band 65407
                             bor
                             ((V4 bsr 7) band 1 band 1 bsl 7)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65471
                             bor
                             (b2i(V4 =:= 0) band 1 bsl 6)},
                V10 = V4 band 255,
                V11 = V10 bxor (V10 bsr 4),
                V12 = V11 bxor (V11 bsr 2),
                V13 = V12 bxor (V12 bsr 1),
                S14 =
                    S9#s{flags =
                             S9#s.flags band 65531
                             bor
                             (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
                {S14, V4}
        end,
    S17 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i169_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V16, V17} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = sext(V1, 8),
                V5 = (V4 bsr V3) band 255,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V4 bsr (V3 - 1)) band 1 bsl 0)},
                S7 = S6#s{flags = S6#s.flags band 63487 bor (0 band 1 bsl 11)},
                S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65407
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65471
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{flags =
                              S10#s.flags band 65531
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i170_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V8, V9} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 16,
                V5 = (V1 bsl V4 bor (V1 bsr (16 - V4))) band 65535,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             (V5 band 1 band 1 bsl 0)},
                S7 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             (((V5 bsr 15) band 1 bxor V5 band 1) band 1
                              bsl
                              11)},
                {S7, V5}
        end,
    S10 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, V8),
    {ok, S10}.
i171_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V9, V10} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 16,
                V5 = (V1 bsr V4 bor (V1 bsl (16 - V4))) band 65535,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V5 bsr 15) band 1 band 1 bsl 0)},
                V7 = V5 bxor (V5 bsl 1),
                S8 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             ((V7 bsr 15) band 1 band 1 bsl 11)},
                {S8, V5}
        end,
    S11 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i172_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V10, V11} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 17,
                V5 = (S2#s.flags bsr 0) band 1 bsl 16 bor V1,
                V6 = V5 bsl V4 bor (V5 bsr (17 - V4)),
                V7 = V6 band 65535,
                S8 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V6 bsr 16) band 1 bsl 0)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 63487
                             bor
                             (((V7 bsr 15) band 1 bxor (V6 bsr 16) band 1)
                              band
                              1
                              bsl
                              11)},
                {S9, V7}
        end,
    S12 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V11, V10),
    {ok, S12}.
i173_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V11, V12} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 17,
                V5 = (S2#s.flags bsr 0) band 1 bsl 16 bor V1,
                V6 = V5 bsr V4 bor (V5 bsl (17 - V4)),
                V7 = V6 band 65535,
                S8 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V6 bsr 16) band 1 bsl 0)},
                V9 = V7 bxor (V7 bsl 1),
                S10 =
                    S8#s{flags =
                             S8#s.flags band 63487
                             bor
                             ((V9 bsr 15) band 1 band 1 bsl 11)},
                {S10, V7}
        end,
    S13 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V12, V11),
    {ok, S13}.
i174_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V16, V17} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V1 bsl V3,
                V5 = V4 band 65535,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V4 bsr 16) band 1 bsl 0)},
                S7 =
                    S6#s{flags =
                             S6#s.flags band 63487
                             bor
                             (((V5 bsr 15) band 1 bxor (V4 bsr 16) band 1)
                              band
                              1
                              bsl
                              11)},
                S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65407
                             bor
                             ((V5 bsr 15) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65471
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{flags =
                              S10#s.flags band 65531
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i175_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V15, V16} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V1 bsr V3,
                S5 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V1 bsr (V3 - 1)) band 1 bsl 0)},
                S6 =
                    S5#s{flags =
                             S5#s.flags band 63487
                             bor
                             ((V1 bsr 15) band 1 band 1 bsl 11)},
                S7 = S6#s{flags = S6#s.flags band 65519 bor (0 band 1 bsl 4)},
                S8 =
                    S7#s{flags =
                             S7#s.flags band 65407
                             bor
                             ((V4 bsr 15) band 1 band 1 bsl 7)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65471
                             bor
                             (b2i(V4 =:= 0) band 1 bsl 6)},
                V10 = V4 band 255,
                V11 = V10 bxor (V10 bsr 4),
                V12 = V11 bxor (V11 bsr 2),
                V13 = V12 bxor (V12 bsr 1),
                S14 =
                    S9#s{flags =
                             S9#s.flags band 65531
                             bor
                             (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
                {S14, V4}
        end,
    S17 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i176_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V16, V17} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = sext(V1, 16),
                V5 = (V4 bsr V3) band 65535,
                S6 =
                    S2#s{flags =
                             S2#s.flags band 65534
                             bor
                             ((V4 bsr (V3 - 1)) band 1 bsl 0)},
                S7 = S6#s{flags = S6#s.flags band 63487 bor (0 band 1 bsl 11)},
                S8 = S7#s{flags = S7#s.flags band 65519 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65407
                             bor
                             ((V5 bsr 15) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{flags =
                             S9#s.flags band 65471
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{flags =
                              S10#s.flags band 65531
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i177_cbw(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    S2 = S#s{ax = sext(V1, 8) band 65535},
    {ok, S2}.
i178_cwd(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case S#s.ax bsr 15 =/= 0 of
            true ->
                {S, 65535};
            false ->
                {S, 0}
        end,
    S3 = V1#s{dx = V2 band 65535},
    {ok, S3}.
i179_daa(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = (S#s.flags bsr 0) band 1,
    S3 = S#s{flags = S#s.flags band 65534 bor (0 band 1 bsl 0)},
    {V7} =
        case
            V1 band 15 > 9
            orelse
            (S3#s.flags bsr 4) band 1 =/= 0
        of
            true ->
                S4 =
                    S3#s{ax =
                             S3#s.ax band 65280
                             bor
                             (((S3#s.ax bsr 0) band 255 + 6) band 255 bsl 0)},
                S5 =
                    S4#s{flags =
                             S4#s.flags band 65534
                             bor
                             ((V2 bor b2i(V1 + 6 > 255)) band 1 bsl 0)},
                S6 = S5#s{flags = S5#s.flags band 65519 bor (1 band 1 bsl 4)},
                {S6};
            false ->
                {S3}
        end,
    {V11} =
        case
            V1 > 153
            orelse
            V2 =/= 0
        of
            true ->
                S8 =
                    V7#s{ax =
                             V7#s.ax band 65280
                             bor
                             (((V7#s.ax bsr 0) band 255 + 96) band 255 bsl 0)},
                S9 = S8#s{flags = S8#s.flags band 65534 bor (1 band 1 bsl 0)},
                {S9};
            false ->
                S10 = V7#s{flags = V7#s.flags band 65534 bor (0 band 1 bsl 0)},
                {S10}
        end,
    V12 = (V11#s.ax bsr 0) band 255,
    S13 =
        V11#s{flags =
                  V11#s.flags band 65407 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V12 =:= 0) band 1 bsl 6)},
    V15 = V12 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    {ok, S19}.
i180_das(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    V2 = (S#s.flags bsr 0) band 1,
    {V6, V7} =
        case
            V1 band 15 > 9
            orelse
            (S#s.flags bsr 4) band 1 =/= 0
        of
            true ->
                S3 =
                    S#s{ax =
                            S#s.ax band 65280
                            bor
                            (((S#s.ax bsr 0) band 255 - 6) band 255 bsl 0)},
                V4 = V2 bor b2i(V1 < 6),
                S5 = S3#s{flags = S3#s.flags band 65519 bor (1 band 1 bsl 4)},
                {S5, V4};
            false ->
                {S, 0}
        end,
    S8 = V6#s{flags = V6#s.flags band 65534 bor (V7 band 1 bsl 0)},
    {V11} =
        case
            V1 > 153
            orelse
            V2 =/= 0
        of
            true ->
                S9 =
                    S8#s{ax =
                             S8#s.ax band 65280
                             bor
                             (((S8#s.ax bsr 0) band 255 - 96) band 255 bsl 0)},
                S10 = S9#s{flags = S9#s.flags band 65534 bor (1 band 1 bsl 0)},
                {S10};
            false ->
                {S8}
        end,
    V12 = (V11#s.ax bsr 0) band 255,
    S13 =
        V11#s{flags =
                  V11#s.flags band 65407 bor ((V12 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{flags = S13#s.flags band 65471 bor (b2i(V12 =:= 0) band 1 bsl 6)},
    V15 = V12 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{flags =
                  S14#s.flags band 65531
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    {ok, S19}.
i181_aaa(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V6} =
        case
            (S#s.ax bsr 0) band 255 band 15 > 9
            orelse
            (S#s.flags bsr 4) band 1 =/= 0
        of
            true ->
                S1 = S#s{ax = (S#s.ax + 262) band 65535},
                S2 = S1#s{flags = S1#s.flags band 65519 bor (1 band 1 bsl 4)},
                S3 = S2#s{flags = S2#s.flags band 65534 bor (1 band 1 bsl 0)},
                {S3};
            false ->
                S4 = S#s{flags = S#s.flags band 65519 bor (0 band 1 bsl 4)},
                S5 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
                {S5}
        end,
    S7 =
        V6#s{ax =
                 V6#s.ax band 65280
                 bor
                 ((V6#s.ax bsr 0) band 255 band 15 band 255 bsl 0)},
    {ok, S7}.
i182_aas(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V6} =
        case
            (S#s.ax bsr 0) band 255 band 15 > 9
            orelse
            (S#s.flags bsr 4) band 1 =/= 0
        of
            true ->
                S1 = S#s{ax = (S#s.ax - 262) band 65535},
                S2 = S1#s{flags = S1#s.flags band 65519 bor (1 band 1 bsl 4)},
                S3 = S2#s{flags = S2#s.flags band 65534 bor (1 band 1 bsl 0)},
                {S3};
            false ->
                S4 = S#s{flags = S#s.flags band 65519 bor (0 band 1 bsl 4)},
                S5 = S4#s{flags = S4#s.flags band 65534 bor (0 band 1 bsl 0)},
                {S5}
        end,
    S7 =
        V6#s{ax =
                 V6#s.ax band 65280
                 bor
                 ((V6#s.ax bsr 0) band 255 band 15 band 255 bsl 0)},
    {ok, S7}.
i183_aam(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1} =
        case F_i =:= 0 of
            true ->
                trap(0),
                {S};
            false ->
                {S}
        end,
    V2 = (V1#s.ax bsr 0) band 255,
    S3 = V1#s{ax = V1#s.ax band 255 bor (V2 div F_i band 255 bsl 8)},
    S4 = S3#s{ax = S3#s.ax band 65280 bor (V2 rem F_i band 255 bsl 0)},
    V5 = (S4#s.ax bsr 0) band 255,
    S6 =
        S4#s{flags =
                 S4#s.flags band 65407 bor ((V5 bsr 7) band 1 band 1 bsl 7)},
    S7 = S6#s{flags = S6#s.flags band 65471 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V8 = V5 band 255,
    V9 = V8 bxor (V8 bsr 4),
    V10 = V9 bxor (V9 bsr 2),
    V11 = V10 bxor (V10 bsr 1),
    S12 =
        S7#s{flags =
                 S7#s.flags band 65531
                 bor
                 (b2i(V11 band 1 =:= 0) band 1 bsl 2)},
    {ok, S12}.
i184_aad(F_i, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = ((S#s.ax bsr 0) band 255 + (S#s.ax bsr 8) band 255 * F_i) band 255,
    S2 = S#s{ax = V1 band 65535},
    S3 =
        S2#s{flags =
                 S2#s.flags band 65407 bor ((V1 bsr 7) band 1 band 1 bsl 7)},
    S4 = S3#s{flags = S3#s.flags band 65471 bor (b2i(V1 =:= 0) band 1 bsl 6)},
    V5 = V1 band 255,
    V6 = V5 bxor (V5 bsr 4),
    V7 = V6 bxor (V6 bsr 2),
    V8 = V7 bxor (V7 bsr 1),
    S9 =
        S4#s{flags =
                 S4#s.flags band 65531 bor (b2i(V8 band 1 =:= 0) band 1 bsl 2)},
    {ok, S9}.
i185_movsb(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V21} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.di,
                V2 = S#s.es bsl 4 + V1 band 65535,
                {V3, V4} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V5 = V3#s.si,
                V6 = rt_sreg(V4, V3) bsl 4 + V5 band 65535,
                {V7, S8} = rd8(V6, V3),
                S9 = wr8(V2, V7, S8),
                {V10, V11} =
                    case (S9#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S9, -1};
                        false ->
                            {S9, 1}
                    end,
                S12 = V10#s{si = (V10#s.si + V11) band 65535},
                {V13, V14} =
                    case (S12#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S12, -1};
                        false ->
                            {S12, 1}
                    end,
                S15 = V13#s{di = (V13#s.di + V14) band 65535},
                {V20} =
                    case F_rep =/= 0 of
                        true ->
                            V16 = (S15#s.cx - 1) band 65535,
                            S17 = S15#s{cx = V16 band 65535},
                            {V19} =
                                case V16 =/= 0 of
                                    true ->
                                        S18 = S17#s{npc = S17#s.pc band 65535},
                                        {S18};
                                    false ->
                                        {S17}
                                end,
                            {V19};
                        false ->
                            {S15}
                    end,
                {V20};
            false ->
                {S}
        end,
    {ok, V21}.
i186_movsw(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V21} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.di,
                V2 = S#s.es bsl 4 + V1 band 65535,
                {V3, V4} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V5 = V3#s.si,
                V6 = rt_sreg(V4, V3) bsl 4 + V5 band 65535,
                {V7, S8} = rd16(V6, V3),
                S9 = wr16(V2, V7, S8),
                {V10, V11} =
                    case (S9#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S9, -2};
                        false ->
                            {S9, 2}
                    end,
                S12 = V10#s{si = (V10#s.si + V11) band 65535},
                {V13, V14} =
                    case (S12#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S12, -2};
                        false ->
                            {S12, 2}
                    end,
                S15 = V13#s{di = (V13#s.di + V14) band 65535},
                {V20} =
                    case F_rep =/= 0 of
                        true ->
                            V16 = (S15#s.cx - 1) band 65535,
                            S17 = S15#s{cx = V16 band 65535},
                            {V19} =
                                case V16 =/= 0 of
                                    true ->
                                        S18 = S17#s{npc = S17#s.pc band 65535},
                                        {S18};
                                    false ->
                                        {S17}
                                end,
                            {V19};
                        false ->
                            {S15}
                    end,
                {V20};
            false ->
                {S}
        end,
    {ok, V21}.
i187_cmpsb(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V35} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                {V1, V2} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V3 = V1#s.si,
                V4 = rt_sreg(V2, V1) bsl 4 + V3 band 65535,
                {V5, S6} = rd8(V4, V1),
                V7 = S6#s.di,
                V8 = S6#s.es bsl 4 + V7 band 65535,
                {V9, S10} = rd8(V8, S6),
                V11 = V5 - V9 - 0,
                V12 = V11 band 255,
                S13 =
                    S10#s{flags =
                              S10#s.flags band 65534
                              bor
                              (b2i(V11 < 0) band 1 bsl 0)},
                S14 =
                    S13#s{flags =
                              S13#s.flags band 65519
                              bor
                              ((V5 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
                V15 = (V5 bxor V9) band (V5 bxor V12),
                S16 =
                    S14#s{flags =
                              S14#s.flags band 63487
                              bor
                              ((V15 bsr 7) band 1 band 1 bsl 11)},
                S17 =
                    S16#s{flags =
                              S16#s.flags band 65407
                              bor
                              ((V12 bsr 7) band 1 band 1 bsl 7)},
                S18 =
                    S17#s{flags =
                              S17#s.flags band 65471
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V19 = V12 band 255,
                V20 = V19 bxor (V19 bsr 4),
                V21 = V20 bxor (V20 bsr 2),
                V22 = V21 bxor (V21 bsr 1),
                S23 =
                    S18#s{flags =
                              S18#s.flags band 65531
                              bor
                              (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
                {V24, V25} =
                    case (S23#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S23, -1};
                        false ->
                            {S23, 1}
                    end,
                S26 = V24#s{si = (V24#s.si + V25) band 65535},
                {V27, V28} =
                    case (S26#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S26, -1};
                        false ->
                            {S26, 1}
                    end,
                S29 = V27#s{di = (V27#s.di + V28) band 65535},
                {V34} =
                    case F_rep =/= 0 of
                        true ->
                            V30 = (S29#s.cx - 1) band 65535,
                            S31 = S29#s{cx = V30 band 65535},
                            {V33} =
                                case
                                    V30 =/= 0
                                    andalso
                                    (S31#s.flags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S32 = S31#s{npc = S31#s.pc band 65535},
                                        {S32};
                                    false ->
                                        {S31}
                                end,
                            {V33};
                        false ->
                            {S29}
                    end,
                {V34};
            false ->
                {S}
        end,
    {ok, V35}.
i188_cmpsw(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V35} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                {V1, V2} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V3 = V1#s.si,
                V4 = rt_sreg(V2, V1) bsl 4 + V3 band 65535,
                {V5, S6} = rd16(V4, V1),
                V7 = S6#s.di,
                V8 = S6#s.es bsl 4 + V7 band 65535,
                {V9, S10} = rd16(V8, S6),
                V11 = V5 - V9 - 0,
                V12 = V11 band 65535,
                S13 =
                    S10#s{flags =
                              S10#s.flags band 65534
                              bor
                              (b2i(V11 < 0) band 1 bsl 0)},
                S14 =
                    S13#s{flags =
                              S13#s.flags band 65519
                              bor
                              ((V5 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
                V15 = (V5 bxor V9) band (V5 bxor V12),
                S16 =
                    S14#s{flags =
                              S14#s.flags band 63487
                              bor
                              ((V15 bsr 15) band 1 band 1 bsl 11)},
                S17 =
                    S16#s{flags =
                              S16#s.flags band 65407
                              bor
                              ((V12 bsr 15) band 1 band 1 bsl 7)},
                S18 =
                    S17#s{flags =
                              S17#s.flags band 65471
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V19 = V12 band 255,
                V20 = V19 bxor (V19 bsr 4),
                V21 = V20 bxor (V20 bsr 2),
                V22 = V21 bxor (V21 bsr 1),
                S23 =
                    S18#s{flags =
                              S18#s.flags band 65531
                              bor
                              (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
                {V24, V25} =
                    case (S23#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S23, -2};
                        false ->
                            {S23, 2}
                    end,
                S26 = V24#s{si = (V24#s.si + V25) band 65535},
                {V27, V28} =
                    case (S26#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S26, -2};
                        false ->
                            {S26, 2}
                    end,
                S29 = V27#s{di = (V27#s.di + V28) band 65535},
                {V34} =
                    case F_rep =/= 0 of
                        true ->
                            V30 = (S29#s.cx - 1) band 65535,
                            S31 = S29#s{cx = V30 band 65535},
                            {V33} =
                                case
                                    V30 =/= 0
                                    andalso
                                    (S31#s.flags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S32 = S31#s{npc = S31#s.pc band 65535},
                                        {S32};
                                    false ->
                                        {S31}
                                end,
                            {V33};
                        false ->
                            {S29}
                    end,
                {V34};
            false ->
                {S}
        end,
    {ok, V35}.
i189_stosb(P = {0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V13} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.di,
                V2 = S#s.es bsl 4 + V1 band 65535,
                V3 = (S#s.ax bsr 0) band 255,
                S4 = wr8(V2, V3, S),
                {V5, V6} =
                    case (S4#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S4, -1};
                        false ->
                            {S4, 1}
                    end,
                S7 = V5#s{di = (V5#s.di + V6) band 65535},
                {V12} =
                    case F_rep =/= 0 of
                        true ->
                            V8 = (S7#s.cx - 1) band 65535,
                            S9 = S7#s{cx = V8 band 65535},
                            {V11} =
                                case V8 =/= 0 of
                                    true ->
                                        S10 = S9#s{npc = S9#s.pc band 65535},
                                        {S10};
                                    false ->
                                        {S9}
                                end,
                            {V11};
                        false ->
                            {S7}
                    end,
                {V12};
            false ->
                {S}
        end,
    {ok, V13}.
i190_stosw(P = {0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V13} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.di,
                V2 = S#s.es bsl 4 + V1 band 65535,
                V3 = S#s.ax,
                S4 = wr16(V2, V3, S),
                {V5, V6} =
                    case (S4#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S4, -2};
                        false ->
                            {S4, 2}
                    end,
                S7 = V5#s{di = (V5#s.di + V6) band 65535},
                {V12} =
                    case F_rep =/= 0 of
                        true ->
                            V8 = (S7#s.cx - 1) band 65535,
                            S9 = S7#s{cx = V8 band 65535},
                            {V11} =
                                case V8 =/= 0 of
                                    true ->
                                        S10 = S9#s{npc = S9#s.pc band 65535},
                                        {S10};
                                    false ->
                                        {S9}
                                end,
                            {V11};
                        false ->
                            {S7}
                    end,
                {V12};
            false ->
                {S}
        end,
    {ok, V13}.
i191_lodsb(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V16} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                {V1, V2} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V3 = V1#s.si,
                V4 = rt_sreg(V2, V1) bsl 4 + V3 band 65535,
                {V5, S6} = rd8(V4, V1),
                S7 = S6#s{ax = S6#s.ax band 65280 bor (V5 band 255 bsl 0)},
                {V8, V9} =
                    case (S7#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S7, -1};
                        false ->
                            {S7, 1}
                    end,
                S10 = V8#s{si = (V8#s.si + V9) band 65535},
                {V15} =
                    case F_rep =/= 0 of
                        true ->
                            V11 = (S10#s.cx - 1) band 65535,
                            S12 = S10#s{cx = V11 band 65535},
                            {V14} =
                                case V11 =/= 0 of
                                    true ->
                                        S13 = S12#s{npc = S12#s.pc band 65535},
                                        {S13};
                                    false ->
                                        {S12}
                                end,
                            {V14};
                        false ->
                            {S10}
                    end,
                {V15};
            false ->
                {S}
        end,
    {ok, V16}.
i192_lodsw(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V16} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                {V1, V2} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V3 = V1#s.si,
                V4 = rt_sreg(V2, V1) bsl 4 + V3 band 65535,
                {V5, S6} = rd16(V4, V1),
                S7 = S6#s{ax = V5 band 65535},
                {V8, V9} =
                    case (S7#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S7, -2};
                        false ->
                            {S7, 2}
                    end,
                S10 = V8#s{si = (V8#s.si + V9) band 65535},
                {V15} =
                    case F_rep =/= 0 of
                        true ->
                            V11 = (S10#s.cx - 1) band 65535,
                            S12 = S10#s{cx = V11 band 65535},
                            {V14} =
                                case V11 =/= 0 of
                                    true ->
                                        S13 = S12#s{npc = S12#s.pc band 65535},
                                        {S13};
                                    false ->
                                        {S12}
                                end,
                            {V14};
                        false ->
                            {S10}
                    end,
                {V15};
            false ->
                {S}
        end,
    {ok, V16}.
i193_scasb(P = {0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V27} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = (S#s.ax bsr 0) band 255,
                V2 = S#s.di,
                V3 = S#s.es bsl 4 + V2 band 65535,
                {V4, S5} = rd8(V3, S),
                V6 = V1 - V4 - 0,
                V7 = V6 band 255,
                S8 =
                    S5#s{flags =
                             S5#s.flags band 65534
                             bor
                             (b2i(V6 < 0) band 1 bsl 0)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65519
                             bor
                             ((V1 bxor V4 bxor V7 bsr 4) band 1 bsl 4)},
                V10 = (V1 bxor V4) band (V1 bxor V7),
                S11 =
                    S9#s{flags =
                             S9#s.flags band 63487
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 11)},
                S12 =
                    S11#s{flags =
                              S11#s.flags band 65407
                              bor
                              ((V7 bsr 7) band 1 band 1 bsl 7)},
                S13 =
                    S12#s{flags =
                              S12#s.flags band 65471
                              bor
                              (b2i(V7 =:= 0) band 1 bsl 6)},
                V14 = V7 band 255,
                V15 = V14 bxor (V14 bsr 4),
                V16 = V15 bxor (V15 bsr 2),
                V17 = V16 bxor (V16 bsr 1),
                S18 =
                    S13#s{flags =
                              S13#s.flags band 65531
                              bor
                              (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
                {V19, V20} =
                    case (S18#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S18, -1};
                        false ->
                            {S18, 1}
                    end,
                S21 = V19#s{di = (V19#s.di + V20) band 65535},
                {V26} =
                    case F_rep =/= 0 of
                        true ->
                            V22 = (S21#s.cx - 1) band 65535,
                            S23 = S21#s{cx = V22 band 65535},
                            {V25} =
                                case
                                    V22 =/= 0
                                    andalso
                                    (S23#s.flags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S24 = S23#s{npc = S23#s.pc band 65535},
                                        {S24};
                                    false ->
                                        {S23}
                                end,
                            {V25};
                        false ->
                            {S21}
                    end,
                {V26};
            false ->
                {S}
        end,
    {ok, V27}.
i194_scasw(P = {0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V27} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.ax,
                V2 = S#s.di,
                V3 = S#s.es bsl 4 + V2 band 65535,
                {V4, S5} = rd16(V3, S),
                V6 = V1 - V4 - 0,
                V7 = V6 band 65535,
                S8 =
                    S5#s{flags =
                             S5#s.flags band 65534
                             bor
                             (b2i(V6 < 0) band 1 bsl 0)},
                S9 =
                    S8#s{flags =
                             S8#s.flags band 65519
                             bor
                             ((V1 bxor V4 bxor V7 bsr 4) band 1 bsl 4)},
                V10 = (V1 bxor V4) band (V1 bxor V7),
                S11 =
                    S9#s{flags =
                             S9#s.flags band 63487
                             bor
                             ((V10 bsr 15) band 1 band 1 bsl 11)},
                S12 =
                    S11#s{flags =
                              S11#s.flags band 65407
                              bor
                              ((V7 bsr 15) band 1 band 1 bsl 7)},
                S13 =
                    S12#s{flags =
                              S12#s.flags band 65471
                              bor
                              (b2i(V7 =:= 0) band 1 bsl 6)},
                V14 = V7 band 255,
                V15 = V14 bxor (V14 bsr 4),
                V16 = V15 bxor (V15 bsr 2),
                V17 = V16 bxor (V16 bsr 1),
                S18 =
                    S13#s{flags =
                              S13#s.flags band 65531
                              bor
                              (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
                {V19, V20} =
                    case (S18#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S18, -2};
                        false ->
                            {S18, 2}
                    end,
                S21 = V19#s{di = (V19#s.di + V20) band 65535},
                {V26} =
                    case F_rep =/= 0 of
                        true ->
                            V22 = (S21#s.cx - 1) band 65535,
                            S23 = S21#s{cx = V22 band 65535},
                            {V25} =
                                case
                                    V22 =/= 0
                                    andalso
                                    (S23#s.flags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S24 = S23#s{npc = S23#s.pc band 65535},
                                        {S24};
                                    false ->
                                        {S23}
                                end,
                            {V25};
                        false ->
                            {S21}
                    end,
                {V26};
            false ->
                {S}
        end,
    {ok, V27}.
i195_insb(P = {0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V31} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.di,
                V2 = S#s.es bsl 4 + V1 band 65535,
                V3 = S#s.dx,
                {V4, S5} = in8(V3, S),
                {S17, V18, V19, V20, V21} =
                    fun W6(S7, V8, V9, V10, V11) ->
                            case V8 < 1 bsl V10 of
                                true ->
                                    V12 = V9 + V8,
                                    {V13, S14} = in8(V12, S7),
                                    V15 = V11 bor (V13 bsl 8 * V8),
                                    V16 = V8 + 1,
                                    W6(S14, V16, V9, V10, V15);
                                false ->
                                    {S7, V8, V9, V10, V11}
                            end
                    end(S5, 1, V3, 0, V4),
                S22 = wr8(V2, V21, S17),
                {V23, V24} =
                    case (S22#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S22, -1};
                        false ->
                            {S22, 1}
                    end,
                S25 = V23#s{di = (V23#s.di + V24) band 65535},
                {V30} =
                    case F_rep =/= 0 of
                        true ->
                            V26 = (S25#s.cx - 1) band 65535,
                            S27 = S25#s{cx = V26 band 65535},
                            {V29} =
                                case V26 =/= 0 of
                                    true ->
                                        S28 = S27#s{npc = S27#s.pc band 65535},
                                        {S28};
                                    false ->
                                        {S27}
                                end,
                            {V29};
                        false ->
                            {S25}
                    end,
                {V30};
            false ->
                {S}
        end,
    {ok, V31}.
i196_insw(P = {0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V31} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.di,
                V2 = S#s.es bsl 4 + V1 band 65535,
                V3 = S#s.dx,
                {V4, S5} = in8(V3, S),
                {S17, V18, V19, V20, V21} =
                    fun W6(S7, V8, V9, V10, V11) ->
                            case V8 < 1 bsl V10 of
                                true ->
                                    V12 = V9 + V8,
                                    {V13, S14} = in8(V12, S7),
                                    V15 = V11 bor (V13 bsl 8 * V8),
                                    V16 = V8 + 1,
                                    W6(S14, V16, V9, V10, V15);
                                false ->
                                    {S7, V8, V9, V10, V11}
                            end
                    end(S5, 1, V3, 1, V4),
                S22 = wr16(V2, V21, S17),
                {V23, V24} =
                    case (S22#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S22, -2};
                        false ->
                            {S22, 2}
                    end,
                S25 = V23#s{di = (V23#s.di + V24) band 65535},
                {V30} =
                    case F_rep =/= 0 of
                        true ->
                            V26 = (S25#s.cx - 1) band 65535,
                            S27 = S25#s{cx = V26 band 65535},
                            {V29} =
                                case V26 =/= 0 of
                                    true ->
                                        S28 = S27#s{npc = S27#s.pc band 65535},
                                        {S28};
                                    false ->
                                        {S27}
                                end,
                            {V29};
                        false ->
                            {S25}
                    end,
                {V30};
            false ->
                {S}
        end,
    {ok, V31}.
i197_outsb(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V31} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.dx,
                {V2, V3} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V4 = V2#s.si,
                V5 = rt_sreg(V3, V2) bsl 4 + V4 band 65535,
                {V6, S7} = rd8(V5, V2),
                {S18, V19, V20, V21, V22} =
                    fun W8(S9, V10, V11, V12, V13) ->
                            case V10 < 1 bsl V12 of
                                true ->
                                    V14 = V11 + V10,
                                    V15 = V13 bsr 8 * V10,
                                    S16 = out8(V14, V15, S9),
                                    V17 = V10 + 1,
                                    W8(S16, V17, V11, V12, V13);
                                false ->
                                    {S9, V10, V11, V12, V13}
                            end
                    end(S7, 0, V1, 0, V6),
                {V23, V24} =
                    case (S18#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S18, -1};
                        false ->
                            {S18, 1}
                    end,
                S25 = V23#s{si = (V23#s.si + V24) band 65535},
                {V30} =
                    case F_rep =/= 0 of
                        true ->
                            V26 = (S25#s.cx - 1) band 65535,
                            S27 = S25#s{cx = V26 band 65535},
                            {V29} =
                                case V26 =/= 0 of
                                    true ->
                                        S28 = S27#s{npc = S27#s.pc band 65535},
                                        {S28};
                                    false ->
                                        {S27}
                                end,
                            {V29};
                        false ->
                            {S25}
                    end,
                {V30};
            false ->
                {S}
        end,
    {ok, V31}.
i198_outsw(P = {F_seg, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V31} =
        case
            not (b2i(F_rep =/= 0
                     andalso
                     S#s.cx =:= 0)
                 =/=
                 0)
        of
            true ->
                V1 = S#s.dx,
                {V2, V3} =
                    case F_seg =/= 0 of
                        true ->
                            {S, F_seg - 1};
                        false ->
                            {S, 3}
                    end,
                V4 = V2#s.si,
                V5 = rt_sreg(V3, V2) bsl 4 + V4 band 65535,
                {V6, S7} = rd16(V5, V2),
                {S18, V19, V20, V21, V22} =
                    fun W8(S9, V10, V11, V12, V13) ->
                            case V10 < 1 bsl V12 of
                                true ->
                                    V14 = V11 + V10,
                                    V15 = V13 bsr 8 * V10,
                                    S16 = out8(V14, V15, S9),
                                    V17 = V10 + 1,
                                    W8(S16, V17, V11, V12, V13);
                                false ->
                                    {S9, V10, V11, V12, V13}
                            end
                    end(S7, 0, V1, 1, V6),
                {V23, V24} =
                    case (S18#s.flags bsr 10) band 1 =/= 0 of
                        true ->
                            {S18, -2};
                        false ->
                            {S18, 2}
                    end,
                S25 = V23#s{si = (V23#s.si + V24) band 65535},
                {V30} =
                    case F_rep =/= 0 of
                        true ->
                            V26 = (S25#s.cx - 1) band 65535,
                            S27 = S25#s{cx = V26 band 65535},
                            {V29} =
                                case V26 =/= 0 of
                                    true ->
                                        S28 = S27#s{npc = S27#s.pc band 65535},
                                        {S28};
                                    false ->
                                        {S27}
                                end,
                            {V29};
                        false ->
                            {S25}
                    end,
                {V30};
            false ->
                {S}
        end,
    {ok, V31}.
i199_jo(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.flags bsr 11) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i200_jno(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.flags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i201_jb(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.flags bsr 0) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i202_jae(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.flags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i203_je(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.flags bsr 6) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i204_jne(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.flags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i205_jbe(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.flags bsr 0) band 1 =/= 0
                orelse
                (S#s.flags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i206_ja(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.flags bsr 0) band 1 =/= 0)
                andalso
                not ((S#s.flags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i207_js(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.flags bsr 7) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i208_jns(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.flags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i209_jp(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.flags bsr 2) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i210_jnp(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.flags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i211_jl(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.flags bsr 7) band 1 =/= (S#s.flags bsr 11) band 1) =/= 0
        of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i212_jge(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.flags bsr 7) band 1 =:= (S#s.flags bsr 11) band 1) =/= 0
        of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i213_jle(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.flags bsr 6) band 1 =/= 0
                orelse
                (S#s.flags bsr 7) band 1 =/= (S#s.flags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i214_jg(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.flags bsr 6) band 1 =/= 0)
                andalso
                (S#s.flags bsr 7) band 1 =:= (S#s.flags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i215_jmp(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    S2 = S#s{npc = V1 band 65535},
    {ok, S2}.
i216_jmp(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    S2 = S#s{npc = V1 band 65535},
    {ok, S2}.
i217_call(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, NPC, S),
    S5 = S4#s{sp = V2 band 65535},
    S6 = S5#s{npc = V1 band 65535},
    {ok, S6}.
i218_call(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmn_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.sp - 2) band 65535,
    V4 = S2#s.ss bsl 4 + V3 band 65535,
    S5 = wr16(V4, NPC, S2),
    S6 = S5#s{sp = V3 band 65535},
    S7 = S6#s{npc = V1 band 65535},
    {ok, S7}.
i219_jmp(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmn_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    S3 = S2#s{npc = V1 band 65535},
    {ok, S3}.
i220_call(F_o, F_s, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.cs,
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, V1, S),
    S5 = S4#s{sp = V2 band 65535},
    V6 = (S5#s.sp - 2) band 65535,
    V7 = S5#s.ss bsl 4 + V6 band 65535,
    S8 = wr16(V7, NPC, S5),
    S9 = S8#s{sp = V6 band 65535},
    S10 = S9#s{cs = F_s band 65535},
    S11 = S10#s{npc = F_o band 65535},
    {ok, S11}.
i221_jmp(F_o, F_s, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{cs = F_s band 65535},
    S2 = S1#s{npc = F_o band 65535},
    {ok, S2}.
i222_call(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, 3, F_m_rm, P, F_m_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V8, S9} = mr_mm_sg(F_m_mod, 3, F_m_rm, P, F_m_ext, S7),
    {V10, S11} = mr_mm_ea(F_m_mod, 3, F_m_rm, P, F_m_ext, S9),
    V12 = V10 + 2,
    V13 = rt_sreg(V8, S11) bsl 4 + V12 band 65535,
    {V14, S15} = rd16(V13, S11),
    V16 = S15#s.cs,
    V17 = (S15#s.sp - 2) band 65535,
    V18 = S15#s.ss bsl 4 + V17 band 65535,
    S19 = wr16(V18, V16, S15),
    S20 = S19#s{sp = V17 band 65535},
    V21 = (S20#s.sp - 2) band 65535,
    V22 = S20#s.ss bsl 4 + V21 band 65535,
    S23 = wr16(V22, NPC, S20),
    S24 = S23#s{sp = V21 band 65535},
    S25 = S24#s{cs = V14 band 65535},
    S26 = S25#s{npc = V6 band 65535},
    {ok, S26}.
i223_jmp(F_m_mod, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, 5, F_m_rm, P, F_m_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V8, S9} = mr_mm_sg(F_m_mod, 5, F_m_rm, P, F_m_ext, S7),
    {V10, S11} = mr_mm_ea(F_m_mod, 5, F_m_rm, P, F_m_ext, S9),
    V12 = V10 + 2,
    V13 = rt_sreg(V8, S11) bsl 4 + V12 band 65535,
    {V14, S15} = rd16(V13, S11),
    S16 = S15#s{cs = V14 band 65535},
    S17 = S16#s{npc = V6 band 65535},
    {ok, S17}.
i224_ret(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = S5#s{npc = V3 band 65535},
    {ok, S6}.
i225_ret(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = S5#s{npc = V3 band 65535},
    S7 = S6#s{sp = (S6#s.sp + F_n) band 65535},
    {ok, S7}.
i226_retf(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = S5#s{npc = V3 band 65535},
    V7 = S6#s.sp,
    V8 = S6#s.ss bsl 4 + V7 band 65535,
    {V9, S10} = rd16(V8, S6),
    S11 = S10#s{sp = (V7 + 2) band 65535},
    S12 = S11#s{cs = V9 band 65535},
    {ok, S12}.
i227_retf(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = S5#s{npc = V3 band 65535},
    V7 = S6#s.sp,
    V8 = S6#s.ss bsl 4 + V7 band 65535,
    {V9, S10} = rd16(V8, S6),
    S11 = S10#s{sp = (V7 + 2) band 65535},
    S12 = S11#s{cs = V9 band 65535},
    S13 = S12#s{sp = (S12#s.sp + F_n) band 65535},
    {ok, S13}.
i228_loopne(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    V2 = (S#s.cx - 1) band 65535,
    S3 = S#s{cx = V2 band 65535},
    {V5} =
        case
            V2 =/= 0
            andalso
            not ((S3#s.flags bsr 6) band 1 =/= 0)
        of
            true ->
                S4 = S3#s{npc = V1 band 65535},
                {S4};
            false ->
                {S3}
        end,
    {ok, V5}.
i229_loope(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    V2 = (S#s.cx - 1) band 65535,
    S3 = S#s{cx = V2 band 65535},
    {V5} =
        case
            V2 =/= 0
            andalso
            (S3#s.flags bsr 6) band 1 =/= 0
        of
            true ->
                S4 = S3#s{npc = V1 band 65535},
                {S4};
            false ->
                {S3}
        end,
    {ok, V5}.
i230_loop(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    V2 = (S#s.cx - 1) band 65535,
    S3 = S#s{cx = V2 band 65535},
    {V5} =
        case V2 =/= 0 of
            true ->
                S4 = S3#s{npc = V1 band 65535},
                {S4};
            false ->
                {S3}
        end,
    {ok, V5}.
i231_jcxz(F_d, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case S#s.cx =:= 0 of
            true ->
                S2 = S#s{npc = V1 band 65535},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i232_int(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.flags band 4053 bor 2,
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, V1, S),
    S5 = S4#s{sp = V2 band 65535},
    V6 = S5#s.cs,
    V7 = (S5#s.sp - 2) band 65535,
    V8 = S5#s.ss bsl 4 + V7 band 65535,
    S9 = wr16(V8, V6, S5),
    S10 = S9#s{sp = V7 band 65535},
    V11 = (S10#s.sp - 2) band 65535,
    V12 = S10#s.ss bsl 4 + V11 band 65535,
    S13 = wr16(V12, NPC, S10),
    S14 = S13#s{sp = V11 band 65535},
    S15 = S14#s{flags = S14#s.flags band 65023 bor (0 band 1 bsl 9)},
    S16 = S15#s{flags = S15#s.flags band 65279 bor (0 band 1 bsl 8)},
    {V17, S18} = rd16(12, S16),
    S19 = S18#s{npc = V17 band 65535},
    {V20, S21} = rd16(14, S19),
    S22 = S21#s{cs = V20 band 65535},
    {ok, S22}.
i233_int(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.flags band 4053 bor 2,
    V2 = (S#s.sp - 2) band 65535,
    V3 = S#s.ss bsl 4 + V2 band 65535,
    S4 = wr16(V3, V1, S),
    S5 = S4#s{sp = V2 band 65535},
    V6 = S5#s.cs,
    V7 = (S5#s.sp - 2) band 65535,
    V8 = S5#s.ss bsl 4 + V7 band 65535,
    S9 = wr16(V8, V6, S5),
    S10 = S9#s{sp = V7 band 65535},
    V11 = (S10#s.sp - 2) band 65535,
    V12 = S10#s.ss bsl 4 + V11 band 65535,
    S13 = wr16(V12, NPC, S10),
    S14 = S13#s{sp = V11 band 65535},
    S15 = S14#s{flags = S14#s.flags band 65023 bor (0 band 1 bsl 9)},
    S16 = S15#s{flags = S15#s.flags band 65279 bor (0 band 1 bsl 8)},
    V17 = F_n * 4,
    {V18, S19} = rd16(V17, S16),
    S20 = S19#s{npc = V18 band 65535},
    V21 = F_n * 4 + 2,
    {V22, S23} = rd16(V21, S20),
    S24 = S23#s{cs = V22 band 65535},
    {ok, S24}.
i234_into(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V23} =
        case (S#s.flags bsr 11) band 1 =/= 0 of
            true ->
                V1 = S#s.flags band 4053 bor 2,
                V2 = (S#s.sp - 2) band 65535,
                V3 = S#s.ss bsl 4 + V2 band 65535,
                S4 = wr16(V3, V1, S),
                S5 = S4#s{sp = V2 band 65535},
                V6 = S5#s.cs,
                V7 = (S5#s.sp - 2) band 65535,
                V8 = S5#s.ss bsl 4 + V7 band 65535,
                S9 = wr16(V8, V6, S5),
                S10 = S9#s{sp = V7 band 65535},
                V11 = (S10#s.sp - 2) band 65535,
                V12 = S10#s.ss bsl 4 + V11 band 65535,
                S13 = wr16(V12, NPC, S10),
                S14 = S13#s{sp = V11 band 65535},
                S15 =
                    S14#s{flags = S14#s.flags band 65023 bor (0 band 1 bsl 9)},
                S16 =
                    S15#s{flags = S15#s.flags band 65279 bor (0 band 1 bsl 8)},
                {V17, S18} = rd16(16, S16),
                S19 = S18#s{npc = V17 band 65535},
                {V20, S21} = rd16(18, S19),
                S22 = S21#s{cs = V20 band 65535},
                {S22};
            false ->
                {S}
        end,
    {ok, V23}.
i235_iret(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.sp,
    V2 = S#s.ss bsl 4 + V1 band 65535,
    {V3, S4} = rd16(V2, S),
    S5 = S4#s{sp = (V1 + 2) band 65535},
    S6 = S5#s{npc = V3 band 65535},
    V7 = S6#s.sp,
    V8 = S6#s.ss bsl 4 + V7 band 65535,
    {V9, S10} = rd16(V8, S6),
    S11 = S10#s{sp = (V7 + 2) band 65535},
    S12 = S11#s{cs = V9 band 65535},
    V13 = S12#s.sp,
    V14 = S12#s.ss bsl 4 + V13 band 65535,
    {V15, S16} = rd16(V14, S12),
    S17 = S16#s{sp = (V13 + 2) band 65535},
    S18 = S17#s{flags = V15 band 4053 band 65535},
    {ok, S18}.
i236_bound(F_m_mod, F_m_r, F_m_rm, F_m_ext, P = {F_seg, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    V3 = sext(V2, 16),
    {V19, S20} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V21, S22} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S20),
    V23 = rt_sreg(V19, S22) bsl 4 + V21 band 65535,
    {V24, S25} = rd16(V23, S22),
    {V34, V35} =
        case V3 < sext(V24, 16) of
            true ->
                {S25, 1};
            false ->
                {V26, S27} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S25),
                {V28, S29} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S27),
                V30 = V28 + 2,
                V31 = rt_sreg(V26, S29) bsl 4 + V30 band 65535,
                {V32, S33} = rd16(V31, S29),
                {S33, b2i(V3 > sext(V32, 16))}
        end,
    {V58} =
        case V35 =/= 0 of
            true ->
                V36 = V34#s.flags band 4053 bor 2,
                V37 = (V34#s.sp - 2) band 65535,
                V38 = V34#s.ss bsl 4 + V37 band 65535,
                S39 = wr16(V38, V36, V34),
                S40 = S39#s{sp = V37 band 65535},
                V41 = S40#s.cs,
                V42 = (S40#s.sp - 2) band 65535,
                V43 = S40#s.ss bsl 4 + V42 band 65535,
                S44 = wr16(V43, V41, S40),
                S45 = S44#s{sp = V42 band 65535},
                V46 = (S45#s.sp - 2) band 65535,
                V47 = S45#s.ss bsl 4 + V46 band 65535,
                S48 = wr16(V47, NPC, S45),
                S49 = S48#s{sp = V46 band 65535},
                S50 =
                    S49#s{flags = S49#s.flags band 65023 bor (0 band 1 bsl 9)},
                S51 =
                    S50#s{flags = S50#s.flags band 65279 bor (0 band 1 bsl 8)},
                {V52, S53} = rd16(20, S51),
                S54 = S53#s{npc = V52 band 65535},
                {V55, S56} = rd16(22, S54),
                S57 = S56#s{cs = V55 band 65535},
                {S57};
            false ->
                {V34}
        end,
    {ok, V58}.
i237_in(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = in8(F_n, S),
    {S14, V15, V16, V17, V18} =
        fun W3(S4, V5, V6, V7, V8) ->
                case V5 < 1 bsl V7 of
                    true ->
                        V9 = V6 + V5,
                        {V10, S11} = in8(V9, S4),
                        V12 = V8 bor (V10 bsl 8 * V5),
                        V13 = V5 + 1,
                        W3(S11, V13, V6, V7, V12);
                    false ->
                        {S4, V5, V6, V7, V8}
                end
        end(S2, 1, F_n, 0, V1),
    S19 = S14#s{ax = S14#s.ax band 65280 bor (V18 band 255 bsl 0)},
    {ok, S19}.
i238_in(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = in8(F_n, S),
    {S14, V15, V16, V17, V18} =
        fun W3(S4, V5, V6, V7, V8) ->
                case V5 < 1 bsl V7 of
                    true ->
                        V9 = V6 + V5,
                        {V10, S11} = in8(V9, S4),
                        V12 = V8 bor (V10 bsl 8 * V5),
                        V13 = V5 + 1,
                        W3(S11, V13, V6, V7, V12);
                    false ->
                        {S4, V5, V6, V7, V8}
                end
        end(S2, 1, F_n, 1, V1),
    S19 = S14#s{ax = V18 band 65535},
    {ok, S19}.
i239_out(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.ax bsr 0) band 255,
    {S12, V13, V14, V15, V16} =
        fun W2(S3, V4, V5, V6, V7) ->
                case V4 < 1 bsl V6 of
                    true ->
                        V8 = V5 + V4,
                        V9 = V7 bsr 8 * V4,
                        S10 = out8(V8, V9, S3),
                        V11 = V4 + 1,
                        W2(S10, V11, V5, V6, V7);
                    false ->
                        {S3, V4, V5, V6, V7}
                end
        end(S, 0, F_n, 0, V1),
    {ok, S12}.
i240_out(F_n, P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.ax,
    {S12, V13, V14, V15, V16} =
        fun W2(S3, V4, V5, V6, V7) ->
                case V4 < 1 bsl V6 of
                    true ->
                        V8 = V5 + V4,
                        V9 = V7 bsr 8 * V4,
                        S10 = out8(V8, V9, S3),
                        V11 = V4 + 1,
                        W2(S10, V11, V5, V6, V7);
                    false ->
                        {S3, V4, V5, V6, V7}
                end
        end(S, 0, F_n, 1, V1),
    {ok, S12}.
i241_in(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.dx,
    {V2, S3} = in8(V1, S),
    {S15, V16, V17, V18, V19} =
        fun W4(S5, V6, V7, V8, V9) ->
                case V6 < 1 bsl V8 of
                    true ->
                        V10 = V7 + V6,
                        {V11, S12} = in8(V10, S5),
                        V13 = V9 bor (V11 bsl 8 * V6),
                        V14 = V6 + 1,
                        W4(S12, V14, V7, V8, V13);
                    false ->
                        {S5, V6, V7, V8, V9}
                end
        end(S3, 1, V1, 0, V2),
    S20 = S15#s{ax = S15#s.ax band 65280 bor (V19 band 255 bsl 0)},
    {ok, S20}.
i242_in(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.dx,
    {V2, S3} = in8(V1, S),
    {S15, V16, V17, V18, V19} =
        fun W4(S5, V6, V7, V8, V9) ->
                case V6 < 1 bsl V8 of
                    true ->
                        V10 = V7 + V6,
                        {V11, S12} = in8(V10, S5),
                        V13 = V9 bor (V11 bsl 8 * V6),
                        V14 = V6 + 1,
                        W4(S12, V14, V7, V8, V13);
                    false ->
                        {S5, V6, V7, V8, V9}
                end
        end(S3, 1, V1, 1, V2),
    S20 = S15#s{ax = V19 band 65535},
    {ok, S20}.
i243_out(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.dx,
    V2 = (S#s.ax bsr 0) band 255,
    {S13, V14, V15, V16, V17} =
        fun W3(S4, V5, V6, V7, V8) ->
                case V5 < 1 bsl V7 of
                    true ->
                        V9 = V6 + V5,
                        V10 = V8 bsr 8 * V5,
                        S11 = out8(V9, V10, S4),
                        V12 = V5 + 1,
                        W3(S11, V12, V6, V7, V8);
                    false ->
                        {S4, V5, V6, V7, V8}
                end
        end(S, 0, V1, 0, V2),
    {ok, S13}.
i244_out(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.dx,
    V2 = S#s.ax,
    {S13, V14, V15, V16, V17} =
        fun W3(S4, V5, V6, V7, V8) ->
                case V5 < 1 bsl V7 of
                    true ->
                        V9 = V6 + V5,
                        V10 = V8 bsr 8 * V5,
                        S11 = out8(V9, V10, S4),
                        V12 = V5 + 1,
                        W3(S11, V12, V6, V7, V8);
                    false ->
                        {S4, V5, V6, V7, V8}
                end
        end(S, 0, V1, 1, V2),
    {ok, S13}.
i245_sahf(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{flags =
                (S#s.flags band 65280 bor (S#s.ax bsr 8) band 255 band 213)
                band
                65535},
    {ok, S1}.
i246_lahf(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{ax =
                S#s.ax band 255
                bor
                ((S#s.flags band 4053 bor 2) band 255 bsl 8)},
    {ok, S1}.
i247_cmc(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{flags =
                S#s.flags band 65534
                bor
                (b2i(not ((S#s.flags bsr 0) band 1 =/= 0)) band 1 bsl 0)},
    {ok, S1}.
i248_clc(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{flags = S#s.flags band 65534 bor (0 band 1 bsl 0)},
    {ok, S1}.
i249_stc(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{flags = S#s.flags band 65534 bor (1 band 1 bsl 0)},
    {ok, S1}.
i250_cli(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{flags = S#s.flags band 65023 bor (0 band 1 bsl 9)},
    {ok, S1}.
i251_sti(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{flags = S#s.flags band 65023 bor (1 band 1 bsl 9)},
    {ok, S1}.
i252_cld(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{flags = S#s.flags band 64511 bor (0 band 1 bsl 10)},
    {ok, S1}.
i253_std(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{flags = S#s.flags band 64511 bor (1 band 1 bsl 10)},
    {ok, S1}.
i254_fwait(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i255_hlt(P = {0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{npc = S#s.pc band 65535},
    {ok, S1}.
pfx(<<38:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 1));
pfx(<<46:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 2));
pfx(<<54:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 3));
pfx(<<62:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 4));
pfx(<<242:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 1));
pfx(<<243:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 2));
pfx(<<240:8,R/binary>>, P) when element(3, P) =:= 0 ->
    pfx(R, setelement(3, P, 1));
pfx(R, P) ->
    {P, R}.
dec_immsv(P = {0, 0, F_lock}, <<F_d:16/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_immsv(_, _) ->
    error.
dec_immv(P = {0, 0, F_lock}, <<F_d:16/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_immv(_, _) ->
    error.
dec_memory(0, 6, P = {F_seg, F_rep, F_lock}, <<F_d:16/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_memory(0, F_rm, P = {F_seg, F_rep, F_lock}, R1) when F_rm =/= 6 ->
    {{}, R1};
dec_memory(1, F_rm, P = {F_seg, F_rep, F_lock}, <<F_d:8/signed,R1/bitstring>>) ->
    {{F_d}, R1};
dec_memory(2, F_rm,
           P = {F_seg, F_rep, F_lock},
           <<F_d:16/signed-little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_memory(_, _, _, _) ->
    error.
dec_mm(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_mm(_, _, _, _, _) ->
    error.
dec_moffs(P = {F_seg, 0, F_lock}, <<F_d:16/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_moffs(_, _) ->
    error.
dec_rmb(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmb(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmb(_, _, _, _, _) ->
    error.
dec_rmn(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmn(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmn(_, _, _, _, _) ->
    error.
dec_rms(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rms(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rms(_, _, _, _, _) ->
    error.
dec_rmsv(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmsv(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmsv(_, _, _, _, _) ->
    error.
dec_rmv(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmv(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmv(_, _, _, _, _) ->
    error.
dec_rmw(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmw(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, R1)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmw(_, _, _, _, _) ->
    error.
mr_immsv_value(P = {0, 0, F_lock}, {F_d}, S) ->
    V1 = sext(F_d, 64),
    {V1, S}.
mr_immv_value(P = {0, 0, F_lock}, {F_d}, S) ->
    V1 = sext(F_d, 64),
    {V1, S}.
mr_memory_ea(0, 6, P = {F_seg, F_rep, F_lock}, {F_d}, S) ->
    V1 = F_d band 65535,
    {V1, S};
mr_memory_ea(0, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) when F_rm =/= 6 ->
    {V1, V2} =
        case F_rm of
            0 ->
                {S, S#s.bx + S#s.si};
            1 ->
                {S, S#s.bx + S#s.di};
            2 ->
                {S, S#s.bp + S#s.si};
            3 ->
                {S, S#s.bp + S#s.di};
            4 ->
                {S, S#s.si};
            5 ->
                {S, S#s.di};
            6 ->
                {S, S#s.bp};
            7 ->
                {S, S#s.bx};
            _ ->
                {S, 0}
        end,
    V3 = V2 band 65535,
    {V3, V1};
mr_memory_ea(1, F_rm, P = {F_seg, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_rm of
            0 ->
                {S, S#s.bx + S#s.si};
            1 ->
                {S, S#s.bx + S#s.di};
            2 ->
                {S, S#s.bp + S#s.si};
            3 ->
                {S, S#s.bp + S#s.di};
            4 ->
                {S, S#s.si};
            5 ->
                {S, S#s.di};
            6 ->
                {S, S#s.bp};
            7 ->
                {S, S#s.bx};
            _ ->
                {S, 0}
        end,
    V3 = (V2 + F_d) band 65535,
    {V3, V1};
mr_memory_ea(2, F_rm, P = {F_seg, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_rm of
            0 ->
                {S, S#s.bx + S#s.si};
            1 ->
                {S, S#s.bx + S#s.di};
            2 ->
                {S, S#s.bp + S#s.si};
            3 ->
                {S, S#s.bp + S#s.di};
            4 ->
                {S, S#s.si};
            5 ->
                {S, S#s.di};
            6 ->
                {S, S#s.bp};
            7 ->
                {S, S#s.bx};
            _ ->
                {S, 0}
        end,
    V3 = (V2 + F_d) band 65535,
    {V3, V1}.
mr_memory_sg(0, 6, P = {F_seg, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    V3 = V2 band 255,
    {V3, V1};
mr_memory_sg(0, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) when F_rm =/= 6 ->
    {V3, V4} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {V1, V2} =
                    case
                        (F_rm =:= 2
                         orelse
                         F_rm =:= 3)
                        orelse
                        F_rm =:= 6
                    of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V4 band 255,
    {V5, V3};
mr_memory_sg(1, F_rm, P = {F_seg, F_rep, F_lock}, {F_d}, S) ->
    {V3, V4} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {V1, V2} =
                    case
                        (F_rm =:= 2
                         orelse
                         F_rm =:= 3)
                        orelse
                        F_rm =:= 6
                    of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V4 band 255,
    {V5, V3};
mr_memory_sg(2, F_rm, P = {F_seg, F_rep, F_lock}, {F_d}, S) ->
    {V3, V4} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {V1, V2} =
                    case
                        (F_rm =:= 2
                         orelse
                         F_rm =:= 3)
                        orelse
                        F_rm =:= 6
                    of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V4 band 255,
    {V5, V3}.
mr_mm_ea(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_mm_sg(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_moffs_ea(P = {F_seg, 0, F_lock}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S}.
mr_rmb_ea(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmb_n(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (0 + F_rm) band 255,
    {V1, S}.
mr_rmb_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (0 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmb_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd8(V5, S4),
    {V6, S7}.
mw_rmb_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, V, S) ->
    V1 = (0 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmb_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, V, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    S6 = wr8(V5, V, S4),
    S6.
mr_rmb_sg(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmn_ea(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmn_n(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S}.
mr_rmn_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmn_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V6, S7}.
mw_rmn_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, V, S) ->
    V1 = (32 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmn_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    S6 = wr16(V5, V, S4),
    S6.
mr_rmn_sg(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rms_n(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S}.
mr_rms_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rms_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V6, S7}.
mw_rms_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, V, S) ->
    V1 = (32 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rms_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, V, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    S6 = wr16(V5, V, S4),
    S6.
mr_rmsv_ea(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmsv_n(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S}.
mr_rmsv_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmsv_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V6, S7}.
mw_rmsv_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, V, S) ->
    V1 = (32 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmsv_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    S6 = wr16(V5, V, S4),
    S6.
mr_rmsv_sg(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmv_ea(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmv_n(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S}.
mr_rmv_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmv_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V6, S7}.
mw_rmv_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, V, S) ->
    V1 = (32 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmv_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    S6 = wr16(V5, V, S4),
    S6.
mr_rmv_sg(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmw_ea(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmw_n(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S}.
mr_rmw_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmw_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    {V6, S7} = rd16(V5, S4),
    {V6, S7}.
mw_rmw_operand(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}, V, S) ->
    V1 = (32 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmw_operand(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, V, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    V5 = rt_sreg(V1, S4) bsl 4 + V3 band 65535,
    S6 = wr16(V5, V, S4),
    S6.
mr_rmw_sg(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext}, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
rd8(A0, S) ->
    A = A0 band 1048575,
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
    A = A0 band 1048575,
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
rd64(A, S) ->
    {L, S1} = rd32(A, S),
    {H, S2} = rd32(A + 4, S1),
    {H bsl 32 bor L, S2}.
wr64(A, V, S) ->
    wr32(A + 4, V bsr 32, wr32(A, V, S)).
rd128(A, S) ->
    {L, S1} = rd64(A, S),
    {H, S2} = rd64(A + 8, S1),
    {H bsl 64 bor L, S2}.
wr128(A, V, S) ->
    wr64(A + 8, V bsr 64, wr64(A, V, S)).
