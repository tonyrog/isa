%%% Generated from the riscv64 description by isa_sim_generate. Do not edit
-module(riscv64_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{pc = 0,
           x0 = 0,
           x1 = 0,
           x2 = 0,
           x3 = 0,
           x4 = 0,
           x5 = 0,
           x6 = 0,
           x7 = 0,
           x8 = 0,
           x9 = 0,
           x10 = 0,
           x11 = 0,
           x12 = 0,
           x13 = 0,
           x14 = 0,
           x15 = 0,
           x16 = 0,
           x17 = 0,
           x18 = 0,
           x19 = 0,
           x20 = 0,
           x21 = 0,
           x22 = 0,
           x23 = 0,
           x24 = 0,
           x25 = 0,
           x26 = 0,
           x27 = 0,
           x28 = 0,
           x29 = 0,
           x30 = 0,
           x31 = 0,
           f0 = 0,
           f1 = 0,
           f2 = 0,
           f3 = 0,
           f4 = 0,
           f5 = 0,
           f6 = 0,
           f7 = 0,
           f8 = 0,
           f9 = 0,
           f10 = 0,
           f11 = 0,
           f12 = 0,
           f13 = 0,
           f14 = 0,
           f15 = 0,
           f16 = 0,
           f17 = 0,
           f18 = 0,
           f19 = 0,
           f20 = 0,
           f21 = 0,
           f22 = 0,
           f23 = 0,
           f24 = 0,
           f25 = 0,
           f26 = 0,
           f27 = 0,
           f28 = 0,
           f29 = 0,
           f30 = 0,
           f31 = 0,
           fcsr = 0,
           mstatus = 0,
           mie = 0,
           mtvec = 0,
           mscratch = 0,
           mepc = 0,
           mcause = 0,
           mtval = 0,
           mip = 0,
           sstatus = 0,
           sie = 0,
           stvec = 0,
           sscratch = 0,
           sepc = 0,
           scause = 0,
           stval = 0,
           sip = 0,
           satp = 0,
           cycle = 0,
           time = 0,
           instret = 0,
           privilege = 0,
           retired = 0,
           reservation_set = 0,
           reserved = 0,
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
    try
        case exec(swap(code(PC, 4, S)), S#s{writes = []}) of
            {ok, S1} ->
                {ok, S1#s{pc = S1#s.npc}};
            illegal ->
                {error, {illegal, PC, peek(PC, S)}}
        end
    catch
        throw:{trap, N} ->
            {error, {trap, N, PC}}
    end.
trap(N) ->
    throw({trap, N}).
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
    <<(peek(A band 18446744073709551615, S)),(code(A + 1, N - 1, S))/binary>>.
regs(S) ->
    [ 
     {R, reg(R, S)} ||
         R <-
             [pc, x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13,
              x14, x15, x16, x17, x18, x19, x20, x21, x22, x23, x24, x25, x26,
              x27, x28, x29, x30, x31, f0, f1, f2, f3, f4, f5, f6, f7, f8, f9,
              f10, f11, f12, f13, f14, f15, f16, f17, f18, f19, f20, f21, f22,
              f23, f24, f25, f26, f27, f28, f29, f30, f31, fcsr, mstatus, mie,
              mtvec, mscratch, mepc, mcause, mtval, mip, sstatus, sie, stvec,
              sscratch, sepc, scause, stval, sip, satp, cycle, time, instret,
              privilege, retired, reservation_set, reserved]
    ].
reg(pc, S) ->
    S#s.pc;
reg(x0, S) ->
    S#s.x0;
reg(x1, S) ->
    S#s.x1;
reg(x2, S) ->
    S#s.x2;
reg(x3, S) ->
    S#s.x3;
reg(x4, S) ->
    S#s.x4;
reg(x5, S) ->
    S#s.x5;
reg(x6, S) ->
    S#s.x6;
reg(x7, S) ->
    S#s.x7;
reg(x8, S) ->
    S#s.x8;
reg(x9, S) ->
    S#s.x9;
reg(x10, S) ->
    S#s.x10;
reg(x11, S) ->
    S#s.x11;
reg(x12, S) ->
    S#s.x12;
reg(x13, S) ->
    S#s.x13;
reg(x14, S) ->
    S#s.x14;
reg(x15, S) ->
    S#s.x15;
reg(x16, S) ->
    S#s.x16;
reg(x17, S) ->
    S#s.x17;
reg(x18, S) ->
    S#s.x18;
reg(x19, S) ->
    S#s.x19;
reg(x20, S) ->
    S#s.x20;
reg(x21, S) ->
    S#s.x21;
reg(x22, S) ->
    S#s.x22;
reg(x23, S) ->
    S#s.x23;
reg(x24, S) ->
    S#s.x24;
reg(x25, S) ->
    S#s.x25;
reg(x26, S) ->
    S#s.x26;
reg(x27, S) ->
    S#s.x27;
reg(x28, S) ->
    S#s.x28;
reg(x29, S) ->
    S#s.x29;
reg(x30, S) ->
    S#s.x30;
reg(x31, S) ->
    S#s.x31;
reg(f0, S) ->
    S#s.f0;
reg(f1, S) ->
    S#s.f1;
reg(f2, S) ->
    S#s.f2;
reg(f3, S) ->
    S#s.f3;
reg(f4, S) ->
    S#s.f4;
reg(f5, S) ->
    S#s.f5;
reg(f6, S) ->
    S#s.f6;
reg(f7, S) ->
    S#s.f7;
reg(f8, S) ->
    S#s.f8;
reg(f9, S) ->
    S#s.f9;
reg(f10, S) ->
    S#s.f10;
reg(f11, S) ->
    S#s.f11;
reg(f12, S) ->
    S#s.f12;
reg(f13, S) ->
    S#s.f13;
reg(f14, S) ->
    S#s.f14;
reg(f15, S) ->
    S#s.f15;
reg(f16, S) ->
    S#s.f16;
reg(f17, S) ->
    S#s.f17;
reg(f18, S) ->
    S#s.f18;
reg(f19, S) ->
    S#s.f19;
reg(f20, S) ->
    S#s.f20;
reg(f21, S) ->
    S#s.f21;
reg(f22, S) ->
    S#s.f22;
reg(f23, S) ->
    S#s.f23;
reg(f24, S) ->
    S#s.f24;
reg(f25, S) ->
    S#s.f25;
reg(f26, S) ->
    S#s.f26;
reg(f27, S) ->
    S#s.f27;
reg(f28, S) ->
    S#s.f28;
reg(f29, S) ->
    S#s.f29;
reg(f30, S) ->
    S#s.f30;
reg(f31, S) ->
    S#s.f31;
reg(fcsr, S) ->
    S#s.fcsr;
reg(mstatus, S) ->
    S#s.mstatus;
reg(mie, S) ->
    S#s.mie;
reg(mtvec, S) ->
    S#s.mtvec;
reg(mscratch, S) ->
    S#s.mscratch;
reg(mepc, S) ->
    S#s.mepc;
reg(mcause, S) ->
    S#s.mcause;
reg(mtval, S) ->
    S#s.mtval;
reg(mip, S) ->
    S#s.mip;
reg(sstatus, S) ->
    S#s.sstatus;
reg(sie, S) ->
    S#s.sie;
reg(stvec, S) ->
    S#s.stvec;
reg(sscratch, S) ->
    S#s.sscratch;
reg(sepc, S) ->
    S#s.sepc;
reg(scause, S) ->
    S#s.scause;
reg(stval, S) ->
    S#s.stval;
reg(sip, S) ->
    S#s.sip;
reg(satp, S) ->
    S#s.satp;
reg(cycle, S) ->
    S#s.cycle;
reg(time, S) ->
    S#s.time;
reg(instret, S) ->
    S#s.instret;
reg(privilege, S) ->
    S#s.privilege;
reg(retired, S) ->
    S#s.retired;
reg(reservation_set, S) ->
    S#s.reservation_set;
reg(reserved, S) ->
    S#s.reserved;
reg('MIE', S) ->
    (S#s.mstatus bsr 3) band 1;
reg('MPIE', S) ->
    (S#s.mstatus bsr 7) band 1;
reg('MPP', S) ->
    (S#s.mstatus bsr 11) band 3;
reg('SIE', S) ->
    (S#s.mstatus bsr 1) band 1;
reg('SPIE', S) ->
    (S#s.mstatus bsr 5) band 1;
reg('SPP', S) ->
    (S#s.mstatus bsr 8) band 1;
reg(fflags, S) ->
    (S#s.fcsr bsr 0) band 31;
reg(frm, S) ->
    (S#s.fcsr bsr 5) band 7.
set(pc, V, S) ->
    S#s{pc = V band 18446744073709551615};
set(x0, V, S) ->
    S#s{x0 = V band 18446744073709551615};
set(x1, V, S) ->
    S#s{x1 = V band 18446744073709551615};
set(x2, V, S) ->
    S#s{x2 = V band 18446744073709551615};
set(x3, V, S) ->
    S#s{x3 = V band 18446744073709551615};
set(x4, V, S) ->
    S#s{x4 = V band 18446744073709551615};
set(x5, V, S) ->
    S#s{x5 = V band 18446744073709551615};
set(x6, V, S) ->
    S#s{x6 = V band 18446744073709551615};
set(x7, V, S) ->
    S#s{x7 = V band 18446744073709551615};
set(x8, V, S) ->
    S#s{x8 = V band 18446744073709551615};
set(x9, V, S) ->
    S#s{x9 = V band 18446744073709551615};
set(x10, V, S) ->
    S#s{x10 = V band 18446744073709551615};
set(x11, V, S) ->
    S#s{x11 = V band 18446744073709551615};
set(x12, V, S) ->
    S#s{x12 = V band 18446744073709551615};
set(x13, V, S) ->
    S#s{x13 = V band 18446744073709551615};
set(x14, V, S) ->
    S#s{x14 = V band 18446744073709551615};
set(x15, V, S) ->
    S#s{x15 = V band 18446744073709551615};
set(x16, V, S) ->
    S#s{x16 = V band 18446744073709551615};
set(x17, V, S) ->
    S#s{x17 = V band 18446744073709551615};
set(x18, V, S) ->
    S#s{x18 = V band 18446744073709551615};
set(x19, V, S) ->
    S#s{x19 = V band 18446744073709551615};
set(x20, V, S) ->
    S#s{x20 = V band 18446744073709551615};
set(x21, V, S) ->
    S#s{x21 = V band 18446744073709551615};
set(x22, V, S) ->
    S#s{x22 = V band 18446744073709551615};
set(x23, V, S) ->
    S#s{x23 = V band 18446744073709551615};
set(x24, V, S) ->
    S#s{x24 = V band 18446744073709551615};
set(x25, V, S) ->
    S#s{x25 = V band 18446744073709551615};
set(x26, V, S) ->
    S#s{x26 = V band 18446744073709551615};
set(x27, V, S) ->
    S#s{x27 = V band 18446744073709551615};
set(x28, V, S) ->
    S#s{x28 = V band 18446744073709551615};
set(x29, V, S) ->
    S#s{x29 = V band 18446744073709551615};
set(x30, V, S) ->
    S#s{x30 = V band 18446744073709551615};
set(x31, V, S) ->
    S#s{x31 = V band 18446744073709551615};
set(f0, V, S) ->
    S#s{f0 = V band 18446744073709551615};
set(f1, V, S) ->
    S#s{f1 = V band 18446744073709551615};
set(f2, V, S) ->
    S#s{f2 = V band 18446744073709551615};
set(f3, V, S) ->
    S#s{f3 = V band 18446744073709551615};
set(f4, V, S) ->
    S#s{f4 = V band 18446744073709551615};
set(f5, V, S) ->
    S#s{f5 = V band 18446744073709551615};
set(f6, V, S) ->
    S#s{f6 = V band 18446744073709551615};
set(f7, V, S) ->
    S#s{f7 = V band 18446744073709551615};
set(f8, V, S) ->
    S#s{f8 = V band 18446744073709551615};
set(f9, V, S) ->
    S#s{f9 = V band 18446744073709551615};
set(f10, V, S) ->
    S#s{f10 = V band 18446744073709551615};
set(f11, V, S) ->
    S#s{f11 = V band 18446744073709551615};
set(f12, V, S) ->
    S#s{f12 = V band 18446744073709551615};
set(f13, V, S) ->
    S#s{f13 = V band 18446744073709551615};
set(f14, V, S) ->
    S#s{f14 = V band 18446744073709551615};
set(f15, V, S) ->
    S#s{f15 = V band 18446744073709551615};
set(f16, V, S) ->
    S#s{f16 = V band 18446744073709551615};
set(f17, V, S) ->
    S#s{f17 = V band 18446744073709551615};
set(f18, V, S) ->
    S#s{f18 = V band 18446744073709551615};
set(f19, V, S) ->
    S#s{f19 = V band 18446744073709551615};
set(f20, V, S) ->
    S#s{f20 = V band 18446744073709551615};
set(f21, V, S) ->
    S#s{f21 = V band 18446744073709551615};
set(f22, V, S) ->
    S#s{f22 = V band 18446744073709551615};
set(f23, V, S) ->
    S#s{f23 = V band 18446744073709551615};
set(f24, V, S) ->
    S#s{f24 = V band 18446744073709551615};
set(f25, V, S) ->
    S#s{f25 = V band 18446744073709551615};
set(f26, V, S) ->
    S#s{f26 = V band 18446744073709551615};
set(f27, V, S) ->
    S#s{f27 = V band 18446744073709551615};
set(f28, V, S) ->
    S#s{f28 = V band 18446744073709551615};
set(f29, V, S) ->
    S#s{f29 = V band 18446744073709551615};
set(f30, V, S) ->
    S#s{f30 = V band 18446744073709551615};
set(f31, V, S) ->
    S#s{f31 = V band 18446744073709551615};
set(fcsr, V, S) ->
    S#s{fcsr = V band 255};
set(mstatus, V, S) ->
    S#s{mstatus = V band 18446744073709551615};
set(mie, V, S) ->
    S#s{mie = V band 18446744073709551615};
set(mtvec, V, S) ->
    S#s{mtvec = V band 18446744073709551615};
set(mscratch, V, S) ->
    S#s{mscratch = V band 18446744073709551615};
set(mepc, V, S) ->
    S#s{mepc = V band 18446744073709551615};
set(mcause, V, S) ->
    S#s{mcause = V band 18446744073709551615};
set(mtval, V, S) ->
    S#s{mtval = V band 18446744073709551615};
set(mip, V, S) ->
    S#s{mip = V band 18446744073709551615};
set(sstatus, V, S) ->
    S#s{sstatus = V band 18446744073709551615};
set(sie, V, S) ->
    S#s{sie = V band 18446744073709551615};
set(stvec, V, S) ->
    S#s{stvec = V band 18446744073709551615};
set(sscratch, V, S) ->
    S#s{sscratch = V band 18446744073709551615};
set(sepc, V, S) ->
    S#s{sepc = V band 18446744073709551615};
set(scause, V, S) ->
    S#s{scause = V band 18446744073709551615};
set(stval, V, S) ->
    S#s{stval = V band 18446744073709551615};
set(sip, V, S) ->
    S#s{sip = V band 18446744073709551615};
set(satp, V, S) ->
    S#s{satp = V band 18446744073709551615};
set(cycle, V, S) ->
    S#s{cycle = V band 18446744073709551615};
set(time, V, S) ->
    S#s{time = V band 18446744073709551615};
set(instret, V, S) ->
    S#s{instret = V band 18446744073709551615};
set(privilege, V, S) ->
    S#s{privilege = V band 3};
set(retired, V, S) ->
    S#s{retired = V band 18446744073709551615};
set(reservation_set, V, S) ->
    S#s{reservation_set = V band 18446744073709551615};
set(reserved, V, S) ->
    S#s{reserved = V band 1};
set('MIE', V, S) ->
    S#s{mstatus = S#s.mstatus band bnot (1 bsl 3) bor (V band 1 bsl 3)};
set('MPIE', V, S) ->
    S#s{mstatus = S#s.mstatus band bnot (1 bsl 7) bor (V band 1 bsl 7)};
set('MPP', V, S) ->
    S#s{mstatus = S#s.mstatus band bnot (3 bsl 11) bor (V band 3 bsl 11)};
set('SIE', V, S) ->
    S#s{mstatus = S#s.mstatus band bnot (1 bsl 1) bor (V band 1 bsl 1)};
set('SPIE', V, S) ->
    S#s{mstatus = S#s.mstatus band bnot (1 bsl 5) bor (V band 1 bsl 5)};
set('SPP', V, S) ->
    S#s{mstatus = S#s.mstatus band bnot (1 bsl 8) bor (V band 1 bsl 8)};
set(fflags, V, S) ->
    S#s{fcsr = S#s.fcsr band bnot (31 bsl 0) bor (V band 31 bsl 0)};
set(frm, V, S) ->
    S#s{fcsr = S#s.fcsr band bnot (7 bsl 5) bor (V band 7 bsl 5)}.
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
rt_csr(1, S) ->
    (S#s.fcsr bsr 0) band 31;
rt_csr(2, S) ->
    (S#s.fcsr bsr 5) band 7;
rt_csr(3, S) ->
    S#s.fcsr;
rt_csr(256, S) ->
    S#s.sstatus;
rt_csr(260, S) ->
    S#s.sie;
rt_csr(261, S) ->
    S#s.stvec;
rt_csr(320, S) ->
    S#s.sscratch;
rt_csr(321, S) ->
    S#s.sepc;
rt_csr(322, S) ->
    S#s.scause;
rt_csr(323, S) ->
    S#s.stval;
rt_csr(324, S) ->
    S#s.sip;
rt_csr(384, S) ->
    S#s.satp;
rt_csr(768, S) ->
    S#s.mstatus;
rt_csr(772, S) ->
    S#s.mie;
rt_csr(773, S) ->
    S#s.mtvec;
rt_csr(832, S) ->
    S#s.mscratch;
rt_csr(833, S) ->
    S#s.mepc;
rt_csr(834, S) ->
    S#s.mcause;
rt_csr(835, S) ->
    S#s.mtval;
rt_csr(836, S) ->
    S#s.mip;
rt_csr(3072, S) ->
    S#s.cycle;
rt_csr(3073, S) ->
    S#s.time;
rt_csr(3074, S) ->
    S#s.instret;
rt_csr(_, _) ->
    0.
wt_csr(1, V, S) ->
    S#s{fcsr = S#s.fcsr band bnot (31 bsl 0) bor (V band 31 bsl 0)};
wt_csr(2, V, S) ->
    S#s{fcsr = S#s.fcsr band bnot (7 bsl 5) bor (V band 7 bsl 5)};
wt_csr(3, V, S) ->
    S#s{fcsr = V band 255};
wt_csr(256, V, S) ->
    S#s{sstatus = V band 18446744073709551615};
wt_csr(260, V, S) ->
    S#s{sie = V band 18446744073709551615};
wt_csr(261, V, S) ->
    S#s{stvec = V band 18446744073709551615};
wt_csr(320, V, S) ->
    S#s{sscratch = V band 18446744073709551615};
wt_csr(321, V, S) ->
    S#s{sepc = V band 18446744073709551615};
wt_csr(322, V, S) ->
    S#s{scause = V band 18446744073709551615};
wt_csr(323, V, S) ->
    S#s{stval = V band 18446744073709551615};
wt_csr(324, V, S) ->
    S#s{sip = V band 18446744073709551615};
wt_csr(384, V, S) ->
    S#s{satp = V band 18446744073709551615};
wt_csr(768, V, S) ->
    S#s{mstatus = V band 18446744073709551615};
wt_csr(772, V, S) ->
    S#s{mie = V band 18446744073709551615};
wt_csr(773, V, S) ->
    S#s{mtvec = V band 18446744073709551615};
wt_csr(832, V, S) ->
    S#s{mscratch = V band 18446744073709551615};
wt_csr(833, V, S) ->
    S#s{mepc = V band 18446744073709551615};
wt_csr(834, V, S) ->
    S#s{mcause = V band 18446744073709551615};
wt_csr(835, V, S) ->
    S#s{mtval = V band 18446744073709551615};
wt_csr(836, V, S) ->
    S#s{mip = V band 18446744073709551615};
wt_csr(3072, V, S) ->
    S#s{cycle = V band 18446744073709551615};
wt_csr(3073, V, S) ->
    S#s{time = V band 18446744073709551615};
wt_csr(3074, V, S) ->
    S#s{instret = V band 18446744073709551615};
wt_csr(_, _, S) ->
    S.
rt_freg(0, S) ->
    S#s.f0;
rt_freg(1, S) ->
    S#s.f1;
rt_freg(2, S) ->
    S#s.f2;
rt_freg(3, S) ->
    S#s.f3;
rt_freg(4, S) ->
    S#s.f4;
rt_freg(5, S) ->
    S#s.f5;
rt_freg(6, S) ->
    S#s.f6;
rt_freg(7, S) ->
    S#s.f7;
rt_freg(8, S) ->
    S#s.f8;
rt_freg(9, S) ->
    S#s.f9;
rt_freg(10, S) ->
    S#s.f10;
rt_freg(11, S) ->
    S#s.f11;
rt_freg(12, S) ->
    S#s.f12;
rt_freg(13, S) ->
    S#s.f13;
rt_freg(14, S) ->
    S#s.f14;
rt_freg(15, S) ->
    S#s.f15;
rt_freg(16, S) ->
    S#s.f16;
rt_freg(17, S) ->
    S#s.f17;
rt_freg(18, S) ->
    S#s.f18;
rt_freg(19, S) ->
    S#s.f19;
rt_freg(20, S) ->
    S#s.f20;
rt_freg(21, S) ->
    S#s.f21;
rt_freg(22, S) ->
    S#s.f22;
rt_freg(23, S) ->
    S#s.f23;
rt_freg(24, S) ->
    S#s.f24;
rt_freg(25, S) ->
    S#s.f25;
rt_freg(26, S) ->
    S#s.f26;
rt_freg(27, S) ->
    S#s.f27;
rt_freg(28, S) ->
    S#s.f28;
rt_freg(29, S) ->
    S#s.f29;
rt_freg(30, S) ->
    S#s.f30;
rt_freg(31, S) ->
    S#s.f31;
rt_freg(_, _) ->
    0.
wt_freg(0, V, S) ->
    S#s{f0 = V band 18446744073709551615};
wt_freg(1, V, S) ->
    S#s{f1 = V band 18446744073709551615};
wt_freg(2, V, S) ->
    S#s{f2 = V band 18446744073709551615};
wt_freg(3, V, S) ->
    S#s{f3 = V band 18446744073709551615};
wt_freg(4, V, S) ->
    S#s{f4 = V band 18446744073709551615};
wt_freg(5, V, S) ->
    S#s{f5 = V band 18446744073709551615};
wt_freg(6, V, S) ->
    S#s{f6 = V band 18446744073709551615};
wt_freg(7, V, S) ->
    S#s{f7 = V band 18446744073709551615};
wt_freg(8, V, S) ->
    S#s{f8 = V band 18446744073709551615};
wt_freg(9, V, S) ->
    S#s{f9 = V band 18446744073709551615};
wt_freg(10, V, S) ->
    S#s{f10 = V band 18446744073709551615};
wt_freg(11, V, S) ->
    S#s{f11 = V band 18446744073709551615};
wt_freg(12, V, S) ->
    S#s{f12 = V band 18446744073709551615};
wt_freg(13, V, S) ->
    S#s{f13 = V band 18446744073709551615};
wt_freg(14, V, S) ->
    S#s{f14 = V band 18446744073709551615};
wt_freg(15, V, S) ->
    S#s{f15 = V band 18446744073709551615};
wt_freg(16, V, S) ->
    S#s{f16 = V band 18446744073709551615};
wt_freg(17, V, S) ->
    S#s{f17 = V band 18446744073709551615};
wt_freg(18, V, S) ->
    S#s{f18 = V band 18446744073709551615};
wt_freg(19, V, S) ->
    S#s{f19 = V band 18446744073709551615};
wt_freg(20, V, S) ->
    S#s{f20 = V band 18446744073709551615};
wt_freg(21, V, S) ->
    S#s{f21 = V band 18446744073709551615};
wt_freg(22, V, S) ->
    S#s{f22 = V band 18446744073709551615};
wt_freg(23, V, S) ->
    S#s{f23 = V band 18446744073709551615};
wt_freg(24, V, S) ->
    S#s{f24 = V band 18446744073709551615};
wt_freg(25, V, S) ->
    S#s{f25 = V band 18446744073709551615};
wt_freg(26, V, S) ->
    S#s{f26 = V band 18446744073709551615};
wt_freg(27, V, S) ->
    S#s{f27 = V band 18446744073709551615};
wt_freg(28, V, S) ->
    S#s{f28 = V band 18446744073709551615};
wt_freg(29, V, S) ->
    S#s{f29 = V band 18446744073709551615};
wt_freg(30, V, S) ->
    S#s{f30 = V band 18446744073709551615};
wt_freg(31, V, S) ->
    S#s{f31 = V band 18446744073709551615};
wt_freg(_, _, S) ->
    S.
rt_gpr(0, S) ->
    S#s.x0;
rt_gpr(1, S) ->
    S#s.x1;
rt_gpr(2, S) ->
    S#s.x2;
rt_gpr(3, S) ->
    S#s.x3;
rt_gpr(4, S) ->
    S#s.x4;
rt_gpr(5, S) ->
    S#s.x5;
rt_gpr(6, S) ->
    S#s.x6;
rt_gpr(7, S) ->
    S#s.x7;
rt_gpr(8, S) ->
    S#s.x8;
rt_gpr(9, S) ->
    S#s.x9;
rt_gpr(10, S) ->
    S#s.x10;
rt_gpr(11, S) ->
    S#s.x11;
rt_gpr(12, S) ->
    S#s.x12;
rt_gpr(13, S) ->
    S#s.x13;
rt_gpr(14, S) ->
    S#s.x14;
rt_gpr(15, S) ->
    S#s.x15;
rt_gpr(16, S) ->
    S#s.x16;
rt_gpr(17, S) ->
    S#s.x17;
rt_gpr(18, S) ->
    S#s.x18;
rt_gpr(19, S) ->
    S#s.x19;
rt_gpr(20, S) ->
    S#s.x20;
rt_gpr(21, S) ->
    S#s.x21;
rt_gpr(22, S) ->
    S#s.x22;
rt_gpr(23, S) ->
    S#s.x23;
rt_gpr(24, S) ->
    S#s.x24;
rt_gpr(25, S) ->
    S#s.x25;
rt_gpr(26, S) ->
    S#s.x26;
rt_gpr(27, S) ->
    S#s.x27;
rt_gpr(28, S) ->
    S#s.x28;
rt_gpr(29, S) ->
    S#s.x29;
rt_gpr(30, S) ->
    S#s.x30;
rt_gpr(31, S) ->
    S#s.x31;
rt_gpr(_, _) ->
    0.
wt_gpr(0, V, S) ->
    S#s{x0 = V band 18446744073709551615};
wt_gpr(1, V, S) ->
    S#s{x1 = V band 18446744073709551615};
wt_gpr(2, V, S) ->
    S#s{x2 = V band 18446744073709551615};
wt_gpr(3, V, S) ->
    S#s{x3 = V band 18446744073709551615};
wt_gpr(4, V, S) ->
    S#s{x4 = V band 18446744073709551615};
wt_gpr(5, V, S) ->
    S#s{x5 = V band 18446744073709551615};
wt_gpr(6, V, S) ->
    S#s{x6 = V band 18446744073709551615};
wt_gpr(7, V, S) ->
    S#s{x7 = V band 18446744073709551615};
wt_gpr(8, V, S) ->
    S#s{x8 = V band 18446744073709551615};
wt_gpr(9, V, S) ->
    S#s{x9 = V band 18446744073709551615};
wt_gpr(10, V, S) ->
    S#s{x10 = V band 18446744073709551615};
wt_gpr(11, V, S) ->
    S#s{x11 = V band 18446744073709551615};
wt_gpr(12, V, S) ->
    S#s{x12 = V band 18446744073709551615};
wt_gpr(13, V, S) ->
    S#s{x13 = V band 18446744073709551615};
wt_gpr(14, V, S) ->
    S#s{x14 = V band 18446744073709551615};
wt_gpr(15, V, S) ->
    S#s{x15 = V band 18446744073709551615};
wt_gpr(16, V, S) ->
    S#s{x16 = V band 18446744073709551615};
wt_gpr(17, V, S) ->
    S#s{x17 = V band 18446744073709551615};
wt_gpr(18, V, S) ->
    S#s{x18 = V band 18446744073709551615};
wt_gpr(19, V, S) ->
    S#s{x19 = V band 18446744073709551615};
wt_gpr(20, V, S) ->
    S#s{x20 = V band 18446744073709551615};
wt_gpr(21, V, S) ->
    S#s{x21 = V band 18446744073709551615};
wt_gpr(22, V, S) ->
    S#s{x22 = V band 18446744073709551615};
wt_gpr(23, V, S) ->
    S#s{x23 = V band 18446744073709551615};
wt_gpr(24, V, S) ->
    S#s{x24 = V band 18446744073709551615};
wt_gpr(25, V, S) ->
    S#s{x25 = V band 18446744073709551615};
wt_gpr(26, V, S) ->
    S#s{x26 = V band 18446744073709551615};
wt_gpr(27, V, S) ->
    S#s{x27 = V band 18446744073709551615};
wt_gpr(28, V, S) ->
    S#s{x28 = V band 18446744073709551615};
wt_gpr(29, V, S) ->
    S#s{x29 = V band 18446744073709551615};
wt_gpr(30, V, S) ->
    S#s{x30 = V band 18446744073709551615};
wt_gpr(31, V, S) ->
    S#s{x31 = V band 18446744073709551615};
wt_gpr(_, _, S) ->
    S.
swap(<<W:32/little,R/binary>>) ->
    <<W:32,(swap(R))/binary>>;
swap(R) ->
    R.
zext(V, N) ->
    V band (1 bsl N - 1).
b2i(true) ->
    1;
b2i(false) ->
    0.
sext(V, N) ->
    V band (1 bsl N - 1) bxor (1 bsl (N - 1)) - (1 bsl (N - 1)).
exec(<<F_imm_31_12:20,F_rd:5,55:7,_/binary>>, S0) ->
    i1_lui(F_imm_31_12, F_rd, S0);
exec(<<F_imm_31_12:20,F_rd:5,23:7,_/binary>>, S0) ->
    i2_auipc(F_imm_31_12, F_rd, S0);
exec(<<F_imm_20:1,F_imm_10_1:10,F_imm_11:1,F_imm_19_12:8,F_rd:5,111:7,_/binary>>,
     S0) ->
    i3_jal(F_imm_20, F_imm_10_1, F_imm_11, F_imm_19_12, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,103:7,_/binary>>, S0) ->
    i4_jalr(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_12:1,
       F_imm_10_5:6,
       F_rs2:5,
       F_rs1:5,
       0:3,
       F_imm_4_1:4,
       F_imm_11:1,
       99:7,
       _/binary>>,
     S0) ->
    i5_beq(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0);
exec(<<F_imm_12:1,
       F_imm_10_5:6,
       F_rs2:5,
       F_rs1:5,
       1:3,
       F_imm_4_1:4,
       F_imm_11:1,
       99:7,
       _/binary>>,
     S0) ->
    i6_bne(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0);
exec(<<F_imm_12:1,
       F_imm_10_5:6,
       F_rs2:5,
       F_rs1:5,
       4:3,
       F_imm_4_1:4,
       F_imm_11:1,
       99:7,
       _/binary>>,
     S0) ->
    i7_blt(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0);
exec(<<F_imm_12:1,
       F_imm_10_5:6,
       F_rs2:5,
       F_rs1:5,
       5:3,
       F_imm_4_1:4,
       F_imm_11:1,
       99:7,
       _/binary>>,
     S0) ->
    i8_bge(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0);
exec(<<F_imm_12:1,
       F_imm_10_5:6,
       F_rs2:5,
       F_rs1:5,
       6:3,
       F_imm_4_1:4,
       F_imm_11:1,
       99:7,
       _/binary>>,
     S0) ->
    i9_bltu(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0);
exec(<<F_imm_12:1,
       F_imm_10_5:6,
       F_rs2:5,
       F_rs1:5,
       7:3,
       F_imm_4_1:4,
       F_imm_11:1,
       99:7,
       _/binary>>,
     S0) ->
    i10_bgeu(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0);
exec(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,3:7,_/binary>>, S0) ->
    i11_lb(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,1:3,F_rd:5,3:7,_/binary>>, S0) ->
    i12_lh(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,2:3,F_rd:5,3:7,_/binary>>, S0) ->
    i13_lw(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,4:3,F_rd:5,3:7,_/binary>>, S0) ->
    i14_lbu(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,5:3,F_rd:5,3:7,_/binary>>, S0) ->
    i15_lhu(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,0:3,F_imm_4_0:5,35:7,_/binary>>, S0) ->
    i16_sb(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0);
exec(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,1:3,F_imm_4_0:5,35:7,_/binary>>, S0) ->
    i17_sh(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0);
exec(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,2:3,F_imm_4_0:5,35:7,_/binary>>, S0) ->
    i18_sw(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0);
exec(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,19:7,_/binary>>, S0) ->
    i19_addi(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,2:3,F_rd:5,19:7,_/binary>>, S0) ->
    i20_slti(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,3:3,F_rd:5,19:7,_/binary>>, S0) ->
    i21_sltiu(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,4:3,F_rd:5,19:7,_/binary>>, S0) ->
    i22_xori(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,6:3,F_rd:5,19:7,_/binary>>, S0) ->
    i23_ori(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<F_imm_11_0:12,F_rs1:5,7:3,F_rd:5,19:7,_/binary>>, S0) ->
    i24_andi(F_imm_11_0, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7,_/binary>>, S0) ->
    i25_add(F_rs2, F_rs1, F_rd, S0);
exec(<<32:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7,_/binary>>, S0) ->
    i26_sub(F_rs2, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,51:7,_/binary>>, S0) ->
    i27_sll(F_rs2, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,51:7,_/binary>>, S0) ->
    i28_slt(F_rs2, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,3:3,F_rd:5,51:7,_/binary>>, S0) ->
    i29_sltu(F_rs2, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,51:7,_/binary>>, S0) ->
    i30_xor(F_rs2, F_rs1, F_rd, S0);
exec(B, S) ->
    exec_2(B, S).
exec_2(<<0:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7,_/binary>>, S0) ->
    i31_srl(F_rs2, F_rs1, F_rd, S0);
exec_2(<<32:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7,_/binary>>, S0) ->
    i32_sra(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,51:7,_/binary>>, S0) ->
    i33_or(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,51:7,_/binary>>, S0) ->
    i34_and(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:4,F_pred:4,F_succ:4,0:5,0:3,0:5,15:7,_/binary>>, S0) ->
    i35_fence(F_pred, F_succ, S0);
exec_2(<<0:12,0:5,1:3,0:5,15:7,_/binary>>, S0) ->
    i36_fence_i(S0);
exec_2(<<0:12,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i37_ecall(S0);
exec_2(<<1:12,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i38_ebreak(S0);
exec_2(<<F_csr:12,F_rs1:5,1:3,F_rd:5,115:7,_/binary>>, S0) ->
    i39_csrrw(F_csr, F_rs1, F_rd, S0);
exec_2(<<F_csr:12,F_rs1:5,2:3,F_rd:5,115:7,_/binary>>, S0) ->
    i40_csrrs(F_csr, F_rs1, F_rd, S0);
exec_2(<<F_csr:12,F_rs1:5,3:3,F_rd:5,115:7,_/binary>>, S0) ->
    i41_csrrc(F_csr, F_rs1, F_rd, S0);
exec_2(<<F_csr:12,F_uimm:5,5:3,F_rd:5,115:7,_/binary>>, S0) ->
    i42_csrrwi(F_csr, F_uimm, F_rd, S0);
exec_2(<<F_csr:12,F_uimm:5,6:3,F_rd:5,115:7,_/binary>>, S0) ->
    i43_csrrsi(F_csr, F_uimm, F_rd, S0);
exec_2(<<F_csr:12,F_uimm:5,7:3,F_rd:5,115:7,_/binary>>, S0) ->
    i44_csrrci(F_csr, F_uimm, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7,_/binary>>, S0) ->
    i45_mul(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,51:7,_/binary>>, S0) ->
    i46_mulh(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,51:7,_/binary>>, S0) ->
    i47_mulhsu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,3:3,F_rd:5,51:7,_/binary>>, S0) ->
    i48_mulhu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,51:7,_/binary>>, S0) ->
    i49_div(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7,_/binary>>, S0) ->
    i50_divu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,51:7,_/binary>>, S0) ->
    i51_rem(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,51:7,_/binary>>, S0) ->
    i52_remu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<2:5,F_aqrl:2,0:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i53_lr_w(F_aqrl, F_rs1, F_rd, S0);
exec_2(<<3:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i54_sc_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i55_amoswap_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i56_amoadd_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<4:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i57_amoxor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<12:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i58_amoand_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<8:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i59_amoor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<16:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i60_amomin_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(B, S) ->
    exec_3(B, S).
exec_3(<<20:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i61_amomax_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<24:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i62_amominu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<28:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i63_amomaxu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<F_imm_11_0:12,F_rs1:5,2:3,F_rd:5,7:7,_/binary>>, S0) ->
    i64_flw(F_imm_11_0, F_rs1, F_rd, S0);
exec_3(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,2:3,F_imm_4_0:5,39:7,_/binary>>, S0) ->
    i65_fsw(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0);
exec_3(<<F_imm_11_0:12,F_rs1:5,3:3,F_rd:5,7:7,_/binary>>, S0) ->
    i66_fld(F_imm_11_0, F_rs1, F_rd, S0);
exec_3(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,3:3,F_imm_4_0:5,39:7,_/binary>>, S0) ->
    i67_fsd(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,67:7,_/binary>>, S0) ->
    i68_fmadd_s(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,67:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i69_fmadd_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,71:7,_/binary>>, S0) ->
    i70_fmsub_s(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,71:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i71_fmsub_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,75:7,_/binary>>, S0) ->
    i72_fnmsub_s(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,75:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i73_fnmsub_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,79:7,_/binary>>, S0) ->
    i74_fnmadd_s(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_3(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,79:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i75_fnmadd_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<0:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i76_fadd_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<0:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i77_fadd_s(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<4:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i78_fsub_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<4:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i79_fsub_s(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<8:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i80_fmul_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<8:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i81_fmul_s(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<12:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i82_fdiv_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<12:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i83_fdiv_s(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_3(<<44:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i84_fsqrt_s(F_rs1, F_rd, S0);
exec_3(<<44:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i85_fsqrt_s(F_rs1, F_round_rm, F_rd, S0);
exec_3(<<16:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i86_fsgnj_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<16:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i87_fsgnjn_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<16:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7,_/binary>>, S0) ->
    i88_fsgnjx_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<20:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i89_fmin_s(F_rs2, F_rs1, F_rd, S0);
exec_3(<<20:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i90_fmax_s(F_rs2, F_rs1, F_rd, S0);
exec_3(B, S) ->
    exec_4(B, S).
exec_4(<<80:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7,_/binary>>, S0) ->
    i91_feq_s(F_rs2, F_rs1, F_rd, S0);
exec_4(<<80:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i92_flt_s(F_rs2, F_rs1, F_rd, S0);
exec_4(<<80:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i93_fle_s(F_rs2, F_rs1, F_rd, S0);
exec_4(<<112:7,0:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i94_fclass_s(F_rs1, F_rd, S0);
exec_4(<<96:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i95_fcvt_w_s(F_rs1, F_rd, S0);
exec_4(<<96:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i96_fcvt_w_s(F_rs1, F_round_rm, F_rd, S0);
exec_4(<<104:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i97_fcvt_s_w(F_rs1, F_rd, S0);
exec_4(<<104:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i98_fcvt_s_w(F_rs1, F_round_rm, F_rd, S0);
exec_4(<<96:7,1:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i99_fcvt_wu_s(F_rs1, F_rd, S0);
exec_4(<<96:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i100_fcvt_wu_s(F_rs1, F_round_rm, F_rd, S0);
exec_4(<<104:7,1:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i101_fcvt_s_wu(F_rs1, F_rd, S0);
exec_4(<<104:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i102_fcvt_s_wu(F_rs1, F_round_rm, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,67:7,_/binary>>, S0) ->
    i103_fmadd_d(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,67:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i104_fmadd_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,71:7,_/binary>>, S0) ->
    i105_fmsub_d(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,71:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i106_fmsub_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,75:7,_/binary>>, S0) ->
    i107_fnmsub_d(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,75:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i108_fnmsub_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,79:7,_/binary>>, S0) ->
    i109_fnmadd_d(F_rs3, F_rs2, F_rs1, F_rd, S0);
exec_4(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,79:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i110_fnmadd_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i111_fadd_d(F_rs2, F_rs1, F_rd, S0);
exec_4(<<1:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i112_fadd_d(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<5:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i113_fsub_d(F_rs2, F_rs1, F_rd, S0);
exec_4(<<5:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i114_fsub_d(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<9:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i115_fmul_d(F_rs2, F_rs1, F_rd, S0);
exec_4(<<9:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i116_fmul_d(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<13:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i117_fdiv_d(F_rs2, F_rs1, F_rd, S0);
exec_4(<<13:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i118_fdiv_d(F_rs2, F_rs1, F_round_rm, F_rd, S0);
exec_4(<<45:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i119_fsqrt_d(F_rs1, F_rd, S0);
exec_4(<<45:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i120_fsqrt_d(F_rs1, F_round_rm, F_rd, S0);
exec_4(B, S) ->
    exec_5(B, S).
exec_5(<<17:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i121_fsgnj_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<17:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i122_fsgnjn_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<17:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7,_/binary>>, S0) ->
    i123_fsgnjx_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<21:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i124_fmin_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<21:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i125_fmax_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<81:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7,_/binary>>, S0) ->
    i126_feq_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<81:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i127_flt_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<81:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i128_fle_d(F_rs2, F_rs1, F_rd, S0);
exec_5(<<113:7,0:5,F_rs1:5,1:3,F_rd:5,83:7,_/binary>>, S0) ->
    i129_fclass_d(F_rs1, F_rd, S0);
exec_5(<<97:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i130_fcvt_w_d(F_rs1, F_rd, S0);
exec_5(<<97:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i131_fcvt_w_d(F_rs1, F_round_rm, F_rd, S0);
exec_5(<<105:7,0:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i132_fcvt_d_w(F_rs1, F_rd, S0);
exec_5(<<105:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i133_fcvt_d_w(F_rs1, F_rd, S0);
exec_5(<<105:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when
        F_round_rm > 0
        andalso
        F_round_rm < 5,
        not (F_round_rm =:= 7),
        not (F_round_rm =:= 0) ->
    i134_fcvt_d_w(F_rs1, F_round_rm, F_rd, S0);
exec_5(<<97:7,1:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i135_fcvt_wu_d(F_rs1, F_rd, S0);
exec_5(<<97:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i136_fcvt_wu_d(F_rs1, F_round_rm, F_rd, S0);
exec_5(<<105:7,1:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i137_fcvt_d_wu(F_rs1, F_rd, S0);
exec_5(<<105:7,1:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i138_fcvt_d_wu(F_rs1, F_rd, S0);
exec_5(<<105:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when
        F_round_rm > 0
        andalso
        F_round_rm < 5,
        not (F_round_rm =:= 7),
        not (F_round_rm =:= 0) ->
    i139_fcvt_d_wu(F_rs1, F_round_rm, F_rd, S0);
exec_5(<<112:7,0:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i140_fmv_x_w(F_rs1, F_rd, S0);
exec_5(<<120:7,0:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i141_fmv_w_x(F_rs1, F_rd, S0);
exec_5(<<32:7,1:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i142_fcvt_s_d(F_rs1, F_rd, S0);
exec_5(<<32:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i143_fcvt_s_d(F_rs1, F_round_rm, F_rd, S0);
exec_5(<<33:7,0:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i144_fcvt_d_s(F_rs1, F_rd, S0);
exec_5(<<33:7,0:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i145_fcvt_d_s(F_rs1, F_rd, S0);
exec_5(<<33:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when
        F_round_rm > 0
        andalso
        F_round_rm < 5,
        not (F_round_rm =:= 7),
        not (F_round_rm =:= 0) ->
    i146_fcvt_d_s(F_rs1, F_round_rm, F_rd, S0);
exec_5(<<24:7,2:5,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i147_mret(S0);
exec_5(<<8:7,2:5,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i148_sret(S0);
exec_5(<<8:7,5:5,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i149_wfi(S0);
exec_5(<<9:7,F_rs2:5,F_rs1:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i150_sfence_vma(F_rs2, F_rs1, S0);
exec_5(B, S) ->
    exec_6(B, S).
exec_6(<<F_imm_11_0:12,F_rs1:5,3:3,F_rd:5,3:7,_/binary>>, S0) ->
    i151_ld(F_imm_11_0, F_rs1, F_rd, S0);
exec_6(<<F_imm_11_0:12,F_rs1:5,6:3,F_rd:5,3:7,_/binary>>, S0) ->
    i152_lwu(F_imm_11_0, F_rs1, F_rd, S0);
exec_6(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,3:3,F_imm_4_0:5,35:7,_/binary>>, S0) ->
    i153_sd(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0);
exec_6(<<0:6,F_shamt:6,F_rs1:5,1:3,F_rd:5,19:7,_/binary>>, S0) ->
    i154_slli(F_shamt, F_rs1, F_rd, S0);
exec_6(<<0:6,F_shamt:6,F_rs1:5,5:3,F_rd:5,19:7,_/binary>>, S0) ->
    i155_srli(F_shamt, F_rs1, F_rd, S0);
exec_6(<<16:6,F_shamt:6,F_rs1:5,5:3,F_rd:5,19:7,_/binary>>, S0) ->
    i156_srai(F_shamt, F_rs1, F_rd, S0);
exec_6(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,27:7,_/binary>>, S0) ->
    i157_addiw(F_imm_11_0, F_rs1, F_rd, S0);
exec_6(<<0:7,F_shamt:5,F_rs1:5,1:3,F_rd:5,27:7,_/binary>>, S0) ->
    i158_slliw(F_shamt, F_rs1, F_rd, S0);
exec_6(<<0:7,F_shamt:5,F_rs1:5,5:3,F_rd:5,27:7,_/binary>>, S0) ->
    i159_srliw(F_shamt, F_rs1, F_rd, S0);
exec_6(<<32:7,F_shamt:5,F_rs1:5,5:3,F_rd:5,27:7,_/binary>>, S0) ->
    i160_sraiw(F_shamt, F_rs1, F_rd, S0);
exec_6(<<0:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,59:7,_/binary>>, S0) ->
    i161_addw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<32:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,59:7,_/binary>>, S0) ->
    i162_subw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<0:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,59:7,_/binary>>, S0) ->
    i163_sllw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<0:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,59:7,_/binary>>, S0) ->
    i164_srlw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<32:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,59:7,_/binary>>, S0) ->
    i165_sraw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<1:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,59:7,_/binary>>, S0) ->
    i166_mulw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<1:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,59:7,_/binary>>, S0) ->
    i167_divw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<1:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,59:7,_/binary>>, S0) ->
    i168_divuw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<1:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,59:7,_/binary>>, S0) ->
    i169_remw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,59:7,_/binary>>, S0) ->
    i170_remuw(F_rs2, F_rs1, F_rd, S0);
exec_6(<<2:5,F_aqrl:2,0:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i171_lr_d(F_aqrl, F_rs1, F_rd, S0);
exec_6(<<3:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i172_sc_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<1:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i173_amoswap_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<0:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i174_amoadd_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<4:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i175_amoxor_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<12:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i176_amoand_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<8:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i177_amoor_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<16:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i178_amomin_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<20:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i179_amomax_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(<<24:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i180_amominu_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_6(B, S) ->
    exec_7(B, S).
exec_7(<<28:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7,_/binary>>, S0) ->
    i181_amomaxu_d(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_7(<<96:7,2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i182_fcvt_l_s(F_rs1, F_rd, S0);
exec_7(<<96:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i183_fcvt_l_s(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<104:7,2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i184_fcvt_s_l(F_rs1, F_rd, S0);
exec_7(<<104:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i185_fcvt_s_l(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<96:7,3:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i186_fcvt_lu_s(F_rs1, F_rd, S0);
exec_7(<<96:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i187_fcvt_lu_s(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<104:7,3:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i188_fcvt_s_lu(F_rs1, F_rd, S0);
exec_7(<<104:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i189_fcvt_s_lu(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<97:7,2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i190_fcvt_l_d(F_rs1, F_rd, S0);
exec_7(<<97:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i191_fcvt_l_d(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<105:7,2:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i192_fcvt_d_l(F_rs1, F_rd, S0);
exec_7(<<105:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i193_fcvt_d_l(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<97:7,3:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i194_fcvt_lu_d(F_rs1, F_rd, S0);
exec_7(<<97:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i195_fcvt_lu_d(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<105:7,3:5,F_rs1:5,7:3,F_rd:5,83:7,_/binary>>, S0) ->
    i196_fcvt_d_lu(F_rs1, F_rd, S0);
exec_7(<<105:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7,_/binary>>, S0)
    when F_round_rm < 5, not (F_round_rm =:= 7) ->
    i197_fcvt_d_lu(F_rs1, F_round_rm, F_rd, S0);
exec_7(<<113:7,0:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i198_fmv_x_d(F_rs1, F_rd, S0);
exec_7(<<121:7,0:5,F_rs1:5,0:3,F_rd:5,83:7,_/binary>>, S0) ->
    i199_fmv_d_x(F_rs1, F_rd, S0);
exec_7(B, S) ->
    illegal.
i1_lui(F_imm_31_12, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = F_imm_31_12 bsl 12,
    V6 = sext(V5, 32),
    {V8} =
        case F_rd =/= 0 of
            true ->
                S7 = wt_gpr(F_rd, V6 band 18446744073709551615, S4),
                {S7};
            false ->
                {S4}
        end,
    {ok, V8}.
i2_auipc(F_imm_31_12, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = F_imm_31_12 bsl 12,
    V6 = S4#s.pc + sext(V5, 32),
    {V8} =
        case F_rd =/= 0 of
            true ->
                S7 = wt_gpr(F_rd, V6 band 18446744073709551615, S4),
                {S7};
            false ->
                {S4}
        end,
    {ok, V8}.
i3_jal(F_imm_20, F_imm_10_1, F_imm_11, F_imm_19_12, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_20 bsl 20 bor (F_imm_19_12 bsl 12) bor (F_imm_11 bsl 11)
        bor
        (F_imm_10_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 21)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    V7 = S6#s.pc + 4,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V7 band 18446744073709551615, S6),
                {S8};
            false ->
                {S6}
        end,
    S10 = V9#s{npc = V2 band 18446744073709551615},
    {ok, S10}.
i4_jalr(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = (V7 + V1) band 18446744073709551614,
    V9 = V6#s.pc + 4,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V6),
                {S10};
            false ->
                {V6}
        end,
    S12 = V11#s{npc = V8 band 18446744073709551615},
    {ok, S12}.
i5_beq(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    {V12} =
        case V8 =:= V10 of
            true ->
                S11 = V9#s{npc = V2 band 18446744073709551615},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i6_bne(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    {V12} =
        case V8 =/= V10 of
            true ->
                S11 = V9#s{npc = V2 band 18446744073709551615},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i7_blt(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    {V12} =
        case sext(V8, 64) < sext(V10, 64) of
            true ->
                S11 = V9#s{npc = V2 band 18446744073709551615},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i8_bge(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    {V12} =
        case sext(V8, 64) >= sext(V10, 64) of
            true ->
                S11 = V9#s{npc = V2 band 18446744073709551615},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i9_bltu(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    {V12} =
        case V8 < V10 of
            true ->
                S11 = V9#s{npc = V2 band 18446744073709551615},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i10_bgeu(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 18446744073709551615,
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    {V12} =
        case V8 >= V10 of
            true ->
                S11 = V9#s{npc = V2 band 18446744073709551615},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i11_lb(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd8(V8, V6),
    V11 = sext(V9, 8),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V11 band 18446744073709551615, S10),
                {S12};
            false ->
                {S10}
        end,
    {ok, V13}.
i12_lh(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd16(V8, V6),
    V11 = sext(V9, 16),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V11 band 18446744073709551615, S10),
                {S12};
            false ->
                {S10}
        end,
    {ok, V13}.
i13_lw(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd32(V8, V6),
    V11 = sext(V9, 32),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V11 band 18446744073709551615, S10),
                {S12};
            false ->
                {S10}
        end,
    {ok, V13}.
i14_lbu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd8(V8, V6),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V9 band 18446744073709551615, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i15_lhu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd16(V8, V6),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V9 band 18446744073709551615, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i16_sb(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    V9 = V8 + V2,
    {V10, V11} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    S12 = wr8(V9, V11 band 255, V10),
    {ok, S12}.
i17_sh(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    V9 = V8 + V2,
    {V10, V11} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    S12 = wr16(V9, V11 band 65535, V10),
    {ok, S12}.
i18_sw(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    V9 = V8 + V2,
    {V10, V11} =
        case F_rs2 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs2, V7)}
        end,
    S12 = wr32(V9, V11 band 4294967295, V10),
    {ok, S12}.
i19_addi(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i20_slti(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8, V9} =
        case sext(V7, 64) < V1 of
            true ->
                {V6, 1};
            false ->
                {V6, 0}
        end,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V8),
                {S10};
            false ->
                {V8}
        end,
    {ok, V11}.
i21_sltiu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8, V9} =
        case V7 < V1 band 18446744073709551615 of
            true ->
                {V6, 1};
            false ->
                {V6, 0}
        end,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V8),
                {S10};
            false ->
                {V8}
        end,
    {ok, V11}.
i22_xori(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 bxor V1,
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i23_ori(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 bor V1,
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i24_andi(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 band V1,
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i25_add(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 + V8,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i26_sub(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 - V8,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i27_sll(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs2 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs2, S4)}
        end,
    V7 = V6 band 63,
    {V8, V9} =
        case F_rs1 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs1, V5)}
        end,
    V10 = V9 bsl V7,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V8),
                {S11};
            false ->
                {V8}
        end,
    {ok, V12}.
i28_slt(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    {V9, V10} =
        case sext(V6, 64) < sext(V8, 64) of
            true ->
                {V7, 1};
            false ->
                {V7, 0}
        end,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i29_sltu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    {V9, V10} =
        case V6 < V8 of
            true ->
                {V7, 1};
            false ->
                {V7, 0}
        end,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i30_xor(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 bxor V8,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i31_srl(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs2 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs2, S4)}
        end,
    V7 = V6 band 63,
    {V8, V9} =
        case F_rs1 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs1, V5)}
        end,
    V10 = V9 bsr V7,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V8),
                {S11};
            false ->
                {V8}
        end,
    {ok, V12}.
i32_sra(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs2 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs2, S4)}
        end,
    V7 = V6 band 63,
    {V8, V9} =
        case F_rs1 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs1, V5)}
        end,
    V10 = sext(V9, 64) bsr V7,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V8),
                {S11};
            false ->
                {V8}
        end,
    {ok, V12}.
i33_or(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 bor V8,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i34_and(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 band V8,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i35_fence(F_pred, F_succ, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {ok, S4}.
i36_fence_i(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {ok, S4}.
i37_ecall(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = 8 + S4#s.privilege,
    S6 = S4#s{mepc = S4#s.pc band 18446744073709551615},
    S7 = S6#s{mcause = V5 band 18446744073709551615},
    S8 = S7#s{mtval = 0 band 18446744073709551615},
    S9 =
        S8#s{mstatus =
                 S8#s.mstatus band 18446744073709545471
                 bor
                 (S8#s.privilege band 3 bsl 11)},
    S10 =
        S9#s{mstatus =
                 S9#s.mstatus band 18446744073709551487
                 bor
                 ((S9#s.mstatus bsr 3) band 1 band 1 bsl 7)},
    S11 =
        S10#s{mstatus =
                  S10#s.mstatus band 18446744073709551607 bor (0 band 1 bsl 3)},
    S12 = S11#s{privilege = 3 band 3},
    S13 = S12#s{npc = S12#s.mtvec band -4 band 18446744073709551615},
    {ok, S13}.
i38_ebreak(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = S4#s.pc,
    S6 = S4#s{mepc = S4#s.pc band 18446744073709551615},
    S7 = S6#s{mcause = 3 band 18446744073709551615},
    S8 = S7#s{mtval = V5 band 18446744073709551615},
    S9 =
        S8#s{mstatus =
                 S8#s.mstatus band 18446744073709545471
                 bor
                 (S8#s.privilege band 3 bsl 11)},
    S10 =
        S9#s{mstatus =
                 S9#s.mstatus band 18446744073709551487
                 bor
                 ((S9#s.mstatus bsr 3) band 1 band 1 bsl 7)},
    S11 =
        S10#s{mstatus =
                  S10#s.mstatus band 18446744073709551607 bor (0 band 1 bsl 3)},
    S12 = S11#s{privilege = 3 band 3},
    S13 = S12#s{npc = S12#s.mtvec band -4 band 18446744073709551615},
    {ok, S13}.
i39_csrrw(F_csr, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_csr(F_csr, S4),
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    S8 = wt_csr(F_csr, V7, V6),
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V5 band 18446744073709551615, S8),
                {S9};
            false ->
                {S8}
        end,
    {ok, V10}.
i40_csrrs(F_csr, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_csr(F_csr, S4),
    {V9} =
        case F_rs1 =/= 0 of
            true ->
                {V6, V7} =
                    case F_rs1 =:= 0 of
                        true ->
                            {S4, 0};
                        false ->
                            {S4, rt_gpr(F_rs1, S4)}
                    end,
                S8 = wt_csr(F_csr, V5 bor V7, V6),
                {S8};
            false ->
                {S4}
        end,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V5 band 18446744073709551615, V9),
                {S10};
            false ->
                {V9}
        end,
    {ok, V11}.
i41_csrrc(F_csr, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_csr(F_csr, S4),
    {V9} =
        case F_rs1 =/= 0 of
            true ->
                {V6, V7} =
                    case F_rs1 =:= 0 of
                        true ->
                            {S4, 0};
                        false ->
                            {S4, rt_gpr(F_rs1, S4)}
                    end,
                S8 = wt_csr(F_csr, V5 band bnot V7, V6),
                {S8};
            false ->
                {S4}
        end,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V5 band 18446744073709551615, V9),
                {S10};
            false ->
                {V9}
        end,
    {ok, V11}.
i42_csrrwi(F_csr, F_uimm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_csr(F_csr, S4),
    S6 = wt_csr(F_csr, F_uimm, S4),
    {V8} =
        case F_rd =/= 0 of
            true ->
                S7 = wt_gpr(F_rd, V5 band 18446744073709551615, S6),
                {S7};
            false ->
                {S6}
        end,
    {ok, V8}.
i43_csrrsi(F_csr, F_uimm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_csr(F_csr, S4),
    {V7} =
        case F_uimm =/= 0 of
            true ->
                S6 = wt_csr(F_csr, V5 bor F_uimm, S4),
                {S6};
            false ->
                {S4}
        end,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V5 band 18446744073709551615, V7),
                {S8};
            false ->
                {V7}
        end,
    {ok, V9}.
i44_csrrci(F_csr, F_uimm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_csr(F_csr, S4),
    {V7} =
        case F_uimm =/= 0 of
            true ->
                S6 = wt_csr(F_csr, V5 band bnot F_uimm, S4),
                {S6};
            false ->
                {S4}
        end,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V5 band 18446744073709551615, V7),
                {S8};
            false ->
                {V7}
        end,
    {ok, V9}.
i45_mul(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = sext(V6, 64) * sext(V8, 64),
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i46_mulh(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = sext(V6, 64) * sext(V8, 64),
    V10 = V9 bsr 64,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i47_mulhsu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = sext(V6, 64) * V8,
    V10 = V9 bsr 64,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i48_mulhu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 * V8,
    V10 = V9 bsr 64,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i49_div(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 64),
    {V8, V9} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V10 = sext(V9, 64),
    {V19} =
        case V10 =:= 0 of
            true ->
                {V12} =
                    case F_rd =/= 0 of
                        true ->
                            S11 = wt_gpr(F_rd, 18446744073709551615, V8),
                            {S11};
                        false ->
                            {V8}
                    end,
                {V12};
            false ->
                {V18} =
                    case
                        V7 =:= -9223372036854775808
                        andalso
                        V10 =:= -1
                    of
                        true ->
                            {V14} =
                                case F_rd =/= 0 of
                                    true ->
                                        S13 =
                                            wt_gpr(F_rd,
                                                   V7
                                                   band
                                                   18446744073709551615,
                                                   V8),
                                        {S13};
                                    false ->
                                        {V8}
                                end,
                            {V14};
                        false ->
                            V15 = V7 div V10,
                            {V17} =
                                case F_rd =/= 0 of
                                    true ->
                                        S16 =
                                            wt_gpr(F_rd,
                                                   V15
                                                   band
                                                   18446744073709551615,
                                                   V8),
                                        {S16};
                                    false ->
                                        {V8}
                                end,
                            {V17}
                    end,
                {V18}
        end,
    {ok, V19}.
i50_divu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    {V14} =
        case V8 =:= 0 of
            true ->
                {V10} =
                    case F_rd =/= 0 of
                        true ->
                            S9 = wt_gpr(F_rd, 18446744073709551615, V7),
                            {S9};
                        false ->
                            {V7}
                    end,
                {V10};
            false ->
                V11 = V6 div V8,
                {V13} =
                    case F_rd =/= 0 of
                        true ->
                            S12 =
                                wt_gpr(F_rd,
                                       V11 band 18446744073709551615,
                                       V7),
                            {S12};
                        false ->
                            {V7}
                    end,
                {V13}
        end,
    {ok, V14}.
i51_rem(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 64),
    {V8, V9} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V10 = sext(V9, 64),
    {V19} =
        case V10 =:= 0 of
            true ->
                {V12} =
                    case F_rd =/= 0 of
                        true ->
                            S11 =
                                wt_gpr(F_rd, V7 band 18446744073709551615, V8),
                            {S11};
                        false ->
                            {V8}
                    end,
                {V12};
            false ->
                {V18} =
                    case
                        V7 =:= -9223372036854775808
                        andalso
                        V10 =:= -1
                    of
                        true ->
                            {V14} =
                                case F_rd =/= 0 of
                                    true ->
                                        S13 = wt_gpr(F_rd, 0, V8),
                                        {S13};
                                    false ->
                                        {V8}
                                end,
                            {V14};
                        false ->
                            V15 = V7 rem V10,
                            {V17} =
                                case F_rd =/= 0 of
                                    true ->
                                        S16 =
                                            wt_gpr(F_rd,
                                                   V15
                                                   band
                                                   18446744073709551615,
                                                   V8),
                                        {S16};
                                    false ->
                                        {V8}
                                end,
                            {V17}
                    end,
                {V18}
        end,
    {ok, V19}.
i52_remu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    {V14} =
        case V8 =:= 0 of
            true ->
                {V10} =
                    case F_rd =/= 0 of
                        true ->
                            S9 =
                                wt_gpr(F_rd, V6 band 18446744073709551615, V7),
                            {S9};
                        false ->
                            {V7}
                    end,
                {V10};
            false ->
                V11 = V6 rem V8,
                {V13} =
                    case F_rd =/= 0 of
                        true ->
                            S12 =
                                wt_gpr(F_rd,
                                       V11 band 18446744073709551615,
                                       V7),
                            {S12};
                        false ->
                            {V7}
                    end,
                {V13}
        end,
    {ok, V14}.
i53_lr_w(F_aqrl, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    V9 = sext(V7, 32),
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, S8),
                {S10};
            false ->
                {S8}
        end,
    S12 = V11#s{reservation_set = V6 band 18446744073709551615},
    S13 = S12#s{reserved = 1 band 1},
    {ok, S13}.
i54_sc_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V14} =
        case
            V5#s.reserved =:= 1
            andalso
            V5#s.reservation_set =:= V6
        of
            true ->
                {V7, V8} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V5, 0};
                        false ->
                            {V5, rt_gpr(F_rs2, V5)}
                    end,
                S9 = wr32(V6, V8 band 4294967295, V7),
                {V11} =
                    case F_rd =/= 0 of
                        true ->
                            S10 = wt_gpr(F_rd, 0, S9),
                            {S10};
                        false ->
                            {S9}
                    end,
                {V11};
            false ->
                {V13} =
                    case F_rd =/= 0 of
                        true ->
                            S12 = wt_gpr(F_rd, 1, V5),
                            {S12};
                        false ->
                            {V5}
                    end,
                {V13}
        end,
    S15 = V14#s{reserved = 0 band 1},
    {ok, S15}.
i55_amoswap_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr32(V6, V10 band 4294967295, V9),
    V12 = sext(V7, 32),
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, S11),
                {S13};
            false ->
                {S11}
        end,
    {ok, V14}.
i56_amoadd_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr32(V6, (V7 + V10) band 4294967295, V9),
    V12 = sext(V7, 32),
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, S11),
                {S13};
            false ->
                {S11}
        end,
    {ok, V14}.
i57_amoxor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr32(V6, (V7 bxor V10) band 4294967295, V9),
    V12 = sext(V7, 32),
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, S11),
                {S13};
            false ->
                {S11}
        end,
    {ok, V14}.
i58_amoand_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr32(V6, V7 band V10 band 4294967295, V9),
    V12 = sext(V7, 32),
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, S11),
                {S13};
            false ->
                {S11}
        end,
    {ok, V14}.
i59_amoor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr32(V6, (V7 bor V10) band 4294967295, V9),
    V12 = sext(V7, 32),
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, S11),
                {S13};
            false ->
                {S11}
        end,
    {ok, V14}.
i60_amomin_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case sext(V7, 32) < sext(V10, 32) of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr32(V6, V14 band 4294967295, V13),
    V16 = sext(V7, 32),
    {V18} =
        case F_rd =/= 0 of
            true ->
                S17 = wt_gpr(F_rd, V16 band 18446744073709551615, S15),
                {S17};
            false ->
                {S15}
        end,
    {ok, V18}.
i61_amomax_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case sext(V7, 32) > sext(V10, 32) of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr32(V6, V14 band 4294967295, V13),
    V16 = sext(V7, 32),
    {V18} =
        case F_rd =/= 0 of
            true ->
                S17 = wt_gpr(F_rd, V16 band 18446744073709551615, S15),
                {S17};
            false ->
                {S15}
        end,
    {ok, V18}.
i62_amominu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case V7 < V10 band 4294967295 of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr32(V6, V14 band 4294967295, V13),
    V16 = sext(V7, 32),
    {V18} =
        case F_rd =/= 0 of
            true ->
                S17 = wt_gpr(F_rd, V16 band 18446744073709551615, S15),
                {S17};
            false ->
                {S15}
        end,
    {ok, V18}.
i63_amomaxu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case V7 > V10 band 4294967295 of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr32(V6, V14 band 4294967295, V13),
    V16 = sext(V7, 32),
    {V18} =
        case F_rd =/= 0 of
            true ->
                S17 = wt_gpr(F_rd, V16 band 18446744073709551615, S15),
                {S17};
            false ->
                {S15}
        end,
    {ok, V18}.
i64_flw(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd32(V8, V6),
    S11 = wt_freg(F_rd, 18446744069414584320 bor V9 band 4294967295, S10),
    {ok, S11}.
i65_fsw(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    V9 = V8 + V2,
    S10 = wr32(V9, rt_freg(F_rs2, S6) band 4294967295, V7),
    {ok, S10}.
i66_fld(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd64(V8, V6),
    S11 = wt_freg(F_rd, V9 band 18446744073709551615, S10),
    {ok, S11}.
i67_fsd(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs1 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs1, S6)}
        end,
    V9 = V8 + V2,
    S10 = wr64(V9, rt_freg(F_rs2, S6), V7),
    {ok, S10}.
i68_fmadd_s(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10, V11} =
        case rt_freg(F_rs3, V8) bsr 32 =:= 4294967295 of
            true ->
                {V8, rt_freg(F_rs3, V8) band 4294967295};
            false ->
                {V8, 2143289344}
        end,
    {V12} =
        case V1 > 4 of
            true ->
                trap(2),
                {V10};
            false ->
                {V10}
        end,
    {V15, V16} =
        case V1 =:= 1 of
            true ->
                {V12, 3};
            false ->
                {V13, V14} =
                    case V1 =:= 3 of
                        true ->
                            {V12, 1};
                        false ->
                            {V12, V1}
                    end,
                {V13, V14}
        end,
    V17 = isa_float:fma(riscv, 32, V7, V9, V11, V16),
    S18 =
        V15#s{fcsr =
                  V15#s.fcsr band 224
                  bor
                  (((V15#s.fcsr bsr 0) band 31 bor (V17 bsr 32)) band 31 bsl 0)},
    S19 = wt_freg(F_rd, 18446744069414584320 bor V17 band 4294967295, S18),
    {ok, S19}.
i69_fmadd_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10, V11} =
        case rt_freg(F_rs3, V8) bsr 32 =:= 4294967295 of
            true ->
                {V8, rt_freg(F_rs3, V8) band 4294967295};
            false ->
                {V8, 2143289344}
        end,
    {V12} =
        case V1 > 4 of
            true ->
                trap(2),
                {V10};
            false ->
                {V10}
        end,
    {V15, V16} =
        case V1 =:= 1 of
            true ->
                {V12, 3};
            false ->
                {V13, V14} =
                    case V1 =:= 3 of
                        true ->
                            {V12, 1};
                        false ->
                            {V12, V1}
                    end,
                {V13, V14}
        end,
    V17 = isa_float:fma(riscv, 32, V7, V9, V11, V16),
    S18 =
        V15#s{fcsr =
                  V15#s.fcsr band 224
                  bor
                  (((V15#s.fcsr bsr 0) band 31 bor (V17 bsr 32)) band 31 bsl 0)},
    S19 = wt_freg(F_rd, 18446744069414584320 bor V17 band 4294967295, S18),
    {ok, S19}.
i70_fmsub_s(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10, V11} =
        case rt_freg(F_rs3, V8) bsr 32 =:= 4294967295 of
            true ->
                {V8, rt_freg(F_rs3, V8) band 4294967295};
            false ->
                {V8, 2143289344}
        end,
    V12 = V11 bxor 2147483648,
    {V13} =
        case V1 > 4 of
            true ->
                trap(2),
                {V10};
            false ->
                {V10}
        end,
    {V16, V17} =
        case V1 =:= 1 of
            true ->
                {V13, 3};
            false ->
                {V14, V15} =
                    case V1 =:= 3 of
                        true ->
                            {V13, 1};
                        false ->
                            {V13, V1}
                    end,
                {V14, V15}
        end,
    V18 = isa_float:fma(riscv, 32, V7, V9, V12, V17),
    S19 =
        V16#s{fcsr =
                  V16#s.fcsr band 224
                  bor
                  (((V16#s.fcsr bsr 0) band 31 bor (V18 bsr 32)) band 31 bsl 0)},
    S20 = wt_freg(F_rd, 18446744069414584320 bor V18 band 4294967295, S19),
    {ok, S20}.
i71_fmsub_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10, V11} =
        case rt_freg(F_rs3, V8) bsr 32 =:= 4294967295 of
            true ->
                {V8, rt_freg(F_rs3, V8) band 4294967295};
            false ->
                {V8, 2143289344}
        end,
    V12 = V11 bxor 2147483648,
    {V13} =
        case V1 > 4 of
            true ->
                trap(2),
                {V10};
            false ->
                {V10}
        end,
    {V16, V17} =
        case V1 =:= 1 of
            true ->
                {V13, 3};
            false ->
                {V14, V15} =
                    case V1 =:= 3 of
                        true ->
                            {V13, 1};
                        false ->
                            {V13, V1}
                    end,
                {V14, V15}
        end,
    V18 = isa_float:fma(riscv, 32, V7, V9, V12, V17),
    S19 =
        V16#s{fcsr =
                  V16#s.fcsr band 224
                  bor
                  (((V16#s.fcsr bsr 0) band 31 bor (V18 bsr 32)) band 31 bsl 0)},
    S20 = wt_freg(F_rd, 18446744069414584320 bor V18 band 4294967295, S19),
    {ok, S20}.
i72_fnmsub_s(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    V8 = V7 bxor 2147483648,
    {V9, V10} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V11, V12} =
        case rt_freg(F_rs3, V9) bsr 32 =:= 4294967295 of
            true ->
                {V9, rt_freg(F_rs3, V9) band 4294967295};
            false ->
                {V9, 2143289344}
        end,
    {V13} =
        case V1 > 4 of
            true ->
                trap(2),
                {V11};
            false ->
                {V11}
        end,
    {V16, V17} =
        case V1 =:= 1 of
            true ->
                {V13, 3};
            false ->
                {V14, V15} =
                    case V1 =:= 3 of
                        true ->
                            {V13, 1};
                        false ->
                            {V13, V1}
                    end,
                {V14, V15}
        end,
    V18 = isa_float:fma(riscv, 32, V8, V10, V12, V17),
    S19 =
        V16#s{fcsr =
                  V16#s.fcsr band 224
                  bor
                  (((V16#s.fcsr bsr 0) band 31 bor (V18 bsr 32)) band 31 bsl 0)},
    S20 = wt_freg(F_rd, 18446744069414584320 bor V18 band 4294967295, S19),
    {ok, S20}.
i73_fnmsub_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    V8 = V7 bxor 2147483648,
    {V9, V10} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V11, V12} =
        case rt_freg(F_rs3, V9) bsr 32 =:= 4294967295 of
            true ->
                {V9, rt_freg(F_rs3, V9) band 4294967295};
            false ->
                {V9, 2143289344}
        end,
    {V13} =
        case V1 > 4 of
            true ->
                trap(2),
                {V11};
            false ->
                {V11}
        end,
    {V16, V17} =
        case V1 =:= 1 of
            true ->
                {V13, 3};
            false ->
                {V14, V15} =
                    case V1 =:= 3 of
                        true ->
                            {V13, 1};
                        false ->
                            {V13, V1}
                    end,
                {V14, V15}
        end,
    V18 = isa_float:fma(riscv, 32, V8, V10, V12, V17),
    S19 =
        V16#s{fcsr =
                  V16#s.fcsr band 224
                  bor
                  (((V16#s.fcsr bsr 0) band 31 bor (V18 bsr 32)) band 31 bsl 0)},
    S20 = wt_freg(F_rd, 18446744069414584320 bor V18 band 4294967295, S19),
    {ok, S20}.
i74_fnmadd_s(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    V8 = V7 bxor 2147483648,
    {V9, V10} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V11, V12} =
        case rt_freg(F_rs3, V9) bsr 32 =:= 4294967295 of
            true ->
                {V9, rt_freg(F_rs3, V9) band 4294967295};
            false ->
                {V9, 2143289344}
        end,
    V13 = V12 bxor 2147483648,
    {V14} =
        case V1 > 4 of
            true ->
                trap(2),
                {V11};
            false ->
                {V11}
        end,
    {V17, V18} =
        case V1 =:= 1 of
            true ->
                {V14, 3};
            false ->
                {V15, V16} =
                    case V1 =:= 3 of
                        true ->
                            {V14, 1};
                        false ->
                            {V14, V1}
                    end,
                {V15, V16}
        end,
    V19 = isa_float:fma(riscv, 32, V8, V10, V13, V18),
    S20 =
        V17#s{fcsr =
                  V17#s.fcsr band 224
                  bor
                  (((V17#s.fcsr bsr 0) band 31 bor (V19 bsr 32)) band 31 bsl 0)},
    S21 = wt_freg(F_rd, 18446744069414584320 bor V19 band 4294967295, S20),
    {ok, S21}.
i75_fnmadd_s(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    V8 = V7 bxor 2147483648,
    {V9, V10} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V11, V12} =
        case rt_freg(F_rs3, V9) bsr 32 =:= 4294967295 of
            true ->
                {V9, rt_freg(F_rs3, V9) band 4294967295};
            false ->
                {V9, 2143289344}
        end,
    V13 = V12 bxor 2147483648,
    {V14} =
        case V1 > 4 of
            true ->
                trap(2),
                {V11};
            false ->
                {V11}
        end,
    {V17, V18} =
        case V1 =:= 1 of
            true ->
                {V14, 3};
            false ->
                {V15, V16} =
                    case V1 =:= 3 of
                        true ->
                            {V14, 1};
                        false ->
                            {V14, V1}
                    end,
                {V15, V16}
        end,
    V19 = isa_float:fma(riscv, 32, V8, V10, V13, V18),
    S20 =
        V17#s{fcsr =
                  V17#s.fcsr band 224
                  bor
                  (((V17#s.fcsr bsr 0) band 31 bor (V19 bsr 32)) band 31 bsl 0)},
    S21 = wt_freg(F_rd, 18446744069414584320 bor V19 band 4294967295, S20),
    {ok, S21}.
i76_fadd_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:add(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i77_fadd_s(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:add(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i78_fsub_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:sub(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i79_fsub_s(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:sub(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i80_fmul_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:mul(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i81_fmul_s(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:mul(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i82_fdiv_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:divide(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i83_fdiv_s(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8, V9} =
        case rt_freg(F_rs2, V6) bsr 32 =:= 4294967295 of
            true ->
                {V6, rt_freg(F_rs2, V6) band 4294967295};
            false ->
                {V6, 2143289344}
        end,
    {V10} =
        case V1 > 4 of
            true ->
                trap(2),
                {V8};
            false ->
                {V8}
        end,
    {V13, V14} =
        case V1 =:= 1 of
            true ->
                {V10, 3};
            false ->
                {V11, V12} =
                    case V1 =:= 3 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, V1}
                    end,
                {V11, V12}
        end,
    V15 = isa_float:divide(riscv, 32, V7, V9, V14),
    S16 =
        V13#s{fcsr =
                  V13#s.fcsr band 224
                  bor
                  (((V13#s.fcsr bsr 0) band 31 bor (V15 bsr 32)) band 31 bsl 0)},
    S17 = wt_freg(F_rd, 18446744069414584320 bor V15 band 4294967295, S16),
    {ok, S17}.
i84_fsqrt_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:sqrt(riscv, 32, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, 18446744069414584320 bor V13 band 4294967295, S14),
    {ok, S15}.
i85_fsqrt_s(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:sqrt(riscv, 32, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, 18446744069414584320 bor V13 band 4294967295, S14),
    {ok, S15}.
i86_fsgnj_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = V6 band 2147483647 bor V8 band 2147483648,
    S10 = wt_freg(F_rd, 18446744069414584320 bor V9 band 4294967295, V7),
    {ok, S10}.
i87_fsgnjn_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = V6 band 2147483647 bor bnot V8 band 2147483648,
    S10 = wt_freg(F_rd, 18446744069414584320 bor V9 band 4294967295, V7),
    {ok, S10}.
i88_fsgnjx_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs1, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs1, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    {V9, V10} =
        case rt_freg(F_rs2, V7) bsr 32 =:= 4294967295 of
            true ->
                {V7, rt_freg(F_rs2, V7) band 4294967295};
            false ->
                {V7, 2143289344}
        end,
    V11 = V6 band 2147483647 bor (V8 bxor V10) band 2147483648,
    S12 = wt_freg(F_rd, 18446744069414584320 bor V11 band 4294967295, V9),
    {ok, S12}.
i89_fmin_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = isa_float:minnm(riscv, 32, V6, V8, 0),
    S10 =
        V7#s{fcsr =
                 V7#s.fcsr band 224
                 bor
                 (((V7#s.fcsr bsr 0) band 31 bor (V9 bsr 32)) band 31 bsl 0)},
    S11 = wt_freg(F_rd, 18446744069414584320 bor V9 band 4294967295, S10),
    {ok, S11}.
i90_fmax_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = isa_float:maxnm(riscv, 32, V6, V8, 0),
    S10 =
        V7#s{fcsr =
                 V7#s.fcsr band 224
                 bor
                 (((V7#s.fcsr bsr 0) band 31 bor (V9 bsr 32)) band 31 bsl 0)},
    S11 = wt_freg(F_rd, 18446744069414584320 bor V9 band 4294967295, S10),
    {ok, S11}.
i91_feq_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = isa_float:compare(riscv, 32, V6, V8, 0),
    S10 =
        V7#s{fcsr =
                 V7#s.fcsr band 224
                 bor
                 (((V7#s.fcsr bsr 0) band 31 bor (V9 bsr 32)) band 31 bsl 0)},
    {V11, V12} =
        case V9 band 3 =:= 0 of
            true ->
                {S10, 1};
            false ->
                {S10, 0}
        end,
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, V11),
                {S13};
            false ->
                {V11}
        end,
    {ok, V14}.
i92_flt_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = isa_float:compare(riscv, 32, V6, V8, 1),
    S10 =
        V7#s{fcsr =
                 V7#s.fcsr band 224
                 bor
                 (((V7#s.fcsr bsr 0) band 31 bor (V9 bsr 32)) band 31 bsl 0)},
    {V11, V12} =
        case V9 band 3 =:= 1 of
            true ->
                {S10, 1};
            false ->
                {S10, 0}
        end,
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, V11),
                {S13};
            false ->
                {V11}
        end,
    {ok, V14}.
i93_fle_s(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    {V7, V8} =
        case rt_freg(F_rs2, V5) bsr 32 =:= 4294967295 of
            true ->
                {V5, rt_freg(F_rs2, V5) band 4294967295};
            false ->
                {V5, 2143289344}
        end,
    V9 = isa_float:compare(riscv, 32, V6, V8, 1),
    S10 =
        V7#s{fcsr =
                 V7#s.fcsr band 224
                 bor
                 (((V7#s.fcsr bsr 0) band 31 bor (V9 bsr 32)) band 31 bsl 0)},
    {V11, V12} =
        case V9 band 3 < 2 of
            true ->
                {S10, 1};
            false ->
                {S10, 0}
        end,
    {V14} =
        case F_rd =/= 0 of
            true ->
                S13 = wt_gpr(F_rd, V12 band 18446744073709551615, V11),
                {S13};
            false ->
                {V11}
        end,
    {ok, V14}.
i94_fclass_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case rt_freg(F_rs1, S4) bsr 32 =:= 4294967295 of
            true ->
                {S4, rt_freg(F_rs1, S4) band 4294967295};
            false ->
                {S4, 2143289344}
        end,
    V7 = V6 bsr 31,
    V8 = V6 band 8388607,
    V9 = (V6 bsr 23) band 255,
    {V26, V27} =
        case V9 =:= 255 of
            true ->
                {V14, V15} =
                    case V8 =:= 0 of
                        true ->
                            {V10, V11} =
                                case V7 =/= 0 of
                                    true ->
                                        {V5, 1};
                                    false ->
                                        {V5, 128}
                                end,
                            {V10, V11};
                        false ->
                            {V12, V13} =
                                case V8 bsr 22 =/= 0 of
                                    true ->
                                        {V5, 512};
                                    false ->
                                        {V5, 256}
                                end,
                            {V12, V13}
                    end,
                {V14, V15};
            false ->
                {V24, V25} =
                    case V9 =:= 0 of
                        true ->
                            {V20, V21} =
                                case V8 =:= 0 of
                                    true ->
                                        {V16, V17} =
                                            case V7 =/= 0 of
                                                true ->
                                                    {V5, 8};
                                                false ->
                                                    {V5, 16}
                                            end,
                                        {V16, V17};
                                    false ->
                                        {V18, V19} =
                                            case V7 =/= 0 of
                                                true ->
                                                    {V5, 4};
                                                false ->
                                                    {V5, 32}
                                            end,
                                        {V18, V19}
                                end,
                            {V20, V21};
                        false ->
                            {V22, V23} =
                                case V7 =/= 0 of
                                    true ->
                                        {V5, 2};
                                    false ->
                                        {V5, 64}
                                end,
                            {V22, V23}
                    end,
                {V24, V25}
        end,
    {V29} =
        case F_rd =/= 0 of
            true ->
                S28 = wt_gpr(F_rd, V27 band 18446744073709551615, V26),
                {S28};
            false ->
                {V26}
        end,
    {ok, V29}.
i95_fcvt_w_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 32, 1),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    V15 = sext(V13, 32),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V15 band 18446744073709551615, S14),
                {S16};
            false ->
                {S14}
        end,
    {ok, V17}.
i96_fcvt_w_s(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 32, 1),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    V15 = sext(V13, 32),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V15 band 18446744073709551615, S14),
                {S16};
            false ->
                {S14}
        end,
    {ok, V17}.
i97_fcvt_s_w(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 32),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 32, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 32)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, 18446744069414584320 bor V14 band 4294967295, S15),
    {ok, S16}.
i98_fcvt_s_w(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 32),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 32, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 32)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, 18446744069414584320 bor V14 band 4294967295, S15),
    {ok, S16}.
i99_fcvt_wu_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 32, 0),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    V15 = sext(V13, 32),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V15 band 18446744073709551615, S14),
                {S16};
            false ->
                {S14}
        end,
    {ok, V17}.
i100_fcvt_wu_s(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 32, 0),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    V15 = sext(V13, 32),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V15 band 18446744073709551615, S14),
                {S16};
            false ->
                {S14}
        end,
    {ok, V17}.
i101_fcvt_s_wu(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 band 4294967295,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 32, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 32)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, 18446744069414584320 bor V14 band 4294967295, S15),
    {ok, S16}.
i102_fcvt_s_wu(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 band 4294967295,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 32, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 32)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, 18446744069414584320 bor V14 band 4294967295, S15),
    {ok, S16}.
i103_fmadd_d(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i104_fmadd_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i105_fmsub_d(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5) bxor 9223372036854775808,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i106_fmsub_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5) bxor 9223372036854775808,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i107_fnmsub_d(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5) bxor 9223372036854775808,
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i108_fnmsub_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5) bxor 9223372036854775808,
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i109_fnmadd_d(F_rs3, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5) bxor 9223372036854775808,
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5) bxor 9223372036854775808,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i110_fnmadd_d(F_rs3, F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5) bxor 9223372036854775808,
    V7 = rt_freg(F_rs2, S5),
    V8 = rt_freg(F_rs3, S5) bxor 9223372036854775808,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:fma(riscv, 64, V6, V7, V8, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i111_fadd_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:add(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i112_fadd_d(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:add(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i113_fsub_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:sub(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i114_fsub_d(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:sub(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i115_fmul_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:mul(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i116_fmul_d(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:mul(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i117_fdiv_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:divide(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i118_fdiv_d(F_rs2, F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    V7 = rt_freg(F_rs2, S5),
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:divide(riscv, 64, V6, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i119_fsqrt_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:sqrt(riscv, 64, V6, V11),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 64)) band 31 bsl 0)},
    S14 = wt_freg(F_rd, V12 band 18446744073709551615, S13),
    {ok, S14}.
i120_fsqrt_d(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:sqrt(riscv, 64, V6, V11),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 64)) band 31 bsl 0)},
    S14 = wt_freg(F_rd, V12 band 18446744073709551615, S13),
    {ok, S14}.
i121_fsgnj_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 =
        rt_freg(F_rs1, S4) band 9223372036854775807
        bor
        rt_freg(F_rs2, S4) band 9223372036854775808,
    S6 = wt_freg(F_rd, V5 band 18446744073709551615, S4),
    {ok, S6}.
i122_fsgnjn_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 =
        rt_freg(F_rs1, S4) band 9223372036854775807
        bor
        bnot rt_freg(F_rs2, S4) band 9223372036854775808,
    S6 = wt_freg(F_rd, V5 band 18446744073709551615, S4),
    {ok, S6}.
i123_fsgnjx_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 =
        rt_freg(F_rs1, S4) band 9223372036854775807
        bor
        (rt_freg(F_rs1, S4) bxor rt_freg(F_rs2, S4)) band 9223372036854775808,
    S6 = wt_freg(F_rd, V5 band 18446744073709551615, S4),
    {ok, S6}.
i124_fmin_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = rt_freg(F_rs2, S4),
    V7 = isa_float:minnm(riscv, 64, V5, V6, 0),
    S8 =
        S4#s{fcsr =
                 S4#s.fcsr band 224
                 bor
                 (((S4#s.fcsr bsr 0) band 31 bor (V7 bsr 64)) band 31 bsl 0)},
    S9 = wt_freg(F_rd, V7 band 18446744073709551615, S8),
    {ok, S9}.
i125_fmax_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = rt_freg(F_rs2, S4),
    V7 = isa_float:maxnm(riscv, 64, V5, V6, 0),
    S8 =
        S4#s{fcsr =
                 S4#s.fcsr band 224
                 bor
                 (((S4#s.fcsr bsr 0) band 31 bor (V7 bsr 64)) band 31 bsl 0)},
    S9 = wt_freg(F_rd, V7 band 18446744073709551615, S8),
    {ok, S9}.
i126_feq_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = rt_freg(F_rs2, S4),
    V7 = isa_float:compare(riscv, 64, V5, V6, 0),
    S8 =
        S4#s{fcsr =
                 S4#s.fcsr band 224
                 bor
                 (((S4#s.fcsr bsr 0) band 31 bor (V7 bsr 64)) band 31 bsl 0)},
    {V9, V10} =
        case V7 band 3 =:= 0 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i127_flt_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = rt_freg(F_rs2, S4),
    V7 = isa_float:compare(riscv, 64, V5, V6, 1),
    S8 =
        S4#s{fcsr =
                 S4#s.fcsr band 224
                 bor
                 (((S4#s.fcsr bsr 0) band 31 bor (V7 bsr 64)) band 31 bsl 0)},
    {V9, V10} =
        case V7 band 3 =:= 1 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i128_fle_d(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = rt_freg(F_rs2, S4),
    V7 = isa_float:compare(riscv, 64, V5, V6, 1),
    S8 =
        S4#s{fcsr =
                 S4#s.fcsr band 224
                 bor
                 (((S4#s.fcsr bsr 0) band 31 bor (V7 bsr 64)) band 31 bsl 0)},
    {V9, V10} =
        case V7 band 3 < 2 of
            true ->
                {S8, 1};
            false ->
                {S8, 0}
        end,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i129_fclass_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = V5 bsr 63,
    V7 = V5 band 4503599627370495,
    V8 = (V5 bsr 52) band 2047,
    {V25, V26} =
        case V8 =:= 2047 of
            true ->
                {V13, V14} =
                    case V7 =:= 0 of
                        true ->
                            {V9, V10} =
                                case V6 =/= 0 of
                                    true ->
                                        {S4, 1};
                                    false ->
                                        {S4, 128}
                                end,
                            {V9, V10};
                        false ->
                            {V11, V12} =
                                case V7 bsr 51 =/= 0 of
                                    true ->
                                        {S4, 512};
                                    false ->
                                        {S4, 256}
                                end,
                            {V11, V12}
                    end,
                {V13, V14};
            false ->
                {V23, V24} =
                    case V8 =:= 0 of
                        true ->
                            {V19, V20} =
                                case V7 =:= 0 of
                                    true ->
                                        {V15, V16} =
                                            case V6 =/= 0 of
                                                true ->
                                                    {S4, 8};
                                                false ->
                                                    {S4, 16}
                                            end,
                                        {V15, V16};
                                    false ->
                                        {V17, V18} =
                                            case V6 =/= 0 of
                                                true ->
                                                    {S4, 4};
                                                false ->
                                                    {S4, 32}
                                            end,
                                        {V17, V18}
                                end,
                            {V19, V20};
                        false ->
                            {V21, V22} =
                                case V6 =/= 0 of
                                    true ->
                                        {S4, 2};
                                    false ->
                                        {S4, 64}
                                end,
                            {V21, V22}
                    end,
                {V23, V24}
        end,
    {V28} =
        case F_rd =/= 0 of
            true ->
                S27 = wt_gpr(F_rd, V26 band 18446744073709551615, V25),
                {S27};
            false ->
                {V25}
        end,
    {ok, V28}.
i130_fcvt_w_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 32, 1),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 32)) band 31 bsl 0)},
    V14 = sext(V12, 32),
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V14 band 18446744073709551615, S13),
                {S15};
            false ->
                {S13}
        end,
    {ok, V16}.
i131_fcvt_w_d(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 32, 1),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 32)) band 31 bsl 0)},
    V14 = sext(V12, 32),
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V14 band 18446744073709551615, S13),
                {S15};
            false ->
                {S13}
        end,
    {ok, V16}.
i132_fcvt_d_w(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = 0 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 32),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i133_fcvt_d_w(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 32),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i134_fcvt_d_w(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 32),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i135_fcvt_wu_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 32, 0),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 32)) band 31 bsl 0)},
    V14 = sext(V12, 32),
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V14 band 18446744073709551615, S13),
                {S15};
            false ->
                {S13}
        end,
    {ok, V16}.
i136_fcvt_wu_d(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 32, 0),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 32)) band 31 bsl 0)},
    V14 = sext(V12, 32),
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V14 band 18446744073709551615, S13),
                {S15};
            false ->
                {S13}
        end,
    {ok, V16}.
i137_fcvt_d_wu(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = 0 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 band 4294967295,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i138_fcvt_d_wu(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 band 4294967295,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i139_fcvt_d_wu(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 band 4294967295,
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i140_fmv_x_w(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    V6 = sext(V5, 32),
    {V8} =
        case F_rd =/= 0 of
            true ->
                S7 = wt_gpr(F_rd, V6 band 18446744073709551615, S4),
                {S7};
            false ->
                {S4}
        end,
    {ok, V8}.
i141_fmv_w_x(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    S7 = wt_freg(F_rd, 18446744069414584320 bor V6 band 4294967295, V5),
    {ok, S7}.
i142_fcvt_s_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:convert(riscv, 64, 32, V6, V11),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 32)) band 31 bsl 0)},
    S14 = wt_freg(F_rd, 18446744069414584320 bor V12 band 4294967295, S13),
    {ok, S14}.
i143_fcvt_s_d(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:convert(riscv, 64, 32, V6, V11),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 32)) band 31 bsl 0)},
    S14 = wt_freg(F_rd, 18446744069414584320 bor V12 band 4294967295, S13),
    {ok, S14}.
i144_fcvt_d_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = 0 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:convert(riscv, 32, 64, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i145_fcvt_d_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:convert(riscv, 32, 64, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i146_fcvt_d_s(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:convert(riscv, 32, 64, V7, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i147_mret(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    S5 = S4#s{npc = S4#s.mepc band 18446744073709551615},
    S6 = S5#s{privilege = (S5#s.mstatus bsr 11) band 3 band 3},
    S7 =
        S6#s{mstatus =
                 S6#s.mstatus band 18446744073709551607
                 bor
                 ((S6#s.mstatus bsr 7) band 1 band 1 bsl 3)},
    S8 =
        S7#s{mstatus =
                 S7#s.mstatus band 18446744073709551487 bor (1 band 1 bsl 7)},
    S9 =
        S8#s{mstatus =
                 S8#s.mstatus band 18446744073709545471 bor (0 band 3 bsl 11)},
    {ok, S9}.
i148_sret(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    S5 = S4#s{npc = S4#s.sepc band 18446744073709551615},
    S6 = S5#s{privilege = (S5#s.mstatus bsr 8) band 1 band 3},
    S7 =
        S6#s{mstatus =
                 S6#s.mstatus band 18446744073709551613
                 bor
                 ((S6#s.mstatus bsr 5) band 1 band 1 bsl 1)},
    S8 =
        S7#s{mstatus =
                 S7#s.mstatus band 18446744073709551583 bor (1 band 1 bsl 5)},
    S9 =
        S8#s{mstatus =
                 S8#s.mstatus band 18446744073709551359 bor (0 band 1 bsl 8)},
    {ok, S9}.
i149_wfi(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {ok, S4}.
i150_sfence_vma(F_rs2, F_rs1, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {ok, S4}.
i151_ld(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd64(V8, V6),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V9 band 18446744073709551615, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i152_lwu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    {V9, S10} = rd32(V8, V6),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V9 band 18446744073709551615, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i153_sd(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 18446744073709551615},
    S4 = S3#s{cycle = S3#s.retired band 18446744073709551615},
    S5 = S4#s{time = S4#s.retired band 18446744073709551615},
    S6 = S5#s{retired = (S5#s.retired + 1) band 18446744073709551615},
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {S6, 0};
            false ->
                {S6, rt_gpr(F_rs2, S6)}
        end,
    {V9, V10} =
        case F_rs1 =:= 0 of
            true ->
                {V7, 0};
            false ->
                {V7, rt_gpr(F_rs1, V7)}
        end,
    V11 = V10 + V2,
    S12 = wr64(V11, V8, V9),
    {ok, S12}.
i154_slli(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = V6 bsl F_shamt,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V7 band 18446744073709551615, V5),
                {S8};
            false ->
                {V5}
        end,
    {ok, V9}.
i155_srli(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = V6 bsr F_shamt,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V7 band 18446744073709551615, V5),
                {S8};
            false ->
                {V5}
        end,
    {ok, V9}.
i156_srai(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 64) bsr F_shamt,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V7 band 18446744073709551615, V5),
                {S8};
            false ->
                {V5}
        end,
    {ok, V9}.
i157_addiw(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = V7 + V1,
    V9 = sext(V8, 32),
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 18446744073709551615, V6),
                {S10};
            false ->
                {V6}
        end,
    {ok, V11}.
i158_slliw(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = V6 band 4294967295 bsl F_shamt,
    V8 = sext(V7, 32),
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V5),
                {S9};
            false ->
                {V5}
        end,
    {ok, V10}.
i159_srliw(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = V6 band 4294967295 bsr F_shamt,
    V8 = sext(V7, 32),
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V5),
                {S9};
            false ->
                {V5}
        end,
    {ok, V10}.
i160_sraiw(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 32) bsr F_shamt,
    V8 = sext(V7, 32),
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V8 band 18446744073709551615, V5),
                {S9};
            false ->
                {V5}
        end,
    {ok, V10}.
i161_addw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 + V8,
    V10 = sext(V9, 32),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i162_subw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 - V8,
    V10 = sext(V9, 32),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i163_sllw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 band 4294967295 bsl V8 band 31,
    V10 = sext(V9, 32),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i164_srlw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 band 4294967295 bsr V8 band 31,
    V10 = sext(V9, 32),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i165_sraw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = sext(V6, 32) bsr V8 band 31,
    V10 = sext(V9, 32),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i166_mulw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, V8} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V9 = V6 * V8,
    V10 = sext(V9, 32),
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 18446744073709551615, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i167_divw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 32),
    {V8, V9} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V10 = sext(V9, 32),
    {V11, V12} =
        case V10 =:= 0 of
            true ->
                {V8, -1};
            false ->
                {V8, V7 div V10}
        end,
    V13 = sext(V12, 32),
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V13 band 18446744073709551615, V11),
                {S14};
            false ->
                {V11}
        end,
    {ok, V15}.
i168_divuw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = V6 band 4294967295,
    {V8, V9} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V10 = V9 band 4294967295,
    {V11, V12} =
        case V10 =:= 0 of
            true ->
                {V8, -1};
            false ->
                {V8, V7 div V10}
        end,
    V13 = sext(V12, 32),
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V13 band 18446744073709551615, V11),
                {S14};
            false ->
                {V11}
        end,
    {ok, V15}.
i169_remw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 32),
    {V8, V9} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V10 = sext(V9, 32),
    {V11, V12} =
        case V10 =:= 0 of
            true ->
                {V8, V7};
            false ->
                {V8, V7 rem V10}
        end,
    V13 = sext(V12, 32),
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V13 band 18446744073709551615, V11),
                {S14};
            false ->
                {V11}
        end,
    {ok, V15}.
i170_remuw(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = V6 band 4294967295,
    {V8, V9} =
        case F_rs2 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs2, V5)}
        end,
    V10 = V9 band 4294967295,
    {V11, V12} =
        case V10 =:= 0 of
            true ->
                {V8, V7};
            false ->
                {V8, V7 rem V10}
        end,
    V13 = sext(V12, 32),
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V13 band 18446744073709551615, V11),
                {S14};
            false ->
                {V11}
        end,
    {ok, V15}.
i171_lr_d(F_aqrl, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V7 band 18446744073709551615, S8),
                {S9};
            false ->
                {S8}
        end,
    S11 = V10#s{reservation_set = V6 band 18446744073709551615},
    S12 = S11#s{reserved = 1 band 1},
    {ok, S12}.
i172_sc_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V14} =
        case
            V5#s.reserved =:= 1
            andalso
            V5#s.reservation_set =:= V6
        of
            true ->
                {V7, V8} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V5, 0};
                        false ->
                            {V5, rt_gpr(F_rs2, V5)}
                    end,
                S9 = wr64(V6, V8, V7),
                {V11} =
                    case F_rd =/= 0 of
                        true ->
                            S10 = wt_gpr(F_rd, 0, S9),
                            {S10};
                        false ->
                            {S9}
                    end,
                {V11};
            false ->
                {V13} =
                    case F_rd =/= 0 of
                        true ->
                            S12 = wt_gpr(F_rd, 1, V5),
                            {S12};
                        false ->
                            {V5}
                    end,
                {V13}
        end,
    S15 = V14#s{reserved = 0 band 1},
    {ok, S15}.
i173_amoswap_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr64(V6, V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 18446744073709551615, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i174_amoadd_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr64(V6, V7 + V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 18446744073709551615, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i175_amoxor_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr64(V6, V7 bxor V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 18446744073709551615, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i176_amoand_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr64(V6, V7 band V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 18446744073709551615, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i177_amoor_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    S11 = wr64(V6, V7 bor V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 18446744073709551615, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i178_amomin_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case sext(V7, 64) < sext(V10, 64) of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr64(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 18446744073709551615, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i179_amomax_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case sext(V7, 64) > sext(V10, 64) of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr64(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 18446744073709551615, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i180_amominu_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case V7 < V10 of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr64(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 18446744073709551615, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i181_amomaxu_d(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd64(V6, V5),
    {V9, V10} =
        case F_rs2 =:= 0 of
            true ->
                {S8, 0};
            false ->
                {S8, rt_gpr(F_rs2, S8)}
        end,
    {V13, V14} =
        case V7 > V10 of
            true ->
                {V9, V7};
            false ->
                {V11, V12} =
                    case F_rs2 =:= 0 of
                        true ->
                            {V9, 0};
                        false ->
                            {V9, rt_gpr(F_rs2, V9)}
                    end,
                {V11, V12}
        end,
    S15 = wr64(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 18446744073709551615, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i182_fcvt_l_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 64, 1),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V13 band 18446744073709551615, S14),
                {S15};
            false ->
                {S14}
        end,
    {ok, V16}.
i183_fcvt_l_s(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 64, 1),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V13 band 18446744073709551615, S14),
                {S15};
            false ->
                {S14}
        end,
    {ok, V16}.
i184_fcvt_s_l(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 64),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 32, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 32)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, 18446744069414584320 bor V14 band 4294967295, S15),
    {ok, S16}.
i185_fcvt_s_l(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 64),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 32, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 32)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, 18446744069414584320 bor V14 band 4294967295, S15),
    {ok, S16}.
i186_fcvt_lu_s(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 64, 0),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V13 band 18446744073709551615, S14),
                {S15};
            false ->
                {S14}
        end,
    {ok, V16}.
i187_fcvt_lu_s(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case rt_freg(F_rs1, S5) bsr 32 =:= 4294967295 of
            true ->
                {S5, rt_freg(F_rs1, S5) band 4294967295};
            false ->
                {S5, 2143289344}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:to_int_flags(riscv, 32, V7, 0, V12, 64, 0),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    {V16} =
        case F_rd =/= 0 of
            true ->
                S15 = wt_gpr(F_rd, V13 band 18446744073709551615, S14),
                {S15};
            false ->
                {S14}
        end,
    {ok, V16}.
i188_fcvt_s_lu(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:from_int(riscv, 32, V7, 0, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, 18446744069414584320 bor V13 band 4294967295, S14),
    {ok, S15}.
i189_fcvt_s_lu(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:from_int(riscv, 32, V7, 0, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 32)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, 18446744069414584320 bor V13 band 4294967295, S14),
    {ok, S15}.
i190_fcvt_l_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 64, 1),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 64)) band 31 bsl 0)},
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V12 band 18446744073709551615, S13),
                {S14};
            false ->
                {S13}
        end,
    {ok, V15}.
i191_fcvt_l_d(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 64, 1),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 64)) band 31 bsl 0)},
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V12 band 18446744073709551615, S13),
                {S14};
            false ->
                {S13}
        end,
    {ok, V15}.
i192_fcvt_d_l(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 64),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i193_fcvt_d_l(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = sext(V7, 64),
    {V9} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V12, V13} =
        case V1 =:= 1 of
            true ->
                {V9, 3};
            false ->
                {V10, V11} =
                    case V1 =:= 3 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, V1}
                    end,
                {V10, V11}
        end,
    V14 = isa_float:from_int(riscv, 64, V8, 0, V13),
    S15 =
        V12#s{fcsr =
                  V12#s.fcsr band 224
                  bor
                  (((V12#s.fcsr bsr 0) band 31 bor (V14 bsr 64)) band 31 bsl 0)},
    S16 = wt_freg(F_rd, V14 band 18446744073709551615, S15),
    {ok, S16}.
i194_fcvt_lu_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 64, 0),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 64)) band 31 bsl 0)},
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V12 band 18446744073709551615, S13),
                {S14};
            false ->
                {S13}
        end,
    {ok, V15}.
i195_fcvt_lu_d(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    V6 = rt_freg(F_rs1, S5),
    {V7} =
        case V1 > 4 of
            true ->
                trap(2),
                {S5};
            false ->
                {S5}
        end,
    {V10, V11} =
        case V1 =:= 1 of
            true ->
                {V7, 3};
            false ->
                {V8, V9} =
                    case V1 =:= 3 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, V1}
                    end,
                {V8, V9}
        end,
    V12 = isa_float:to_int_flags(riscv, 64, V6, 0, V11, 64, 0),
    S13 =
        V10#s{fcsr =
                  V10#s.fcsr band 224
                  bor
                  (((V10#s.fcsr bsr 0) band 31 bor (V12 bsr 64)) band 31 bsl 0)},
    {V15} =
        case F_rd =/= 0 of
            true ->
                S14 = wt_gpr(F_rd, V12 band 18446744073709551615, S13),
                {S14};
            false ->
                {S13}
        end,
    {ok, V15}.
i196_fcvt_d_lu(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = (S#s.fcsr bsr 5) band 7 band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:from_int(riscv, 64, V7, 0, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i197_fcvt_d_lu(F_rs1, F_round_rm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    V1 = F_round_rm band 255,
    S2 = S#s{instret = S#s.retired band 18446744073709551615},
    S3 = S2#s{cycle = S2#s.retired band 18446744073709551615},
    S4 = S3#s{time = S3#s.retired band 18446744073709551615},
    S5 = S4#s{retired = (S4#s.retired + 1) band 18446744073709551615},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8} =
        case V1 > 4 of
            true ->
                trap(2),
                {V6};
            false ->
                {V6}
        end,
    {V11, V12} =
        case V1 =:= 1 of
            true ->
                {V8, 3};
            false ->
                {V9, V10} =
                    case V1 =:= 3 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, V1}
                    end,
                {V9, V10}
        end,
    V13 = isa_float:from_int(riscv, 64, V7, 0, V12),
    S14 =
        V11#s{fcsr =
                  V11#s.fcsr band 224
                  bor
                  (((V11#s.fcsr bsr 0) band 31 bor (V13 bsr 64)) band 31 bsl 0)},
    S15 = wt_freg(F_rd, V13 band 18446744073709551615, S14),
    {ok, S15}.
i198_fmv_x_d(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    V5 = rt_freg(F_rs1, S4),
    {V7} =
        case F_rd =/= 0 of
            true ->
                S6 = wt_gpr(F_rd, V5 band 18446744073709551615, S4),
                {S6};
            false ->
                {S4}
        end,
    {ok, V7}.
i199_fmv_d_x(F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 18446744073709551615},
    S1 = S#s{instret = S#s.retired band 18446744073709551615},
    S2 = S1#s{cycle = S1#s.retired band 18446744073709551615},
    S3 = S2#s{time = S2#s.retired band 18446744073709551615},
    S4 = S3#s{retired = (S3#s.retired + 1) band 18446744073709551615},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    S7 = wt_freg(F_rd, V6, V5),
    {ok, S7}.
rd8(A0, S) ->
    A = A0 band 18446744073709551615,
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
    A = A0 band 18446744073709551615,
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
