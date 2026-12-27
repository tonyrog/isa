%%% Generated from the riscv32 description by isa_sim_generate. Do not edit
-module(riscv32_sim).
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
    case exec(swap(code(PC, 4, S)), S#s{writes = []}) of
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
    <<(peek(A band 4294967295, S)),(code(A + 1, N - 1, S))/binary>>.
regs(S) ->
    [ 
     {R, reg(R, S)} ||
         R <-
             [pc, x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13,
              x14, x15, x16, x17, x18, x19, x20, x21, x22, x23, x24, x25, x26,
              x27, x28, x29, x30, x31, mstatus, mie, mtvec, mscratch, mepc,
              mcause, mtval, mip, sstatus, sie, stvec, sscratch, sepc, scause,
              stval, sip, satp, cycle, time, instret, privilege, retired,
              reservation_set, reserved]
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
    (S#s.mstatus bsr 8) band 1.
set(pc, V, S) ->
    S#s{pc = V band 4294967295};
set(x0, V, S) ->
    S#s{x0 = V band 4294967295};
set(x1, V, S) ->
    S#s{x1 = V band 4294967295};
set(x2, V, S) ->
    S#s{x2 = V band 4294967295};
set(x3, V, S) ->
    S#s{x3 = V band 4294967295};
set(x4, V, S) ->
    S#s{x4 = V band 4294967295};
set(x5, V, S) ->
    S#s{x5 = V band 4294967295};
set(x6, V, S) ->
    S#s{x6 = V band 4294967295};
set(x7, V, S) ->
    S#s{x7 = V band 4294967295};
set(x8, V, S) ->
    S#s{x8 = V band 4294967295};
set(x9, V, S) ->
    S#s{x9 = V band 4294967295};
set(x10, V, S) ->
    S#s{x10 = V band 4294967295};
set(x11, V, S) ->
    S#s{x11 = V band 4294967295};
set(x12, V, S) ->
    S#s{x12 = V band 4294967295};
set(x13, V, S) ->
    S#s{x13 = V band 4294967295};
set(x14, V, S) ->
    S#s{x14 = V band 4294967295};
set(x15, V, S) ->
    S#s{x15 = V band 4294967295};
set(x16, V, S) ->
    S#s{x16 = V band 4294967295};
set(x17, V, S) ->
    S#s{x17 = V band 4294967295};
set(x18, V, S) ->
    S#s{x18 = V band 4294967295};
set(x19, V, S) ->
    S#s{x19 = V band 4294967295};
set(x20, V, S) ->
    S#s{x20 = V band 4294967295};
set(x21, V, S) ->
    S#s{x21 = V band 4294967295};
set(x22, V, S) ->
    S#s{x22 = V band 4294967295};
set(x23, V, S) ->
    S#s{x23 = V band 4294967295};
set(x24, V, S) ->
    S#s{x24 = V band 4294967295};
set(x25, V, S) ->
    S#s{x25 = V band 4294967295};
set(x26, V, S) ->
    S#s{x26 = V band 4294967295};
set(x27, V, S) ->
    S#s{x27 = V band 4294967295};
set(x28, V, S) ->
    S#s{x28 = V band 4294967295};
set(x29, V, S) ->
    S#s{x29 = V band 4294967295};
set(x30, V, S) ->
    S#s{x30 = V band 4294967295};
set(x31, V, S) ->
    S#s{x31 = V band 4294967295};
set(mstatus, V, S) ->
    S#s{mstatus = V band 4294967295};
set(mie, V, S) ->
    S#s{mie = V band 4294967295};
set(mtvec, V, S) ->
    S#s{mtvec = V band 4294967295};
set(mscratch, V, S) ->
    S#s{mscratch = V band 4294967295};
set(mepc, V, S) ->
    S#s{mepc = V band 4294967295};
set(mcause, V, S) ->
    S#s{mcause = V band 4294967295};
set(mtval, V, S) ->
    S#s{mtval = V band 4294967295};
set(mip, V, S) ->
    S#s{mip = V band 4294967295};
set(sstatus, V, S) ->
    S#s{sstatus = V band 4294967295};
set(sie, V, S) ->
    S#s{sie = V band 4294967295};
set(stvec, V, S) ->
    S#s{stvec = V band 4294967295};
set(sscratch, V, S) ->
    S#s{sscratch = V band 4294967295};
set(sepc, V, S) ->
    S#s{sepc = V band 4294967295};
set(scause, V, S) ->
    S#s{scause = V band 4294967295};
set(stval, V, S) ->
    S#s{stval = V band 4294967295};
set(sip, V, S) ->
    S#s{sip = V band 4294967295};
set(satp, V, S) ->
    S#s{satp = V band 4294967295};
set(cycle, V, S) ->
    S#s{cycle = V band 4294967295};
set(time, V, S) ->
    S#s{time = V band 4294967295};
set(instret, V, S) ->
    S#s{instret = V band 4294967295};
set(privilege, V, S) ->
    S#s{privilege = V band 3};
set(retired, V, S) ->
    S#s{retired = V band 4294967295};
set(reservation_set, V, S) ->
    S#s{reservation_set = V band 4294967295};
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
    S#s{mstatus = S#s.mstatus band bnot (1 bsl 8) bor (V band 1 bsl 8)}.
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
wt_csr(256, V, S) ->
    S#s{sstatus = V band 4294967295};
wt_csr(260, V, S) ->
    S#s{sie = V band 4294967295};
wt_csr(261, V, S) ->
    S#s{stvec = V band 4294967295};
wt_csr(320, V, S) ->
    S#s{sscratch = V band 4294967295};
wt_csr(321, V, S) ->
    S#s{sepc = V band 4294967295};
wt_csr(322, V, S) ->
    S#s{scause = V band 4294967295};
wt_csr(323, V, S) ->
    S#s{stval = V band 4294967295};
wt_csr(324, V, S) ->
    S#s{sip = V band 4294967295};
wt_csr(384, V, S) ->
    S#s{satp = V band 4294967295};
wt_csr(768, V, S) ->
    S#s{mstatus = V band 4294967295};
wt_csr(772, V, S) ->
    S#s{mie = V band 4294967295};
wt_csr(773, V, S) ->
    S#s{mtvec = V band 4294967295};
wt_csr(832, V, S) ->
    S#s{mscratch = V band 4294967295};
wt_csr(833, V, S) ->
    S#s{mepc = V band 4294967295};
wt_csr(834, V, S) ->
    S#s{mcause = V band 4294967295};
wt_csr(835, V, S) ->
    S#s{mtval = V band 4294967295};
wt_csr(836, V, S) ->
    S#s{mip = V band 4294967295};
wt_csr(3072, V, S) ->
    S#s{cycle = V band 4294967295};
wt_csr(3073, V, S) ->
    S#s{time = V band 4294967295};
wt_csr(3074, V, S) ->
    S#s{instret = V band 4294967295};
wt_csr(_, _, S) ->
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
    S#s{x0 = V band 4294967295};
wt_gpr(1, V, S) ->
    S#s{x1 = V band 4294967295};
wt_gpr(2, V, S) ->
    S#s{x2 = V band 4294967295};
wt_gpr(3, V, S) ->
    S#s{x3 = V band 4294967295};
wt_gpr(4, V, S) ->
    S#s{x4 = V band 4294967295};
wt_gpr(5, V, S) ->
    S#s{x5 = V band 4294967295};
wt_gpr(6, V, S) ->
    S#s{x6 = V band 4294967295};
wt_gpr(7, V, S) ->
    S#s{x7 = V band 4294967295};
wt_gpr(8, V, S) ->
    S#s{x8 = V band 4294967295};
wt_gpr(9, V, S) ->
    S#s{x9 = V band 4294967295};
wt_gpr(10, V, S) ->
    S#s{x10 = V band 4294967295};
wt_gpr(11, V, S) ->
    S#s{x11 = V band 4294967295};
wt_gpr(12, V, S) ->
    S#s{x12 = V band 4294967295};
wt_gpr(13, V, S) ->
    S#s{x13 = V band 4294967295};
wt_gpr(14, V, S) ->
    S#s{x14 = V band 4294967295};
wt_gpr(15, V, S) ->
    S#s{x15 = V band 4294967295};
wt_gpr(16, V, S) ->
    S#s{x16 = V band 4294967295};
wt_gpr(17, V, S) ->
    S#s{x17 = V band 4294967295};
wt_gpr(18, V, S) ->
    S#s{x18 = V band 4294967295};
wt_gpr(19, V, S) ->
    S#s{x19 = V band 4294967295};
wt_gpr(20, V, S) ->
    S#s{x20 = V band 4294967295};
wt_gpr(21, V, S) ->
    S#s{x21 = V band 4294967295};
wt_gpr(22, V, S) ->
    S#s{x22 = V band 4294967295};
wt_gpr(23, V, S) ->
    S#s{x23 = V band 4294967295};
wt_gpr(24, V, S) ->
    S#s{x24 = V band 4294967295};
wt_gpr(25, V, S) ->
    S#s{x25 = V band 4294967295};
wt_gpr(26, V, S) ->
    S#s{x26 = V band 4294967295};
wt_gpr(27, V, S) ->
    S#s{x27 = V band 4294967295};
wt_gpr(28, V, S) ->
    S#s{x28 = V band 4294967295};
wt_gpr(29, V, S) ->
    S#s{x29 = V band 4294967295};
wt_gpr(30, V, S) ->
    S#s{x30 = V band 4294967295};
wt_gpr(31, V, S) ->
    S#s{x31 = V band 4294967295};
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
exec(<<0:7,F_shamt:5,F_rs1:5,1:3,F_rd:5,19:7,_/binary>>, S0) ->
    i25_slli(F_shamt, F_rs1, F_rd, S0);
exec(<<0:7,F_shamt:5,F_rs1:5,5:3,F_rd:5,19:7,_/binary>>, S0) ->
    i26_srli(F_shamt, F_rs1, F_rd, S0);
exec(<<32:7,F_shamt:5,F_rs1:5,5:3,F_rd:5,19:7,_/binary>>, S0) ->
    i27_srai(F_shamt, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7,_/binary>>, S0) ->
    i28_add(F_rs2, F_rs1, F_rd, S0);
exec(<<32:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7,_/binary>>, S0) ->
    i29_sub(F_rs2, F_rs1, F_rd, S0);
exec(<<0:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,51:7,_/binary>>, S0) ->
    i30_sll(F_rs2, F_rs1, F_rd, S0);
exec(B, S) ->
    exec_2(B, S).
exec_2(<<0:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,51:7,_/binary>>, S0) ->
    i31_slt(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,3:3,F_rd:5,51:7,_/binary>>, S0) ->
    i32_sltu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,51:7,_/binary>>, S0) ->
    i33_xor(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7,_/binary>>, S0) ->
    i34_srl(F_rs2, F_rs1, F_rd, S0);
exec_2(<<32:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7,_/binary>>, S0) ->
    i35_sra(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,51:7,_/binary>>, S0) ->
    i36_or(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,51:7,_/binary>>, S0) ->
    i37_and(F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:4,F_pred:4,F_succ:4,0:5,0:3,0:5,15:7,_/binary>>, S0) ->
    i38_fence(F_pred, F_succ, S0);
exec_2(<<0:12,0:5,1:3,0:5,15:7,_/binary>>, S0) ->
    i39_fence_i(S0);
exec_2(<<0:12,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i40_ecall(S0);
exec_2(<<1:12,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i41_ebreak(S0);
exec_2(<<F_csr:12,F_rs1:5,1:3,F_rd:5,115:7,_/binary>>, S0) ->
    i42_csrrw(F_csr, F_rs1, F_rd, S0);
exec_2(<<F_csr:12,F_rs1:5,2:3,F_rd:5,115:7,_/binary>>, S0) ->
    i43_csrrs(F_csr, F_rs1, F_rd, S0);
exec_2(<<F_csr:12,F_rs1:5,3:3,F_rd:5,115:7,_/binary>>, S0) ->
    i44_csrrc(F_csr, F_rs1, F_rd, S0);
exec_2(<<F_csr:12,F_uimm:5,5:3,F_rd:5,115:7,_/binary>>, S0) ->
    i45_csrrwi(F_csr, F_uimm, F_rd, S0);
exec_2(<<F_csr:12,F_uimm:5,6:3,F_rd:5,115:7,_/binary>>, S0) ->
    i46_csrrsi(F_csr, F_uimm, F_rd, S0);
exec_2(<<F_csr:12,F_uimm:5,7:3,F_rd:5,115:7,_/binary>>, S0) ->
    i47_csrrci(F_csr, F_uimm, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7,_/binary>>, S0) ->
    i48_mul(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,51:7,_/binary>>, S0) ->
    i49_mulh(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,51:7,_/binary>>, S0) ->
    i50_mulhsu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,3:3,F_rd:5,51:7,_/binary>>, S0) ->
    i51_mulhu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,51:7,_/binary>>, S0) ->
    i52_div(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7,_/binary>>, S0) ->
    i53_divu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,51:7,_/binary>>, S0) ->
    i54_rem(F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,51:7,_/binary>>, S0) ->
    i55_remu(F_rs2, F_rs1, F_rd, S0);
exec_2(<<2:5,F_aqrl:2,0:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i56_lr_w(F_aqrl, F_rs1, F_rd, S0);
exec_2(<<3:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i57_sc_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<1:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i58_amoswap_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<0:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i59_amoadd_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(<<4:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i60_amoxor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_2(B, S) ->
    exec_3(B, S).
exec_3(<<12:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i61_amoand_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<8:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i62_amoor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<16:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i63_amomin_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<20:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i64_amomax_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<24:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i65_amominu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<28:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7,_/binary>>, S0) ->
    i66_amomaxu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0);
exec_3(<<24:7,2:5,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i67_mret(S0);
exec_3(<<8:7,2:5,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i68_sret(S0);
exec_3(<<8:7,5:5,0:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i69_wfi(S0);
exec_3(<<9:7,F_rs2:5,F_rs1:5,0:3,0:5,115:7,_/binary>>, S0) ->
    i70_sfence_vma(F_rs2, F_rs1, S0);
exec_3(B, S) ->
    illegal.
i1_lui(F_imm_31_12, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    V5 = F_imm_31_12 bsl 12,
    {V7} =
        case F_rd =/= 0 of
            true ->
                S6 = wt_gpr(F_rd, V5 band 4294967295, S4),
                {S6};
            false ->
                {S4}
        end,
    {ok, V7}.
i2_auipc(F_imm_31_12, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    V5 = S4#s.pc + (F_imm_31_12 bsl 12),
    {V7} =
        case F_rd =/= 0 of
            true ->
                S6 = wt_gpr(F_rd, V5 band 4294967295, S4),
                {S6};
            false ->
                {S4}
        end,
    {ok, V7}.
i3_jal(F_imm_20, F_imm_10_1, F_imm_11, F_imm_19_12, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_20 bsl 20 bor (F_imm_19_12 bsl 12) bor (F_imm_11 bsl 11)
        bor
        (F_imm_10_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 21)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
    V7 = S6#s.pc + 4,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V7 band 4294967295, S6),
                {S8};
            false ->
                {S6}
        end,
    S10 = V9#s{npc = V2 band 4294967295},
    {ok, S10}.
i4_jalr(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    V8 = (V7 + V1) band 4294967294,
    V9 = V6#s.pc + 4,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 4294967295, V6),
                {S10};
            false ->
                {V6}
        end,
    S12 = V11#s{npc = V8 band 4294967295},
    {ok, S12}.
i5_beq(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
                S11 = V9#s{npc = V2 band 4294967295},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i6_bne(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
                S11 = V9#s{npc = V2 band 4294967295},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i7_blt(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
        case sext(V8, 32) < sext(V10, 32) of
            true ->
                S11 = V9#s{npc = V2 band 4294967295},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i8_bge(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
        case sext(V8, 32) >= sext(V10, 32) of
            true ->
                S11 = V9#s{npc = V2 band 4294967295},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i9_bltu(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
                S11 = V9#s{npc = V2 band 4294967295},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i10_bgeu(F_imm_12, F_imm_10_5, F_rs2, F_rs1, F_imm_4_1, F_imm_11, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 =
        F_imm_12 bsl 12 bor (F_imm_11 bsl 11) bor (F_imm_10_5 bsl 5)
        bor
        (F_imm_4_1 bsl 1),
    V2 = (S#s.pc + sext(V1, 13)) band 4294967295,
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
                S11 = V9#s{npc = V2 band 4294967295},
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i11_lb(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S12 = wt_gpr(F_rd, V11 band 4294967295, S10),
                {S12};
            false ->
                {S10}
        end,
    {ok, V13}.
i12_lh(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S12 = wt_gpr(F_rd, V11 band 4294967295, S10),
                {S12};
            false ->
                {S10}
        end,
    {ok, V13}.
i13_lw(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S11 = wt_gpr(F_rd, V9 band 4294967295, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i14_lbu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S11 = wt_gpr(F_rd, V9 band 4294967295, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i15_lhu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S11 = wt_gpr(F_rd, V9 band 4294967295, S10),
                {S11};
            false ->
                {S10}
        end,
    {ok, V12}.
i16_sb(F_imm_11_5, F_rs2, F_rs1, F_imm_4_0, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = F_imm_11_5 bsl 5 bor F_imm_4_0,
    V2 = sext(sext(V1, 12), 32),
    S3 = S#s{instret = S#s.retired band 4294967295},
    S4 = S3#s{cycle = S3#s.retired band 4294967295},
    S5 = S4#s{time = S4#s.retired band 4294967295},
    S6 = S5#s{retired = (S5#s.retired + 1) band 4294967295},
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
    S12 = wr32(V9, V11, V10),
    {ok, S12}.
i19_addi(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S9 = wt_gpr(F_rd, V8 band 4294967295, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i20_slti(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8, V9} =
        case sext(V7, 32) < sext(V1, 32) of
            true ->
                {V6, 1};
            false ->
                {V6, 0}
        end,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 4294967295, V8),
                {S10};
            false ->
                {V8}
        end,
    {ok, V11}.
i21_sltiu(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
    {V6, V7} =
        case F_rs1 =:= 0 of
            true ->
                {S5, 0};
            false ->
                {S5, rt_gpr(F_rs1, S5)}
        end,
    {V8, V9} =
        case V7 < V1 band 4294967295 of
            true ->
                {V6, 1};
            false ->
                {V6, 0}
        end,
    {V11} =
        case F_rd =/= 0 of
            true ->
                S10 = wt_gpr(F_rd, V9 band 4294967295, V8),
                {S10};
            false ->
                {V8}
        end,
    {ok, V11}.
i22_xori(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S9 = wt_gpr(F_rd, V8 band 4294967295, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i23_ori(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S9 = wt_gpr(F_rd, V8 band 4294967295, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i24_andi(F_imm_11_0, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    V1 = sext(sext(F_imm_11_0, 12), 32),
    S2 = S#s{instret = S#s.retired band 4294967295},
    S3 = S2#s{cycle = S2#s.retired band 4294967295},
    S4 = S3#s{time = S3#s.retired band 4294967295},
    S5 = S4#s{retired = (S4#s.retired + 1) band 4294967295},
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
                S9 = wt_gpr(F_rd, V8 band 4294967295, V6),
                {S9};
            false ->
                {V6}
        end,
    {ok, V10}.
i25_slli(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S8 = wt_gpr(F_rd, V7 band 4294967295, V5),
                {S8};
            false ->
                {V5}
        end,
    {ok, V9}.
i26_srli(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S8 = wt_gpr(F_rd, V7 band 4294967295, V5),
                {S8};
            false ->
                {V5}
        end,
    {ok, V9}.
i27_srai(F_shamt, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    V7 = sext(V6, 32) bsr F_shamt,
    {V9} =
        case F_rd =/= 0 of
            true ->
                S8 = wt_gpr(F_rd, V7 band 4294967295, V5),
                {S8};
            false ->
                {V5}
        end,
    {ok, V9}.
i28_add(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V9 band 4294967295, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i29_sub(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V9 band 4294967295, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i30_sll(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {V5, V6} =
        case F_rs2 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs2, S4)}
        end,
    V7 = V6 band 31,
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
                S11 = wt_gpr(F_rd, V10 band 4294967295, V8),
                {S11};
            false ->
                {V8}
        end,
    {ok, V12}.
i31_slt(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
        case sext(V6, 32) < sext(V8, 32) of
            true ->
                {V7, 1};
            false ->
                {V7, 0}
        end,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 4294967295, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i32_sltu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S11 = wt_gpr(F_rd, V10 band 4294967295, V9),
                {S11};
            false ->
                {V9}
        end,
    {ok, V12}.
i33_xor(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V9 band 4294967295, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i34_srl(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {V5, V6} =
        case F_rs2 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs2, S4)}
        end,
    V7 = V6 band 31,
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
                S11 = wt_gpr(F_rd, V10 band 4294967295, V8),
                {S11};
            false ->
                {V8}
        end,
    {ok, V12}.
i35_sra(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {V5, V6} =
        case F_rs2 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs2, S4)}
        end,
    V7 = V6 band 31,
    {V8, V9} =
        case F_rs1 =:= 0 of
            true ->
                {V5, 0};
            false ->
                {V5, rt_gpr(F_rs1, V5)}
        end,
    V10 = sext(V9, 32) bsr V7,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 4294967295, V8),
                {S11};
            false ->
                {V8}
        end,
    {ok, V12}.
i36_or(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V9 band 4294967295, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i37_and(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V9 band 4294967295, V7),
                {S10};
            false ->
                {V7}
        end,
    {ok, V11}.
i38_fence(F_pred, F_succ, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {ok, S4}.
i39_fence_i(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {ok, S4}.
i40_ecall(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    V5 = 8 + S4#s.privilege,
    S6 = S4#s{mepc = S4#s.pc band 4294967295},
    S7 = S6#s{mcause = V5 band 4294967295},
    S8 = S7#s{mtval = 0 band 4294967295},
    S9 =
        S8#s{mstatus =
                 S8#s.mstatus band 4294961151
                 bor
                 (S8#s.privilege band 3 bsl 11)},
    S10 =
        S9#s{mstatus =
                 S9#s.mstatus band 4294967167
                 bor
                 ((S9#s.mstatus bsr 3) band 1 band 1 bsl 7)},
    S11 = S10#s{mstatus = S10#s.mstatus band 4294967287 bor (0 band 1 bsl 3)},
    S12 = S11#s{privilege = 3 band 3},
    S13 = S12#s{npc = S12#s.mtvec band 4294967292 band 4294967295},
    {ok, S13}.
i41_ebreak(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    V5 = S4#s.pc,
    S6 = S4#s{mepc = S4#s.pc band 4294967295},
    S7 = S6#s{mcause = 3 band 4294967295},
    S8 = S7#s{mtval = V5 band 4294967295},
    S9 =
        S8#s{mstatus =
                 S8#s.mstatus band 4294961151
                 bor
                 (S8#s.privilege band 3 bsl 11)},
    S10 =
        S9#s{mstatus =
                 S9#s.mstatus band 4294967167
                 bor
                 ((S9#s.mstatus bsr 3) band 1 band 1 bsl 7)},
    S11 = S10#s{mstatus = S10#s.mstatus band 4294967287 bor (0 band 1 bsl 3)},
    S12 = S11#s{privilege = 3 band 3},
    S13 = S12#s{npc = S12#s.mtvec band 4294967292 band 4294967295},
    {ok, S13}.
i42_csrrw(F_csr, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S9 = wt_gpr(F_rd, V5 band 4294967295, S8),
                {S9};
            false ->
                {S8}
        end,
    {ok, V10}.
i43_csrrs(F_csr, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V5 band 4294967295, V9),
                {S10};
            false ->
                {V9}
        end,
    {ok, V11}.
i44_csrrc(F_csr, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S10 = wt_gpr(F_rd, V5 band 4294967295, V9),
                {S10};
            false ->
                {V9}
        end,
    {ok, V11}.
i45_csrrwi(F_csr, F_uimm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    V5 = rt_csr(F_csr, S4),
    S6 = wt_csr(F_csr, F_uimm, S4),
    {V8} =
        case F_rd =/= 0 of
            true ->
                S7 = wt_gpr(F_rd, V5 band 4294967295, S6),
                {S7};
            false ->
                {S6}
        end,
    {ok, V8}.
i46_csrrsi(F_csr, F_uimm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S8 = wt_gpr(F_rd, V5 band 4294967295, V7),
                {S8};
            false ->
                {V7}
        end,
    {ok, V9}.
i47_csrrci(F_csr, F_uimm, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S8 = wt_gpr(F_rd, V5 band 4294967295, V7),
                {S8};
            false ->
                {V7}
        end,
    {ok, V9}.
i48_mul(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    V9 = sext(sext(V6, 32), 64) * sext(sext(V8, 32), 64),
    V10 = V9 band 4294967295,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 4294967295, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i49_mulh(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    V9 = sext(sext(V6, 32), 64) * sext(sext(V8, 32), 64),
    V10 = (V9 bsr 32) band 4294967295,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 4294967295, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i50_mulhsu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    V9 = sext(sext(V6, 32), 64) * (V8 band 18446744073709551615),
    V10 = (V9 bsr 32) band 4294967295,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 4294967295, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i51_mulhu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    V9 = V6 band 18446744073709551615 * (V8 band 18446744073709551615),
    V10 = (V9 bsr 32) band 4294967295,
    {V12} =
        case F_rd =/= 0 of
            true ->
                S11 = wt_gpr(F_rd, V10 band 4294967295, V7),
                {S11};
            false ->
                {V7}
        end,
    {ok, V12}.
i52_div(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    {V19} =
        case V10 =:= 0 of
            true ->
                {V12} =
                    case F_rd =/= 0 of
                        true ->
                            S11 = wt_gpr(F_rd, 4294967295, V8),
                            {S11};
                        false ->
                            {V8}
                    end,
                {V12};
            false ->
                {V18} =
                    case
                        V7 =:= -2147483648
                        andalso
                        V10 =:= -1
                    of
                        true ->
                            {V14} =
                                case F_rd =/= 0 of
                                    true ->
                                        S13 = wt_gpr(F_rd, 2147483648, V8),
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
                                                   V15 band 4294967295,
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
i53_divu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                            S9 = wt_gpr(F_rd, 4294967295, V7),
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
                            S12 = wt_gpr(F_rd, V11 band 4294967295, V7),
                            {S12};
                        false ->
                            {V7}
                    end,
                {V13}
        end,
    {ok, V14}.
i54_rem(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    {V19} =
        case V10 =:= 0 of
            true ->
                {V12} =
                    case F_rd =/= 0 of
                        true ->
                            S11 = wt_gpr(F_rd, V7 band 4294967295, V8),
                            {S11};
                        false ->
                            {V8}
                    end,
                {V12};
            false ->
                {V18} =
                    case
                        V7 =:= -2147483648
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
                                                   V15 band 4294967295,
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
i55_remu(F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                            S9 = wt_gpr(F_rd, V6 band 4294967295, V7),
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
                            S12 = wt_gpr(F_rd, V11 band 4294967295, V7),
                            {S12};
                        false ->
                            {V7}
                    end,
                {V13}
        end,
    {ok, V14}.
i56_lr_w(F_aqrl, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {V5, V6} =
        case F_rs1 =:= 0 of
            true ->
                {S4, 0};
            false ->
                {S4, rt_gpr(F_rs1, S4)}
        end,
    {V7, S8} = rd32(V6, V5),
    {V10} =
        case F_rd =/= 0 of
            true ->
                S9 = wt_gpr(F_rd, V7 band 4294967295, S8),
                {S9};
            false ->
                {S8}
        end,
    S11 = V10#s{reservation_set = V6 band 4294967295},
    S12 = S11#s{reserved = 1 band 1},
    {ok, S12}.
i57_sc_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
                S9 = wr32(V6, V8, V7),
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
i58_amoswap_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S11 = wr32(V6, V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 4294967295, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i59_amoadd_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S11 = wr32(V6, V7 + V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 4294967295, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i60_amoxor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S11 = wr32(V6, V7 bxor V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 4294967295, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i61_amoand_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S11 = wr32(V6, V7 band V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 4294967295, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i62_amoor_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S11 = wr32(V6, V7 bor V10, V9),
    {V13} =
        case F_rd =/= 0 of
            true ->
                S12 = wt_gpr(F_rd, V7 band 4294967295, S11),
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i63_amomin_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S15 = wr32(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 4294967295, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i64_amomax_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S15 = wr32(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 4294967295, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i65_amominu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S15 = wr32(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 4294967295, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i66_amomaxu_w(F_aqrl, F_rs2, F_rs1, F_rd, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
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
    S15 = wr32(V6, V14, V13),
    {V17} =
        case F_rd =/= 0 of
            true ->
                S16 = wt_gpr(F_rd, V7 band 4294967295, S15),
                {S16};
            false ->
                {S15}
        end,
    {ok, V17}.
i67_mret(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    S5 = S4#s{npc = S4#s.mepc band 4294967295},
    S6 = S5#s{privilege = (S5#s.mstatus bsr 11) band 3 band 3},
    S7 =
        S6#s{mstatus =
                 S6#s.mstatus band 4294967287
                 bor
                 ((S6#s.mstatus bsr 7) band 1 band 1 bsl 3)},
    S8 = S7#s{mstatus = S7#s.mstatus band 4294967167 bor (1 band 1 bsl 7)},
    S9 = S8#s{mstatus = S8#s.mstatus band 4294961151 bor (0 band 3 bsl 11)},
    {ok, S9}.
i68_sret(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    S5 = S4#s{npc = S4#s.sepc band 4294967295},
    S6 = S5#s{privilege = (S5#s.mstatus bsr 8) band 1 band 3},
    S7 =
        S6#s{mstatus =
                 S6#s.mstatus band 4294967293
                 bor
                 ((S6#s.mstatus bsr 5) band 1 band 1 bsl 1)},
    S8 = S7#s{mstatus = S7#s.mstatus band 4294967263 bor (1 band 1 bsl 5)},
    S9 = S8#s{mstatus = S8#s.mstatus band 4294967039 bor (0 band 1 bsl 8)},
    {ok, S9}.
i69_wfi(S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {ok, S4}.
i70_sfence_vma(F_rs2, F_rs1, S0) ->
    S = S0#s{npc = (S0#s.pc + 4) band 4294967295},
    S1 = S#s{instret = S#s.retired band 4294967295},
    S2 = S1#s{cycle = S1#s.retired band 4294967295},
    S3 = S2#s{time = S2#s.retired band 4294967295},
    S4 = S3#s{retired = (S3#s.retired + 1) band 4294967295},
    {ok, S4}.
rd8(A0, S) ->
    A = A0 band 4294967295,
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
    A = A0 band 4294967295,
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
