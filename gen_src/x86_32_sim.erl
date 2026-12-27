%%% Generated from the x86_32 description by isa_sim_generate. Do not edit
%% line 907 not here: no_sem
%% line 914 not here: no_sem
%% line 920 not here: no_sem
%% line 926 not here: no_sem
%% line 932 not here: no_sem
%% line 936 not here: no_sem
%% line 941 not here: no_sem
%% line 997 not here: no_sem
%% line 1003 not here: no_sem
%% line 1009 not here: no_sem
%% line 1015 not here: no_sem
%% line 1021 not here: no_sem
%% line 1027 not here: no_sem
%% line 1033 not here: no_sem
%% line 1039 not here: no_sem
%% line 1045 not here: no_sem
%% line 1051 not here: no_sem
%% line 1057 not here: no_sem
%% line 1063 not here: no_sem
%% line 1069 not here: no_sem
%% line 1075 not here: no_sem
%% line 1079 not here: no_sem
%% line 1083 not here: no_sem
%% line 1087 not here: no_sem
%% line 1091 not here: no_sem
%% line 1095 not here: no_sem
%% line 1099 not here: no_sem
%% line 1103 not here: no_sem
%% line 1129 not here: no_sem
%% line 1135 not here: no_sem
%% line 1141 not here: no_sem
%% line 1147 not here: no_sem
-module(x86_32_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{eax = 0,
           ecx = 0,
           edx = 0,
           ebx = 0,
           esp = 0,
           ebp = 0,
           esi = 0,
           edi = 0,
           es = 0,
           cs = 0,
           ss = 0,
           ds = 0,
           pc = 0,
           eflags = 0,
           fs = 0,
           gs = 0,
           fs_base = 0,
           gs_base = 0,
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
    <<(peek(A band 4294967295, S)),(code(A + 1, N - 1, S))/binary>>.
regs(S) ->
    [ 
     {R, reg(R, S)} ||
         R <-
             [eax, ecx, edx, ebx, esp, ebp, esi, edi, es, cs, ss, ds, pc,
              eflags, fs, gs, fs_base, gs_base]
    ].
reg(eax, S) ->
    S#s.eax;
reg(ecx, S) ->
    S#s.ecx;
reg(edx, S) ->
    S#s.edx;
reg(ebx, S) ->
    S#s.ebx;
reg(esp, S) ->
    S#s.esp;
reg(ebp, S) ->
    S#s.ebp;
reg(esi, S) ->
    S#s.esi;
reg(edi, S) ->
    S#s.edi;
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
reg(eflags, S) ->
    S#s.eflags;
reg(fs, S) ->
    S#s.fs;
reg(gs, S) ->
    S#s.gs;
reg(fs_base, S) ->
    S#s.fs_base;
reg(gs_base, S) ->
    S#s.gs_base;
reg('AF', S) ->
    (S#s.eflags bsr 4) band 1;
reg('CF', S) ->
    (S#s.eflags bsr 0) band 1;
reg('DF', S) ->
    (S#s.eflags bsr 10) band 1;
reg('IF', S) ->
    (S#s.eflags bsr 9) band 1;
reg('OF', S) ->
    (S#s.eflags bsr 11) band 1;
reg('PF', S) ->
    (S#s.eflags bsr 2) band 1;
reg('SF', S) ->
    (S#s.eflags bsr 7) band 1;
reg('TF', S) ->
    (S#s.eflags bsr 8) band 1;
reg('ZF', S) ->
    (S#s.eflags bsr 6) band 1;
reg(ah, S) ->
    (S#s.eax bsr 8) band 255;
reg(al, S) ->
    (S#s.eax bsr 0) band 255;
reg(ax, S) ->
    (S#s.eax bsr 0) band 65535;
reg(bh, S) ->
    (S#s.ebx bsr 8) band 255;
reg(bl, S) ->
    (S#s.ebx bsr 0) band 255;
reg(bp, S) ->
    (S#s.ebp bsr 0) band 65535;
reg(bx, S) ->
    (S#s.ebx bsr 0) band 65535;
reg(ch, S) ->
    (S#s.ecx bsr 8) band 255;
reg(cl, S) ->
    (S#s.ecx bsr 0) band 255;
reg(cx, S) ->
    (S#s.ecx bsr 0) band 65535;
reg(dh, S) ->
    (S#s.edx bsr 8) band 255;
reg(di, S) ->
    (S#s.edi bsr 0) band 65535;
reg(dl, S) ->
    (S#s.edx bsr 0) band 255;
reg(dx, S) ->
    (S#s.edx bsr 0) band 65535;
reg(flags, S) ->
    (S#s.eflags bsr 0) band 65535;
reg(ip, S) ->
    (S#s.pc bsr 0) band 65535;
reg(si, S) ->
    (S#s.esi bsr 0) band 65535;
reg(sp, S) ->
    (S#s.esp bsr 0) band 65535.
set(eax, V, S) ->
    S#s{eax = V band 4294967295};
set(ecx, V, S) ->
    S#s{ecx = V band 4294967295};
set(edx, V, S) ->
    S#s{edx = V band 4294967295};
set(ebx, V, S) ->
    S#s{ebx = V band 4294967295};
set(esp, V, S) ->
    S#s{esp = V band 4294967295};
set(ebp, V, S) ->
    S#s{ebp = V band 4294967295};
set(esi, V, S) ->
    S#s{esi = V band 4294967295};
set(edi, V, S) ->
    S#s{edi = V band 4294967295};
set(es, V, S) ->
    S#s{es = V band 65535};
set(cs, V, S) ->
    S#s{cs = V band 65535};
set(ss, V, S) ->
    S#s{ss = V band 65535};
set(ds, V, S) ->
    S#s{ds = V band 65535};
set(pc, V, S) ->
    S#s{pc = V band 4294967295};
set(eflags, V, S) ->
    S#s{eflags = V band 4294967295};
set(fs, V, S) ->
    S#s{fs = V band 65535};
set(gs, V, S) ->
    S#s{gs = V band 65535};
set(fs_base, V, S) ->
    S#s{fs_base = V band 4294967295};
set(gs_base, V, S) ->
    S#s{gs_base = V band 4294967295};
set('AF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 4) bor (V band 1 bsl 4)};
set('CF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 0) bor (V band 1 bsl 0)};
set('DF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 10) bor (V band 1 bsl 10)};
set('IF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 9) bor (V band 1 bsl 9)};
set('OF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 11) bor (V band 1 bsl 11)};
set('PF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 2) bor (V band 1 bsl 2)};
set('SF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 7) bor (V band 1 bsl 7)};
set('TF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 8) bor (V band 1 bsl 8)};
set('ZF', V, S) ->
    S#s{eflags = S#s.eflags band bnot (1 bsl 6) bor (V band 1 bsl 6)};
set(ah, V, S) ->
    S#s{eax = S#s.eax band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(al, V, S) ->
    S#s{eax = S#s.eax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(ax, V, S) ->
    S#s{eax = S#s.eax band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(bh, V, S) ->
    S#s{ebx = S#s.ebx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(bl, V, S) ->
    S#s{ebx = S#s.ebx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(bp, V, S) ->
    S#s{ebp = S#s.ebp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(bx, V, S) ->
    S#s{ebx = S#s.ebx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(ch, V, S) ->
    S#s{ecx = S#s.ecx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(cl, V, S) ->
    S#s{ecx = S#s.ecx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(cx, V, S) ->
    S#s{ecx = S#s.ecx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(dh, V, S) ->
    S#s{edx = S#s.edx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(di, V, S) ->
    S#s{edi = S#s.edi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(dl, V, S) ->
    S#s{edx = S#s.edx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(dx, V, S) ->
    S#s{edx = S#s.edx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(flags, V, S) ->
    S#s{eflags = S#s.eflags band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(ip, V, S) ->
    S#s{pc = S#s.pc band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(si, V, S) ->
    S#s{esi = S#s.esi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(sp, V, S) ->
    S#s{esp = S#s.esp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)}.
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
    (S#s.esi bsr 0) band 65535;
rt_ea16(5, S) ->
    (S#s.edi bsr 0) band 65535;
rt_ea16(6, S) ->
    (S#s.ebp bsr 0) band 65535;
rt_ea16(7, S) ->
    (S#s.ebx bsr 0) band 65535;
rt_ea16(_, _) ->
    0.
wt_ea16(4, V, S) ->
    S#s{esi = S#s.esi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(5, V, S) ->
    S#s{edi = S#s.edi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(6, V, S) ->
    S#s{ebp = S#s.ebp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(7, V, S) ->
    S#s{ebx = S#s.ebx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(_, _, S) ->
    S.
rt_gpr(0, S) ->
    (S#s.eax bsr 0) band 255;
rt_gpr(1, S) ->
    (S#s.ecx bsr 0) band 255;
rt_gpr(2, S) ->
    (S#s.edx bsr 0) band 255;
rt_gpr(3, S) ->
    (S#s.ebx bsr 0) band 255;
rt_gpr(4, S) ->
    (S#s.eax bsr 8) band 255;
rt_gpr(5, S) ->
    (S#s.ecx bsr 8) band 255;
rt_gpr(6, S) ->
    (S#s.edx bsr 8) band 255;
rt_gpr(7, S) ->
    (S#s.ebx bsr 8) band 255;
rt_gpr(32, S) ->
    (S#s.eax bsr 0) band 65535;
rt_gpr(33, S) ->
    (S#s.ecx bsr 0) band 65535;
rt_gpr(34, S) ->
    (S#s.edx bsr 0) band 65535;
rt_gpr(35, S) ->
    (S#s.ebx bsr 0) band 65535;
rt_gpr(36, S) ->
    (S#s.esp bsr 0) band 65535;
rt_gpr(37, S) ->
    (S#s.ebp bsr 0) band 65535;
rt_gpr(38, S) ->
    (S#s.esi bsr 0) band 65535;
rt_gpr(39, S) ->
    (S#s.edi bsr 0) band 65535;
rt_gpr(64, S) ->
    S#s.eax;
rt_gpr(65, S) ->
    S#s.ecx;
rt_gpr(66, S) ->
    S#s.edx;
rt_gpr(67, S) ->
    S#s.ebx;
rt_gpr(68, S) ->
    S#s.esp;
rt_gpr(69, S) ->
    S#s.ebp;
rt_gpr(70, S) ->
    S#s.esi;
rt_gpr(71, S) ->
    S#s.edi;
rt_gpr(_, _) ->
    0.
wt_gpr(0, V, S) ->
    S#s{eax = S#s.eax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(1, V, S) ->
    S#s{ecx = S#s.ecx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(2, V, S) ->
    S#s{edx = S#s.edx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(3, V, S) ->
    S#s{ebx = S#s.ebx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(4, V, S) ->
    S#s{eax = S#s.eax band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(5, V, S) ->
    S#s{ecx = S#s.ecx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(6, V, S) ->
    S#s{edx = S#s.edx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(7, V, S) ->
    S#s{ebx = S#s.ebx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(32, V, S) ->
    S#s{eax = S#s.eax band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(33, V, S) ->
    S#s{ecx = S#s.ecx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(34, V, S) ->
    S#s{edx = S#s.edx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(35, V, S) ->
    S#s{ebx = S#s.ebx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(36, V, S) ->
    S#s{esp = S#s.esp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(37, V, S) ->
    S#s{ebp = S#s.ebp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(38, V, S) ->
    S#s{esi = S#s.esi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(39, V, S) ->
    S#s{edi = S#s.edi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(64, V, S) ->
    S#s{eax = V band 4294967295};
wt_gpr(65, V, S) ->
    S#s{ecx = V band 4294967295};
wt_gpr(66, V, S) ->
    S#s{edx = V band 4294967295};
wt_gpr(67, V, S) ->
    S#s{ebx = V band 4294967295};
wt_gpr(68, V, S) ->
    S#s{esp = V band 4294967295};
wt_gpr(69, V, S) ->
    S#s{ebp = V band 4294967295};
wt_gpr(70, V, S) ->
    S#s{esi = V band 4294967295};
wt_gpr(71, V, S) ->
    S#s{edi = V band 4294967295};
wt_gpr(_, _, S) ->
    S.
rt_index_name(64, S) ->
    S#s.eax;
rt_index_name(65, S) ->
    S#s.ecx;
rt_index_name(66, S) ->
    S#s.edx;
rt_index_name(67, S) ->
    S#s.ebx;
rt_index_name(69, S) ->
    S#s.ebp;
rt_index_name(70, S) ->
    S#s.esi;
rt_index_name(71, S) ->
    S#s.edi;
rt_index_name(_, _) ->
    0.
wt_index_name(64, V, S) ->
    S#s{eax = V band 4294967295};
wt_index_name(65, V, S) ->
    S#s{ecx = V band 4294967295};
wt_index_name(66, V, S) ->
    S#s{edx = V band 4294967295};
wt_index_name(67, V, S) ->
    S#s{ebx = V band 4294967295};
wt_index_name(69, V, S) ->
    S#s{ebp = V band 4294967295};
wt_index_name(70, V, S) ->
    S#s{esi = V band 4294967295};
wt_index_name(71, V, S) ->
    S#s{edi = V band 4294967295};
wt_index_name(_, _, S) ->
    S.
rt_sreg(0, S) ->
    S#s.es;
rt_sreg(1, S) ->
    S#s.cs;
rt_sreg(2, S) ->
    S#s.ss;
rt_sreg(3, S) ->
    S#s.ds;
rt_sreg(4, S) ->
    S#s.fs;
rt_sreg(5, S) ->
    S#s.gs;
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
wt_sreg(4, V, S) ->
    S#s{fs = V band 65535};
wt_sreg(5, V, S) ->
    S#s{gs = V band 65535};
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
    S2 = S#s{cycles = V1},
    S2#s.cycles.
exec(Code, S) ->
    {P, R} = pfx(Code, {0, 0, 0, 0, 0}),
    NPC = S#s.pc + byte_size(Code),
    case dec(R, P, NPC, S) of
        error ->
            alone(Code, S);
        Done ->
            Done
    end.
alone(<<38:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<46:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<54:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<62:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<100:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<101:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<103:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<102:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<242:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<243:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(<<240:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 4294967295}};
alone(_, _) ->
    illegal.
dec(<<136:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i1_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec(<<137:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i2_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec(<<138:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i3_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec(<<139:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i4_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec(<<140:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S)
    when F_m_r < 6 ->
    case dec_rms(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i5_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec(<<142:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock},
    NPC, S)
    when
        F_m_r < 6
        andalso
        F_m_r =/= 1 ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i6_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec(<<160:8,R1/binary>>, P = {F_seg, F_adsize, 0, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i7_mov(F_m_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec(<<161:8,R1/binary>>, P = {F_seg, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i8_mov(F_m_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec(<<162:8,R1/binary>>, P = {F_seg, F_adsize, 0, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i9_mov(F_m_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec(<<163:8,R1/binary>>, P = {F_seg, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i10_mov(F_m_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec(<<22:5,F_r:3,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i11_mov(F_r, F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<23:5,F_r:3,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S)
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i12_mov(F_r, F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec(<<198:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i13_mov(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec(<<199:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i14_mov(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 4294967295,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec(<<144:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i15_nop(P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<18:5,F_r:3,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S)
    when F_r =/= 0 ->
    i16_xchg(F_r, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<134:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i17_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec(<<135:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i18_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec(<<141:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i19_lea(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec(<<196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 1, 0, F_lock},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i20_les(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec(<<197:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 1, 0, F_lock},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i21_lds(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec(<<215:8,R1/binary>>, P = {F_seg, F_adsize, 0, 0, F_lock}, NPC, S) ->
    i22_xlatb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<10:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i23_push(F_r, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<11:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i24_pop(F_r, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<255:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_rmsv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i25_push(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec(<<143:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    case dec_rmsv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i26_pop(F_m_mod, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec(<<0:3,F_s:2,6:3,R1/binary>>,
    P = {0, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    i27_push(F_s, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<0:3,F_s:2,7:3,R1/binary>>,
    P = {0, F_adsize, F_opsize, 0, F_lock},
    NPC, S)
    when F_s =/= 1 ->
    i28_pop(F_s, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(<<104:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    case dec_immsv(P, R1) of
        {F_i_ext, R2} ->
            i29_push(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec(<<106:8,F_i:8/signed,R1/binary>>,
    P = {0, F_adsize, F_opsize, 0, F_lock},
    NPC, S) ->
    i30_push(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec(R, P, NPC, S) ->
    dec_2(R, P, NPC, S).
dec_2(<<96:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i31_pusha(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_2(<<97:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i32_popa(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_2(<<156:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i33_pushf(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_2(<<157:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i34_popf(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_2(<<200:8,F_n:16/little,F_level:8,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    i35_enter(F_n, F_level, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_2(<<201:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i36_leave(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_2(<<131:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i37_add(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i38_or(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i39_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i40_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i41_and(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i42_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i43_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i44_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i45_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i46_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i47_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i48_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i49_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i50_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i51_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i52_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i53_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i54_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i55_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i56_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i57_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i58_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i59_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i60_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_2(R, P, NPC, S) ->
    dec_3(R, P, NPC, S).
dec_3(<<0:2,0:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i61_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i62_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i63_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i64_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i65_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i66_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,6:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i67_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,7:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i68_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,0:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i69_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i70_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i71_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i72_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i73_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i74_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,6:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i75_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,7:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i76_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,0:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i77_add(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,1:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i78_or(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,2:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i79_adc(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,3:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i80_sbb(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,4:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i81_and(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,5:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i82_sub(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,6:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i83_xor(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,7:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i84_cmp(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_3(<<0:2,0:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i85_add(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i86_or(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i87_adc(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i88_sbb(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i89_and(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i90_sub(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_3(R, P, NPC, S) ->
    dec_4(R, P, NPC, S).
dec_4(<<0:2,6:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i91_xor(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_4(<<0:2,7:3,5:3,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i92_cmp(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i93_add(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i94_or(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 4294967295,
                   S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i95_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i96_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i97_and(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i98_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i99_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i100_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i101_add(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i102_or(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 4294967295,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i103_adc(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i104_sbb(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i105_and(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i106_sub(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i107_xor(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i108_cmp(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                             (NPC - byte_size(R3)) band 4294967295,
                             S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<132:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i109_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_4(<<133:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i110_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_4(<<168:8,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i111_test(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_4(<<169:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i112_test(F_i_ext, P, (NPC - byte_size(R2)) band 4294967295, S);
        _ ->
            error
    end;
dec_4(<<8:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i113_inc(F_r, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_4(<<9:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S) ->
    i114_dec(F_r, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_4(<<254:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i115_inc(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i116_dec(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i117_inc(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i118_dec(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i119_test(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i120_not(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_4(R, P, NPC, S) ->
    dec_5(R, P, NPC, S).
dec_5(<<246:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i121_neg(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i122_mul(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i123_imul(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i124_div(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i125_idiv(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i126_test(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                              (NPC - byte_size(R3)) band 4294967295,
                              S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i127_not(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i128_neg(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i129_mul(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i130_imul(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i131_div(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i132_idiv(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_5(<<105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i133_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext, P,
                              (NPC - byte_size(R3)) band 4294967295,
                              S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_5(<<107:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i134_imul(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i135_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i136_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i137_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i138_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i139_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i140_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i141_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i142_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i143_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i144_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i145_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i146_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i147_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i148_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i149_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i150_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_5(R, P, NPC, S) ->
    dec_6(R, P, NPC, S).
dec_6(<<210:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i151_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i152_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i153_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i154_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i155_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i156_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i157_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i158_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i159_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i160_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i161_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i162_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i163_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i164_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i165_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i166_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i167_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i168_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i169_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i170_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i171_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i172_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i173_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i174_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i175_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i176_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_6(<<152:8,R1/binary>>, P = {0, 0, 1, 0, F_lock}, NPC, S) ->
    i177_cbw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_6(<<153:8,R1/binary>>, P = {0, 0, 1, 0, F_lock}, NPC, S) ->
    i178_cwd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_6(<<39:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i179_daa(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_6(<<47:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i180_das(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_6(R, P, NPC, S) ->
    dec_7(R, P, NPC, S).
dec_7(<<55:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i181_aaa(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<63:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i182_aas(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<212:8,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i183_aam(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<213:8,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i184_aad(F_i, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<164:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i185_movsb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<165:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i186_movsw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<166:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i187_cmpsb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<167:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i188_cmpsw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<170:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i189_stosb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<171:8,R1/binary>>, P = {0, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i190_stosw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<172:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i191_lodsb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<173:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i192_lodsw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<174:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i193_scasb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<175:8,R1/binary>>, P = {0, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i194_scasw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<108:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i195_insb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<109:8,R1/binary>>, P = {0, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i196_insw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<110:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i197_outsb(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<111:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S) ->
    i198_outsw(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,0:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i199_jo(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,1:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i200_jno(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,2:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i201_jb(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,3:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i202_jae(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,4:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i203_je(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,5:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i204_jne(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,6:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i205_jbe(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,7:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i206_ja(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,8:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i207_js(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,9:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i208_jns(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,10:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i209_jp(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(<<7:4,11:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i210_jnp(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_7(R, P, NPC, S) ->
    dec_8(R, P, NPC, S).
dec_8(<<7:4,12:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i211_jl(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<7:4,13:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i212_jge(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<7:4,14:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i213_jle(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<7:4,15:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i214_jg(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<235:8,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i215_jmp(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<255:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmn(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i216_call(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_8(<<255:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmn(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i217_jmp(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_8(<<195:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}, NPC, S) ->
    i218_ret(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<194:8,F_n:16/little,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i219_ret(F_n, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<224:8,F_d:8/signed,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i220_loopne(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<225:8,F_d:8/signed,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i221_loope(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<226:8,F_d:8/signed,R1/binary>>,
      P = {0, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    i222_loop(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<227:8,F_d:8/signed,R1/binary>>, P = {0, 1, 0, 0, F_lock}, NPC, S) ->
    i223_jcxz(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<204:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i224_int(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<205:8,F_n:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i225_int(F_n, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<206:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i226_into(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 1, 0, F_lock},
      NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i227_bound(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_8(<<228:8,F_n:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i228_in(F_n, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<229:8,F_n:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S) ->
    i229_in(F_n, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<230:8,F_n:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i230_out(F_n, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<231:8,F_n:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S) ->
    i231_out(F_n, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<236:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i232_in(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<237:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S) ->
    i233_in(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<238:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i234_out(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<239:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}, NPC, S) ->
    i235_out(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<158:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i236_sahf(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<159:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i237_lahf(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<245:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i238_cmc(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<248:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i239_clc(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(<<249:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i240_stc(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_8(R, P, NPC, S) ->
    dec_9(R, P, NPC, S).
dec_9(<<250:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i241_cli(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_9(<<251:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i242_sti(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_9(<<252:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i243_cld(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_9(<<253:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i244_std(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_9(<<155:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i245_fwait(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_9(<<244:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i246_hlt(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_9(<<15:8,182:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i247_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,183:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i248_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,190:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i249_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,191:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i250_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,0:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i251_cmovo(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,1:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i252_cmovno(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,2:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i253_cmovb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,3:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i254_cmovae(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,4:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i255_cmove(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,5:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i256_cmovne(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,6:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i257_cmovbe(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,7:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i258_cmova(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,8:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i259_cmovs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,9:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i260_cmovns(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,10:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i261_cmovp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,11:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i262_cmovnp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,12:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i263_cmovl(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,13:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i264_cmovge(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,14:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i265_cmovle(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 4294967295,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,15:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i266_cmovg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,0:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i267_seto(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,1:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i268_setno(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,2:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i269_setb(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,3:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i270_setae(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_9(R, P, NPC, S) ->
    dec_10(R, P, NPC, S).
dec_10(<<15:8,9:4,4:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i271_sete(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,5:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i272_setne(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,6:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i273_setbe(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,7:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i274_seta(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,8:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i275_sets(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,9:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i276_setns(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,10:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i277_setp(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,11:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i278_setnp(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,12:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i279_setl(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,13:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i280_setge(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,14:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i281_setle(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_10(<<15:8,9:4,15:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i282_setg(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,25:5,F_r:3,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i283_bswap(F_r, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_10(<<15:8,176:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i284_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                         (NPC - byte_size(R2)) band 4294967295,
                         S);
        _ ->
            error
    end;
dec_10(<<15:8,177:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i285_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                         (NPC - byte_size(R2)) band 4294967295,
                         S);
        _ ->
            error
    end;
dec_10(<<15:8,192:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i286_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,193:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i287_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,199:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S)
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i288_cmpxchgb(F_m_mod, F_m_rm, F_m_ext, P,
                          (NPC - byte_size(R2)) band 4294967295,
                          S);
        _ ->
            error
    end;
dec_10(<<196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i289_les(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<197:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i290_lds(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 1, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i291_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i292_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 1, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i293_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i294_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 1, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i295_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i296_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,160:8,R1/binary>>,
       P = {0, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    i297_push(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_10(<<15:8,161:8,R1/binary>>,
       P = {0, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    i298_pop(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_10(<<15:8,168:8,R1/binary>>,
       P = {0, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    i299_push(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_10(<<15:8,169:8,R1/binary>>,
       P = {0, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    i300_pop(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_10(R, P, NPC, S) ->
    dec_11(R, P, NPC, S).
dec_11(<<152:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i301_cwde(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<153:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i302_cdq(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,175:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i303_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_11(<<15:8,164:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i304_shld(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_11(<<15:8,165:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i305_shld(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_11(<<15:8,172:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i306_shrd(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_11(<<15:8,173:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i307_shrd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 4294967295,
                      S);
        _ ->
            error
    end;
dec_11(<<15:8,5:3,0:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i308_bt(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_11(<<15:8,5:3,1:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i309_bts(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,5:3,2:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i310_btr(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,5:3,3:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i311_btc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i312_bt(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 4294967295,
                    S);
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i313_bts(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i314_btr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i315_btc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,188:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i316_bsf(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<15:8,189:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i317_bsr(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_11(<<165:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i318_movsd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<167:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i319_cmpsd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<171:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i320_stosd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<173:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i321_lodsd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<175:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i322_scasd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<109:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i323_insd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<111:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S) ->
    i324_outsd(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,8:4,0:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i325_jo(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,8:4,1:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i326_jno(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,8:4,2:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i327_jb(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,8:4,3:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i328_jae(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,8:4,4:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i329_je(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(<<15:8,8:4,5:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i330_jne(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_11(R, P, NPC, S) ->
    dec_12(R, P, NPC, S).
dec_12(<<15:8,8:4,6:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i331_jbe(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,7:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i332_ja(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,8:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i333_js(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,9:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i334_jns(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,10:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i335_jp(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,11:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i336_jnp(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,12:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i337_jl(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,13:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i338_jge(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,14:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i339_jle(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,8:4,15:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i340_jg(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<233:8,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock},
       NPC, S) ->
    i341_jmp(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<232:8,F_d:32/signed-little,R1/binary>>,
       P = {0, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    i342_call(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<227:8,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i343_jecxz(F_d, P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i351_bound(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 4294967295,
                       S);
        _ ->
            error
    end;
dec_12(<<15:8,31:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i352_nop(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 4294967295,
                     S);
        _ ->
            error
    end;
dec_12(<<144:8,R1/binary>>, P = {0, 0, 0, 2, F_lock}, NPC, S) ->
    i353_pause(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,30:8,250:8,R1/binary>>, P = {0, 0, 0, 2, F_lock}, NPC, S) ->
    i354_endbr(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,30:8,251:8,R1/binary>>, P = {0, 0, 0, 2, F_lock}, NPC, S) ->
    i355_endbr(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(<<15:8,11:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}, NPC, S) ->
    i356_ud(P, (NPC - byte_size(R1)) band 4294967295, S);
dec_12(R, P, NPC, S) ->
    error.
i1_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    S2 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V1, S), S),
    {ok, S2}.
i2_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32 + 0 + F_m_r,
    S4 =
        mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V3, V1), V1),
    {ok, S4}.
i3_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    S4 = wt_gpr(V3, V1, S2),
    {ok, S4}.
i4_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    S6 = wt_gpr(V5, V1, V3),
    {ok, S6}.
i5_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rms_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                       rt_sreg(F_m_r, S),
                       S),
    {ok, S1}.
i6_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 = wt_sreg(F_m_r, V1, S2),
    {ok, S3}.
i7_mov(F_m_ext, P = {F_seg, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, S4} = mr_moffs_ea(P, F_m_ext, V1),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V2 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V2 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd8(V11, V9),
    S14 = S13#s{eax = S13#s.eax band 4294967040 bor (V12 band 255 bsl 0)},
    {ok, S14}.
i8_mov(F_m_ext, P = {F_seg, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_seg =/= 0 of
            true ->
                {V1, F_seg - 1};
            false ->
                {V1, 3}
        end,
    {V5, S6} = mr_moffs_ea(P, F_m_ext, V3),
    {V7, V8} =
        case F_adsize =/= 0 of
            true ->
                {S6, 1};
            false ->
                {S6, 2}
        end,
    {V11, V12} =
        case V4 =:= 4 of
            true ->
                {V7, V7#s.fs_base};
            false ->
                {V9, V10} =
                    case V4 =:= 5 of
                        true ->
                            {V7, V7#s.gs_base};
                        false ->
                            {V7, 0}
                    end,
                {V9, V10}
        end,
    V13 = (V5 band (1 bsl (8 bsl V8) - 1) + V12) band 4294967295,
    {V22, V23} =
        case V2 of
            0 ->
                {V14, S15} = rd8(V13, V11),
                {S15, V14};
            1 ->
                {V16, S17} = rd16(V13, V11),
                {S17, V16};
            2 ->
                {V18, S19} = rd32(V13, V11),
                {S19, V18};
            3 ->
                {V20, S21} = rd64(V13, V11),
                {S21, V20};
            _ ->
                {V11, 0}
        end,
    {V24, V25} =
        case F_opsize =/= 0 of
            true ->
                {V22, 1};
            false ->
                {V22, 2}
        end,
    V26 = V25 * 32,
    S27 = wt_gpr(V26, V23, V24),
    {ok, S27}.
i9_mov(F_m_ext, P = {F_seg, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, S4} = mr_moffs_ea(P, F_m_ext, V1),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V2 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V2 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr8(V11, (S#s.eax bsr 0) band 255, V9),
    {ok, S12}.
i10_mov(F_m_ext, P = {F_seg, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_seg =/= 0 of
            true ->
                {V1, F_seg - 1};
            false ->
                {V1, 3}
        end,
    {V5, S6} = mr_moffs_ea(P, F_m_ext, V3),
    {V7, V8} =
        case F_adsize =/= 0 of
            true ->
                {S6, 1};
            false ->
                {S6, 2}
        end,
    {V11, V12} =
        case V4 =:= 4 of
            true ->
                {V7, V7#s.fs_base};
            false ->
                {V9, V10} =
                    case V4 =:= 5 of
                        true ->
                            {V7, V7#s.gs_base};
                        false ->
                            {V7, 0}
                    end,
                {V9, V10}
        end,
    V13 = (V5 band (1 bsl (8 bsl V8) - 1) + V12) band 4294967295,
    {V14, V15} =
        case F_opsize =/= 0 of
            true ->
                {V11, 1};
            false ->
                {V11, 2}
        end,
    V16 = V15 * 32,
    V17 = rt_gpr(V16, V14),
    {V22} =
        case V2 of
            0 ->
                S18 = wr8(V13, V17, V14),
                {S18};
            1 ->
                S19 = wr16(V13, V17, V14),
                {S19};
            2 ->
                S20 = wr32(V13, V17, V14),
                {S20};
            3 ->
                S21 = wr64(V13, V17, V14),
                {S21};
            _ ->
                {V14}
        end,
    {ok, V22}.
i11_mov(F_r, F_i, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_r,
    S2 = wt_gpr(V1, F_i, S),
    {ok, S2}.
i12_mov(F_r, F_i_ext, P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_r,
    S6 = wt_gpr(V5, V1, V3),
    {ok, S6}.
i13_mov(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, F_i, S),
    {ok, S1}.
i14_mov(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    S3 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1, S2),
    {ok, S3}.
i15_nop(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i16_xchg(F_r, P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32,
    V4 = rt_gpr(V3, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V7 = V6 * 32 + 0 + F_r,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V5, 1};
            false ->
                {V5, 2}
        end,
    V10 = V9 * 32,
    S11 = wt_gpr(V10, rt_gpr(V7, V5), V8),
    {V12, V13} =
        case F_opsize =/= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 2}
        end,
    V14 = V13 * 32 + 0 + F_r,
    S15 = wt_gpr(V14, V4, V12),
    {ok, S15}.
i17_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    S4 =
        mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V3, S2), S2),
    V5 = 0 + F_m_r,
    S6 = wt_gpr(V5, V1, S4),
    {ok, S6}.
i18_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    S6 =
        mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V5, V3), V3),
    {V7, V8} =
        case F_opsize =/= 0 of
            true ->
                {S6, 1};
            false ->
                {S6, 2}
        end,
    V9 = V8 * 32 + 0 + F_m_r,
    S10 = wt_gpr(V9, V1, V7),
    {ok, S10}.
i19_lea(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_adsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    S8 = wt_gpr(V7, V1 band (1 bsl (8 bsl V4) - 1), V5),
    {ok, S8}.
i20_les(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 1, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{es = V26 band 65535},
    V29 = 32 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i21_lds(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 1, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{ds = V26 band 65535},
    V29 = 32 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i22_xlatb(P = {F_seg, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    {V3, V4} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 3,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V8 =
        (rt_gpr(V5, V3) + (V3#s.eax bsr 0) band 255)
        band
        (1 bsl (8 bsl V7) - 1),
    {V9, V10} =
        case F_adsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    {V13, V14} =
        case V2 =:= 4 of
            true ->
                {V9, V9#s.fs_base};
            false ->
                {V11, V12} =
                    case V2 =:= 5 of
                        true ->
                            {V9, V9#s.gs_base};
                        false ->
                            {V9, 0}
                    end,
                {V11, V12}
        end,
    V15 = (V8 band (1 bsl (8 bsl V10) - 1) + V14) band 4294967295,
    {V16, S17} = rd8(V15, V13),
    S18 = S17#s{eax = S17#s.eax band 4294967040 bor (V16 band 255 bsl 0)},
    {ok, S18}.
i23_push(F_r, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_r,
    V6 = rt_gpr(V5, V3),
    V7 = (V3#s.esp - (1 bsl V2)) band 4294967295,
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V10 = (V7 band (1 bsl (8 bsl V9) - 1) + 0) band 4294967295,
    {V15} =
        case V2 of
            0 ->
                S11 = wr8(V10, V6, V8),
                {S11};
            1 ->
                S12 = wr16(V10, V6, V8),
                {S12};
            2 ->
                S13 = wr32(V10, V6, V8),
                {S13};
            3 ->
                S14 = wr64(V10, V6, V8),
                {S14};
            _ ->
                {V8}
        end,
    S16 = V15#s{esp = V7 band 4294967295},
    {ok, S16}.
i24_pop(F_r, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.esp,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V15, V16} =
        case V2 of
            0 ->
                {V7, S8} = rd8(V6, V4),
                {S8, V7};
            1 ->
                {V9, S10} = rd16(V6, V4),
                {S10, V9};
            2 ->
                {V11, S12} = rd32(V6, V4),
                {S12, V11};
            3 ->
                {V13, S14} = rd64(V6, V4),
                {S14, V13};
            _ ->
                {V4, 0}
        end,
    S17 = V15#s{esp = (V3 + (1 bsl V2)) band 4294967295},
    {V18, V19} =
        case F_opsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    V20 = V19 * 32 + 0 + F_r,
    S21 = wt_gpr(V20, V16, V18),
    {ok, S21}.
i25_push(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmsv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.esp - (1 bsl V2)) band 4294967295,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 4294967295,
    {V13} =
        case V2 of
            0 ->
                S9 = wr8(V8, V3, V6),
                {S9};
            1 ->
                S10 = wr16(V8, V3, V6),
                {S10};
            2 ->
                S11 = wr32(V8, V3, V6),
                {S11};
            3 ->
                S12 = wr64(V8, V3, V6),
                {S12};
            _ ->
                {V6}
        end,
    S14 = V13#s{esp = V5 band 4294967295},
    {ok, S14}.
i26_pop(F_m_mod, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.esp,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V15, V16} =
        case V2 of
            0 ->
                {V7, S8} = rd8(V6, V4),
                {S8, V7};
            1 ->
                {V9, S10} = rd16(V6, V4),
                {S10, V9};
            2 ->
                {V11, S12} = rd32(V6, V4),
                {S12, V11};
            3 ->
                {V13, S14} = rd64(V6, V4),
                {S14, V13};
            _ ->
                {V4, 0}
        end,
    S17 = V15#s{esp = (V3 + (1 bsl V2)) band 4294967295},
    S18 = mw_rmsv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V16, S17),
    {ok, S18}.
i27_push(F_s, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = rt_sreg(F_s, V1),
    V4 = (V1#s.esp - (1 bsl V2)) band 4294967295,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V7 = (V4 band (1 bsl (8 bsl V6) - 1) + 0) band 4294967295,
    {V12} =
        case V2 of
            0 ->
                S8 = wr8(V7, V3, V5),
                {S8};
            1 ->
                S9 = wr16(V7, V3, V5),
                {S9};
            2 ->
                S10 = wr32(V7, V3, V5),
                {S10};
            3 ->
                S11 = wr64(V7, V3, V5),
                {S11};
            _ ->
                {V5}
        end,
    S13 = V12#s{esp = V4 band 4294967295},
    {ok, S13}.
i28_pop(F_s, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.esp,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V15, V16} =
        case V2 of
            0 ->
                {V7, S8} = rd8(V6, V4),
                {S8, V7};
            1 ->
                {V9, S10} = rd16(V6, V4),
                {S10, V9};
            2 ->
                {V11, S12} = rd32(V6, V4),
                {S12, V11};
            3 ->
                {V13, S14} = rd64(V6, V4),
                {S14, V13};
            _ ->
                {V4, 0}
        end,
    S17 = V15#s{esp = (V3 + (1 bsl V2)) band 4294967295},
    S18 = wt_sreg(F_s, V16, S17),
    {ok, S18}.
i29_push(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_immsv_value(P, F_i_ext, V1),
    V5 = (S4#s.esp - (1 bsl V2)) band 4294967295,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 4294967295,
    {V13} =
        case V2 of
            0 ->
                S9 = wr8(V8, V3, V6),
                {S9};
            1 ->
                S10 = wr16(V8, V3, V6),
                {S10};
            2 ->
                S11 = wr32(V8, V3, V6),
                {S11};
            3 ->
                S12 = wr64(V8, V3, V6),
                {S12};
            _ ->
                {V6}
        end,
    S14 = V13#s{esp = V5 band 4294967295},
    {ok, S14}.
i30_push(F_i, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V1#s.esp - (1 bsl V2)) band 4294967295,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V11} =
        case V2 of
            0 ->
                S7 = wr8(V6, F_i, V4),
                {S7};
            1 ->
                S8 = wr16(V6, F_i, V4),
                {S8};
            2 ->
                S9 = wr32(V6, F_i, V4),
                {S9};
            3 ->
                S10 = wr64(V6, F_i, V4),
                {S10};
            _ ->
                {V4}
        end,
    S12 = V11#s{esp = V3 band 4294967295},
    {ok, S12}.
i31_pusha(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32 + 4,
    V4 = rt_gpr(V3, V1),
    {S27, V28, V29} =
        fun W5(S6, V7, V8) ->
                case V7 < 8 of
                    true ->
                        {V9, V10} =
                            case F_opsize =/= 0 of
                                true ->
                                    {S6, 1};
                                false ->
                                    {S6, 2}
                            end,
                        {V14, V15} =
                            case V7 =:= 4 of
                                true ->
                                    {V9, V8};
                                false ->
                                    {V11, V12} =
                                        case F_opsize =/= 0 of
                                            true ->
                                                {V9, 1};
                                            false ->
                                                {V9, 2}
                                        end,
                                    V13 = V12 * 32 + V7,
                                    {V11, rt_gpr(V13, V11)}
                            end,
                        V16 = (V14#s.esp - (1 bsl V10)) band 4294967295,
                        {V17, V18} =
                            case F_adsize =/= 0 of
                                true ->
                                    {V14, 1};
                                false ->
                                    {V14, 2}
                            end,
                        V19 =
                            (V16 band (1 bsl (8 bsl V18) - 1) + 0)
                            band
                            4294967295,
                        {V24} =
                            case V10 of
                                0 ->
                                    S20 = wr8(V19, V15, V17),
                                    {S20};
                                1 ->
                                    S21 = wr16(V19, V15, V17),
                                    {S21};
                                2 ->
                                    S22 = wr32(V19, V15, V17),
                                    {S22};
                                3 ->
                                    S23 = wr64(V19, V15, V17),
                                    {S23};
                                _ ->
                                    {V17}
                            end,
                        S25 = V24#s{esp = V16 band 4294967295},
                        V26 = V7 + 1,
                        W5(S25, V26, V8);
                    false ->
                        {S6, V7, V8}
                end
        end(V1, 0, V4),
    {ok, S27}.
i32_popa(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {S27, V28} =
        fun W1(S2, V3) ->
                case V3 >= 0 of
                    true ->
                        {V4, V5} =
                            case F_opsize =/= 0 of
                                true ->
                                    {S2, 1};
                                false ->
                                    {S2, 2}
                            end,
                        V6 = V4#s.esp,
                        {V7, V8} =
                            case F_adsize =/= 0 of
                                true ->
                                    {V4, 1};
                                false ->
                                    {V4, 2}
                            end,
                        V9 =
                            (V6 band (1 bsl (8 bsl V8) - 1) + 0)
                            band
                            4294967295,
                        {V18, V19} =
                            case V5 of
                                0 ->
                                    {V10, S11} = rd8(V9, V7),
                                    {S11, V10};
                                1 ->
                                    {V12, S13} = rd16(V9, V7),
                                    {S13, V12};
                                2 ->
                                    {V14, S15} = rd32(V9, V7),
                                    {S15, V14};
                                3 ->
                                    {V16, S17} = rd64(V9, V7),
                                    {S17, V16};
                                _ ->
                                    {V7, 0}
                            end,
                        S20 = V18#s{esp = (V6 + (1 bsl V5)) band 4294967295},
                        {V25} =
                            case V3 =/= 4 of
                                true ->
                                    {V21, V22} =
                                        case F_opsize =/= 0 of
                                            true ->
                                                {S20, 1};
                                            false ->
                                                {S20, 2}
                                        end,
                                    V23 = V22 * 32 + V3,
                                    S24 = wt_gpr(V23, V19, V21),
                                    {S24};
                                false ->
                                    {S20}
                            end,
                        V26 = V3 - 1,
                        W1(V25, V26);
                    false ->
                        {S2, V3}
                end
        end(S, 7),
    {ok, S27}.
i33_pushf(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.eflags band 3964885 bor 2,
    V4 = (V1#s.esp - (1 bsl V2)) band 4294967295,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V7 = (V4 band (1 bsl (8 bsl V6) - 1) + 0) band 4294967295,
    {V12} =
        case V2 of
            0 ->
                S8 = wr8(V7, V3, V5),
                {S8};
            1 ->
                S9 = wr16(V7, V3, V5),
                {S9};
            2 ->
                S10 = wr32(V7, V3, V5),
                {S10};
            3 ->
                S11 = wr64(V7, V3, V5),
                {S11};
            _ ->
                {V5}
        end,
    S13 = V12#s{esp = V4 band 4294967295},
    {ok, S13}.
i34_popf(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.esp,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V15, V16} =
        case V2 of
            0 ->
                {V7, S8} = rd8(V6, V4),
                {S8, V7};
            1 ->
                {V9, S10} = rd16(V6, V4),
                {S10, V9};
            2 ->
                {V11, S12} = rd32(V6, V4),
                {S12, V11};
            3 ->
                {V13, S14} = rd64(V6, V4),
                {S14, V13};
            _ ->
                {V4, 0}
        end,
    S17 = V15#s{esp = (V3 + (1 bsl V2)) band 4294967295},
    {V18, V19} =
        case F_opsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V22} =
        case V19 =:= 1 of
            true ->
                S20 =
                    V18#s{eflags =
                              V18#s.eflags band 4294901760
                              bor
                              (V16 band 32725 band 65535 bsl 0)},
                {S20};
            false ->
                S21 = V18#s{eflags = V16 band 2392021 band 4294967295},
                {S21}
        end,
    {ok, V22}.
i35_enter(F_n, F_level, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 5,
    V6 = rt_gpr(V5, V3),
    V7 = (V3#s.esp - (1 bsl V2)) band 4294967295,
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V10 = (V7 band (1 bsl (8 bsl V9) - 1) + 0) band 4294967295,
    {V15} =
        case V2 of
            0 ->
                S11 = wr8(V10, V6, V8),
                {S11};
            1 ->
                S12 = wr16(V10, V6, V8),
                {S12};
            2 ->
                S13 = wr32(V10, V6, V8),
                {S13};
            3 ->
                S14 = wr64(V10, V6, V8),
                {S14};
            _ ->
                {V8}
        end,
    S16 = V15#s{esp = V7 band 4294967295},
    V17 = S16#s.esp,
    V18 = F_level band 31,
    {V72, V73, V74} =
        case V18 > 0 of
            true ->
                {S56, V57, V58, V59} =
                    fun W19(S20, V21, V22, V23) ->
                            case V22 < V23 of
                                true ->
                                    {V24, V25} =
                                        case F_opsize =/= 0 of
                                            true ->
                                                {S20, 1};
                                            false ->
                                                {S20, 2}
                                        end,
                                    V26 =
                                        (S20#s.ebp - (1 bsl V25))
                                        band
                                        4294967295,
                                    S27 = V24#s{ebp = V26 band 4294967295},
                                    {V28, V29} =
                                        case F_opsize =/= 0 of
                                            true ->
                                                {S27, 1};
                                            false ->
                                                {S27, 2}
                                        end,
                                    {V30, V31} =
                                        case F_opsize =/= 0 of
                                            true ->
                                                {V28, 1};
                                            false ->
                                                {V28, 2}
                                        end,
                                    {V32, V33} =
                                        case F_adsize =/= 0 of
                                            true ->
                                                {V30, 1};
                                            false ->
                                                {V30, 2}
                                        end,
                                    V34 =
                                        (V26 band (1 bsl (8 bsl V33) - 1) + 0)
                                        band
                                        4294967295,
                                    {V43, V44} =
                                        case V31 of
                                            0 ->
                                                {V35, S36} = rd8(V34, V32),
                                                {S36, V35};
                                            1 ->
                                                {V37, S38} = rd16(V34, V32),
                                                {S38, V37};
                                            2 ->
                                                {V39, S40} = rd32(V34, V32),
                                                {S40, V39};
                                            3 ->
                                                {V41, S42} = rd64(V34, V32),
                                                {S42, V41};
                                            _ ->
                                                {V32, 0}
                                        end,
                                    V45 =
                                        (V43#s.esp - (1 bsl V29))
                                        band
                                        4294967295,
                                    {V46, V47} =
                                        case F_adsize =/= 0 of
                                            true ->
                                                {V43, 1};
                                            false ->
                                                {V43, 2}
                                        end,
                                    V48 =
                                        (V45 band (1 bsl (8 bsl V47) - 1) + 0)
                                        band
                                        4294967295,
                                    {V53} =
                                        case V29 of
                                            0 ->
                                                S49 = wr8(V48, V44, V46),
                                                {S49};
                                            1 ->
                                                S50 = wr16(V48, V44, V46),
                                                {S50};
                                            2 ->
                                                S51 = wr32(V48, V44, V46),
                                                {S51};
                                            3 ->
                                                S52 = wr64(V48, V44, V46),
                                                {S52};
                                            _ ->
                                                {V46}
                                        end,
                                    S54 = V53#s{esp = V45 band 4294967295},
                                    V55 = V22 + 1,
                                    W19(S54, V21, V55, V23);
                                false ->
                                    {S20, V21, V22, V23}
                            end
                    end(S16, V17, 1, V18),
                {V60, V61} =
                    case F_opsize =/= 0 of
                        true ->
                            {S56, 1};
                        false ->
                            {S56, 2}
                    end,
                V62 = (V60#s.esp - (1 bsl V61)) band 4294967295,
                {V63, V64} =
                    case F_adsize =/= 0 of
                        true ->
                            {V60, 1};
                        false ->
                            {V60, 2}
                    end,
                V65 = (V62 band (1 bsl (8 bsl V64) - 1) + 0) band 4294967295,
                {V70} =
                    case V61 of
                        0 ->
                            S66 = wr8(V65, V57, V63),
                            {S66};
                        1 ->
                            S67 = wr16(V65, V57, V63),
                            {S67};
                        2 ->
                            S68 = wr32(V65, V57, V63),
                            {S68};
                        3 ->
                            S69 = wr64(V65, V57, V63),
                            {S69};
                        _ ->
                            {V63}
                    end,
                S71 = V70#s{esp = V62 band 4294967295},
                {S71, V57, V59};
            false ->
                {S16, V17, V18}
        end,
    {V75, V76} =
        case F_opsize =/= 0 of
            true ->
                {V72, 1};
            false ->
                {V72, 2}
        end,
    V77 = V76 * 32 + 5,
    S78 = wt_gpr(V77, V73, V75),
    S79 = S78#s{esp = (S78#s.esp - F_n) band 4294967295},
    {ok, S79}.
i36_leave(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{esp = S#s.ebp band 4294967295},
    {V2, V3} =
        case F_opsize =/= 0 of
            true ->
                {S1, 1};
            false ->
                {S1, 2}
        end,
    V4 = V2#s.esp,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 1};
            false ->
                {V2, 2}
        end,
    V7 = (V4 band (1 bsl (8 bsl V6) - 1) + 0) band 4294967295,
    {V16, V17} =
        case V3 of
            0 ->
                {V8, S9} = rd8(V7, V5),
                {S9, V8};
            1 ->
                {V10, S11} = rd16(V7, V5),
                {S11, V10};
            2 ->
                {V12, S13} = rd32(V7, V5),
                {S13, V12};
            3 ->
                {V14, S15} = rd64(V7, V5),
                {S15, V14};
            _ ->
                {V5, 0}
        end,
    S18 = V16#s{esp = (V4 + (1 bsl V3)) band 4294967295},
    {V19, V20} =
        case F_opsize =/= 0 of
            true ->
                {S18, 1};
            false ->
                {S18, 2}
        end,
    V21 = V20 * 32 + 5,
    S22 = wt_gpr(V21, V17, V19),
    {ok, S22}.
i37_add(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = V3 + V5 + 0,
    V7 = V6 band (1 bsl (8 bsl V2) - 1),
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V3 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V3 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i38_or(F_m_mod, F_m_rm, F_i, F_m_ext,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = V3 bor V5,
    S7 = S4#s{eflags = S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i39_adc(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = (S4#s.eflags bsr 0) band 1,
    V7 = V3 + V5 + V6,
    V8 = V7 band (1 bsl (8 bsl V2) - 1),
    S9 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967279
                 bor
                 ((V3 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V3 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{eflags =
                  S10#s.eflags band 4294965247
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V8 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i40_sbb(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = (S4#s.eflags bsr 0) band 1,
    V7 = V3 - V5 - V6,
    V8 = V7 band (1 bsl (8 bsl V2) - 1),
    S9 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967279
                 bor
                 ((V3 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V3 bxor V5) band (V3 bxor V8),
    S12 =
        S10#s{eflags =
                  S10#s.eflags band 4294965247
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V8 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i41_and(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = V3 band V5,
    S7 = S4#s{eflags = S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i42_sub(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = V3 - V5 - 0,
    V7 = V6 band (1 bsl (8 bsl V2) - 1),
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V3 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V3 bxor V5) band (V3 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i43_xor(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = V3 bxor V5,
    S7 = S4#s{eflags = S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i44_cmp(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    V5 = F_i band (1 bsl (8 bsl V2) - 1),
    V6 = V3 - V5 - 0,
    V7 = V6 band (1 bsl (8 bsl V2) - 1),
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V3 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V3 bxor V5) band (V3 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i45_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 + V5 + 0,
    V7 = V6 band 255,
    S8 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i46_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 bor V5,
    S7 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i47_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = (S2#s.eflags bsr 0) band 1,
    V7 = V1 + V5 + V6,
    V8 = V7 band 255,
    S9 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967279
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{eflags =
                  S10#s.eflags band 4294965247
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i48_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = (S2#s.eflags bsr 0) band 1,
    V7 = V1 - V5 - V6,
    V8 = V7 band 255,
    S9 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967279
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V5) band (V1 bxor V8),
    S12 =
        S10#s{eflags =
                  S10#s.eflags band 4294965247
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i49_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 band V5,
    S7 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i50_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i51_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 bxor V5,
    S7 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i52_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i53_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = V3 + V9 + 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294
                 bor
                 (b2i(V10 =/= V11) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V3 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V3 bxor V11) band (V9 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V11, S22),
    {ok, S23}.
i54_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = V3 bor V9,
    S11 = V5#s{eflags = V5#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V10, S20),
    {ok, S21}.
i55_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = (V5#s.eflags bsr 0) band 1,
    V11 = V3 + V9 + V10,
    V12 = V11 band (1 bsl (8 bsl V2) - 1),
    S13 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294
                 bor
                 (b2i(V11 =/= V12) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967279
                  bor
                  ((V3 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V3 bxor V12) band (V9 bxor V12),
    S16 =
        S14#s{eflags =
                  S14#s.eflags band 4294965247
                  bor
                  ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967167
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{eflags =
                  S17#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{eflags =
                  S18#s.eflags band 4294967291
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    S24 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V12, S23),
    {ok, S24}.
i56_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = (V5#s.eflags bsr 0) band 1,
    V11 = V3 - V9 - V10,
    V12 = V11 band (1 bsl (8 bsl V2) - 1),
    S13 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294 bor (b2i(V11 < 0) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967279
                  bor
                  ((V3 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V3 bxor V9) band (V3 bxor V12),
    S16 =
        S14#s{eflags =
                  S14#s.eflags band 4294965247
                  bor
                  ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967167
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{eflags =
                  S17#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{eflags =
                  S18#s.eflags band 4294967291
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    S24 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V12, S23),
    {ok, S24}.
i57_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = V3 band V9,
    S11 = V5#s{eflags = V5#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V10, S20),
    {ok, S21}.
i58_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = V3 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294 bor (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V3 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V3 bxor V9) band (V3 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V11, S22),
    {ok, S23}.
i59_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = V3 bxor V9,
    S11 = V5#s{eflags = V5#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V10, S20),
    {ok, S21}.
i60_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    V10 = V3 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294 bor (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V3 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V3 bxor V9) band (V3 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {ok, S22}.
i61_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 + V5 + 0,
    V7 = V6 band 255,
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = 0 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i62_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 bor V5,
    S7 = S4#s{eflags = S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 0 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i63_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = (S4#s.eflags bsr 0) band 1,
    V7 = V2 + V5 + V6,
    V8 = V7 band 255,
    S9 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967279
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{eflags =
                  S10#s.eflags band 4294965247
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = 0 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i64_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = (S4#s.eflags bsr 0) band 1,
    V7 = V2 - V5 - V6,
    V8 = V7 band 255,
    S9 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967279
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V5) band (V2 bxor V8),
    S12 =
        S10#s{eflags =
                  S10#s.eflags band 4294965247
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = 0 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i65_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 band V5,
    S7 = S4#s{eflags = S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 0 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i66_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = 0 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i67_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 bxor V5,
    S7 = S4#s{eflags = S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S8 = S7#s{eflags = S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S9 = S8#s{eflags = S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = 0 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i68_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 0 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i69_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 + V9 + 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294
                 bor
                 (b2i(V10 =/= V11) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V6 bxor V11) band (V9 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {V23, V24} =
        case F_opsize =/= 0 of
            true ->
                {S22, 1};
            false ->
                {S22, 2}
        end,
    V25 = V24 * 32 + 0 + F_m_r,
    S26 = wt_gpr(V25, V11, V23),
    {ok, S26}.
i70_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 bor V9,
    S11 = S8#s{eflags = S8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 2}
        end,
    V23 = V22 * 32 + 0 + F_m_r,
    S24 = wt_gpr(V23, V10, V21),
    {ok, S24}.
i71_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = (S8#s.eflags bsr 0) band 1,
    V11 = V6 + V9 + V10,
    V12 = V11 band (1 bsl (8 bsl V2) - 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294
                 bor
                 (b2i(V11 =/= V12) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V6 bxor V12) band (V9 bxor V12),
    S16 =
        S14#s{eflags =
                  S14#s.eflags band 4294965247
                  bor
                  ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967167
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{eflags =
                  S17#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{eflags =
                  S18#s.eflags band 4294967291
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    {V24, V25} =
        case F_opsize =/= 0 of
            true ->
                {S23, 1};
            false ->
                {S23, 2}
        end,
    V26 = V25 * 32 + 0 + F_m_r,
    S27 = wt_gpr(V26, V12, V24),
    {ok, S27}.
i72_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = (S8#s.eflags bsr 0) band 1,
    V11 = V6 - V9 - V10,
    V12 = V11 band (1 bsl (8 bsl V2) - 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294 bor (b2i(V11 < 0) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V6 bxor V9) band (V6 bxor V12),
    S16 =
        S14#s{eflags =
                  S14#s.eflags band 4294965247
                  bor
                  ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967167
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{eflags =
                  S17#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{eflags =
                  S18#s.eflags band 4294967291
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    {V24, V25} =
        case F_opsize =/= 0 of
            true ->
                {S23, 1};
            false ->
                {S23, 2}
        end,
    V26 = V25 * 32 + 0 + F_m_r,
    S27 = wt_gpr(V26, V12, V24),
    {ok, S27}.
i73_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 band V9,
    S11 = S8#s{eflags = S8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 2}
        end,
    V23 = V22 * 32 + 0 + F_m_r,
    S24 = wt_gpr(V23, V10, V21),
    {ok, S24}.
i74_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294 bor (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V6 bxor V9) band (V6 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {V23, V24} =
        case F_opsize =/= 0 of
            true ->
                {S22, 1};
            false ->
                {S22, 2}
        end,
    V25 = V24 * 32 + 0 + F_m_r,
    S26 = wt_gpr(V25, V11, V23),
    {ok, S26}.
i75_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 bxor V9,
    S11 = S8#s{eflags = S8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 2}
        end,
    V23 = V22 * 32 + 0 + F_m_r,
    S24 = wt_gpr(V23, V10, V21),
    {ok, S24}.
i76_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294 bor (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V6 bxor V9) band (V6 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {ok, S22}.
i77_add(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 + V2 + 0,
    V4 = V3 band 255,
    S5 =
        S#s{eflags =
                S#s.eflags band 4294967294 bor (b2i(V3 =/= V4) band 1 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967279
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V4) band (V2 bxor V4),
    S8 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{eflags =
                  S10#s.eflags band 4294967291
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{eax = S15#s.eax band 4294967040 bor (V4 band 255 bsl 0)},
    {ok, S16}.
i78_or(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 bor V2,
    S4 = S#s{eflags = S#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S5 = S4#s{eflags = S4#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S6 = S5#s{eflags = S5#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967167
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967231 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967291
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = S13#s{eax = S13#s.eax band 4294967040 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i79_adc(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = (S#s.eflags bsr 0) band 1,
    V4 = V1 + V2 + V3,
    V5 = V4 band 255,
    S6 =
        S#s{eflags =
                S#s.eflags band 4294967294 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor V2 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V2 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{eax = S16#s.eax band 4294967040 bor (V5 band 255 bsl 0)},
    {ok, S17}.
i80_sbb(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = (S#s.eflags bsr 0) band 1,
    V4 = V1 - V2 - V3,
    V5 = V4 band 255,
    S6 =
        S#s{eflags = S#s.eflags band 4294967294 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor V2 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V2) band (V1 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{eax = S16#s.eax band 4294967040 bor (V5 band 255 bsl 0)},
    {ok, S17}.
i81_and(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 band V2,
    S4 = S#s{eflags = S#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S5 = S4#s{eflags = S4#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S6 = S5#s{eflags = S5#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967167
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967231 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967291
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = S13#s{eax = S13#s.eax band 4294967040 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i82_sub(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 - V2 - 0,
    V4 = V3 band 255,
    S5 =
        S#s{eflags = S#s.eflags band 4294967294 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967279
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V2) band (V1 bxor V4),
    S8 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{eflags =
                  S10#s.eflags band 4294967291
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = S15#s{eax = S15#s.eax band 4294967040 bor (V4 band 255 bsl 0)},
    {ok, S16}.
i83_xor(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 bxor V2,
    S4 = S#s{eflags = S#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S5 = S4#s{eflags = S4#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S6 = S5#s{eflags = S5#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967167
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967231 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967291
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = S13#s{eax = S13#s.eax band 4294967040 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i84_cmp(F_i, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 - V2 - 0,
    V4 = V3 band 255,
    S5 =
        S#s{eflags = S#s.eflags band 4294967294 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967279
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V2) band (V1 bxor V4),
    S8 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{eflags =
                  S10#s.eflags band 4294967291
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    {ok, S15}.
i85_add(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 + V9 + 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294
                 bor
                 (b2i(V10 =/= V11) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V6 bxor V11) band (V9 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {V23, V24} =
        case F_opsize =/= 0 of
            true ->
                {S22, 1};
            false ->
                {S22, 2}
        end,
    V25 = V24 * 32,
    S26 = wt_gpr(V25, V11, V23),
    {ok, S26}.
i86_or(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 bor V9,
    S11 = S8#s{eflags = S8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 2}
        end,
    V23 = V22 * 32,
    S24 = wt_gpr(V23, V10, V21),
    {ok, S24}.
i87_adc(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = (S8#s.eflags bsr 0) band 1,
    V11 = V6 + V9 + V10,
    V12 = V11 band (1 bsl (8 bsl V2) - 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294
                 bor
                 (b2i(V11 =/= V12) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V6 bxor V12) band (V9 bxor V12),
    S16 =
        S14#s{eflags =
                  S14#s.eflags band 4294965247
                  bor
                  ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967167
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{eflags =
                  S17#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{eflags =
                  S18#s.eflags band 4294967291
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    {V24, V25} =
        case F_opsize =/= 0 of
            true ->
                {S23, 1};
            false ->
                {S23, 2}
        end,
    V26 = V25 * 32,
    S27 = wt_gpr(V26, V12, V24),
    {ok, S27}.
i88_sbb(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = (S8#s.eflags bsr 0) band 1,
    V11 = V6 - V9 - V10,
    V12 = V11 band (1 bsl (8 bsl V2) - 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294 bor (b2i(V11 < 0) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V6 bxor V9) band (V6 bxor V12),
    S16 =
        S14#s{eflags =
                  S14#s.eflags band 4294965247
                  bor
                  ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967167
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{eflags =
                  S17#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{eflags =
                  S18#s.eflags band 4294967291
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    {V24, V25} =
        case F_opsize =/= 0 of
            true ->
                {S23, 1};
            false ->
                {S23, 2}
        end,
    V26 = V25 * 32,
    S27 = wt_gpr(V26, V12, V24),
    {ok, S27}.
i89_and(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 band V9,
    S11 = S8#s{eflags = S8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 2}
        end,
    V23 = V22 * 32,
    S24 = wt_gpr(V23, V10, V21),
    {ok, S24}.
i90_sub(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294 bor (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V6 bxor V9) band (V6 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {V23, V24} =
        case F_opsize =/= 0 of
            true ->
                {S22, 1};
            false ->
                {S22, 2}
        end,
    V25 = V24 * 32,
    S26 = wt_gpr(V25, V11, V23),
    {ok, S26}.
i91_xor(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 bxor V9,
    S11 = S8#s{eflags = S8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S20, 1};
            false ->
                {S20, 2}
        end,
    V23 = V22 * 32,
    S24 = wt_gpr(V23, V10, V21),
    {ok, S24}.
i92_cmp(F_i_ext, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, V3),
    V9 = V7 band (1 bsl (8 bsl V2) - 1),
    V10 = V6 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V2) - 1),
    S12 =
        S8#s{eflags =
                 S8#s.eflags band 4294967294 bor (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967279
                  bor
                  ((V6 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V6 bxor V9) band (V6 bxor V11),
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967167
                  bor
                  ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{eflags =
                  S16#s.eflags band 4294967231
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{eflags =
                  S17#s.eflags band 4294967291
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {ok, S22}.
i93_add(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 + V3 + 0,
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V3 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i94_or(F_m_mod, F_m_rm, F_i, F_m_ext,
       P = {F_seg, F_adsize, 0, 0, F_lock},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 bor V3,
    S5 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S6 = S5#s{eflags = S5#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S7 = S6#s{eflags = S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{eflags =
                 S9#s.eflags band 4294967291
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i95_adc(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = (S2#s.eflags bsr 0) band 1,
    V5 = V1 + V3 + V4,
    V6 = V5 band 255,
    S7 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967279
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V3 bxor V6),
    S10 =
        S8#s{eflags =
                 S8#s.eflags band 4294965247
                 bor
                 ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967167
                  bor
                  ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{eflags =
                  S12#s.eflags band 4294967291
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i96_sbb(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = (S2#s.eflags bsr 0) band 1,
    V5 = V1 - V3 - V4,
    V6 = V5 band 255,
    S7 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967279
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V3) band (V1 bxor V6),
    S10 =
        S8#s{eflags =
                 S8#s.eflags band 4294965247
                 bor
                 ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967167
                  bor
                  ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{eflags =
                  S12#s.eflags band 4294967291
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i97_and(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 band V3,
    S5 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S6 = S5#s{eflags = S5#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S7 = S6#s{eflags = S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{eflags =
                 S9#s.eflags band 4294967291
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i98_sub(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 - V3 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i99_xor(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, 0, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 bxor V3,
    S5 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S6 = S5#s{eflags = S5#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S7 = S6#s{eflags = S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{eflags =
                 S9#s.eflags band 4294967291
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i100_cmp(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 - V3 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    {ok, S16}.
i101_add(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = V3 + V7 + 0,
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    S10 =
        S6#s{eflags =
                 S6#s.eflags band 4294967294 bor (b2i(V8 =/= V9) band 1 bsl 0)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967279
                  bor
                  ((V3 bxor V7 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V3 bxor V9) band (V7 bxor V9),
    S13 =
        S11#s{eflags =
                  S11#s.eflags band 4294965247
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, S20),
    {ok, S21}.
i102_or(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = V3 bor V7,
    S9 = S6#s{eflags = S6#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S10 = S9#s{eflags = S9#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S11 = S10#s{eflags = S10#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V8 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V8, S18),
    {ok, S19}.
i103_adc(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = (S6#s.eflags bsr 0) band 1,
    V9 = V3 + V7 + V8,
    V10 = V9 band (1 bsl (8 bsl V2) - 1),
    S11 =
        S6#s{eflags =
                 S6#s.eflags band 4294967294
                 bor
                 (b2i(V9 =/= V10) band 1 bsl 0)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967279
                  bor
                  ((V3 bxor V7 bxor V10 bsr 4) band 1 bsl 4)},
    V13 = (V3 bxor V10) band (V7 bxor V10),
    S14 =
        S12#s{eflags =
                  S12#s.eflags band 4294965247
                  bor
                  ((V13 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V17 = V10 band 255,
    V18 = V17 bxor (V17 bsr 4),
    V19 = V18 bxor (V18 bsr 2),
    V20 = V19 bxor (V19 bsr 1),
    S21 =
        S16#s{eflags =
                  S16#s.eflags band 4294967291
                  bor
                  (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
    S22 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V10, S21),
    {ok, S22}.
i104_sbb(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = (S6#s.eflags bsr 0) band 1,
    V9 = V3 - V7 - V8,
    V10 = V9 band (1 bsl (8 bsl V2) - 1),
    S11 =
        S6#s{eflags =
                 S6#s.eflags band 4294967294 bor (b2i(V9 < 0) band 1 bsl 0)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967279
                  bor
                  ((V3 bxor V7 bxor V10 bsr 4) band 1 bsl 4)},
    V13 = (V3 bxor V7) band (V3 bxor V10),
    S14 =
        S12#s{eflags =
                  S12#s.eflags band 4294965247
                  bor
                  ((V13 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V17 = V10 band 255,
    V18 = V17 bxor (V17 bsr 4),
    V19 = V18 bxor (V18 bsr 2),
    V20 = V19 bxor (V19 bsr 1),
    S21 =
        S16#s{eflags =
                  S16#s.eflags band 4294967291
                  bor
                  (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
    S22 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V10, S21),
    {ok, S22}.
i105_and(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = V3 band V7,
    S9 = S6#s{eflags = S6#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S10 = S9#s{eflags = S9#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S11 = S10#s{eflags = S10#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V8 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V8, S18),
    {ok, S19}.
i106_sub(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = V3 - V7 - 0,
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    S10 =
        S6#s{eflags =
                 S6#s.eflags band 4294967294 bor (b2i(V8 < 0) band 1 bsl 0)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967279
                  bor
                  ((V3 bxor V7 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V3 bxor V7) band (V3 bxor V9),
    S13 =
        S11#s{eflags =
                  S11#s.eflags band 4294965247
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V9, S20),
    {ok, S21}.
i107_xor(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = V3 bxor V7,
    S9 = S6#s{eflags = S6#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S10 = S9#s{eflags = S9#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S11 = S10#s{eflags = S10#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V8 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V8, S18),
    {ok, S19}.
i108_cmp(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    V7 = V5 band (1 bsl (8 bsl V2) - 1),
    V8 = V3 - V7 - 0,
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    S10 =
        S6#s{eflags =
                 S6#s.eflags band 4294967294 bor (b2i(V8 < 0) band 1 bsl 0)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967279
                  bor
                  ((V3 bxor V7 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V3 bxor V7) band (V3 bxor V9),
    S13 =
        S11#s{eflags =
                  S11#s.eflags band 4294965247
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {ok, S20}.
i109_test(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = V1 band rt_gpr(V3, S2),
    S5 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S6 = S5#s{eflags = S5#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S7 = S6#s{eflags = S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{eflags =
                 S9#s.eflags band 4294967291
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    {ok, S14}.
i110_test(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = V3 band rt_gpr(V7, V5),
    S9 = V5#s{eflags = V5#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S10 = S9#s{eflags = S9#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S11 = S10#s{eflags = S10#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V8 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i111_test(F_i, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255 band F_i,
    S2 = S#s{eflags = S#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S3 = S2#s{eflags = S2#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S4 = S3#s{eflags = S3#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S5 =
        S4#s{eflags =
                 S4#s.eflags band 4294967167
                 bor
                 ((V1 bsr 7) band 1 band 1 bsl 7)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967231 bor (b2i(V1 =:= 0) band 1 bsl 6)},
    V7 = V1 band 255,
    V8 = V7 bxor (V7 bsr 4),
    V9 = V8 bxor (V8 bsr 2),
    V10 = V9 bxor (V9 bsr 1),
    S11 =
        S6#s{eflags =
                 S6#s.eflags band 4294967291
                 bor
                 (b2i(V10 band 1 =:= 0) band 1 bsl 2)},
    {ok, S11}.
i112_test(F_i_ext, P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    {V6, S7} = mr_immv_value(P, F_i_ext, V3),
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {S7, 1};
            false ->
                {S7, 2}
        end,
    V10 = rt_gpr(V5, V3) band V6 band (1 bsl (8 bsl V9) - 1),
    S11 = V8#s{eflags = V8#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S12 = S11#s{eflags = S11#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S13 = S12#s{eflags = S12#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {ok, S20}.
i113_inc(F_r, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_r,
    V6 = rt_gpr(V5, V3),
    V7 = (V3#s.eflags bsr 0) band 1,
    V8 = V6 + 1 + 0,
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    S10 =
        V3#s{eflags =
                 V3#s.eflags band 4294967294 bor (b2i(V8 =/= V9) band 1 bsl 0)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967279
                  bor
                  ((V6 bxor 1 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V6 bxor V9) band (1 bxor V9),
    S13 =
        S11#s{eflags =
                  S11#s.eflags band 4294965247
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = S20#s{eflags = S20#s.eflags band 4294967294 bor (V7 band 1 bsl 0)},
    {V22, V23} =
        case F_opsize =/= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 2}
        end,
    V24 = V23 * 32 + 0 + F_r,
    S25 = wt_gpr(V24, V9, V22),
    {ok, S25}.
i114_dec(F_r, P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_r,
    V6 = rt_gpr(V5, V3),
    V7 = (V3#s.eflags bsr 0) band 1,
    V8 = V6 - 1 - 0,
    V9 = V8 band (1 bsl (8 bsl V2) - 1),
    S10 =
        V3#s{eflags =
                 V3#s.eflags band 4294967294 bor (b2i(V8 < 0) band 1 bsl 0)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967279
                  bor
                  ((V6 bxor 1 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V6 bxor 1) band (V6 bxor V9),
    S13 =
        S11#s{eflags =
                  S11#s.eflags band 4294965247
                  bor
                  ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967167
                  bor
                  ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967231
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{eflags =
                  S15#s.eflags band 4294967291
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = S20#s{eflags = S20#s.eflags band 4294967294 bor (V7 band 1 bsl 0)},
    {V22, V23} =
        case F_opsize =/= 0 of
            true ->
                {S21, 1};
            false ->
                {S21, 2}
        end,
    V24 = V23 * 32 + 0 + F_r,
    S25 = wt_gpr(V24, V9, V22),
    {ok, S25}.
i115_inc(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eflags bsr 0) band 1,
    V4 = V1 + 1 + 0,
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (1 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{eflags = S16#s.eflags band 4294967294 bor (V3 band 1 bsl 0)},
    S18 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i116_dec(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eflags bsr 0) band 1,
    V4 = V1 - 1 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor 1) band (V1 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = S16#s{eflags = S16#s.eflags band 4294967294 bor (V3 band 1 bsl 0)},
    S18 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i117_inc(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.eflags bsr 0) band 1,
    V6 = V3 + 1 + 0,
    V7 = V6 band (1 bsl (8 bsl V2) - 1),
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V3 bxor 1 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V3 bxor V7) band (1 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = S18#s{eflags = S18#s.eflags band 4294967294 bor (V5 band 1 bsl 0)},
    S20 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V7, S19),
    {ok, S20}.
i118_dec(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.eflags bsr 0) band 1,
    V6 = V3 - 1 - 0,
    V7 = V6 band (1 bsl (8 bsl V2) - 1),
    S8 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967279
                 bor
                 ((V3 bxor 1 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V3 bxor 1) band (V3 bxor V7),
    S11 =
        S9#s{eflags =
                 S9#s.eflags band 4294965247
                 bor
                 ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967167
                  bor
                  ((V7 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967231
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{eflags =
                  S13#s.eflags band 4294967291
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = S18#s{eflags = S18#s.eflags band 4294967294 bor (V5 band 1 bsl 0)},
    S20 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V7, S19),
    {ok, S20}.
i119_test(F_m_mod, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = V1 band F_i band 255,
    S4 = S2#s{eflags = S2#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S5 = S4#s{eflags = S4#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S6 = S5#s{eflags = S5#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967167
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967231 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967291
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    {ok, S13}.
i120_not(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    S3 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, bnot V1, S2),
    {ok, S3}.
i121_neg(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = 0 - V1 - 0,
    V4 = V3 band 255,
    S5 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967279
                 bor
                 ((0 bxor V1 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (0 bxor V1) band (0 bxor V4),
    S8 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{eflags =
                  S10#s.eflags band 4294967291
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V4, S15),
    {ok, S16}.
i122_mul(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eax bsr 0) band 255 * V1,
    S4 = S2#s{eax = S2#s.eax band 4294901760 bor (V3 band 65535 bsl 0)},
    S5 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V3 > 255) band 1 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294965247 bor (b2i(V3 > 255) band 1 bsl 11)},
    {ok, S6}.
i123_imul(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eax bsr 0) band 255,
    V4 = sext(V3, 8) * sext(V1, 8),
    S5 = S2#s{eax = S2#s.eax band 4294901760 bor (V4 band 65535 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967294
                 bor
                 (b2i(V4 =/= sext(V4, 8)) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 (b2i(V4 =/= sext(V4, 8)) band 1 bsl 11)},
    V8 = V4 band 255,
    {ok, S7}.
i124_div(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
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
    V4 = (V3#s.eax bsr 0) band 65535,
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
    S8 = V5#s{eax = V5#s.eax band 4294967040 bor (V6 band 255 bsl 0)},
    S9 = S8#s{eax = S8#s.eax band 4294902015 bor (V7 band 255 bsl 8)},
    {ok, S9}.
i125_idiv(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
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
    V5 = (V3#s.eax bsr 0) band 65535,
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
    S10 = V8#s{eax = V8#s.eax band 4294967040 bor (V7 band 255 bsl 0)},
    S11 = S10#s{eax = S10#s.eax band 4294902015 bor (V9 band 255 bsl 8)},
    {ok, S11}.
i126_test(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    {V5, S6} = mr_immv_value(P, F_i_ext, S4),
    {V7, V8} =
        case F_opsize =/= 0 of
            true ->
                {S6, 1};
            false ->
                {S6, 2}
        end,
    V9 = V3 band V5 band (1 bsl (8 bsl V8) - 1),
    S10 = V7#s{eflags = V7#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    S11 = S10#s{eflags = S10#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S12 = S11#s{eflags = S11#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S13 =
        S12#s{eflags =
                  S12#s.eflags band 4294967167
                  bor
                  ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V15 = V9 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    {ok, S19}.
i127_not(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    S3 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, bnot V1, S2),
    {ok, S3}.
i128_neg(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V1),
    V5 = 0 - V3 - 0,
    V6 = V5 band (1 bsl (8 bsl V2) - 1),
    S7 =
        S4#s{eflags =
                 S4#s.eflags band 4294967294 bor (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967279
                 bor
                 ((0 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (0 bxor V3) band (0 bxor V6),
    S10 =
        S8#s{eflags =
                 S8#s.eflags band 4294965247
                 bor
                 ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967167
                  bor
                  ((V6 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{eflags =
                  S12#s.eflags band 4294967291
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i129_mul(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    V5 = V2 * 32,
    V6 = rt_gpr(V5, S4) * V3,
    {V12} =
        case V2 =:= 0 of
            true ->
                S7 =
                    S4#s{eax =
                             S4#s.eax band 4294901760
                             bor
                             (V6 band 65535 bsl 0)},
                {S7};
            false ->
                V8 = V2 * 32,
                S9 = wt_gpr(V8, V6, S4),
                V10 = V2 * 32 + 2,
                S11 = wt_gpr(V10, V6 bsr (8 bsl V2), S9),
                {S11}
        end,
    S13 =
        V12#s{eflags =
                  V12#s.eflags band 4294967294
                  bor
                  (b2i(V6 > 1 bsl (8 bsl V2) - 1) band 1 bsl 0)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  (b2i(V6 > 1 bsl (8 bsl V2) - 1) band 1 bsl 11)},
    {ok, S14}.
i130_imul(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    V5 = V2 * 32,
    V6 = rt_gpr(V5, S4),
    V7 = 8 bsl V2,
    V8 = 8 bsl V2,
    V9 = sext(V6, V7) * sext(V3, V8),
    {V15} =
        case V2 =:= 0 of
            true ->
                S10 =
                    S4#s{eax =
                             S4#s.eax band 4294901760
                             bor
                             (V9 band 65535 bsl 0)},
                {S10};
            false ->
                V11 = V2 * 32,
                S12 = wt_gpr(V11, V9, S4),
                V13 = V2 * 32 + 2,
                S14 = wt_gpr(V13, V9 bsr (8 bsl V2), S12),
                {S14}
        end,
    V16 = 8 bsl V2,
    S17 =
        V15#s{eflags =
                  V15#s.eflags band 4294967294
                  bor
                  (b2i(V9 =/= sext(V9, V16)) band 1 bsl 0)},
    V18 = 8 bsl V2,
    S19 =
        S17#s{eflags =
                  S17#s.eflags band 4294965247
                  bor
                  (b2i(V9 =/= sext(V9, V18)) band 1 bsl 11)},
    V20 = V9 band (1 bsl (8 bsl V2) - 1),
    {ok, S19}.
i131_div(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V1),
    {V5} =
        case V3 =:= 0 of
            true ->
                trap(0),
                {S4};
            false ->
                {S4}
        end,
    {V8, V9} =
        case V2 =:= 0 of
            true ->
                {V5, (V5#s.eax bsr 0) band 65535};
            false ->
                V6 = V2 * 32 + 2,
                V7 = V2 * 32,
                {V5, rt_gpr(V6, V5) bsl (8 bsl V2) bor rt_gpr(V7, V5)}
        end,
    {V10} =
        case V9 div V3 > 1 bsl (8 bsl V2) - 1 of
            true ->
                trap(0),
                {V8};
            false ->
                {V8}
        end,
    V11 = V9 div V3,
    V12 = V9 rem V3,
    {V19} =
        case V2 =:= 0 of
            true ->
                S13 =
                    V10#s{eax =
                              V10#s.eax band 4294967040
                              bor
                              (V11 band 255 bsl 0)},
                S14 =
                    S13#s{eax =
                              S13#s.eax band 4294902015
                              bor
                              (V12 band 255 bsl 8)},
                {S14};
            false ->
                V15 = V2 * 32,
                S16 = wt_gpr(V15, V11, V10),
                V17 = V2 * 32 + 2,
                S18 = wt_gpr(V17, V12, S16),
                {S18}
        end,
    {ok, V19}.
i132_idiv(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    {V5} =
        case V3 =:= 0 of
            true ->
                trap(0),
                {S4};
            false ->
                {S4}
        end,
    V6 = 8 bsl V2,
    V7 = sext(V3, V6),
    {V10, V11} =
        case V2 =:= 0 of
            true ->
                {V5, (V5#s.eax bsr 0) band 65535};
            false ->
                V8 = V2 * 32 + 2,
                V9 = V2 * 32,
                {V5, rt_gpr(V8, V5) bsl (8 bsl V2) bor rt_gpr(V9, V5)}
        end,
    V12 = 2 * (8 bsl V2),
    V13 = sext(V11, V12),
    V14 = V13 div V7,
    V15 = 8 bsl V2,
    {V16} =
        case V14 =/= sext(V14, V15) of
            true ->
                trap(0),
                {V10};
            false ->
                {V10}
        end,
    V17 = V13 rem V7,
    {V24} =
        case V2 =:= 0 of
            true ->
                S18 =
                    V16#s{eax =
                              V16#s.eax band 4294967040
                              bor
                              (V14 band 255 bsl 0)},
                S19 =
                    S18#s{eax =
                              S18#s.eax band 4294902015
                              bor
                              (V17 band 255 bsl 8)},
                {S19};
            false ->
                V20 = V2 * 32,
                S21 = wt_gpr(V20, V14, V16),
                V22 = V2 * 32 + 2,
                S23 = wt_gpr(V22, V17, S21),
                {S23}
        end,
    {ok, V24}.
i133_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = 8 bsl V6,
    {V8, S9} = mr_immv_value(P, F_i_ext, V5),
    {V10, V11} =
        case F_opsize =/= 0 of
            true ->
                {S9, 1};
            false ->
                {S9, 2}
        end,
    V12 = 8 bsl V11,
    V13 = sext(V3, V7) * sext(V8, V12),
    V14 = 8 bsl V2,
    S15 =
        V10#s{eflags =
                  V10#s.eflags band 4294967294
                  bor
                  (b2i(V13 =/= sext(V13, V14)) band 1 bsl 0)},
    V16 = 8 bsl V2,
    S17 =
        S15#s{eflags =
                  S15#s.eflags band 4294965247
                  bor
                  (b2i(V13 =/= sext(V13, V16)) band 1 bsl 11)},
    {V18, V19} =
        case F_opsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    V20 = V19 * 32 + 0 + F_m_r,
    S21 = wt_gpr(V20, V13 band (1 bsl (8 bsl V2) - 1), V18),
    {ok, S21}.
i134_imul(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = 8 bsl V6,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V5, 1};
            false ->
                {V5, 2}
        end,
    V10 = 8 bsl V9,
    V11 = sext(V3, V7) * sext(F_i, V10),
    V12 = 8 bsl V2,
    S13 =
        V8#s{eflags =
                 V8#s.eflags band 4294967294
                 bor
                 (b2i(V11 =/= sext(V11, V12)) band 1 bsl 0)},
    V14 = 8 bsl V2,
    S15 =
        S13#s{eflags =
                  S13#s.eflags band 4294965247
                  bor
                  (b2i(V11 =/= sext(V11, V14)) band 1 bsl 11)},
    {V16, V17} =
        case F_opsize =/= 0 of
            true ->
                {S15, 1};
            false ->
                {S15, 2}
        end,
    V18 = V17 * 32 + 0 + F_m_r,
    S19 = wt_gpr(V18, V11 band (1 bsl (8 bsl V2) - 1), V16),
    {ok, S19}.
i135_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsl 1 bor (V1 bsr 7)) band 255,
    S4 =
        S2#s{eflags = S2#s.eflags band 4294967294 bor (V3 band 1 band 1 bsl 0)},
    S5 =
        S4#s{eflags =
                 S4#s.eflags band 4294965247
                 bor
                 (((V3 bsr 7) band 1 bxor V3 band 1) band 1 bsl 11)},
    S6 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3, S5),
    {ok, S6}.
i136_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsr 1 bor (V1 bsl 7)) band 255,
    S4 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 0)},
    V5 = V3 bxor (V3 bsl 1),
    S6 =
        S4#s{eflags =
                 S4#s.eflags band 4294965247
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 11)},
    S7 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3, S6),
    {ok, S7}.
i137_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eflags bsr 0) band 1 bsl 8 bor V1,
    V4 = V3 bsl 1 bor (V3 bsr 8),
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor ((V4 bsr 8) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 (((V5 bsr 7) band 1 bxor (V4 bsr 8) band 1) band 1 bsl 11)},
    S8 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V5, S7),
    {ok, S8}.
i138_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eflags bsr 0) band 1 bsl 8 bor V1,
    V4 = V3 bsr 1 bor (V3 bsl 8),
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor ((V4 bsr 8) band 1 bsl 0)},
    V7 = V5 bxor (V5 bsl 1),
    S8 =
        S6#s{eflags =
                 S6#s.eflags band 4294965247
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V5, S8),
    {ok, S9}.
i139_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsl 1,
    V4 = V3 band 255,
    S5 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor ((V3 bsr 8) band 1 bsl 0)},
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294965247
                 bor
                 (((V4 bsr 7) band 1 bxor (V3 bsr 8) band 1) band 1 bsl 11)},
    S7 = S6#s{eflags = S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{eflags =
                 S9#s.eflags band 4294967291
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i140_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsr 1,
    S4 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor ((V1 bsr 0) band 1 bsl 0)},
    S5 =
        S4#s{eflags =
                 S4#s.eflags band 4294965247
                 bor
                 ((V1 bsr 7) band 1 band 1 bsl 11)},
    S6 = S5#s{eflags = S5#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967167
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967231 bor (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{eflags =
                 S8#s.eflags band 4294967291
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3, S13),
    {ok, S14}.
i141_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = sext(V1, 8),
    V4 = (V3 bsr 1) band 255,
    S5 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor ((V3 bsr 0) band 1 bsl 0)},
    S6 = S5#s{eflags = S5#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
    S7 = S6#s{eflags = S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967167
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{eflags =
                 S8#s.eflags band 4294967231 bor (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{eflags =
                 S9#s.eflags band 4294967291
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i142_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V13, V14} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem V8,
                V10 =
                    (V3 bsl V9 bor (V3 bsr (V8 - V9)))
                    band
                    (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             (V10 band 1 band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              (((V10 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                V10 band 1)
                               band
                               1
                               bsl
                               11)},
                {S12, V10}
        end,
    S15 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V14, V13),
    {ok, S15}.
i143_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V14, V15} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem V8,
                V10 =
                    (V3 bsr V9 bor (V3 bsl (V8 - V9)))
                    band
                    (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 0)},
                V12 = V10 bxor (V10 bsl 1),
                S13 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                {S13, V10}
        end,
    S16 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V15, V14),
    {ok, S16}.
i144_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V15, V16} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem (V8 + 1),
                V10 = (V5#s.eflags bsr 0) band 1 bsl V8 bor V3,
                V11 = V10 bsl V9 bor (V10 bsr (V8 + 1 - V9)),
                V12 = V11 band (1 bsl (8 bsl V2) - 1),
                S13 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V11 bsr V8) band 1 bsl 0)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294965247
                              bor
                              (((V12 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                (V11 bsr V8) band 1)
                               band
                               1
                               bsl
                               11)},
                {S14, V12}
        end,
    S17 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i145_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V16, V17} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem (V8 + 1),
                V10 = (V5#s.eflags bsr 0) band 1 bsl V8 bor V3,
                V11 = V10 bsr V9 bor (V10 bsl (V8 + 1 - V9)),
                V12 = V11 band (1 bsl (8 bsl V2) - 1),
                S13 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V11 bsr V8) band 1 bsl 0)},
                V14 = V12 bxor (V12 bsl 1),
                S15 =
                    S13#s{eflags =
                              S13#s.eflags band 4294965247
                              bor
                              ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                {S15, V12}
        end,
    S18 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i146_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V21, V22} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V3 bsl V7,
                V10 = V9 band (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V9 bsr V8) band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              (((V10 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                (V9 bsr V8) band 1)
                               band
                               1
                               bsl
                               11)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967167
                              bor
                              ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967231
                              bor
                              (b2i(V10 =:= 0) band 1 bsl 6)},
                V16 = V10 band 255,
                V17 = V16 bxor (V16 bsr 4),
                V18 = V17 bxor (V17 bsr 2),
                V19 = V18 bxor (V18 bsr 1),
                S20 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967291
                              bor
                              (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
                {S20, V10}
        end,
    S23 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V22, V21),
    {ok, S23}.
i147_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V20, V21} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V3 bsr V7,
                S10 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V3 bsr (V7 - 1)) band 1 bsl 0)},
                S11 =
                    S10#s{eflags =
                              S10#s.eflags band 4294965247
                              bor
                              ((V3 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967167
                              bor
                              ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967231
                              bor
                              (b2i(V9 =:= 0) band 1 bsl 6)},
                V15 = V9 band 255,
                V16 = V15 bxor (V15 bsr 4),
                V17 = V16 bxor (V16 bsr 2),
                V18 = V17 bxor (V17 bsr 1),
                S19 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967291
                              bor
                              (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
                {S19, V9}
        end,
    S22 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V21, V20),
    {ok, S22}.
i148_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = 1 band V6,
    {V21, V22} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = sext(V3, V8),
                V10 = (V9 bsr V7) band (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V9 bsr (V7 - 1)) band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              (0 band 1 bsl 11)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967167
                              bor
                              ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967231
                              bor
                              (b2i(V10 =:= 0) band 1 bsl 6)},
                V16 = V10 band 255,
                V17 = V16 bxor (V16 bsr 4),
                V18 = V17 bxor (V17 bsr 2),
                V19 = V18 bxor (V18 bsr 1),
                S20 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967291
                              bor
                              (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
                {S20, V10}
        end,
    S23 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V22, V21),
    {ok, S23}.
i149_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V9, V10} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 8,
                V6 = (V1 bsl V5 bor (V1 bsr (8 - V5))) band 255,
                S7 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             (V6 band 1 band 1 bsl 0)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294965247
                             bor
                             (((V6 bsr 7) band 1 bxor V6 band 1) band 1 bsl 11)},
                {S8, V6}
        end,
    S11 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i150_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V10, V11} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 8,
                V6 = (V1 bsr V5 bor (V1 bsl (8 - V5))) band 255,
                S7 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 0)},
                V8 = V6 bxor (V6 bsl 1),
                S9 =
                    S7#s{eflags =
                             S7#s.eflags band 4294965247
                             bor
                             ((V8 bsr 7) band 1 band 1 bsl 11)},
                {S9, V6}
        end,
    S12 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V11, V10),
    {ok, S12}.
i151_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V11, V12} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 9,
                V6 = (S2#s.eflags bsr 0) band 1 bsl 8 bor V1,
                V7 = V6 bsl V5 bor (V6 bsr (9 - V5)),
                V8 = V7 band 255,
                S9 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V7 bsr 8) band 1 bsl 0)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294965247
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
i152_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V12, V13} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 9,
                V6 = (S2#s.eflags bsr 0) band 1 bsl 8 bor V1,
                V7 = V6 bsr V5 bor (V6 bsl (9 - V5)),
                V8 = V7 band 255,
                S9 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V7 bsr 8) band 1 bsl 0)},
                V10 = V8 bxor (V8 bsl 1),
                S11 =
                    S9#s{eflags =
                             S9#s.eflags band 4294965247
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 11)},
                {S11, V8}
        end,
    S14 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V13, V12),
    {ok, S14}.
i153_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsl V4,
                V6 = V5 band 255,
                S7 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V5 bsr 8) band 1 bsl 0)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294965247
                             bor
                             (((V6 bsr 7) band 1 bxor (V5 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967167
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{eflags =
                              S10#s.eflags band 4294967231
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{eflags =
                              S11#s.eflags band 4294967291
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i154_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V16, V17} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsr V4,
                S6 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V1 bsr (V4 - 1)) band 1 bsl 0)},
                S7 =
                    S6#s{eflags =
                             S6#s.eflags band 4294965247
                             bor
                             ((V1 bsr 7) band 1 band 1 bsl 11)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967167
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967231
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{eflags =
                              S10#s.eflags band 4294967291
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i155_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.ecx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = sext(V1, 8),
                V6 = (V5 bsr V4) band 255,
                S7 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V5 bsr (V4 - 1)) band 1 bsl 0)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967167
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{eflags =
                              S10#s.eflags band 4294967231
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{eflags =
                              S11#s.eflags band 4294967291
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i156_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V14, V15} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = V8 rem V9,
                V11 =
                    (V3 bsl V10 bor (V3 bsr (V9 - V10)))
                    band
                    (1 bsl (8 bsl V2) - 1),
                S12 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             (V11 band 1 band 1 bsl 0)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294965247
                              bor
                              (((V11 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                V11 band 1)
                               band
                               1
                               bsl
                               11)},
                {S13, V11}
        end,
    S16 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V15, V14),
    {ok, S16}.
i157_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V15, V16} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = V8 rem V9,
                V11 =
                    (V3 bsr V10 bor (V3 bsl (V9 - V10)))
                    band
                    (1 bsl (8 bsl V2) - 1),
                S12 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 0)},
                V13 = V11 bxor (V11 bsl 1),
                S14 =
                    S12#s{eflags =
                              S12#s.eflags band 4294965247
                              bor
                              ((V13 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                {S14, V11}
        end,
    S17 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i158_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V16, V17} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = V8 rem (V9 + 1),
                V11 = (V6#s.eflags bsr 0) band 1 bsl V9 bor V3,
                V12 = V11 bsl V10 bor (V11 bsr (V9 + 1 - V10)),
                V13 = V12 band (1 bsl (8 bsl V2) - 1),
                S14 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             ((V12 bsr V9) band 1 bsl 0)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294965247
                              bor
                              (((V13 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                (V12 bsr V9) band 1)
                               band
                               1
                               bsl
                               11)},
                {S15, V13}
        end,
    S18 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i159_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V17, V18} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = V8 rem (V9 + 1),
                V11 = (V6#s.eflags bsr 0) band 1 bsl V9 bor V3,
                V12 = V11 bsr V10 bor (V11 bsl (V9 + 1 - V10)),
                V13 = V12 band (1 bsl (8 bsl V2) - 1),
                S14 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             ((V12 bsr V9) band 1 bsl 0)},
                V15 = V13 bxor (V13 bsl 1),
                S16 =
                    S14#s{eflags =
                              S14#s.eflags band 4294965247
                              bor
                              ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                {S16, V13}
        end,
    S19 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i160_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V22, V23} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = V3 bsl V8,
                V11 = V10 band (1 bsl (8 bsl V2) - 1),
                S12 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             ((V10 bsr V9) band 1 bsl 0)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294965247
                              bor
                              (((V11 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                (V10 bsr V9) band 1)
                               band
                               1
                               bsl
                               11)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967167
                              bor
                              ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S16 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967231
                              bor
                              (b2i(V11 =:= 0) band 1 bsl 6)},
                V17 = V11 band 255,
                V18 = V17 bxor (V17 bsr 4),
                V19 = V18 bxor (V18 bsr 2),
                V20 = V19 bxor (V19 bsr 1),
                S21 =
                    S16#s{eflags =
                              S16#s.eflags band 4294967291
                              bor
                              (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
                {S21, V11}
        end,
    S24 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V23, V22),
    {ok, S24}.
i161_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V21, V22} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = V3 bsr V8,
                S11 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             ((V3 bsr (V8 - 1)) band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              ((V3 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967167
                              bor
                              ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967231
                              bor
                              (b2i(V10 =:= 0) band 1 bsl 6)},
                V16 = V10 band 255,
                V17 = V16 bxor (V16 bsr 4),
                V18 = V17 bxor (V17 bsr 2),
                V19 = V18 bxor (V18 bsr 1),
                S20 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967291
                              bor
                              (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
                {S20, V10}
        end,
    S23 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V22, V21),
    {ok, S23}.
i162_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    V5 = (S4#s.ecx bsr 0) band 255,
    {V6, V7} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V8 = V5 band V7,
    {V22, V23} =
        case V8 =:= 0 of
            true ->
                {V6, V3};
            false ->
                V9 = 8 bsl V2,
                V10 = sext(V3, V9),
                V11 = (V10 bsr V8) band (1 bsl (8 bsl V2) - 1),
                S12 =
                    V6#s{eflags =
                             V6#s.eflags band 4294967294
                             bor
                             ((V10 bsr (V8 - 1)) band 1 bsl 0)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294965247
                              bor
                              (0 band 1 bsl 11)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967167
                              bor
                              ((V11 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S16 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967231
                              bor
                              (b2i(V11 =:= 0) band 1 bsl 6)},
                V17 = V11 band 255,
                V18 = V17 bxor (V17 bsr 4),
                V19 = V18 bxor (V18 bsr 2),
                V20 = V19 bxor (V19 bsr 1),
                S21 =
                    S16#s{eflags =
                              S16#s.eflags band 4294967291
                              bor
                              (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
                {S21, V11}
        end,
    S24 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V23, V22),
    {ok, S24}.
i163_rol(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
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
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             (V5 band 1 band 1 bsl 0)},
                S7 =
                    S6#s{eflags =
                             S6#s.eflags band 4294965247
                             bor
                             (((V5 bsr 7) band 1 bxor V5 band 1) band 1 bsl 11)},
                {S7, V5}
        end,
    S10 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, V8),
    {ok, S10}.
i164_ror(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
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
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 0)},
                V7 = V5 bxor (V5 bsl 1),
                S8 =
                    S6#s{eflags =
                             S6#s.eflags band 4294965247
                             bor
                             ((V7 bsr 7) band 1 band 1 bsl 11)},
                {S8, V5}
        end,
    S11 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i165_rcl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V10, V11} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 9,
                V5 = (S2#s.eflags bsr 0) band 1 bsl 8 bor V1,
                V6 = V5 bsl V4 bor (V5 bsr (9 - V4)),
                V7 = V6 band 255,
                S8 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V6 bsr 8) band 1 bsl 0)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294965247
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
i166_rcr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 31,
    {V11, V12} =
        case V3 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V4 = V3 rem 9,
                V5 = (S2#s.eflags bsr 0) band 1 bsl 8 bor V1,
                V6 = V5 bsr V4 bor (V5 bsl (9 - V4)),
                V7 = V6 band 255,
                S8 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V6 bsr 8) band 1 bsl 0)},
                V9 = V7 bxor (V7 bsl 1),
                S10 =
                    S8#s{eflags =
                             S8#s.eflags band 4294965247
                             bor
                             ((V9 bsr 7) band 1 band 1 bsl 11)},
                {S10, V7}
        end,
    S13 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V12, V11),
    {ok, S13}.
i167_shl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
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
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V4 bsr 8) band 1 bsl 0)},
                S7 =
                    S6#s{eflags =
                             S6#s.eflags band 4294965247
                             bor
                             (((V5 bsr 7) band 1 bxor (V4 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967167
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967231
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{eflags =
                              S10#s.eflags band 4294967291
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i168_shr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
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
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V1 bsr (V3 - 1)) band 1 bsl 0)},
                S6 =
                    S5#s{eflags =
                             S5#s.eflags band 4294965247
                             bor
                             ((V1 bsr 7) band 1 band 1 bsl 11)},
                S7 =
                    S6#s{eflags =
                             S6#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294967167
                             bor
                             ((V4 bsr 7) band 1 band 1 bsl 7)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967231
                             bor
                             (b2i(V4 =:= 0) band 1 bsl 6)},
                V10 = V4 band 255,
                V11 = V10 bxor (V10 bsr 4),
                V12 = V11 bxor (V11 bsr 2),
                V13 = V12 bxor (V12 bsr 1),
                S14 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967291
                             bor
                             (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
                {S14, V4}
        end,
    S17 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i169_sar(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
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
                    S2#s{eflags =
                             S2#s.eflags band 4294967294
                             bor
                             ((V4 bsr (V3 - 1)) band 1 bsl 0)},
                S7 =
                    S6#s{eflags =
                             S6#s.eflags band 4294965247 bor (0 band 1 bsl 11)},
                S8 =
                    S7#s{eflags =
                             S7#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967167
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967231
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{eflags =
                              S10#s.eflags band 4294967291
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i170_rol(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V13, V14} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem V8,
                V10 =
                    (V3 bsl V9 bor (V3 bsr (V8 - V9)))
                    band
                    (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             (V10 band 1 band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              (((V10 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                V10 band 1)
                               band
                               1
                               bsl
                               11)},
                {S12, V10}
        end,
    S15 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V14, V13),
    {ok, S15}.
i171_ror(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V14, V15} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem V8,
                V10 =
                    (V3 bsr V9 bor (V3 bsl (V8 - V9)))
                    band
                    (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 0)},
                V12 = V10 bxor (V10 bsl 1),
                S13 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              ((V12 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                {S13, V10}
        end,
    S16 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V15, V14),
    {ok, S16}.
i172_rcl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V15, V16} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem (V8 + 1),
                V10 = (V5#s.eflags bsr 0) band 1 bsl V8 bor V3,
                V11 = V10 bsl V9 bor (V10 bsr (V8 + 1 - V9)),
                V12 = V11 band (1 bsl (8 bsl V2) - 1),
                S13 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V11 bsr V8) band 1 bsl 0)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294965247
                              bor
                              (((V12 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                (V11 bsr V8) band 1)
                               band
                               1
                               bsl
                               11)},
                {S14, V12}
        end,
    S17 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i173_rcr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V16, V17} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V7 rem (V8 + 1),
                V10 = (V5#s.eflags bsr 0) band 1 bsl V8 bor V3,
                V11 = V10 bsr V9 bor (V10 bsl (V8 + 1 - V9)),
                V12 = V11 band (1 bsl (8 bsl V2) - 1),
                S13 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V11 bsr V8) band 1 bsl 0)},
                V14 = V12 bxor (V12 bsl 1),
                S15 =
                    S13#s{eflags =
                              S13#s.eflags band 4294965247
                              bor
                              ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                {S15, V12}
        end,
    S18 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i174_shl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V21, V22} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V3 bsl V7,
                V10 = V9 band (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V9 bsr V8) band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              (((V10 bsr (8 bsl V2 - 1)) band 1
                                bxor
                                (V9 bsr V8) band 1)
                               band
                               1
                               bsl
                               11)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967167
                              bor
                              ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967231
                              bor
                              (b2i(V10 =:= 0) band 1 bsl 6)},
                V16 = V10 band 255,
                V17 = V16 bxor (V16 bsr 4),
                V18 = V17 bxor (V17 bsr 2),
                V19 = V18 bxor (V18 bsr 1),
                S20 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967291
                              bor
                              (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
                {S20, V10}
        end,
    S23 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V22, V21),
    {ok, S23}.
i175_shr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V20, V21} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = V3 bsr V7,
                S10 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V3 bsr (V7 - 1)) band 1 bsl 0)},
                S11 =
                    S10#s{eflags =
                              S10#s.eflags band 4294965247
                              bor
                              ((V3 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967167
                              bor
                              ((V9 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967231
                              bor
                              (b2i(V9 =:= 0) band 1 bsl 6)},
                V15 = V9 band 255,
                V16 = V15 bxor (V15 bsr 4),
                V17 = V16 bxor (V16 bsr 2),
                V18 = V17 bxor (V17 bsr 1),
                S19 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967291
                              bor
                              (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
                {S19, V9}
        end,
    S22 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V21, V20),
    {ok, S22}.
i176_sar(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case V2 =:= 3 of
            true ->
                {S4, 63};
            false ->
                {S4, 31}
        end,
    V7 = F_i band V6,
    {V21, V22} =
        case V7 =:= 0 of
            true ->
                {V5, V3};
            false ->
                V8 = 8 bsl V2,
                V9 = sext(V3, V8),
                V10 = (V9 bsr V7) band (1 bsl (8 bsl V2) - 1),
                S11 =
                    V5#s{eflags =
                             V5#s.eflags band 4294967294
                             bor
                             ((V9 bsr (V7 - 1)) band 1 bsl 0)},
                S12 =
                    S11#s{eflags =
                              S11#s.eflags band 4294965247
                              bor
                              (0 band 1 bsl 11)},
                S13 =
                    S12#s{eflags =
                              S12#s.eflags band 4294967279
                              bor
                              (0 band 1 bsl 4)},
                S14 =
                    S13#s{eflags =
                              S13#s.eflags band 4294967167
                              bor
                              ((V10 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S15 =
                    S14#s{eflags =
                              S14#s.eflags band 4294967231
                              bor
                              (b2i(V10 =:= 0) band 1 bsl 6)},
                V16 = V10 band 255,
                V17 = V16 bxor (V16 bsr 4),
                V18 = V17 bxor (V17 bsr 2),
                V19 = V18 bxor (V18 bsr 1),
                S20 =
                    S15#s{eflags =
                              S15#s.eflags band 4294967291
                              bor
                              (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
                {S20, V10}
        end,
    S23 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V22, V21),
    {ok, S23}.
i177_cbw(P = {0, 0, 1, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    S2 = S#s{eax = S#s.eax band 4294901760 bor (sext(V1, 8) band 65535 bsl 0)},
    {ok, S2}.
i178_cwd(P = {0, 0, 1, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case (S#s.eax bsr 0) band 65535 bsr 15 =/= 0 of
            true ->
                {S, 65535};
            false ->
                {S, 0}
        end,
    S3 = V1#s{edx = V1#s.edx band 4294901760 bor (V2 band 65535 bsl 0)},
    {ok, S3}.
i179_daa(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = (S#s.eflags bsr 0) band 1,
    S3 = S#s{eflags = S#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    {V7} =
        case
            V1 band 15 > 9
            orelse
            (S3#s.eflags bsr 4) band 1 =/= 0
        of
            true ->
                S4 =
                    S3#s{eax =
                             S3#s.eax band 4294967040
                             bor
                             (((S3#s.eax bsr 0) band 255 + 6) band 255 bsl 0)},
                S5 =
                    S4#s{eflags =
                             S4#s.eflags band 4294967294
                             bor
                             ((V2 bor b2i(V1 + 6 > 255)) band 1 bsl 0)},
                S6 =
                    S5#s{eflags =
                             S5#s.eflags band 4294967279 bor (1 band 1 bsl 4)},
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
                    V7#s{eax =
                             V7#s.eax band 4294967040
                             bor
                             (((V7#s.eax bsr 0) band 255 + 96) band 255 bsl 0)},
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967294 bor (1 band 1 bsl 0)},
                {S9};
            false ->
                S10 =
                    V7#s{eflags =
                             V7#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
                {S10}
        end,
    V12 = (V11#s.eax bsr 0) band 255,
    S13 =
        V11#s{eflags =
                  V11#s.eflags band 4294967167
                  bor
                  ((V12 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V15 = V12 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    {ok, S19}.
i180_das(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
    V2 = (S#s.eflags bsr 0) band 1,
    {V6, V7} =
        case
            V1 band 15 > 9
            orelse
            (S#s.eflags bsr 4) band 1 =/= 0
        of
            true ->
                S3 =
                    S#s{eax =
                            S#s.eax band 4294967040
                            bor
                            (((S#s.eax bsr 0) band 255 - 6) band 255 bsl 0)},
                V4 = V2 bor b2i(V1 < 6),
                S5 =
                    S3#s{eflags =
                             S3#s.eflags band 4294967279 bor (1 band 1 bsl 4)},
                {S5, V4};
            false ->
                {S, 0}
        end,
    S8 = V6#s{eflags = V6#s.eflags band 4294967294 bor (V7 band 1 bsl 0)},
    {V11} =
        case
            V1 > 153
            orelse
            V2 =/= 0
        of
            true ->
                S9 =
                    S8#s{eax =
                             S8#s.eax band 4294967040
                             bor
                             (((S8#s.eax bsr 0) band 255 - 96) band 255 bsl 0)},
                S10 =
                    S9#s{eflags =
                             S9#s.eflags band 4294967294 bor (1 band 1 bsl 0)},
                {S10};
            false ->
                {S8}
        end,
    V12 = (V11#s.eax bsr 0) band 255,
    S13 =
        V11#s{eflags =
                  V11#s.eflags band 4294967167
                  bor
                  ((V12 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V15 = V12 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{eflags =
                  S14#s.eflags band 4294967291
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    {ok, S19}.
i181_aaa(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V6} =
        case
            (S#s.eax bsr 0) band 255 band 15 > 9
            orelse
            (S#s.eflags bsr 4) band 1 =/= 0
        of
            true ->
                S1 =
                    S#s{eax =
                            S#s.eax band 4294901760
                            bor
                            (((S#s.eax bsr 0) band 65535 + 262) band 65535
                             bsl
                             0)},
                S2 =
                    S1#s{eflags =
                             S1#s.eflags band 4294967279 bor (1 band 1 bsl 4)},
                S3 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294 bor (1 band 1 bsl 0)},
                {S3};
            false ->
                S4 =
                    S#s{eflags =
                            S#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S5 =
                    S4#s{eflags =
                             S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
                {S5}
        end,
    S7 =
        V6#s{eax =
                 V6#s.eax band 4294967040
                 bor
                 ((V6#s.eax bsr 0) band 255 band 15 band 255 bsl 0)},
    {ok, S7}.
i182_aas(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V6} =
        case
            (S#s.eax bsr 0) band 255 band 15 > 9
            orelse
            (S#s.eflags bsr 4) band 1 =/= 0
        of
            true ->
                S1 =
                    S#s{eax =
                            S#s.eax band 4294901760
                            bor
                            (((S#s.eax bsr 0) band 65535 - 262) band 65535
                             bsl
                             0)},
                S2 =
                    S1#s{eflags =
                             S1#s.eflags band 4294967279 bor (1 band 1 bsl 4)},
                S3 =
                    S2#s{eflags =
                             S2#s.eflags band 4294967294 bor (1 band 1 bsl 0)},
                {S3};
            false ->
                S4 =
                    S#s{eflags =
                            S#s.eflags band 4294967279 bor (0 band 1 bsl 4)},
                S5 =
                    S4#s{eflags =
                             S4#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
                {S5}
        end,
    S7 =
        V6#s{eax =
                 V6#s.eax band 4294967040
                 bor
                 ((V6#s.eax bsr 0) band 255 band 15 band 255 bsl 0)},
    {ok, S7}.
i183_aam(F_i, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1} =
        case F_i =:= 0 of
            true ->
                trap(0),
                {S};
            false ->
                {S}
        end,
    V2 = (V1#s.eax bsr 0) band 255,
    S3 = V1#s{eax = V1#s.eax band 4294902015 bor (V2 div F_i band 255 bsl 8)},
    S4 = S3#s{eax = S3#s.eax band 4294967040 bor (V2 rem F_i band 255 bsl 0)},
    V5 = (S4#s.eax bsr 0) band 255,
    S6 =
        S4#s{eflags =
                 S4#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967231 bor (b2i(V5 =:= 0) band 1 bsl 6)},
    V8 = V5 band 255,
    V9 = V8 bxor (V8 bsr 4),
    V10 = V9 bxor (V9 bsr 2),
    V11 = V10 bxor (V10 bsr 1),
    S12 =
        S7#s{eflags =
                 S7#s.eflags band 4294967291
                 bor
                 (b2i(V11 band 1 =:= 0) band 1 bsl 2)},
    {ok, S12}.
i184_aad(F_i, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = ((S#s.eax bsr 0) band 255 + (S#s.eax bsr 8) band 255 * F_i) band 255,
    S2 = S#s{eax = S#s.eax band 4294901760 bor (V1 band 65535 bsl 0)},
    S3 =
        S2#s{eflags =
                 S2#s.eflags band 4294967167
                 bor
                 ((V1 bsr 7) band 1 band 1 bsl 7)},
    S4 =
        S3#s{eflags =
                 S3#s.eflags band 4294967231 bor (b2i(V1 =:= 0) band 1 bsl 6)},
    V5 = V1 band 255,
    V6 = V5 bxor (V5 bsr 4),
    V7 = V6 bxor (V6 bsr 2),
    V8 = V7 bxor (V7 bsr 1),
    S9 =
        S4#s{eflags =
                 S4#s.eflags band 4294967291
                 bor
                 (b2i(V8 band 1 =:= 0) band 1 bsl 2)},
    {ok, S9}.
i185_movsb(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V63} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                {V16, V17} =
                    case F_seg =/= 0 of
                        true ->
                            {V13, F_seg - 1};
                        false ->
                            {V13, 3}
                    end,
                {V18, V19} =
                    case F_adsize =/= 0 of
                        true ->
                            {V16, 1};
                        false ->
                            {V16, 2}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                {V26, V27} =
                    case V17 =:= 4 of
                        true ->
                            {V22, V22#s.fs_base};
                        false ->
                            {V24, V25} =
                                case V17 =:= 5 of
                                    true ->
                                        {V22, V22#s.gs_base};
                                    false ->
                                        {V22, 0}
                                end,
                            {V24, V25}
                    end,
                V28 = (V21 band (1 bsl (8 bsl V23) - 1) + V27) band 4294967295,
                {V29, S30} = rd8(V28, V26),
                S31 = wr8(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -1};
                        false ->
                            {S31, 1}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 1};
                        false ->
                            {V32, 2}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 1};
                        false ->
                            {V34, 2}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -1};
                        false ->
                            {S40, 1}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 1};
                        false ->
                            {V41, 2}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 1};
                        false ->
                            {V43, 2}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 1};
                                    false ->
                                        {S49, 2}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 1};
                                    false ->
                                        {V50, 2}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 1};
                                    false ->
                                        {V53, 2}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc band 4294967295},
                                        {S60};
                                    false ->
                                        {S59}
                                end,
                            {V61};
                        false ->
                            {S49}
                    end,
                {V62};
            false ->
                {V7}
        end,
    {ok, V63}.
i186_movsw(P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V63} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                {V16, V17} =
                    case F_seg =/= 0 of
                        true ->
                            {V13, F_seg - 1};
                        false ->
                            {V13, 3}
                    end,
                {V18, V19} =
                    case F_adsize =/= 0 of
                        true ->
                            {V16, 1};
                        false ->
                            {V16, 2}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                {V26, V27} =
                    case V17 =:= 4 of
                        true ->
                            {V22, V22#s.fs_base};
                        false ->
                            {V24, V25} =
                                case V17 =:= 5 of
                                    true ->
                                        {V22, V22#s.gs_base};
                                    false ->
                                        {V22, 0}
                                end,
                            {V24, V25}
                    end,
                V28 = (V21 band (1 bsl (8 bsl V23) - 1) + V27) band 4294967295,
                {V29, S30} = rd16(V28, V26),
                S31 = wr16(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -2};
                        false ->
                            {S31, 2}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 1};
                        false ->
                            {V32, 2}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 1};
                        false ->
                            {V34, 2}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -2};
                        false ->
                            {S40, 2}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 1};
                        false ->
                            {V41, 2}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 1};
                        false ->
                            {V43, 2}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 1};
                                    false ->
                                        {S49, 2}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 1};
                                    false ->
                                        {V50, 2}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 1};
                                    false ->
                                        {V53, 2}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc band 4294967295},
                                        {S60};
                                    false ->
                                        {S59}
                                end,
                            {V61};
                        false ->
                            {S49}
                    end,
                {V62};
            false ->
                {V7}
        end,
    {ok, V63}.
i187_cmpsb(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V77} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V11, V12} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 1};
                        false ->
                            {V11, 2}
                    end,
                {V19, V20} =
                    case V10 =:= 4 of
                        true ->
                            {V15, V15#s.fs_base};
                        false ->
                            {V17, V18} =
                                case V10 =:= 5 of
                                    true ->
                                        {V15, V15#s.gs_base};
                                    false ->
                                        {V15, 0}
                                end,
                            {V17, V18}
                    end,
                V21 = (V14 band (1 bsl (8 bsl V16) - 1) + V20) band 4294967295,
                {V22, S23} = rd8(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 1};
                        false ->
                            {S23, 2}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                V30 = (V27 band (1 bsl (8 bsl V29) - 1) + 0) band 4294967295,
                {V31, S32} = rd8(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 255,
                S35 =
                    S32#s{eflags =
                              S32#s.eflags band 4294967294
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{eflags =
                              S35#s.eflags band 4294967279
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{eflags =
                              S36#s.eflags band 4294965247
                              bor
                              ((V37 bsr 7) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{eflags =
                              S38#s.eflags band 4294967167
                              bor
                              ((V34 bsr 7) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{eflags =
                              S39#s.eflags band 4294967231
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{eflags =
                              S40#s.eflags band 4294967291
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -1};
                        false ->
                            {S45, 1}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 1};
                        false ->
                            {V46, 2}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 1};
                        false ->
                            {V48, 2}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -1};
                        false ->
                            {S54, 1}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 1};
                        false ->
                            {V55, 2}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 1};
                        false ->
                            {V57, 2}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 1};
                                    false ->
                                        {S63, 2}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 1};
                                    false ->
                                        {V64, 2}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 1};
                                    false ->
                                        {V67, 2}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.eflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc band 4294967295},
                                        {S74};
                                    false ->
                                        {S73}
                                end,
                            {V75};
                        false ->
                            {S63}
                    end,
                {V76};
            false ->
                {V7}
        end,
    {ok, V77}.
i188_cmpsw(P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V77} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V11, V12} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 1};
                        false ->
                            {V11, 2}
                    end,
                {V19, V20} =
                    case V10 =:= 4 of
                        true ->
                            {V15, V15#s.fs_base};
                        false ->
                            {V17, V18} =
                                case V10 =:= 5 of
                                    true ->
                                        {V15, V15#s.gs_base};
                                    false ->
                                        {V15, 0}
                                end,
                            {V17, V18}
                    end,
                V21 = (V14 band (1 bsl (8 bsl V16) - 1) + V20) band 4294967295,
                {V22, S23} = rd16(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 1};
                        false ->
                            {S23, 2}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                V30 = (V27 band (1 bsl (8 bsl V29) - 1) + 0) band 4294967295,
                {V31, S32} = rd16(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 65535,
                S35 =
                    S32#s{eflags =
                              S32#s.eflags band 4294967294
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{eflags =
                              S35#s.eflags band 4294967279
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{eflags =
                              S36#s.eflags band 4294965247
                              bor
                              ((V37 bsr 15) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{eflags =
                              S38#s.eflags band 4294967167
                              bor
                              ((V34 bsr 15) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{eflags =
                              S39#s.eflags band 4294967231
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{eflags =
                              S40#s.eflags band 4294967291
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -2};
                        false ->
                            {S45, 2}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 1};
                        false ->
                            {V46, 2}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 1};
                        false ->
                            {V48, 2}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -2};
                        false ->
                            {S54, 2}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 1};
                        false ->
                            {V55, 2}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 1};
                        false ->
                            {V57, 2}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 1};
                                    false ->
                                        {S63, 2}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 1};
                                    false ->
                                        {V64, 2}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 1};
                                    false ->
                                        {V67, 2}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.eflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc band 4294967295},
                                        {S74};
                                    false ->
                                        {S73}
                                end,
                            {V75};
                        false ->
                            {S63}
                    end,
                {V76};
            false ->
                {V7}
        end,
    {ok, V77}.
i189_stosb(P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V40} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                V16 = (V13#s.eax bsr 0) band 255,
                S17 = wr8(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -1};
                        false ->
                            {S17, 1}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 1};
                        false ->
                            {V20, 2}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 1};
                                    false ->
                                        {S26, 2}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 1};
                                    false ->
                                        {V27, 2}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 1};
                                    false ->
                                        {V30, 2}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc band 4294967295},
                                        {S37};
                                    false ->
                                        {S36}
                                end,
                            {V38};
                        false ->
                            {S26}
                    end,
                {V39};
            false ->
                {V7}
        end,
    {ok, V40}.
i190_stosw(P = {0, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V40} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                V16 = (V13#s.eax bsr 0) band 65535,
                S17 = wr16(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -2};
                        false ->
                            {S17, 2}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 1};
                        false ->
                            {V20, 2}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 1};
                                    false ->
                                        {S26, 2}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 1};
                                    false ->
                                        {V27, 2}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 1};
                                    false ->
                                        {V30, 2}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc band 4294967295},
                                        {S37};
                                    false ->
                                        {S36}
                                end,
                            {V38};
                        false ->
                            {S26}
                    end,
                {V39};
            false ->
                {V7}
        end,
    {ok, V40}.
i191_lodsb(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V47} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V11, V12} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 1};
                        false ->
                            {V11, 2}
                    end,
                {V19, V20} =
                    case V10 =:= 4 of
                        true ->
                            {V15, V15#s.fs_base};
                        false ->
                            {V17, V18} =
                                case V10 =:= 5 of
                                    true ->
                                        {V15, V15#s.gs_base};
                                    false ->
                                        {V15, 0}
                                end,
                            {V17, V18}
                    end,
                V21 = (V14 band (1 bsl (8 bsl V16) - 1) + V20) band 4294967295,
                {V22, S23} = rd8(V21, V19),
                S24 =
                    S23#s{eax =
                              S23#s.eax band 4294967040
                              bor
                              (V22 band 255 bsl 0)},
                {V25, V26} =
                    case (S24#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -1};
                        false ->
                            {S24, 1}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 1};
                        false ->
                            {V25, 2}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 1};
                        false ->
                            {V27, 2}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 1};
                                    false ->
                                        {S33, 2}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 1};
                                    false ->
                                        {V34, 2}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 1};
                                    false ->
                                        {V37, 2}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc band 4294967295},
                                        {S44};
                                    false ->
                                        {S43}
                                end,
                            {V45};
                        false ->
                            {S33}
                    end,
                {V46};
            false ->
                {V7}
        end,
    {ok, V47}.
i192_lodsw(P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V47} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V11, V12} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 1};
                        false ->
                            {V11, 2}
                    end,
                {V19, V20} =
                    case V10 =:= 4 of
                        true ->
                            {V15, V15#s.fs_base};
                        false ->
                            {V17, V18} =
                                case V10 =:= 5 of
                                    true ->
                                        {V15, V15#s.gs_base};
                                    false ->
                                        {V15, 0}
                                end,
                            {V17, V18}
                    end,
                V21 = (V14 band (1 bsl (8 bsl V16) - 1) + V20) band 4294967295,
                {V22, S23} = rd16(V21, V19),
                S24 =
                    S23#s{eax =
                              S23#s.eax band 4294901760
                              bor
                              (V22 band 65535 bsl 0)},
                {V25, V26} =
                    case (S24#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -2};
                        false ->
                            {S24, 2}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 1};
                        false ->
                            {V25, 2}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 1};
                        false ->
                            {V27, 2}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 1};
                                    false ->
                                        {S33, 2}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 1};
                                    false ->
                                        {V34, 2}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 1};
                                    false ->
                                        {V37, 2}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc band 4294967295},
                                        {S44};
                                    false ->
                                        {S43}
                                end,
                            {V45};
                        false ->
                            {S33}
                    end,
                {V46};
            false ->
                {V7}
        end,
    {ok, V47}.
i193_scasb(P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.eax bsr 0) band 255,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, 2}
                    end,
                V16 = (V13 band (1 bsl (8 bsl V15) - 1) + 0) band 4294967295,
                {V17, S18} = rd8(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 255,
                S21 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967294
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{eflags =
                              S21#s.eflags band 4294967279
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{eflags =
                              S22#s.eflags band 4294965247
                              bor
                              ((V23 bsr 7) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{eflags =
                              S24#s.eflags band 4294967167
                              bor
                              ((V20 bsr 7) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{eflags =
                              S25#s.eflags band 4294967231
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{eflags =
                              S26#s.eflags band 4294967291
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -1};
                        false ->
                            {S31, 1}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 1};
                        false ->
                            {V32, 2}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 1};
                        false ->
                            {V34, 2}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 1};
                                    false ->
                                        {S40, 2}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 1};
                                    false ->
                                        {V41, 2}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 1};
                                    false ->
                                        {V44, 2}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.eflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc band 4294967295},
                                        {S51};
                                    false ->
                                        {S50}
                                end,
                            {V52};
                        false ->
                            {S40}
                    end,
                {V53};
            false ->
                {V7}
        end,
    {ok, V54}.
i194_scasw(P = {0, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.eax bsr 0) band 65535,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, 2}
                    end,
                V16 = (V13 band (1 bsl (8 bsl V15) - 1) + 0) band 4294967295,
                {V17, S18} = rd16(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 65535,
                S21 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967294
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{eflags =
                              S21#s.eflags band 4294967279
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{eflags =
                              S22#s.eflags band 4294965247
                              bor
                              ((V23 bsr 15) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{eflags =
                              S24#s.eflags band 4294967167
                              bor
                              ((V20 bsr 15) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{eflags =
                              S25#s.eflags band 4294967231
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{eflags =
                              S26#s.eflags band 4294967291
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -2};
                        false ->
                            {S31, 2}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 1};
                        false ->
                            {V32, 2}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 1};
                        false ->
                            {V34, 2}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 1};
                                    false ->
                                        {S40, 2}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 1};
                                    false ->
                                        {V41, 2}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 1};
                                    false ->
                                        {V44, 2}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.eflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc band 4294967295},
                                        {S51};
                                    false ->
                                        {S50}
                                end,
                            {V52};
                        false ->
                            {S40}
                    end,
                {V53};
            false ->
                {V7}
        end,
    {ok, V54}.
i195_insb(P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V58} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                V16 = (V13#s.edx bsr 0) band 65535,
                {V17, S18} = in8(V16, V13),
                {S30, V31, V32, V33, V34} =
                    fun W19(S20, V21, V22, V23, V24) ->
                            case V21 < 1 bsl V23 of
                                true ->
                                    V25 = V22 + V21,
                                    {V26, S27} = in8(V25, S20),
                                    V28 = V24 bor (V26 bsl 8 * V21),
                                    V29 = V21 + 1,
                                    W19(S27, V29, V22, V23, V28);
                                false ->
                                    {S20, V21, V22, V23, V24}
                            end
                    end(S18, 1, V16, 0, V17),
                S35 = wr8(V15, V34, S30),
                {V36, V37} =
                    case (S35#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -1};
                        false ->
                            {S35, 1}
                    end,
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 1};
                        false ->
                            {V36, 2}
                    end,
                V40 = V39 * 32 + 7,
                {V41, V42} =
                    case F_adsize =/= 0 of
                        true ->
                            {V38, 1};
                        false ->
                            {V38, 2}
                    end,
                V43 = V42 * 32 + 7,
                S44 = wt_gpr(V43, rt_gpr(V40, V38) + V37, V41),
                {V57} =
                    case F_rep =/= 0 of
                        true ->
                            {V45, V46} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S44, 1};
                                    false ->
                                        {S44, 2}
                                end,
                            V47 = V46 * 32 + 1,
                            {V48, V49} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V45, 1};
                                    false ->
                                        {V45, 2}
                                end,
                            V50 =
                                (rt_gpr(V47, V45) - 1)
                                band
                                (1 bsl (8 bsl V49) - 1),
                            {V51, V52} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V48, 1};
                                    false ->
                                        {V48, 2}
                                end,
                            V53 = V52 * 32 + 1,
                            S54 = wt_gpr(V53, V50, V51),
                            {V56} =
                                case V50 =/= 0 of
                                    true ->
                                        S55 =
                                            S54#s{npc =
                                                      S54#s.pc band 4294967295},
                                        {S55};
                                    false ->
                                        {S54}
                                end,
                            {V56};
                        false ->
                            {S44}
                    end,
                {V57};
            false ->
                {V7}
        end,
    {ok, V58}.
i196_insw(P = {0, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V58} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                V16 = (V13#s.edx bsr 0) band 65535,
                {V17, S18} = in8(V16, V13),
                {S30, V31, V32, V33, V34} =
                    fun W19(S20, V21, V22, V23, V24) ->
                            case V21 < 1 bsl V23 of
                                true ->
                                    V25 = V22 + V21,
                                    {V26, S27} = in8(V25, S20),
                                    V28 = V24 bor (V26 bsl 8 * V21),
                                    V29 = V21 + 1,
                                    W19(S27, V29, V22, V23, V28);
                                false ->
                                    {S20, V21, V22, V23, V24}
                            end
                    end(S18, 1, V16, 1, V17),
                S35 = wr16(V15, V34, S30),
                {V36, V37} =
                    case (S35#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -2};
                        false ->
                            {S35, 2}
                    end,
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 1};
                        false ->
                            {V36, 2}
                    end,
                V40 = V39 * 32 + 7,
                {V41, V42} =
                    case F_adsize =/= 0 of
                        true ->
                            {V38, 1};
                        false ->
                            {V38, 2}
                    end,
                V43 = V42 * 32 + 7,
                S44 = wt_gpr(V43, rt_gpr(V40, V38) + V37, V41),
                {V57} =
                    case F_rep =/= 0 of
                        true ->
                            {V45, V46} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S44, 1};
                                    false ->
                                        {S44, 2}
                                end,
                            V47 = V46 * 32 + 1,
                            {V48, V49} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V45, 1};
                                    false ->
                                        {V45, 2}
                                end,
                            V50 =
                                (rt_gpr(V47, V45) - 1)
                                band
                                (1 bsl (8 bsl V49) - 1),
                            {V51, V52} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V48, 1};
                                    false ->
                                        {V48, 2}
                                end,
                            V53 = V52 * 32 + 1,
                            S54 = wt_gpr(V53, V50, V51),
                            {V56} =
                                case V50 =/= 0 of
                                    true ->
                                        S55 =
                                            S54#s{npc =
                                                      S54#s.pc band 4294967295},
                                        {S55};
                                    false ->
                                        {S54}
                                end,
                            {V56};
                        false ->
                            {S44}
                    end,
                {V57};
            false ->
                {V7}
        end,
    {ok, V58}.
i197_outsb(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V62} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.edx bsr 0) band 65535,
                {V10, V11} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V12, V13} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, 2}
                    end,
                V14 = V13 * 32 + 6,
                V15 = rt_gpr(V14, V12),
                {V16, V17} =
                    case F_adsize =/= 0 of
                        true ->
                            {V12, 1};
                        false ->
                            {V12, 2}
                    end,
                {V20, V21} =
                    case V11 =:= 4 of
                        true ->
                            {V16, V16#s.fs_base};
                        false ->
                            {V18, V19} =
                                case V11 =:= 5 of
                                    true ->
                                        {V16, V16#s.gs_base};
                                    false ->
                                        {V16, 0}
                                end,
                            {V18, V19}
                    end,
                V22 = (V15 band (1 bsl (8 bsl V17) - 1) + V21) band 4294967295,
                {V23, S24} = rd8(V22, V20),
                {S35, V36, V37, V38, V39} =
                    fun W25(S26, V27, V28, V29, V30) ->
                            case V27 < 1 bsl V29 of
                                true ->
                                    V31 = V28 + V27,
                                    V32 = V30 bsr 8 * V27,
                                    S33 = out8(V31, V32, S26),
                                    V34 = V27 + 1,
                                    W25(S33, V34, V28, V29, V30);
                                false ->
                                    {S26, V27, V28, V29, V30}
                            end
                    end(S24, 0, V9, 0, V23),
                {V40, V41} =
                    case (S35#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -1};
                        false ->
                            {S35, 1}
                    end,
                {V42, V43} =
                    case F_adsize =/= 0 of
                        true ->
                            {V40, 1};
                        false ->
                            {V40, 2}
                    end,
                V44 = V43 * 32 + 6,
                {V45, V46} =
                    case F_adsize =/= 0 of
                        true ->
                            {V42, 1};
                        false ->
                            {V42, 2}
                    end,
                V47 = V46 * 32 + 6,
                S48 = wt_gpr(V47, rt_gpr(V44, V42) + V41, V45),
                {V61} =
                    case F_rep =/= 0 of
                        true ->
                            {V49, V50} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S48, 1};
                                    false ->
                                        {S48, 2}
                                end,
                            V51 = V50 * 32 + 1,
                            {V52, V53} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V49, 1};
                                    false ->
                                        {V49, 2}
                                end,
                            V54 =
                                (rt_gpr(V51, V49) - 1)
                                band
                                (1 bsl (8 bsl V53) - 1),
                            {V55, V56} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V52, 1};
                                    false ->
                                        {V52, 2}
                                end,
                            V57 = V56 * 32 + 1,
                            S58 = wt_gpr(V57, V54, V55),
                            {V60} =
                                case V54 =/= 0 of
                                    true ->
                                        S59 =
                                            S58#s{npc =
                                                      S58#s.pc band 4294967295},
                                        {S59};
                                    false ->
                                        {S58}
                                end,
                            {V60};
                        false ->
                            {S48}
                    end,
                {V61};
            false ->
                {V7}
        end,
    {ok, V62}.
i198_outsw(P = {F_seg, F_adsize, 1, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V62} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.edx bsr 0) band 65535,
                {V10, V11} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V12, V13} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, 2}
                    end,
                V14 = V13 * 32 + 6,
                V15 = rt_gpr(V14, V12),
                {V16, V17} =
                    case F_adsize =/= 0 of
                        true ->
                            {V12, 1};
                        false ->
                            {V12, 2}
                    end,
                {V20, V21} =
                    case V11 =:= 4 of
                        true ->
                            {V16, V16#s.fs_base};
                        false ->
                            {V18, V19} =
                                case V11 =:= 5 of
                                    true ->
                                        {V16, V16#s.gs_base};
                                    false ->
                                        {V16, 0}
                                end,
                            {V18, V19}
                    end,
                V22 = (V15 band (1 bsl (8 bsl V17) - 1) + V21) band 4294967295,
                {V23, S24} = rd16(V22, V20),
                {S35, V36, V37, V38, V39} =
                    fun W25(S26, V27, V28, V29, V30) ->
                            case V27 < 1 bsl V29 of
                                true ->
                                    V31 = V28 + V27,
                                    V32 = V30 bsr 8 * V27,
                                    S33 = out8(V31, V32, S26),
                                    V34 = V27 + 1,
                                    W25(S33, V34, V28, V29, V30);
                                false ->
                                    {S26, V27, V28, V29, V30}
                            end
                    end(S24, 0, V9, 1, V23),
                {V40, V41} =
                    case (S35#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -2};
                        false ->
                            {S35, 2}
                    end,
                {V42, V43} =
                    case F_adsize =/= 0 of
                        true ->
                            {V40, 1};
                        false ->
                            {V40, 2}
                    end,
                V44 = V43 * 32 + 6,
                {V45, V46} =
                    case F_adsize =/= 0 of
                        true ->
                            {V42, 1};
                        false ->
                            {V42, 2}
                    end,
                V47 = V46 * 32 + 6,
                S48 = wt_gpr(V47, rt_gpr(V44, V42) + V41, V45),
                {V61} =
                    case F_rep =/= 0 of
                        true ->
                            {V49, V50} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S48, 1};
                                    false ->
                                        {S48, 2}
                                end,
                            V51 = V50 * 32 + 1,
                            {V52, V53} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V49, 1};
                                    false ->
                                        {V49, 2}
                                end,
                            V54 =
                                (rt_gpr(V51, V49) - 1)
                                band
                                (1 bsl (8 bsl V53) - 1),
                            {V55, V56} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V52, 1};
                                    false ->
                                        {V52, 2}
                                end,
                            V57 = V56 * 32 + 1,
                            S58 = wt_gpr(V57, V54, V55),
                            {V60} =
                                case V54 =/= 0 of
                                    true ->
                                        S59 =
                                            S58#s{npc =
                                                      S58#s.pc band 4294967295},
                                        {S59};
                                    false ->
                                        {S58}
                                end,
                            {V60};
                        false ->
                            {S48}
                    end,
                {V61};
            false ->
                {V7}
        end,
    {ok, V62}.
i199_jo(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 11) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i200_jno(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i201_jb(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 0) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i202_jae(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i203_je(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 6) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i204_jne(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i205_jbe(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 0) band 1 =/= 0
                orelse
                (S#s.eflags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i206_ja(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)
                andalso
                not ((S#s.eflags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i207_js(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 7) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i208_jns(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i209_jp(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 2) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i210_jnp(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i211_jl(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 7) band 1 =/= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i212_jge(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 7) band 1 =:= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i213_jle(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 6) band 1 =/= 0
                orelse
                (S#s.eflags bsr 7) band 1 =/= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i214_jg(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.eflags bsr 6) band 1 =/= 0)
                andalso
                (S#s.eflags bsr 7) band 1 =:= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i215_jmp(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    S2 = S#s{npc = V1 band 4294967295},
    {ok, S2}.
i216_call(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmn_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.esp - 4) band 4294967295,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    S7 = wr32(V6, NPC, V4),
    S8 = S7#s{esp = V3 band 4294967295},
    S9 = S8#s{npc = V1 band 4294967295},
    {ok, S9}.
i217_jmp(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmn_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    S3 = S2#s{npc = V1 band 4294967295},
    {ok, S3}.
i218_ret(P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.esp,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V4 = (V1 band (1 bsl (8 bsl V3) - 1) + 0) band 4294967295,
    {V5, S6} = rd32(V4, V2),
    S7 = S6#s{esp = (V1 + 4) band 4294967295},
    S8 = S7#s{npc = V5 band 4294967295},
    {ok, S8}.
i219_ret(F_n, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.esp,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V4 = (V1 band (1 bsl (8 bsl V3) - 1) + 0) band 4294967295,
    {V5, S6} = rd32(V4, V2),
    S7 = S6#s{esp = (V1 + 4) band 4294967295},
    S8 = S7#s{npc = V5 band 4294967295},
    S9 = S8#s{esp = (S8#s.esp + F_n) band 4294967295},
    {ok, S9}.
i220_loopne(F_d, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V4 = V3 * 32 + 1,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 1};
            false ->
                {V2, 2}
        end,
    V7 = (rt_gpr(V4, V2) - 1) band (1 bsl (8 bsl V6) - 1),
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V5, 1};
            false ->
                {V5, 2}
        end,
    V10 = V9 * 32 + 1,
    S11 = wt_gpr(V10, V7, V8),
    {V13} =
        case
            V7 =/= 0
            andalso
            not ((S11#s.eflags bsr 6) band 1 =/= 0)
        of
            true ->
                S12 = S11#s{npc = V1 band 4294967295},
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i221_loope(F_d, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V4 = V3 * 32 + 1,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 1};
            false ->
                {V2, 2}
        end,
    V7 = (rt_gpr(V4, V2) - 1) band (1 bsl (8 bsl V6) - 1),
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V5, 1};
            false ->
                {V5, 2}
        end,
    V10 = V9 * 32 + 1,
    S11 = wt_gpr(V10, V7, V8),
    {V13} =
        case
            V7 =/= 0
            andalso
            (S11#s.eflags bsr 6) band 1 =/= 0
        of
            true ->
                S12 = S11#s{npc = V1 band 4294967295},
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i222_loop(F_d, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V4 = V3 * 32 + 1,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 1};
            false ->
                {V2, 2}
        end,
    V7 = (rt_gpr(V4, V2) - 1) band (1 bsl (8 bsl V6) - 1),
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V5, 1};
            false ->
                {V5, 2}
        end,
    V10 = V9 * 32 + 1,
    S11 = wt_gpr(V10, V7, V8),
    {V13} =
        case V7 =/= 0 of
            true ->
                S12 = S11#s{npc = V1 band 4294967295},
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i223_jcxz(F_d, P = {0, 1, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.ecx bsr 0) band 65535 =:= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i224_int(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(3),
    {ok, S}.
i225_int(F_n, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(F_n),
    {ok, S}.
i226_into(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1} =
        case (S#s.eflags bsr 11) band 1 =/= 0 of
            true ->
                trap(4),
                {S};
            false ->
                {S}
        end,
    {ok, V1}.
i227_bound(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 1, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 32 + F_m_r,
    V2 = rt_gpr(V1, S),
    V3 = sext(V2, 16),
    {V31, S32} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V33, S34} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S32),
    {V35, V36} =
        case F_adsize =/= 0 of
            true ->
                {S34, 1};
            false ->
                {S34, 2}
        end,
    {V39, V40} =
        case V31 =:= 4 of
            true ->
                {V35, V35#s.fs_base};
            false ->
                {V37, V38} =
                    case V31 =:= 5 of
                        true ->
                            {V35, V35#s.gs_base};
                        false ->
                            {V35, 0}
                    end,
                {V37, V38}
        end,
    V41 = (V33 band (1 bsl (8 bsl V36) - 1) + V40) band 4294967295,
    {V42, S43} = rd16(V41, V39),
    {V58, V59} =
        case V3 < sext(V42, 16) of
            true ->
                {S43, 1};
            false ->
                {V44, S45} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S43),
                {V46, S47} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S45),
                V48 = V46 + 2,
                {V49, V50} =
                    case F_adsize =/= 0 of
                        true ->
                            {S47, 1};
                        false ->
                            {S47, 2}
                    end,
                {V53, V54} =
                    case V44 =:= 4 of
                        true ->
                            {V49, V49#s.fs_base};
                        false ->
                            {V51, V52} =
                                case V44 =:= 5 of
                                    true ->
                                        {V49, V49#s.gs_base};
                                    false ->
                                        {V49, 0}
                                end,
                            {V51, V52}
                    end,
                V55 = (V48 band (1 bsl (8 bsl V50) - 1) + V54) band 4294967295,
                {V56, S57} = rd16(V55, V53),
                {S57, b2i(V3 > sext(V56, 16))}
        end,
    {V60} =
        case V59 =/= 0 of
            true ->
                trap(5),
                {V58};
            false ->
                {V58}
        end,
    {ok, V60}.
i228_in(F_n, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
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
    S19 = S14#s{eax = S14#s.eax band 4294967040 bor (V18 band 255 bsl 0)},
    {ok, S19}.
i229_in(F_n, P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = in8(F_n, V1),
    {S16, V17, V18, V19, V20} =
        fun W5(S6, V7, V8, V9, V10) ->
                case V7 < 1 bsl V9 of
                    true ->
                        V11 = V8 + V7,
                        {V12, S13} = in8(V11, S6),
                        V14 = V10 bor (V12 bsl 8 * V7),
                        V15 = V7 + 1,
                        W5(S13, V15, V8, V9, V14);
                    false ->
                        {S6, V7, V8, V9, V10}
                end
        end(S4, 1, F_n, V2, V3),
    {V21, V22} =
        case F_opsize =/= 0 of
            true ->
                {S16, 1};
            false ->
                {S16, 2}
        end,
    V23 = V22 * 32,
    S24 = wt_gpr(V23, V20, V21),
    {ok, S24}.
i230_out(F_n, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 255,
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
i231_out(F_n, P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {S17, V18, V19, V20, V21} =
        fun W7(S8, V9, V10, V11, V12) ->
                case V9 < 1 bsl V11 of
                    true ->
                        V13 = V10 + V9,
                        V14 = V12 bsr 8 * V9,
                        S15 = out8(V13, V14, S8),
                        V16 = V9 + 1,
                        W7(S15, V16, V10, V11, V12);
                    false ->
                        {S8, V9, V10, V11, V12}
                end
        end(V3, 0, F_n, V2, V6),
    {ok, S17}.
i232_in(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.edx bsr 0) band 65535,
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
    S20 = S15#s{eax = S15#s.eax band 4294967040 bor (V19 band 255 bsl 0)},
    {ok, S20}.
i233_in(P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V1#s.edx bsr 0) band 65535,
    {V4, S5} = in8(V3, V1),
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
        end(S5, 1, V3, V2, V4),
    {V22, V23} =
        case F_opsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    V24 = V23 * 32,
    S25 = wt_gpr(V24, V21, V22),
    {ok, S25}.
i234_out(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.edx bsr 0) band 65535,
    V2 = (S#s.eax bsr 0) band 255,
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
i235_out(P = {0, 0, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V1#s.edx bsr 0) band 65535,
    {V4, V5} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = V5 * 32,
    V7 = rt_gpr(V6, V4),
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
        end(V4, 0, V3, V2, V7),
    {ok, S18}.
i236_sahf(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{eflags =
                S#s.eflags band 4294901760
                bor
                (((S#s.eflags bsr 0) band 65535 band 65280
                  bor
                  (S#s.eax bsr 8) band 255 band 213)
                 band
                 65535
                 bsl
                 0)},
    {ok, S1}.
i237_lahf(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{eax =
                S#s.eax band 4294902015
                bor
                ((S#s.eflags band 3964885 bor 2) band 255 bsl 8)},
    {ok, S1}.
i238_cmc(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{eflags =
                S#s.eflags band 4294967294
                bor
                (b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)) band 1 bsl 0)},
    {ok, S1}.
i239_clc(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{eflags = S#s.eflags band 4294967294 bor (0 band 1 bsl 0)},
    {ok, S1}.
i240_stc(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{eflags = S#s.eflags band 4294967294 bor (1 band 1 bsl 0)},
    {ok, S1}.
i241_cli(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{eflags = S#s.eflags band 4294966783 bor (0 band 1 bsl 9)},
    {ok, S1}.
i242_sti(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{eflags = S#s.eflags band 4294966783 bor (1 band 1 bsl 9)},
    {ok, S1}.
i243_cld(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{eflags = S#s.eflags band 4294966271 bor (0 band 1 bsl 10)},
    {ok, S1}.
i244_std(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{eflags = S#s.eflags band 4294966271 bor (1 band 1 bsl 10)},
    {ok, S1}.
i245_fwait(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i246_hlt(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{npc = S#s.pc band 4294967295},
    {ok, S1}.
i247_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    S6 = wt_gpr(V5, V1, V3),
    {ok, S6}.
i248_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    S6 = wt_gpr(V5, V1, V3),
    {ok, S6}.
i249_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    S6 = wt_gpr(V5, sext(V1, 8), V3),
    {ok, S6}.
i250_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    S6 = wt_gpr(V5, sext(V1, 16), V3),
    {ok, S6}.
i251_cmovo(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case (S2#s.eflags bsr 11) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i252_cmovno(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case b2i(not ((S2#s.eflags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i253_cmovb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case (S2#s.eflags bsr 0) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i254_cmovae(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case b2i(not ((S2#s.eflags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i255_cmove(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case (S2#s.eflags bsr 6) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i256_cmovne(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case b2i(not ((S2#s.eflags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i257_cmovbe(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case
            b2i((S2#s.eflags bsr 0) band 1 =/= 0
                orelse
                (S2#s.eflags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i258_cmova(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case
            b2i(not ((S2#s.eflags bsr 0) band 1 =/= 0)
                andalso
                not ((S2#s.eflags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i259_cmovs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case (S2#s.eflags bsr 7) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i260_cmovns(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case b2i(not ((S2#s.eflags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i261_cmovp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case (S2#s.eflags bsr 2) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i262_cmovnp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case b2i(not ((S2#s.eflags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i263_cmovl(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case
            b2i((S2#s.eflags bsr 7) band 1 =/= (S2#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i264_cmovge(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case
            b2i((S2#s.eflags bsr 7) band 1 =:= (S2#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i265_cmovle(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_adsize, F_opsize, 0, F_lock},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case
            b2i((S2#s.eflags bsr 6) band 1 =/= 0
                orelse
                (S2#s.eflags bsr 7) band 1 =/= (S2#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i266_cmovg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, F_opsize, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V6, V7} =
        case
            b2i(not ((S2#s.eflags bsr 6) band 1 =/= 0)
                andalso
                (S2#s.eflags bsr 7) band 1 =:= (S2#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                V5 = V4 * 32 + 0 + F_m_r,
                {V3, rt_gpr(V5, V3)}
        end,
    {V8, V9} =
        case F_opsize =/= 0 of
            true ->
                {V6, 1};
            false ->
                {V6, 2}
        end,
    V10 = V9 * 32 + 0 + F_m_r,
    S11 = wt_gpr(V10, V7, V8),
    {ok, S11}.
i267_seto(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.eflags bsr 11) band 1,
                       S),
    {ok, S1}.
i268_setno(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 11) band 1 =/= 0)),
                       S),
    {ok, S1}.
i269_setb(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.eflags bsr 0) band 1,
                       S),
    {ok, S1}.
i270_setae(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)),
                       S),
    {ok, S1}.
i271_sete(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.eflags bsr 6) band 1,
                       S),
    {ok, S1}.
i272_setne(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 6) band 1 =/= 0)),
                       S),
    {ok, S1}.
i273_setbe(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.eflags bsr 0) band 1 =/= 0
                           orelse
                           (S#s.eflags bsr 6) band 1 =/= 0),
                       S),
    {ok, S1}.
i274_seta(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)
                           andalso
                           not ((S#s.eflags bsr 6) band 1 =/= 0)),
                       S),
    {ok, S1}.
i275_sets(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.eflags bsr 7) band 1,
                       S),
    {ok, S1}.
i276_setns(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 7) band 1 =/= 0)),
                       S),
    {ok, S1}.
i277_setp(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.eflags bsr 2) band 1,
                       S),
    {ok, S1}.
i278_setnp(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 2) band 1 =/= 0)),
                       S),
    {ok, S1}.
i279_setl(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.eflags bsr 7) band 1
                           =/=
                           (S#s.eflags bsr 11) band 1),
                       S),
    {ok, S1}.
i280_setge(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.eflags bsr 7) band 1
                           =:=
                           (S#s.eflags bsr 11) band 1),
                       S),
    {ok, S1}.
i281_setle(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.eflags bsr 6) band 1 =/= 0
                           orelse
                           (S#s.eflags bsr 7) band 1
                           =/=
                           (S#s.eflags bsr 11) band 1),
                       S),
    {ok, S1}.
i282_setg(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.eflags bsr 6) band 1 =/= 0)
                           andalso
                           (S#s.eflags bsr 7) band 1
                           =:=
                           (S#s.eflags bsr 11) band 1),
                       S),
    {ok, S1}.
i283_bswap(F_r, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 64 + F_r,
    V2 = rt_gpr(V1, S),
    {S10, V11, V12, V13} =
        fun W3(S4, V5, V6, V7) ->
                case V5 < 4 of
                    true ->
                        V8 = V6 bsl 8 bor (V7 bsr 8 * V5) band 255,
                        V9 = V5 + 1,
                        W3(S4, V9, V8, V7);
                    false ->
                        {S4, V5, V6, V7}
                end
        end(S, 0, 0, V2),
    V14 = 64 + F_r,
    S15 = wt_gpr(V14, V12, S10),
    {ok, S15}.
i284_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
             P = {F_seg, F_adsize, 0, 0, F_lock},
             NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.eax bsr 0) band 255,
    V4 = V3 - V1 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{eflags =
                 S6#s.eflags band 4294967279
                 bor
                 ((V3 bxor V1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V3 bxor V1) band (V3 bxor V5),
    S9 =
        S7#s{eflags =
                 S7#s.eflags band 4294965247
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{eflags =
                 S9#s.eflags band 4294967167
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967231
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{eflags =
                  S11#s.eflags band 4294967291
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    {V20} =
        case (S16#s.eflags bsr 6) band 1 =/= 0 of
            true ->
                V17 = 0 + F_m_r,
                S18 =
                    mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   rt_gpr(V17, S16),
                                   S16),
                {S18};
            false ->
                S19 =
                    S16#s{eax =
                              S16#s.eax band 4294967040
                              bor
                              (V1 band 255 bsl 0)},
                {S19}
        end,
    {ok, V20}.
i285_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
             P = {F_seg, F_adsize, F_opsize, 0, F_lock},
             NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V7 = V6 * 32,
    V8 = rt_gpr(V7, V5),
    V9 = V8 - V1 - 0,
    V10 = V9 band (1 bsl (8 bsl V4) - 1),
    S11 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294 bor (b2i(V9 < 0) band 1 bsl 0)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967279
                  bor
                  ((V8 bxor V1 bxor V10 bsr 4) band 1 bsl 4)},
    V13 = (V8 bxor V1) band (V8 bxor V10),
    S14 =
        S12#s{eflags =
                  S12#s.eflags band 4294965247
                  bor
                  ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V17 = V10 band 255,
    V18 = V17 bxor (V17 bsr 4),
    V19 = V18 bxor (V18 bsr 2),
    V20 = V19 bxor (V19 bsr 1),
    S21 =
        S16#s{eflags =
                  S16#s.eflags band 4294967291
                  bor
                  (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
    {V30} =
        case (S21#s.eflags bsr 6) band 1 =/= 0 of
            true ->
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {S21, 1};
                        false ->
                            {S21, 2}
                    end,
                V24 = V23 * 32 + 0 + F_m_r,
                S25 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   rt_gpr(V24, V22),
                                   V22),
                {S25};
            false ->
                {V26, V27} =
                    case F_opsize =/= 0 of
                        true ->
                            {S21, 1};
                        false ->
                            {S21, 2}
                    end,
                V28 = V27 * 32,
                S29 = wt_gpr(V28, V1, V26),
                {S29}
        end,
    {ok, V30}.
i286_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, 0, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 0 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V1 + V4 + 0,
    V6 = V5 band 255,
    S7 =
        S2#s{eflags =
                 S2#s.eflags band 4294967294 bor (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{eflags =
                 S7#s.eflags band 4294967279
                 bor
                 ((V1 bxor V4 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V4 bxor V6),
    S10 =
        S8#s{eflags =
                 S8#s.eflags band 4294965247
                 bor
                 ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{eflags =
                  S10#s.eflags band 4294967167
                  bor
                  ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967231
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{eflags =
                  S12#s.eflags band 4294967291
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    {V24} =
        case F_m_mod =:= 3 of
            true ->
                V18 = 0 + F_m_r,
                S19 = wt_gpr(V18, V1, S17),
                S20 =
                    mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6,
                                   S19),
                {S20};
            false ->
                S21 =
                    mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6,
                                   S17),
                V22 = 0 + F_m_r,
                S23 = wt_gpr(V22, V1, S21),
                {S23}
        end,
    {ok, V24}.
i287_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = V1 + V8 + 0,
    V10 = V9 band (1 bsl (8 bsl V4) - 1),
    S11 =
        V5#s{eflags =
                 V5#s.eflags band 4294967294
                 bor
                 (b2i(V9 =/= V10) band 1 bsl 0)},
    S12 =
        S11#s{eflags =
                  S11#s.eflags band 4294967279
                  bor
                  ((V1 bxor V8 bxor V10 bsr 4) band 1 bsl 4)},
    V13 = (V1 bxor V10) band (V8 bxor V10),
    S14 =
        S12#s{eflags =
                  S12#s.eflags band 4294965247
                  bor
                  ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S15 =
        S14#s{eflags =
                  S14#s.eflags band 4294967167
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S16 =
        S15#s{eflags =
                  S15#s.eflags band 4294967231
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V17 = V10 band 255,
    V18 = V17 bxor (V17 bsr 4),
    V19 = V18 bxor (V18 bsr 2),
    V20 = V19 bxor (V19 bsr 1),
    S21 =
        S16#s{eflags =
                  S16#s.eflags band 4294967291
                  bor
                  (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
    {V32} =
        case F_m_mod =:= 3 of
            true ->
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {S21, 1};
                        false ->
                            {S21, 2}
                    end,
                V24 = V23 * 32 + 0 + F_m_r,
                S25 = wt_gpr(V24, V1, V22),
                S26 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V10,
                                   S25),
                {S26};
            false ->
                S27 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V10,
                                   S21),
                {V28, V29} =
                    case F_opsize =/= 0 of
                        true ->
                            {S27, 1};
                        false ->
                            {S27, 2}
                    end,
                V30 = V29 * 32 + 0 + F_m_r,
                S31 = wt_gpr(V30, V1, V28),
                {S31}
        end,
    {ok, V32}.
i288_cmpxchgb(F_m_mod, F_m_rm, F_m_ext,
              P = {F_seg, F_adsize, F_opsize, 0, F_lock},
              NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, 1, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd64(V11, V9),
    S14 =
        S13#s{eflags =
                  S13#s.eflags band 4294967231
                  bor
                  (b2i(V12 =:= S13#s.edx bsl 32 bor S13#s.eax) band 1 bsl 6)},
    {V29} =
        case (S14#s.eflags bsr 6) band 1 =/= 0 of
            true ->
                {V15, S16} = mr_mm_sg(F_m_mod, 1, F_m_rm, P, F_m_ext, S14),
                {V17, S18} = mr_mm_ea(F_m_mod, 1, F_m_rm, P, F_m_ext, S16),
                {V19, V20} =
                    case F_adsize =/= 0 of
                        true ->
                            {S18, 1};
                        false ->
                            {S18, 2}
                    end,
                {V23, V24} =
                    case V15 =:= 4 of
                        true ->
                            {V19, V19#s.fs_base};
                        false ->
                            {V21, V22} =
                                case V15 =:= 5 of
                                    true ->
                                        {V19, V19#s.gs_base};
                                    false ->
                                        {V19, 0}
                                end,
                            {V21, V22}
                    end,
                V25 = (V17 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
                S26 = wr64(V25, S14#s.ecx bsl 32 bor S14#s.ebx, V23),
                {S26};
            false ->
                S27 = S14#s{eax = V12 band 4294967295},
                S28 = S27#s{edx = (V12 bsr 32) band 4294967295},
                {S28}
        end,
    {ok, V29}.
i289_les(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{es = V26 band 65535},
    V29 = 64 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i290_lds(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{ds = V26 band 65535},
    V29 = 64 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i291_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 1, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{ss = V26 band 65535},
    V29 = 32 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i292_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{ss = V26 band 65535},
    V29 = 64 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i293_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 1, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{fs = V26 band 65535},
    V29 = 32 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i294_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{fs = V26 band 65535},
    V29 = 64 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i295_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 1, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{gs = V26 band 65535},
    V29 = 32 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i296_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, 0, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 1};
            false ->
                {S17, 2}
        end,
    {V23, V24} =
        case V14 =:= 4 of
            true ->
                {V19, V19#s.fs_base};
            false ->
                {V21, V22} =
                    case V14 =:= 5 of
                        true ->
                            {V19, V19#s.gs_base};
                        false ->
                            {V19, 0}
                    end,
                {V21, V22}
        end,
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 4294967295,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{gs = V26 band 65535},
    V29 = 64 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i297_push(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.fs,
    V4 = (V1#s.esp - (1 bsl V2)) band 4294967295,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V7 = (V4 band (1 bsl (8 bsl V6) - 1) + 0) band 4294967295,
    {V12} =
        case V2 of
            0 ->
                S8 = wr8(V7, V3, V5),
                {S8};
            1 ->
                S9 = wr16(V7, V3, V5),
                {S9};
            2 ->
                S10 = wr32(V7, V3, V5),
                {S10};
            3 ->
                S11 = wr64(V7, V3, V5),
                {S11};
            _ ->
                {V5}
        end,
    S13 = V12#s{esp = V4 band 4294967295},
    {ok, S13}.
i298_pop(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.esp,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V15, V16} =
        case V2 of
            0 ->
                {V7, S8} = rd8(V6, V4),
                {S8, V7};
            1 ->
                {V9, S10} = rd16(V6, V4),
                {S10, V9};
            2 ->
                {V11, S12} = rd32(V6, V4),
                {S12, V11};
            3 ->
                {V13, S14} = rd64(V6, V4),
                {S14, V13};
            _ ->
                {V4, 0}
        end,
    S17 = V15#s{esp = (V3 + (1 bsl V2)) band 4294967295},
    S18 = S17#s{fs = V16 band 65535},
    {ok, S18}.
i299_push(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.gs,
    V4 = (V1#s.esp - (1 bsl V2)) band 4294967295,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V7 = (V4 band (1 bsl (8 bsl V6) - 1) + 0) band 4294967295,
    {V12} =
        case V2 of
            0 ->
                S8 = wr8(V7, V3, V5),
                {S8};
            1 ->
                S9 = wr16(V7, V3, V5),
                {S9};
            2 ->
                S10 = wr32(V7, V3, V5),
                {S10};
            3 ->
                S11 = wr64(V7, V3, V5),
                {S11};
            _ ->
                {V5}
        end,
    S13 = V12#s{esp = V4 band 4294967295},
    {ok, S13}.
i300_pop(P = {0, F_adsize, F_opsize, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V1#s.esp,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 4294967295,
    {V15, V16} =
        case V2 of
            0 ->
                {V7, S8} = rd8(V6, V4),
                {S8, V7};
            1 ->
                {V9, S10} = rd16(V6, V4),
                {S10, V9};
            2 ->
                {V11, S12} = rd32(V6, V4),
                {S12, V11};
            3 ->
                {V13, S14} = rd64(V6, V4),
                {S14, V13};
            _ ->
                {V4, 0}
        end,
    S17 = V15#s{esp = (V3 + (1 bsl V2)) band 4294967295},
    S18 = S17#s{gs = V16 band 65535},
    {ok, S18}.
i301_cwde(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.eax bsr 0) band 65535,
    S2 = S#s{eax = sext(V1, 16) band 4294967295},
    {ok, S2}.
i302_cdq(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case S#s.eax bsr 31 =/= 0 of
            true ->
                {S, 4294967295};
            false ->
                {S, 0}
        end,
    S3 = V1#s{edx = V2 band 4294967295},
    {ok, S3}.
i303_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V5 = V4 * 32 + 0 + F_m_r,
    V6 = rt_gpr(V5, V3),
    {V7, V8} =
        case F_opsize =/= 0 of
            true ->
                {V3, 1};
            false ->
                {V3, 2}
        end,
    V9 = 8 bsl V8,
    {V10, S11} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    {V12, V13} =
        case F_opsize =/= 0 of
            true ->
                {S11, 1};
            false ->
                {S11, 2}
        end,
    V14 = 8 bsl V13,
    V15 = sext(V6, V9) * sext(V10, V14),
    V16 = 8 bsl V2,
    S17 =
        V12#s{eflags =
                  V12#s.eflags band 4294967294
                  bor
                  (b2i(V15 =/= sext(V15, V16)) band 1 bsl 0)},
    V18 = 8 bsl V2,
    S19 =
        S17#s{eflags =
                  S17#s.eflags band 4294965247
                  bor
                  (b2i(V15 =/= sext(V15, V18)) band 1 bsl 11)},
    {V20, V21} =
        case F_opsize =/= 0 of
            true ->
                {S19, 1};
            false ->
                {S19, 2}
        end,
    V22 = V21 * 32 + 0 + F_m_r,
    S23 = wt_gpr(V22, V15 band (1 bsl (8 bsl V2) - 1), V20),
    {ok, S23}.
i304_shld(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    {V9, V10} =
        case V2 =:= 3 of
            true ->
                {V5, 63};
            false ->
                {V5, 31}
        end,
    V11 = F_i band V10,
    {V25, V26} =
        case V11 =:= 0 of
            true ->
                {V9, V3};
            false ->
                V12 = 8 bsl V2,
                V13 = V3 bsl V12 bor V8 bsl V11,
                V14 = (V13 bsr V12) band (1 bsl (8 bsl V2) - 1),
                S15 =
                    V9#s{eflags =
                             V9#s.eflags band 4294967294
                             bor
                             ((V13 bsr 2 * V12) band 1 bsl 0)},
                V16 = V3 bxor V14,
                S17 =
                    S15#s{eflags =
                              S15#s.eflags band 4294965247
                              bor
                              ((V16 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S18 =
                    S17#s{eflags =
                              S17#s.eflags band 4294967167
                              bor
                              ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S19 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967231
                              bor
                              (b2i(V14 =:= 0) band 1 bsl 6)},
                V20 = V14 band 255,
                V21 = V20 bxor (V20 bsr 4),
                V22 = V21 bxor (V21 bsr 2),
                V23 = V22 bxor (V22 bsr 1),
                S24 =
                    S19#s{eflags =
                              S19#s.eflags band 4294967291
                              bor
                              (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
                {S24, V14}
        end,
    S27 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V26, V25),
    {ok, S27}.
i305_shld(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = (V5#s.ecx bsr 0) band 255,
    {V10, V11} =
        case V2 =:= 3 of
            true ->
                {V5, 63};
            false ->
                {V5, 31}
        end,
    V12 = V9 band V11,
    {V26, V27} =
        case V12 =:= 0 of
            true ->
                {V10, V3};
            false ->
                V13 = 8 bsl V2,
                V14 = V3 bsl V13 bor V8 bsl V12,
                V15 = (V14 bsr V13) band (1 bsl (8 bsl V2) - 1),
                S16 =
                    V10#s{eflags =
                              V10#s.eflags band 4294967294
                              bor
                              ((V14 bsr 2 * V13) band 1 bsl 0)},
                V17 = V3 bxor V15,
                S18 =
                    S16#s{eflags =
                              S16#s.eflags band 4294965247
                              bor
                              ((V17 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S19 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967167
                              bor
                              ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S20 =
                    S19#s{eflags =
                              S19#s.eflags band 4294967231
                              bor
                              (b2i(V15 =:= 0) band 1 bsl 6)},
                V21 = V15 band 255,
                V22 = V21 bxor (V21 bsr 4),
                V23 = V22 bxor (V22 bsr 2),
                V24 = V23 bxor (V23 bsr 1),
                S25 =
                    S20#s{eflags =
                              S20#s.eflags band 4294967291
                              bor
                              (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
                {S25, V15}
        end,
    S28 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V27, V26),
    {ok, S28}.
i306_shrd(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    {V9, V10} =
        case V2 =:= 3 of
            true ->
                {V5, 63};
            false ->
                {V5, 31}
        end,
    V11 = F_i band V10,
    {V25, V26} =
        case V11 =:= 0 of
            true ->
                {V9, V3};
            false ->
                V12 = 8 bsl V2,
                V13 = V8 bsl V12 bor V3,
                V14 = (V13 bsr V11) band (1 bsl (8 bsl V2) - 1),
                S15 =
                    V9#s{eflags =
                             V9#s.eflags band 4294967294
                             bor
                             ((V13 bsr (V11 - 1)) band 1 bsl 0)},
                V16 = V3 bxor V14,
                S17 =
                    S15#s{eflags =
                              S15#s.eflags band 4294965247
                              bor
                              ((V16 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S18 =
                    S17#s{eflags =
                              S17#s.eflags band 4294967167
                              bor
                              ((V14 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S19 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967231
                              bor
                              (b2i(V14 =:= 0) band 1 bsl 6)},
                V20 = V14 band 255,
                V21 = V20 bxor (V20 bsr 4),
                V22 = V21 bxor (V21 bsr 2),
                V23 = V22 bxor (V22 bsr 1),
                S24 =
                    S19#s{eflags =
                              S19#s.eflags band 4294967291
                              bor
                              (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
                {S24, V14}
        end,
    S27 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V26, V25),
    {ok, S27}.
i307_shrd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_adsize, F_opsize, 0, F_lock},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    {V3, S4} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V1),
    {V5, V6} =
        case F_opsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    V7 = V6 * 32 + 0 + F_m_r,
    V8 = rt_gpr(V7, V5),
    V9 = (V5#s.ecx bsr 0) band 255,
    {V10, V11} =
        case V2 =:= 3 of
            true ->
                {V5, 63};
            false ->
                {V5, 31}
        end,
    V12 = V9 band V11,
    {V26, V27} =
        case V12 =:= 0 of
            true ->
                {V10, V3};
            false ->
                V13 = 8 bsl V2,
                V14 = V8 bsl V13 bor V3,
                V15 = (V14 bsr V12) band (1 bsl (8 bsl V2) - 1),
                S16 =
                    V10#s{eflags =
                              V10#s.eflags band 4294967294
                              bor
                              ((V14 bsr (V12 - 1)) band 1 bsl 0)},
                V17 = V3 bxor V15,
                S18 =
                    S16#s{eflags =
                              S16#s.eflags band 4294965247
                              bor
                              ((V17 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 11)},
                S19 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967167
                              bor
                              ((V15 bsr (8 bsl V2 - 1)) band 1 band 1 bsl 7)},
                S20 =
                    S19#s{eflags =
                              S19#s.eflags band 4294967231
                              bor
                              (b2i(V15 =:= 0) band 1 bsl 6)},
                V21 = V15 band 255,
                V22 = V21 bxor (V21 bsr 4),
                V23 = V22 bxor (V22 bsr 2),
                V24 = V23 bxor (V23 bsr 1),
                S25 =
                    S20#s{eflags =
                              S20#s.eflags band 4294967291
                              bor
                              (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
                {S25, V15}
        end,
    S28 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V27, V26),
    {ok, S28}.
i308_bt(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32 + 0 + F_m_r,
    {V4, V5} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = rt_gpr(V3, V1) band (8 bsl V5 - 1),
    {V46, V47} =
        case F_m_mod =:= 3 of
            true ->
                {V7, S8} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967294
                             bor
                             ((V7 bsr V6) band 1 bsl 0)},
                {S9, V7};
            false ->
                {V10, S11} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                {V12, S13} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S11),
                {V14, V15} =
                    case F_opsize =/= 0 of
                        true ->
                            {S13, 1};
                        false ->
                            {S13, 2}
                    end,
                V16 = V15 * 32 + 0 + F_m_r,
                V17 = rt_gpr(V16, V14),
                {V18, V19} =
                    case F_opsize =/= 0 of
                        true ->
                            {V14, 1};
                        false ->
                            {V14, 2}
                    end,
                V20 = 8 bsl V19,
                {V21, V22} =
                    case F_opsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                {V23, V24} =
                    case F_opsize =/= 0 of
                        true ->
                            {V21, 1};
                        false ->
                            {V21, 2}
                    end,
                V25 = V12 + (sext(V17, V20) bsr (3 + V22)) * (1 bsl V24),
                {V26, V27} =
                    case F_adsize =/= 0 of
                        true ->
                            {V23, 1};
                        false ->
                            {V23, 2}
                    end,
                {V30, V31} =
                    case V10 =:= 4 of
                        true ->
                            {V26, V26#s.fs_base};
                        false ->
                            {V28, V29} =
                                case V10 =:= 5 of
                                    true ->
                                        {V26, V26#s.gs_base};
                                    false ->
                                        {V26, 0}
                                end,
                            {V28, V29}
                    end,
                V32 = (V25 band (1 bsl (8 bsl V27) - 1) + V31) band 4294967295,
                {V33, V34} =
                    case F_opsize =/= 0 of
                        true ->
                            {V30, 1};
                        false ->
                            {V30, 2}
                    end,
                {V43, V44} =
                    case V34 of
                        0 ->
                            {V35, S36} = rd8(V32, V33),
                            {S36, V35};
                        1 ->
                            {V37, S38} = rd16(V32, V33),
                            {S38, V37};
                        2 ->
                            {V39, S40} = rd32(V32, V33),
                            {S40, V39};
                        3 ->
                            {V41, S42} = rd64(V32, V33),
                            {S42, V41};
                        _ ->
                            {V33, 0}
                    end,
                S45 =
                    V43#s{eflags =
                              V43#s.eflags band 4294967294
                              bor
                              ((V44 bsr V6) band 1 bsl 0)},
                {S45, V44}
        end,
    {ok, V46}.
i309_bts(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32 + 0 + F_m_r,
    {V4, V5} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = rt_gpr(V3, V1) band (8 bsl V5 - 1),
    {V55, V56} =
        case F_m_mod =:= 3 of
            true ->
                {V7, S8} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967294
                             bor
                             ((V7 bsr V6) band 1 bsl 0)},
                S10 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   V7 bor (1 bsl V6),
                                   S9),
                {S10, V7};
            false ->
                {V11, S12} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                {V13, S14} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S12),
                {V15, V16} =
                    case F_opsize =/= 0 of
                        true ->
                            {S14, 1};
                        false ->
                            {S14, 2}
                    end,
                V17 = V16 * 32 + 0 + F_m_r,
                V18 = rt_gpr(V17, V15),
                {V19, V20} =
                    case F_opsize =/= 0 of
                        true ->
                            {V15, 1};
                        false ->
                            {V15, 2}
                    end,
                V21 = 8 bsl V20,
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {V19, 1};
                        false ->
                            {V19, 2}
                    end,
                {V24, V25} =
                    case F_opsize =/= 0 of
                        true ->
                            {V22, 1};
                        false ->
                            {V22, 2}
                    end,
                V26 = V13 + (sext(V18, V21) bsr (3 + V23)) * (1 bsl V25),
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                {V31, V32} =
                    case V11 =:= 4 of
                        true ->
                            {V27, V27#s.fs_base};
                        false ->
                            {V29, V30} =
                                case V11 =:= 5 of
                                    true ->
                                        {V27, V27#s.gs_base};
                                    false ->
                                        {V27, 0}
                                end,
                            {V29, V30}
                    end,
                V33 = (V26 band (1 bsl (8 bsl V28) - 1) + V32) band 4294967295,
                {V34, V35} =
                    case F_opsize =/= 0 of
                        true ->
                            {V31, 1};
                        false ->
                            {V31, 2}
                    end,
                {V44, V45} =
                    case V35 of
                        0 ->
                            {V36, S37} = rd8(V33, V34),
                            {S37, V36};
                        1 ->
                            {V38, S39} = rd16(V33, V34),
                            {S39, V38};
                        2 ->
                            {V40, S41} = rd32(V33, V34),
                            {S41, V40};
                        3 ->
                            {V42, S43} = rd64(V33, V34),
                            {S43, V42};
                        _ ->
                            {V34, 0}
                    end,
                S46 =
                    V44#s{eflags =
                              V44#s.eflags band 4294967294
                              bor
                              ((V45 bsr V6) band 1 bsl 0)},
                {V47, V48} =
                    case F_opsize =/= 0 of
                        true ->
                            {S46, 1};
                        false ->
                            {S46, 2}
                    end,
                V49 = V45 bor (1 bsl V6),
                {V54} =
                    case V48 of
                        0 ->
                            S50 = wr8(V33, V49, V47),
                            {S50};
                        1 ->
                            S51 = wr16(V33, V49, V47),
                            {S51};
                        2 ->
                            S52 = wr32(V33, V49, V47),
                            {S52};
                        3 ->
                            S53 = wr64(V33, V49, V47),
                            {S53};
                        _ ->
                            {V47}
                    end,
                {V54, V45}
        end,
    {ok, V55}.
i310_btr(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32 + 0 + F_m_r,
    {V4, V5} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = rt_gpr(V3, V1) band (8 bsl V5 - 1),
    {V55, V56} =
        case F_m_mod =:= 3 of
            true ->
                {V7, S8} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967294
                             bor
                             ((V7 bsr V6) band 1 bsl 0)},
                S10 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   V7 band bnot (1 bsl V6),
                                   S9),
                {S10, V7};
            false ->
                {V11, S12} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                {V13, S14} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S12),
                {V15, V16} =
                    case F_opsize =/= 0 of
                        true ->
                            {S14, 1};
                        false ->
                            {S14, 2}
                    end,
                V17 = V16 * 32 + 0 + F_m_r,
                V18 = rt_gpr(V17, V15),
                {V19, V20} =
                    case F_opsize =/= 0 of
                        true ->
                            {V15, 1};
                        false ->
                            {V15, 2}
                    end,
                V21 = 8 bsl V20,
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {V19, 1};
                        false ->
                            {V19, 2}
                    end,
                {V24, V25} =
                    case F_opsize =/= 0 of
                        true ->
                            {V22, 1};
                        false ->
                            {V22, 2}
                    end,
                V26 = V13 + (sext(V18, V21) bsr (3 + V23)) * (1 bsl V25),
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                {V31, V32} =
                    case V11 =:= 4 of
                        true ->
                            {V27, V27#s.fs_base};
                        false ->
                            {V29, V30} =
                                case V11 =:= 5 of
                                    true ->
                                        {V27, V27#s.gs_base};
                                    false ->
                                        {V27, 0}
                                end,
                            {V29, V30}
                    end,
                V33 = (V26 band (1 bsl (8 bsl V28) - 1) + V32) band 4294967295,
                {V34, V35} =
                    case F_opsize =/= 0 of
                        true ->
                            {V31, 1};
                        false ->
                            {V31, 2}
                    end,
                {V44, V45} =
                    case V35 of
                        0 ->
                            {V36, S37} = rd8(V33, V34),
                            {S37, V36};
                        1 ->
                            {V38, S39} = rd16(V33, V34),
                            {S39, V38};
                        2 ->
                            {V40, S41} = rd32(V33, V34),
                            {S41, V40};
                        3 ->
                            {V42, S43} = rd64(V33, V34),
                            {S43, V42};
                        _ ->
                            {V34, 0}
                    end,
                S46 =
                    V44#s{eflags =
                              V44#s.eflags band 4294967294
                              bor
                              ((V45 bsr V6) band 1 bsl 0)},
                {V47, V48} =
                    case F_opsize =/= 0 of
                        true ->
                            {S46, 1};
                        false ->
                            {S46, 2}
                    end,
                V49 = V45 band bnot (1 bsl V6),
                {V54} =
                    case V48 of
                        0 ->
                            S50 = wr8(V33, V49, V47),
                            {S50};
                        1 ->
                            S51 = wr16(V33, V49, V47),
                            {S51};
                        2 ->
                            S52 = wr32(V33, V49, V47),
                            {S52};
                        3 ->
                            S53 = wr64(V33, V49, V47),
                            {S53};
                        _ ->
                            {V47}
                    end,
                {V54, V45}
        end,
    {ok, V55}.
i311_btc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = V2 * 32 + 0 + F_m_r,
    {V4, V5} =
        case F_opsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = rt_gpr(V3, V1) band (8 bsl V5 - 1),
    {V55, V56} =
        case F_m_mod =:= 3 of
            true ->
                {V7, S8} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                S9 =
                    S8#s{eflags =
                             S8#s.eflags band 4294967294
                             bor
                             ((V7 bsr V6) band 1 bsl 0)},
                S10 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   V7 bxor (1 bsl V6),
                                   S9),
                {S10, V7};
            false ->
                {V11, S12} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V4),
                {V13, S14} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S12),
                {V15, V16} =
                    case F_opsize =/= 0 of
                        true ->
                            {S14, 1};
                        false ->
                            {S14, 2}
                    end,
                V17 = V16 * 32 + 0 + F_m_r,
                V18 = rt_gpr(V17, V15),
                {V19, V20} =
                    case F_opsize =/= 0 of
                        true ->
                            {V15, 1};
                        false ->
                            {V15, 2}
                    end,
                V21 = 8 bsl V20,
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {V19, 1};
                        false ->
                            {V19, 2}
                    end,
                {V24, V25} =
                    case F_opsize =/= 0 of
                        true ->
                            {V22, 1};
                        false ->
                            {V22, 2}
                    end,
                V26 = V13 + (sext(V18, V21) bsr (3 + V23)) * (1 bsl V25),
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                {V31, V32} =
                    case V11 =:= 4 of
                        true ->
                            {V27, V27#s.fs_base};
                        false ->
                            {V29, V30} =
                                case V11 =:= 5 of
                                    true ->
                                        {V27, V27#s.gs_base};
                                    false ->
                                        {V27, 0}
                                end,
                            {V29, V30}
                    end,
                V33 = (V26 band (1 bsl (8 bsl V28) - 1) + V32) band 4294967295,
                {V34, V35} =
                    case F_opsize =/= 0 of
                        true ->
                            {V31, 1};
                        false ->
                            {V31, 2}
                    end,
                {V44, V45} =
                    case V35 of
                        0 ->
                            {V36, S37} = rd8(V33, V34),
                            {S37, V36};
                        1 ->
                            {V38, S39} = rd16(V33, V34),
                            {S39, V38};
                        2 ->
                            {V40, S41} = rd32(V33, V34),
                            {S41, V40};
                        3 ->
                            {V42, S43} = rd64(V33, V34),
                            {S43, V42};
                        _ ->
                            {V34, 0}
                    end,
                S46 =
                    V44#s{eflags =
                              V44#s.eflags band 4294967294
                              bor
                              ((V45 bsr V6) band 1 bsl 0)},
                {V47, V48} =
                    case F_opsize =/= 0 of
                        true ->
                            {S46, 1};
                        false ->
                            {S46, 2}
                    end,
                V49 = V45 bxor (1 bsl V6),
                {V54} =
                    case V48 of
                        0 ->
                            S50 = wr8(V33, V49, V47),
                            {S50};
                        1 ->
                            S51 = wr16(V33, V49, V47),
                            {S51};
                        2 ->
                            S52 = wr32(V33, V49, V47),
                            {S52};
                        3 ->
                            S53 = wr64(V33, V49, V47),
                            {S53};
                        _ ->
                            {V47}
                    end,
                {V54, V45}
        end,
    {ok, V55}.
i312_bt(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_adsize, F_opsize, 0, F_lock},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = F_i band (8 bsl V2 - 1),
    {V4, S5} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V1),
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967294 bor ((V4 bsr V3) band 1 bsl 0)},
    {ok, S6}.
i313_bts(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = F_i band (8 bsl V2 - 1),
    {V4, S5} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V1),
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967294 bor ((V4 bsr V3) band 1 bsl 0)},
    S7 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V4 bor (1 bsl V3), S6),
    {ok, S7}.
i314_btr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = F_i band (8 bsl V2 - 1),
    {V4, S5} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V1),
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967294 bor ((V4 bsr V3) band 1 bsl 0)},
    S7 =
        mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext,
                       V4 band bnot (1 bsl V3),
                       S6),
    {ok, S7}.
i315_btc(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = F_i band (8 bsl V2 - 1),
    {V4, S5} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V1),
    S6 =
        S5#s{eflags =
                 S5#s.eflags band 4294967294 bor ((V4 bsr V3) band 1 bsl 0)},
    S7 =
        mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V4 bxor (1 bsl V3), S6),
    {ok, S7}.
i316_bsf(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 =
        S2#s{eflags =
                 S2#s.eflags band 4294967231 bor (b2i(V1 =:= 0) band 1 bsl 6)},
    {V16, V17} =
        case V1 =/= 0 of
            true ->
                {S9, V10, V11} =
                    fun W4(S5, V6, V7) ->
                            case (V7 bsr V6) band 1 =:= 0 of
                                true ->
                                    V8 = V6 + 1,
                                    W4(S5, V8, V7);
                                false ->
                                    {S5, V6, V7}
                            end
                    end(S3, 0, V1),
                {V12, V13} =
                    case F_opsize =/= 0 of
                        true ->
                            {S9, 1};
                        false ->
                            {S9, 2}
                    end,
                V14 = V13 * 32 + 0 + F_m_r,
                S15 = wt_gpr(V14, V10, V12),
                {S15, V11};
            false ->
                {S3, V1}
        end,
    {ok, V16}.
i317_bsr(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 =
        S2#s{eflags =
                 S2#s.eflags band 4294967231 bor (b2i(V1 =:= 0) band 1 bsl 6)},
    {V19, V20} =
        case V1 =/= 0 of
            true ->
                {V4, V5} =
                    case F_opsize =/= 0 of
                        true ->
                            {S3, 1};
                        false ->
                            {S3, 2}
                    end,
                V6 = 8 bsl V5 - 1,
                {S12, V13, V14} =
                    fun W7(S8, V9, V10) ->
                            case (V10 bsr V9) band 1 =:= 0 of
                                true ->
                                    V11 = V9 - 1,
                                    W7(S8, V11, V10);
                                false ->
                                    {S8, V9, V10}
                            end
                    end(V4, V6, V1),
                {V15, V16} =
                    case F_opsize =/= 0 of
                        true ->
                            {S12, 1};
                        false ->
                            {S12, 2}
                    end,
                V17 = V16 * 32 + 0 + F_m_r,
                S18 = wt_gpr(V17, V13, V15),
                {S18, V14};
            false ->
                {S3, V1}
        end,
    {ok, V19}.
i318_movsd(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V63} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                {V16, V17} =
                    case F_seg =/= 0 of
                        true ->
                            {V13, F_seg - 1};
                        false ->
                            {V13, 3}
                    end,
                {V18, V19} =
                    case F_adsize =/= 0 of
                        true ->
                            {V16, 1};
                        false ->
                            {V16, 2}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                {V26, V27} =
                    case V17 =:= 4 of
                        true ->
                            {V22, V22#s.fs_base};
                        false ->
                            {V24, V25} =
                                case V17 =:= 5 of
                                    true ->
                                        {V22, V22#s.gs_base};
                                    false ->
                                        {V22, 0}
                                end,
                            {V24, V25}
                    end,
                V28 = (V21 band (1 bsl (8 bsl V23) - 1) + V27) band 4294967295,
                {V29, S30} = rd32(V28, V26),
                S31 = wr32(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -4};
                        false ->
                            {S31, 4}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 1};
                        false ->
                            {V32, 2}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 1};
                        false ->
                            {V34, 2}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -4};
                        false ->
                            {S40, 4}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 1};
                        false ->
                            {V41, 2}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 1};
                        false ->
                            {V43, 2}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 1};
                                    false ->
                                        {S49, 2}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 1};
                                    false ->
                                        {V50, 2}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 1};
                                    false ->
                                        {V53, 2}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc band 4294967295},
                                        {S60};
                                    false ->
                                        {S59}
                                end,
                            {V61};
                        false ->
                            {S49}
                    end,
                {V62};
            false ->
                {V7}
        end,
    {ok, V63}.
i319_cmpsd(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V77} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V11, V12} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 1};
                        false ->
                            {V11, 2}
                    end,
                {V19, V20} =
                    case V10 =:= 4 of
                        true ->
                            {V15, V15#s.fs_base};
                        false ->
                            {V17, V18} =
                                case V10 =:= 5 of
                                    true ->
                                        {V15, V15#s.gs_base};
                                    false ->
                                        {V15, 0}
                                end,
                            {V17, V18}
                    end,
                V21 = (V14 band (1 bsl (8 bsl V16) - 1) + V20) band 4294967295,
                {V22, S23} = rd32(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 1};
                        false ->
                            {S23, 2}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                V30 = (V27 band (1 bsl (8 bsl V29) - 1) + 0) band 4294967295,
                {V31, S32} = rd32(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 4294967295,
                S35 =
                    S32#s{eflags =
                              S32#s.eflags band 4294967294
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{eflags =
                              S35#s.eflags band 4294967279
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{eflags =
                              S36#s.eflags band 4294965247
                              bor
                              ((V37 bsr 31) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{eflags =
                              S38#s.eflags band 4294967167
                              bor
                              ((V34 bsr 31) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{eflags =
                              S39#s.eflags band 4294967231
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{eflags =
                              S40#s.eflags band 4294967291
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -4};
                        false ->
                            {S45, 4}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 1};
                        false ->
                            {V46, 2}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 1};
                        false ->
                            {V48, 2}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -4};
                        false ->
                            {S54, 4}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 1};
                        false ->
                            {V55, 2}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 1};
                        false ->
                            {V57, 2}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 1};
                                    false ->
                                        {S63, 2}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 1};
                                    false ->
                                        {V64, 2}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 1};
                                    false ->
                                        {V67, 2}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.eflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc band 4294967295},
                                        {S74};
                                    false ->
                                        {S73}
                                end,
                            {V75};
                        false ->
                            {S63}
                    end,
                {V76};
            false ->
                {V7}
        end,
    {ok, V77}.
i320_stosd(P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V40} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                V16 = V13#s.eax,
                S17 = wr32(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -4};
                        false ->
                            {S17, 4}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 1};
                        false ->
                            {V18, 2}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 1};
                        false ->
                            {V20, 2}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 1};
                                    false ->
                                        {S26, 2}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 1};
                                    false ->
                                        {V27, 2}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 1};
                                    false ->
                                        {V30, 2}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc band 4294967295},
                                        {S37};
                                    false ->
                                        {S36}
                                end,
                            {V38};
                        false ->
                            {S26}
                    end,
                {V39};
            false ->
                {V7}
        end,
    {ok, V40}.
i321_lodsd(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V47} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V11, V12} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 1};
                        false ->
                            {V11, 2}
                    end,
                {V19, V20} =
                    case V10 =:= 4 of
                        true ->
                            {V15, V15#s.fs_base};
                        false ->
                            {V17, V18} =
                                case V10 =:= 5 of
                                    true ->
                                        {V15, V15#s.gs_base};
                                    false ->
                                        {V15, 0}
                                end,
                            {V17, V18}
                    end,
                V21 = (V14 band (1 bsl (8 bsl V16) - 1) + V20) band 4294967295,
                {V22, S23} = rd32(V21, V19),
                S24 = S23#s{eax = V22 band 4294967295},
                {V25, V26} =
                    case (S24#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -4};
                        false ->
                            {S24, 4}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 1};
                        false ->
                            {V25, 2}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 1};
                        false ->
                            {V27, 2}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 1};
                                    false ->
                                        {S33, 2}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 1};
                                    false ->
                                        {V34, 2}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 1};
                                    false ->
                                        {V37, 2}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc band 4294967295},
                                        {S44};
                                    false ->
                                        {S43}
                                end,
                            {V45};
                        false ->
                            {S33}
                    end,
                {V46};
            false ->
                {V7}
        end,
    {ok, V47}.
i322_scasd(P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = V7#s.eax,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, 2}
                    end,
                V16 = (V13 band (1 bsl (8 bsl V15) - 1) + 0) band 4294967295,
                {V17, S18} = rd32(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 4294967295,
                S21 =
                    S18#s{eflags =
                              S18#s.eflags band 4294967294
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{eflags =
                              S21#s.eflags band 4294967279
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{eflags =
                              S22#s.eflags band 4294965247
                              bor
                              ((V23 bsr 31) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{eflags =
                              S24#s.eflags band 4294967167
                              bor
                              ((V20 bsr 31) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{eflags =
                              S25#s.eflags band 4294967231
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{eflags =
                              S26#s.eflags band 4294967291
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -4};
                        false ->
                            {S31, 4}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 1};
                        false ->
                            {V32, 2}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 1};
                        false ->
                            {V34, 2}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 1};
                                    false ->
                                        {S40, 2}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 1};
                                    false ->
                                        {V41, 2}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 1};
                                    false ->
                                        {V44, 2}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.eflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc band 4294967295},
                                        {S51};
                                    false ->
                                        {S50}
                                end,
                            {V52};
                        false ->
                            {S40}
                    end,
                {V53};
            false ->
                {V7}
        end,
    {ok, V54}.
i323_insd(P = {0, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V58} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                {V9, V10} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                V15 = (V12 band (1 bsl (8 bsl V14) - 1) + 0) band 4294967295,
                V16 = (V13#s.edx bsr 0) band 65535,
                {V17, S18} = in8(V16, V13),
                {S30, V31, V32, V33, V34} =
                    fun W19(S20, V21, V22, V23, V24) ->
                            case V21 < 1 bsl V23 of
                                true ->
                                    V25 = V22 + V21,
                                    {V26, S27} = in8(V25, S20),
                                    V28 = V24 bor (V26 bsl 8 * V21),
                                    V29 = V21 + 1,
                                    W19(S27, V29, V22, V23, V28);
                                false ->
                                    {S20, V21, V22, V23, V24}
                            end
                    end(S18, 1, V16, 2, V17),
                S35 = wr32(V15, V34, S30),
                {V36, V37} =
                    case (S35#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -4};
                        false ->
                            {S35, 4}
                    end,
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 1};
                        false ->
                            {V36, 2}
                    end,
                V40 = V39 * 32 + 7,
                {V41, V42} =
                    case F_adsize =/= 0 of
                        true ->
                            {V38, 1};
                        false ->
                            {V38, 2}
                    end,
                V43 = V42 * 32 + 7,
                S44 = wt_gpr(V43, rt_gpr(V40, V38) + V37, V41),
                {V57} =
                    case F_rep =/= 0 of
                        true ->
                            {V45, V46} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S44, 1};
                                    false ->
                                        {S44, 2}
                                end,
                            V47 = V46 * 32 + 1,
                            {V48, V49} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V45, 1};
                                    false ->
                                        {V45, 2}
                                end,
                            V50 =
                                (rt_gpr(V47, V45) - 1)
                                band
                                (1 bsl (8 bsl V49) - 1),
                            {V51, V52} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V48, 1};
                                    false ->
                                        {V48, 2}
                                end,
                            V53 = V52 * 32 + 1,
                            S54 = wt_gpr(V53, V50, V51),
                            {V56} =
                                case V50 =/= 0 of
                                    true ->
                                        S55 =
                                            S54#s{npc =
                                                      S54#s.pc band 4294967295},
                                        {S55};
                                    false ->
                                        {S54}
                                end,
                            {V56};
                        false ->
                            {S44}
                    end,
                {V57};
            false ->
                {V7}
        end,
    {ok, V58}.
i324_outsd(P = {F_seg, F_adsize, 0, F_rep, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V62} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.edx bsr 0) band 65535,
                {V10, V11} =
                    case F_seg =/= 0 of
                        true ->
                            {V7, F_seg - 1};
                        false ->
                            {V7, 3}
                    end,
                {V12, V13} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 1};
                        false ->
                            {V10, 2}
                    end,
                V14 = V13 * 32 + 6,
                V15 = rt_gpr(V14, V12),
                {V16, V17} =
                    case F_adsize =/= 0 of
                        true ->
                            {V12, 1};
                        false ->
                            {V12, 2}
                    end,
                {V20, V21} =
                    case V11 =:= 4 of
                        true ->
                            {V16, V16#s.fs_base};
                        false ->
                            {V18, V19} =
                                case V11 =:= 5 of
                                    true ->
                                        {V16, V16#s.gs_base};
                                    false ->
                                        {V16, 0}
                                end,
                            {V18, V19}
                    end,
                V22 = (V15 band (1 bsl (8 bsl V17) - 1) + V21) band 4294967295,
                {V23, S24} = rd32(V22, V20),
                {S35, V36, V37, V38, V39} =
                    fun W25(S26, V27, V28, V29, V30) ->
                            case V27 < 1 bsl V29 of
                                true ->
                                    V31 = V28 + V27,
                                    V32 = V30 bsr 8 * V27,
                                    S33 = out8(V31, V32, S26),
                                    V34 = V27 + 1,
                                    W25(S33, V34, V28, V29, V30);
                                false ->
                                    {S26, V27, V28, V29, V30}
                            end
                    end(S24, 0, V9, 2, V23),
                {V40, V41} =
                    case (S35#s.eflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -4};
                        false ->
                            {S35, 4}
                    end,
                {V42, V43} =
                    case F_adsize =/= 0 of
                        true ->
                            {V40, 1};
                        false ->
                            {V40, 2}
                    end,
                V44 = V43 * 32 + 6,
                {V45, V46} =
                    case F_adsize =/= 0 of
                        true ->
                            {V42, 1};
                        false ->
                            {V42, 2}
                    end,
                V47 = V46 * 32 + 6,
                S48 = wt_gpr(V47, rt_gpr(V44, V42) + V41, V45),
                {V61} =
                    case F_rep =/= 0 of
                        true ->
                            {V49, V50} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S48, 1};
                                    false ->
                                        {S48, 2}
                                end,
                            V51 = V50 * 32 + 1,
                            {V52, V53} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V49, 1};
                                    false ->
                                        {V49, 2}
                                end,
                            V54 =
                                (rt_gpr(V51, V49) - 1)
                                band
                                (1 bsl (8 bsl V53) - 1),
                            {V55, V56} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V52, 1};
                                    false ->
                                        {V52, 2}
                                end,
                            V57 = V56 * 32 + 1,
                            S58 = wt_gpr(V57, V54, V55),
                            {V60} =
                                case V54 =/= 0 of
                                    true ->
                                        S59 =
                                            S58#s{npc =
                                                      S58#s.pc band 4294967295},
                                        {S59};
                                    false ->
                                        {S58}
                                end,
                            {V60};
                        false ->
                            {S48}
                    end,
                {V61};
            false ->
                {V7}
        end,
    {ok, V62}.
i325_jo(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 11) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i326_jno(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i327_jb(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 0) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i328_jae(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i329_je(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 6) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i330_jne(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i331_jbe(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 0) band 1 =/= 0
                orelse
                (S#s.eflags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i332_ja(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.eflags bsr 0) band 1 =/= 0)
                andalso
                not ((S#s.eflags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i333_js(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 7) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i334_jns(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i335_jp(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.eflags bsr 2) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i336_jnp(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.eflags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i337_jl(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 7) band 1 =/= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i338_jge(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 7) band 1 =:= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i339_jle(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.eflags bsr 6) band 1 =/= 0
                orelse
                (S#s.eflags bsr 7) band 1 =/= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i340_jg(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.eflags bsr 6) band 1 =/= 0)
                andalso
                (S#s.eflags bsr 7) band 1 =:= (S#s.eflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i341_jmp(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    S2 = S#s{npc = V1 band 4294967295},
    {ok, S2}.
i342_call(F_d, P = {0, F_adsize, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    V2 = (S#s.esp - 4) band 4294967295,
    {V3, V4} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V5 = (V2 band (1 bsl (8 bsl V4) - 1) + 0) band 4294967295,
    S6 = wr32(V5, NPC, V3),
    S7 = S6#s{esp = V2 band 4294967295},
    S8 = S7#s{npc = V1 band 4294967295},
    {ok, S8}.
i343_jecxz(F_d, P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case S#s.ecx =:= 0 of
            true ->
                S2 = S#s{npc = V1 band 4294967295},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i351_bound(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_adsize, 0, 0, F_lock},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 64 + F_m_r,
    V2 = rt_gpr(V1, S),
    V3 = sext(V2, 32),
    {V31, S32} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V33, S34} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S32),
    {V35, V36} =
        case F_adsize =/= 0 of
            true ->
                {S34, 1};
            false ->
                {S34, 2}
        end,
    {V39, V40} =
        case V31 =:= 4 of
            true ->
                {V35, V35#s.fs_base};
            false ->
                {V37, V38} =
                    case V31 =:= 5 of
                        true ->
                            {V35, V35#s.gs_base};
                        false ->
                            {V35, 0}
                    end,
                {V37, V38}
        end,
    V41 = (V33 band (1 bsl (8 bsl V36) - 1) + V40) band 4294967295,
    {V42, S43} = rd32(V41, V39),
    {V58, V59} =
        case V3 < sext(V42, 32) of
            true ->
                {S43, 1};
            false ->
                {V44, S45} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S43),
                {V46, S47} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S45),
                V48 = V46 + 4,
                {V49, V50} =
                    case F_adsize =/= 0 of
                        true ->
                            {S47, 1};
                        false ->
                            {S47, 2}
                    end,
                {V53, V54} =
                    case V44 =:= 4 of
                        true ->
                            {V49, V49#s.fs_base};
                        false ->
                            {V51, V52} =
                                case V44 =:= 5 of
                                    true ->
                                        {V49, V49#s.gs_base};
                                    false ->
                                        {V49, 0}
                                end,
                            {V51, V52}
                    end,
                V55 = (V48 band (1 bsl (8 bsl V50) - 1) + V54) band 4294967295,
                {V56, S57} = rd32(V55, V53),
                {S57, b2i(V3 > sext(V56, 32))}
        end,
    {V60} =
        case V59 =/= 0 of
            true ->
                trap(5),
                {V58};
            false ->
                {V58}
        end,
    {ok, V60}.
i352_nop(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_adsize, F_opsize, 0, F_lock},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i353_pause(P = {0, 0, 0, 2, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i354_endbr(P = {0, 0, 0, 2, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i355_endbr(P = {0, 0, 0, 2, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i356_ud(P = {0, 0, 0, 0, F_lock}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(6),
    {ok, S}.
pfx(<<38:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 1));
pfx(<<46:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 2));
pfx(<<54:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 3));
pfx(<<62:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 4));
pfx(<<100:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 5));
pfx(<<101:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 6));
pfx(<<103:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 1));
pfx(<<102:8,R/binary>>, P) when element(3, P) =:= 0 ->
    pfx(R, setelement(3, P, 1));
pfx(<<242:8,R/binary>>, P) when element(4, P) =:= 0 ->
    pfx(R, setelement(4, P, 1));
pfx(<<243:8,R/binary>>, P) when element(4, P) =:= 0 ->
    pfx(R, setelement(4, P, 2));
pfx(<<240:8,R/binary>>, P) when element(5, P) =:= 0 ->
    pfx(R, setelement(5, P, 1));
pfx(R, P) ->
    {P, R}.
dec_immsv(P = {0, 0, 1, 0, F_lock}, <<F_d:16/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immsv(P = {0, 0, 0, 0, F_lock}, <<F_d:32/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immsv(_, _) ->
    error.
dec_immv(P = {0, 0, 1, 0, F_lock}, <<F_d:16/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immv(P = {0, 0, 0, 0, F_lock}, <<F_d:32/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immv(_, _) ->
    error.
dec_memory(0, 6,
           P = {F_seg, 1, F_opsize, F_rep, F_lock},
           <<F_d:16/little,R1/binary>>) ->
    {{F_d}, R1};
dec_memory(0, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, R1)
    when F_rm =/= 6 ->
    {{}, R1};
dec_memory(1, F_rm,
           P = {F_seg, 1, F_opsize, F_rep, F_lock},
           <<F_d:8/signed,R1/binary>>) ->
    {{F_d}, R1};
dec_memory(2, F_rm,
           P = {F_seg, 1, F_opsize, F_rep, F_lock},
           <<F_d:16/signed-little,R1/binary>>) ->
    {{F_d}, R1};
dec_memory(0, 4,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/binary>>) ->
    case dec_sib(0, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, R2} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(1, 4,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/binary>>) ->
    case dec_sib(1, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, <<F_d:8/signed,R2/binary>>} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(2, 4,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/binary>>) ->
    case dec_sib(2, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, <<F_d:32/signed-little,R2/binary>>} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(0, 5,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           <<F_d:32/little,R1/binary>>) ->
    {{F_d}, R1};
dec_memory(0, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, R1)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {{}, R1};
dec_memory(1, F_rm,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           <<F_d:8/signed,R1/binary>>)
    when F_rm =/= 4 ->
    {{F_d}, R1};
dec_memory(2, F_rm,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           <<F_d:32/signed-little,R1/binary>>)
    when F_rm =/= 4 ->
    {{F_d}, R1};
dec_memory(_, _, _, _) ->
    error.
dec_mm(F_mod, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_mm(_, _, _, _, _) ->
    error.
dec_moffs(P = {F_seg, 1, 0, 0, F_lock}, <<F_d:16/little,R1/binary>>) ->
    {{F_d}, R1};
dec_moffs(P = {F_seg, 0, 0, 0, F_lock}, <<F_d:32/little,R1/binary>>) ->
    {{F_d}, R1};
dec_moffs(_, _) ->
    error.
dec_rmb(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmb(F_mod, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1)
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
dec_rmn(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmn(F_mod, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmn(_, _, _, _, _) ->
    error.
dec_rms(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rms(F_mod, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1)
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
dec_rmsv(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmsv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 1, F_rep, F_lock}, R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmsv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 0, F_rep, F_lock}, R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmsv(_, _, _, _, _) ->
    error.
dec_rmv(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 1, F_rep, F_lock}, R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 0, F_rep, F_lock}, R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmv(_, _, _, _, _) ->
    error.
dec_rmw(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_rmw(F_mod, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1)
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
dec_sib(0, F_ss, F_ix, 5,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        <<F_d:32/signed-little,R1/binary>>) ->
    {{F_d}, R1};
dec_sib(F_mod, 0, 4, 4, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, R1) ->
    {{}, R1};
dec_sib(F_mod, F_ss, F_ix, F_bs,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        R1)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        ((F_bs =/= 4
          orelse
          F_ix =/= 4)
         orelse
         F_ss =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5) ->
    {{}, R1};
dec_sib(_, _, _, _, _, _) ->
    error.
mr_immsv_value(P = {0, 0, 1, 0, F_lock}, {F_d}, S) ->
    V1 = sext(F_d, 64),
    {V1, S};
mr_immsv_value(P = {0, 0, 0, 0, F_lock}, {F_d}, S) ->
    V1 = sext(F_d, 64),
    {V1, S}.
mr_immv_value(P = {0, 0, 1, 0, F_lock}, {F_d}, S) ->
    V1 = sext(F_d, 64),
    {V1, S};
mr_immv_value(P = {0, 0, 0, 0, F_lock}, {F_d}, S) ->
    V1 = sext(F_d, 64),
    {V1, S}.
mr_memory_b(0, 6, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    V1 = 38 band 255,
    {V1, S};
mr_memory_b(0, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {}, S)
    when F_rm =/= 6 ->
    V1 = (32 + F_rm) band 255,
    {V1, S};
mr_memory_b(1, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S};
mr_memory_b(2, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S};
mr_memory_b(0, 4,
            P = {F_seg, 0, F_opsize, F_rep, F_lock},
            {F_s_ss, F_s_ix, F_s_bs, F_s_ext},
            S) ->
    V1 = 68 band 255,
    {V1, S};
mr_memory_b(1, 4,
            P = {F_seg, 0, F_opsize, F_rep, F_lock},
            {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
            S) ->
    V1 = 68 band 255,
    {V1, S};
mr_memory_b(2, 4,
            P = {F_seg, 0, F_opsize, F_rep, F_lock},
            {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
            S) ->
    V1 = 68 band 255,
    {V1, S};
mr_memory_b(0, 5, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    V1 = 69 band 255,
    {V1, S};
mr_memory_b(0, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {}, S)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    {V1, S};
mr_memory_b(1, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S)
    when F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    {V1, S};
mr_memory_b(2, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S)
    when F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    {V1, S}.
mr_memory_ea(0, 6, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S};
mr_memory_ea(0, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {}, S)
    when F_rm =/= 6 ->
    {V1, V2} =
        case F_rm of
            0 ->
                {S, (S#s.ebx bsr 0) band 65535 + (S#s.esi bsr 0) band 65535};
            1 ->
                {S, (S#s.ebx bsr 0) band 65535 + (S#s.edi bsr 0) band 65535};
            2 ->
                {S, (S#s.ebp bsr 0) band 65535 + (S#s.esi bsr 0) band 65535};
            3 ->
                {S, (S#s.ebp bsr 0) band 65535 + (S#s.edi bsr 0) band 65535};
            4 ->
                {S, (S#s.esi bsr 0) band 65535};
            5 ->
                {S, (S#s.edi bsr 0) band 65535};
            6 ->
                {S, (S#s.ebp bsr 0) band 65535};
            7 ->
                {S, (S#s.ebx bsr 0) band 65535};
            _ ->
                {S, 0}
        end,
    V3 = V2 band 18446744073709551615,
    {V3, V1};
mr_memory_ea(1, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_rm of
            0 ->
                {S, (S#s.ebx bsr 0) band 65535 + (S#s.esi bsr 0) band 65535};
            1 ->
                {S, (S#s.ebx bsr 0) band 65535 + (S#s.edi bsr 0) band 65535};
            2 ->
                {S, (S#s.ebp bsr 0) band 65535 + (S#s.esi bsr 0) band 65535};
            3 ->
                {S, (S#s.ebp bsr 0) band 65535 + (S#s.edi bsr 0) band 65535};
            4 ->
                {S, (S#s.esi bsr 0) band 65535};
            5 ->
                {S, (S#s.edi bsr 0) band 65535};
            6 ->
                {S, (S#s.ebp bsr 0) band 65535};
            7 ->
                {S, (S#s.ebx bsr 0) band 65535};
            _ ->
                {S, 0}
        end,
    V3 = (V2 + F_d) band 18446744073709551615,
    {V3, V1};
mr_memory_ea(2, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_rm of
            0 ->
                {S, (S#s.ebx bsr 0) band 65535 + (S#s.esi bsr 0) band 65535};
            1 ->
                {S, (S#s.ebx bsr 0) band 65535 + (S#s.edi bsr 0) band 65535};
            2 ->
                {S, (S#s.ebp bsr 0) band 65535 + (S#s.esi bsr 0) band 65535};
            3 ->
                {S, (S#s.ebp bsr 0) band 65535 + (S#s.edi bsr 0) band 65535};
            4 ->
                {S, (S#s.esi bsr 0) band 65535};
            5 ->
                {S, (S#s.edi bsr 0) band 65535};
            6 ->
                {S, (S#s.ebp bsr 0) band 65535};
            7 ->
                {S, (S#s.ebx bsr 0) band 65535};
            _ ->
                {S, 0}
        end,
    V3 = (V2 + F_d) band 18446744073709551615,
    {V3, V1};
mr_memory_ea(0, 4,
             P = {F_seg, 0, F_opsize, F_rep, F_lock},
             {F_s_ss, F_s_ix, F_s_bs, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_ea(0, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_memory_ea(1, 4,
             P = {F_seg, 0, F_opsize, F_rep, F_lock},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_ea(1, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = (V1 + F_d) band 18446744073709551615,
    {V3, S2};
mr_memory_ea(2, 4,
             P = {F_seg, 0, F_opsize, F_rep, F_lock},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_ea(2, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = (V1 + F_d) band 18446744073709551615,
    {V3, S2};
mr_memory_ea(0, 5, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S};
mr_memory_ea(0, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {}, S)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    V2 = rt_gpr(V1, S) band 18446744073709551615,
    {V2, S};
mr_memory_ea(1, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S)
    when F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    V2 = (rt_gpr(V1, S) + F_d) band 18446744073709551615,
    {V2, S};
mr_memory_ea(2, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S)
    when F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    V2 = (rt_gpr(V1, S) + F_d) band 18446744073709551615,
    {V2, S}.
mr_memory_sg(0, 6, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    V3 = V2 band 255,
    {V3, V1};
mr_memory_sg(0, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {}, S)
    when F_rm =/= 6 ->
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
mr_memory_sg(1, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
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
mr_memory_sg(2, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}, S) ->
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
mr_memory_sg(0, 4,
             P = {F_seg, 0, F_opsize, F_rep, F_lock},
             {F_s_ss, F_s_ix, F_s_bs, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_sg(0, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_memory_sg(1, 4,
             P = {F_seg, 0, F_opsize, F_rep, F_lock},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_sg(1, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_memory_sg(2, 4,
             P = {F_seg, 0, F_opsize, F_rep, F_lock},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_sg(2, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_memory_sg(0, 5, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S) ->
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    V3 = V2 band 255,
    {V3, V1};
mr_memory_sg(0, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {}, S)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    {V4, V5} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {V2, V3} =
                    case
                        V1 rem 32 =:= 4
                        orelse
                        V1 rem 32 =:= 5
                    of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                {V2, V3}
        end,
    V6 = V5 band 255,
    {V6, V4};
mr_memory_sg(1, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S)
    when F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    {V4, V5} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {V2, V3} =
                    case
                        V1 rem 32 =:= 4
                        orelse
                        V1 rem 32 =:= 5
                    of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                {V2, V3}
        end,
    V6 = V5 band 255,
    {V6, V4};
mr_memory_sg(2, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}, S)
    when F_rm =/= 4 ->
    V1 = (64 + F_rm) band 255,
    {V4, V5} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {V2, V3} =
                    case
                        V1 rem 32 =:= 4
                        orelse
                        V1 rem 32 =:= 5
                    of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                {V2, V3}
        end,
    V6 = V5 band 255,
    {V6, V4}.
mr_mm_ea(F_mod, F_r, F_rm,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {F_a_ext},
         S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_mm_sg(F_mod, F_r, F_rm,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {F_a_ext},
         S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_moffs_ea(P = {F_seg, 1, 0, 0, F_lock}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S};
mr_moffs_ea(P = {F_seg, 0, 0, 0, F_lock}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S}.
mr_rmb_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmb_n(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}, S) ->
    V1 = (0 + F_rm) band 255,
    {V1, S}.
mr_rmb_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, S) ->
    V1 = (0 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmb_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd8(V11, V9),
    {V12, S13}.
mw_rmb_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, V, S) ->
    V1 = (0 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmb_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               V, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr8(V11, V, V9),
    S12.
mr_rmb_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmn_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmn_n(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}, S) ->
    V1 = (64 + F_rm) band 255,
    {V1, S}.
mr_rmn_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, S) ->
    V1 = (64 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmn_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V12, S13}.
mw_rmn_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, V, S) ->
    V1 = (64 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmn_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr32(V11, V, V9),
    S12.
mr_rmn_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rms_n(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    {V3, V1}.
mr_rms_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    {rt_gpr(V3, V1), V1};
mr_rms_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V12, S13}.
mw_rms_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, V, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    S4 = wt_gpr(V3, V, V1),
    S4;
mw_rms_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               V, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr16(V11, V, V9),
    S12.
mr_rmsv_ea(F_mod, F_r, F_rm,
           P = {F_seg, F_adsize, 1, F_rep, F_lock},
           {F_a_ext},
           S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_rmsv_ea(F_mod, F_r, F_rm,
           P = {F_seg, F_adsize, 0, F_rep, F_lock},
           {F_a_ext},
           S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmsv_n(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    {V3, V1}.
mr_rmsv_operand(3, F_r, F_rm,
                P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
                {}, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    {rt_gpr(V3, V1), V1};
mr_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_adsize, 1, F_rep, F_lock},
                {F_a_ext},
                S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V12, S13};
mr_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_adsize, 0, F_rep, F_lock},
                {F_a_ext},
                S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V12, S13}.
mw_rmsv_operand(3, F_r, F_rm,
                P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
                {}, V, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    S4 = wt_gpr(V3, V, V1),
    S4;
mw_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_adsize, 1, F_rep, F_lock},
                {F_a_ext},
                V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr16(V11, V, V9),
    S12;
mw_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_adsize, 0, F_rep, F_lock},
                {F_a_ext},
                V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr32(V11, V, V9),
    S12.
mr_rmsv_sg(F_mod, F_r, F_rm,
           P = {F_seg, F_adsize, 1, F_rep, F_lock},
           {F_a_ext},
           S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_rmsv_sg(F_mod, F_r, F_rm,
           P = {F_seg, F_adsize, 0, F_rep, F_lock},
           {F_a_ext},
           S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmv_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, 1, F_rep, F_lock},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_rmv_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, 0, F_rep, F_lock},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmv_n(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    {V3, V1}.
mr_rmv_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    {rt_gpr(V3, V1), V1};
mr_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, 1, F_rep, F_lock},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V12, S13};
mr_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, 0, F_rep, F_lock},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd32(V11, V9),
    {V12, S13}.
mw_rmv_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, V, S) ->
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_rm) band 255,
    S4 = wt_gpr(V3, V, V1),
    S4;
mw_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, 1, F_rep, F_lock},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr16(V11, V, V9),
    S12;
mw_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, 0, F_rep, F_lock},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr32(V11, V, V9),
    S12.
mr_rmv_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, 1, F_rep, F_lock},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_rmv_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, 0, F_rep, F_lock},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmw_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmw_n(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}, S) ->
    V1 = (32 + F_rm) band 255,
    {V1, S}.
mr_rmw_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, S) ->
    V1 = (32 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmw_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    {V12, S13} = rd16(V11, V9),
    {V12, S13}.
mw_rmw_operand(3, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {}, V, S) ->
    V1 = (32 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmw_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
               {F_a_ext},
               V, S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 1};
            false ->
                {S4, 2}
        end,
    {V9, V10} =
        case V1 =:= 4 of
            true ->
                {V5, V5#s.fs_base};
            false ->
                {V7, V8} =
                    case V1 =:= 5 of
                        true ->
                            {V5, V5#s.gs_base};
                        false ->
                            {V5, 0}
                    end,
                {V7, V8}
        end,
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 4294967295,
    S12 = wr16(V11, V, V9),
    S12.
mr_rmw_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_sib_b(0, F_ss, F_ix, 5,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {F_d},
         S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + 5) band 255,
    {V3, V1};
mr_sib_b(F_mod, 0, 4, 4,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + 4) band 255,
    {V3, V1};
mr_sib_b(F_mod, F_ss, F_ix, F_bs,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        ((F_bs =/= 4
          orelse
          F_ix =/= 4)
         orelse
         F_ss =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_bs) band 255,
    {V3, V1}.
mr_sib_ea(0, F_ss, F_ix, 5,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_d},
          S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_ix) band 255,
    {V4, V5} =
        case V3 rem 32 =:= 4 of
            true ->
                {V1, 0};
            false ->
                {V1, rt_gpr(V3, V1) bsl F_ss}
        end,
    V6 = (V5 + F_d) band 18446744073709551615,
    {V6, V4};
mr_sib_ea(F_mod, 0, 4, 4,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + 4) band 255,
    V4 = rt_gpr(V3, V1) band 18446744073709551615,
    {V4, V1};
mr_sib_ea(F_mod, F_ss, F_ix, F_bs,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        ((F_bs =/= 4
          orelse
          F_ix =/= 4)
         orelse
         F_ss =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_ix) band 255,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 1};
            false ->
                {V1, 2}
        end,
    V6 = (V5 * 32 + 0 + F_bs) band 255,
    {V7, V8} =
        case V3 rem 32 =:= 4 of
            true ->
                {V4, 0};
            false ->
                {V4, rt_gpr(V3, V4) bsl F_ss}
        end,
    V9 = (rt_gpr(V6, V4) + V8) band 18446744073709551615,
    {V9, V7}.
mr_sib_n(0, F_ss, F_ix, 5,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {F_d},
         S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_ix) band 255,
    {V3, V1};
mr_sib_n(F_mod, 0, 4, 4,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + 4) band 255,
    {V3, V1};
mr_sib_n(F_mod, F_ss, F_ix, F_bs,
         P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
         {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        ((F_bs =/= 4
          orelse
          F_ix =/= 4)
         orelse
         F_ss =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_ix) band 255,
    {V3, V1}.
mr_sib_sg(0, F_ss, F_ix, 5,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_d},
          S) ->
    {V1, V2} =
        case F_seg =/= 0 of
            true ->
                {S, F_seg - 1};
            false ->
                {S, 3}
        end,
    V3 = V2 band 255,
    {V3, V1};
mr_sib_sg(F_mod, 0, 4, 4,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + 4) band 255,
    {V6, V7} =
        case F_seg =/= 0 of
            true ->
                {V1, F_seg - 1};
            false ->
                {V4, V5} =
                    case
                        V3 rem 32 =:= 4
                        orelse
                        V3 rem 32 =:= 5
                    of
                        true ->
                            {V1, 2};
                        false ->
                            {V1, 3}
                    end,
                {V4, V5}
        end,
    V8 = V7 band 255,
    {V8, V6};
mr_sib_sg(F_mod, F_ss, F_ix, F_bs,
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        ((F_bs =/= 4
          orelse
          F_ix =/= 4)
         orelse
         F_ss =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V2 * 32 + 0 + F_bs) band 255,
    {V6, V7} =
        case F_seg =/= 0 of
            true ->
                {V1, F_seg - 1};
            false ->
                {V4, V5} =
                    case
                        V3 rem 32 =:= 4
                        orelse
                        V3 rem 32 =:= 5
                    of
                        true ->
                            {V1, 2};
                        false ->
                            {V1, 3}
                    end,
                {V4, V5}
        end,
    V8 = V7 band 255,
    {V8, V6}.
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
rd64(A, S) ->
    {L, S1} = rd32(A, S),
    {H, S2} = rd32(A + 4, S1),
    {H bsl 32 bor L, S2}.
wr64(A, V, S) ->
    wr32(A + 4, V bsr 32, wr32(A, V, S)).
