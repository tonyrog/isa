%%% Generated from the x86_64 description by isa_sim_generate. Do not edit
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
%% line 365 not here: no_sem
%% line 370 not here: no_sem
%% line 375 not here: no_sem
%% line 379 not here: no_sem
-module(x86_64_sim).
-export([new/0,new/1,step/1,run/2]).
-export([regs/1,reg/2,set/3,cycles/1,writes/1]).
-export([peek/2,poke/3,mem/1,bus/1,bus/2]).
-compile([nowarn_unused_vars, nowarn_unused_function, nowarn_opportunistic]).
-compile(no_ssa_opt).
-record(s,{rax = 0,
           rcx = 0,
           rdx = 0,
           rbx = 0,
           rsp = 0,
           rbp = 0,
           rsi = 0,
           rdi = 0,
           es = 0,
           cs = 0,
           ss = 0,
           ds = 0,
           pc = 0,
           rflags = 0,
           fs = 0,
           gs = 0,
           fs_base = 0,
           gs_base = 0,
           r8 = 0,
           r9 = 0,
           r10 = 0,
           r11 = 0,
           r12 = 0,
           r13 = 0,
           r14 = 0,
           r15 = 0,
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
    <<(peek(A band 18446744073709551615, S)),(code(A + 1, N - 1, S))/binary>>.
regs(S) ->
    [ 
     {R, reg(R, S)} ||
         R <-
             [rax, rcx, rdx, rbx, rsp, rbp, rsi, rdi, es, cs, ss, ds, pc,
              rflags, fs, gs, fs_base, gs_base, r8, r9, r10, r11, r12, r13,
              r14, r15]
    ].
reg(rax, S) ->
    S#s.rax;
reg(rcx, S) ->
    S#s.rcx;
reg(rdx, S) ->
    S#s.rdx;
reg(rbx, S) ->
    S#s.rbx;
reg(rsp, S) ->
    S#s.rsp;
reg(rbp, S) ->
    S#s.rbp;
reg(rsi, S) ->
    S#s.rsi;
reg(rdi, S) ->
    S#s.rdi;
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
reg(rflags, S) ->
    S#s.rflags;
reg(fs, S) ->
    S#s.fs;
reg(gs, S) ->
    S#s.gs;
reg(fs_base, S) ->
    S#s.fs_base;
reg(gs_base, S) ->
    S#s.gs_base;
reg(r8, S) ->
    S#s.r8;
reg(r9, S) ->
    S#s.r9;
reg(r10, S) ->
    S#s.r10;
reg(r11, S) ->
    S#s.r11;
reg(r12, S) ->
    S#s.r12;
reg(r13, S) ->
    S#s.r13;
reg(r14, S) ->
    S#s.r14;
reg(r15, S) ->
    S#s.r15;
reg('AF', S) ->
    (S#s.rflags bsr 4) band 1;
reg('CF', S) ->
    (S#s.rflags bsr 0) band 1;
reg('DF', S) ->
    (S#s.rflags bsr 10) band 1;
reg('IF', S) ->
    (S#s.rflags bsr 9) band 1;
reg('OF', S) ->
    (S#s.rflags bsr 11) band 1;
reg('PF', S) ->
    (S#s.rflags bsr 2) band 1;
reg('SF', S) ->
    (S#s.rflags bsr 7) band 1;
reg('TF', S) ->
    (S#s.rflags bsr 8) band 1;
reg('ZF', S) ->
    (S#s.rflags bsr 6) band 1;
reg(ah, S) ->
    (S#s.rax bsr 8) band 255;
reg(al, S) ->
    (S#s.rax bsr 0) band 255;
reg(ax, S) ->
    (S#s.rax bsr 0) band 65535;
reg(bh, S) ->
    (S#s.rbx bsr 8) band 255;
reg(bl, S) ->
    (S#s.rbx bsr 0) band 255;
reg(bp, S) ->
    (S#s.rbp bsr 0) band 65535;
reg(bpl, S) ->
    (S#s.rbp bsr 0) band 255;
reg(bx, S) ->
    (S#s.rbx bsr 0) band 65535;
reg(ch, S) ->
    (S#s.rcx bsr 8) band 255;
reg(cl, S) ->
    (S#s.rcx bsr 0) band 255;
reg(cx, S) ->
    (S#s.rcx bsr 0) band 65535;
reg(dh, S) ->
    (S#s.rdx bsr 8) band 255;
reg(di, S) ->
    (S#s.rdi bsr 0) band 65535;
reg(dil, S) ->
    (S#s.rdi bsr 0) band 255;
reg(dl, S) ->
    (S#s.rdx bsr 0) band 255;
reg(dx, S) ->
    (S#s.rdx bsr 0) band 65535;
reg(eax, S) ->
    (S#s.rax bsr 0) band 4294967295;
reg(ebp, S) ->
    (S#s.rbp bsr 0) band 4294967295;
reg(ebx, S) ->
    (S#s.rbx bsr 0) band 4294967295;
reg(ecx, S) ->
    (S#s.rcx bsr 0) band 4294967295;
reg(edi, S) ->
    (S#s.rdi bsr 0) band 4294967295;
reg(edx, S) ->
    (S#s.rdx bsr 0) band 4294967295;
reg(eflags, S) ->
    (S#s.rflags bsr 0) band 4294967295;
reg(esi, S) ->
    (S#s.rsi bsr 0) band 4294967295;
reg(esp, S) ->
    (S#s.rsp bsr 0) band 4294967295;
reg(flags, S) ->
    (S#s.rflags bsr 0) band 65535;
reg(fs_base_low, S) ->
    (S#s.fs_base bsr 0) band 4294967295;
reg(gs_base_low, S) ->
    (S#s.gs_base bsr 0) band 4294967295;
reg(ip, S) ->
    (S#s.pc bsr 0) band 65535;
reg(r10b, S) ->
    (S#s.r10 bsr 0) band 255;
reg(r10d, S) ->
    (S#s.r10 bsr 0) band 4294967295;
reg(r10w, S) ->
    (S#s.r10 bsr 0) band 65535;
reg(r11b, S) ->
    (S#s.r11 bsr 0) band 255;
reg(r11d, S) ->
    (S#s.r11 bsr 0) band 4294967295;
reg(r11w, S) ->
    (S#s.r11 bsr 0) band 65535;
reg(r12b, S) ->
    (S#s.r12 bsr 0) band 255;
reg(r12d, S) ->
    (S#s.r12 bsr 0) band 4294967295;
reg(r12w, S) ->
    (S#s.r12 bsr 0) band 65535;
reg(r13b, S) ->
    (S#s.r13 bsr 0) band 255;
reg(r13d, S) ->
    (S#s.r13 bsr 0) band 4294967295;
reg(r13w, S) ->
    (S#s.r13 bsr 0) band 65535;
reg(r14b, S) ->
    (S#s.r14 bsr 0) band 255;
reg(r14d, S) ->
    (S#s.r14 bsr 0) band 4294967295;
reg(r14w, S) ->
    (S#s.r14 bsr 0) band 65535;
reg(r15b, S) ->
    (S#s.r15 bsr 0) band 255;
reg(r15d, S) ->
    (S#s.r15 bsr 0) band 4294967295;
reg(r15w, S) ->
    (S#s.r15 bsr 0) band 65535;
reg(r8b, S) ->
    (S#s.r8 bsr 0) band 255;
reg(r8d, S) ->
    (S#s.r8 bsr 0) band 4294967295;
reg(r8w, S) ->
    (S#s.r8 bsr 0) band 65535;
reg(r9b, S) ->
    (S#s.r9 bsr 0) band 255;
reg(r9d, S) ->
    (S#s.r9 bsr 0) band 4294967295;
reg(r9w, S) ->
    (S#s.r9 bsr 0) band 65535;
reg(si, S) ->
    (S#s.rsi bsr 0) band 65535;
reg(sil, S) ->
    (S#s.rsi bsr 0) band 255;
reg(sp, S) ->
    (S#s.rsp bsr 0) band 65535;
reg(spl, S) ->
    (S#s.rsp bsr 0) band 255.
set(rax, V, S) ->
    S#s{rax = V band 18446744073709551615};
set(rcx, V, S) ->
    S#s{rcx = V band 18446744073709551615};
set(rdx, V, S) ->
    S#s{rdx = V band 18446744073709551615};
set(rbx, V, S) ->
    S#s{rbx = V band 18446744073709551615};
set(rsp, V, S) ->
    S#s{rsp = V band 18446744073709551615};
set(rbp, V, S) ->
    S#s{rbp = V band 18446744073709551615};
set(rsi, V, S) ->
    S#s{rsi = V band 18446744073709551615};
set(rdi, V, S) ->
    S#s{rdi = V band 18446744073709551615};
set(es, V, S) ->
    S#s{es = V band 65535};
set(cs, V, S) ->
    S#s{cs = V band 65535};
set(ss, V, S) ->
    S#s{ss = V band 65535};
set(ds, V, S) ->
    S#s{ds = V band 65535};
set(pc, V, S) ->
    S#s{pc = V band 18446744073709551615};
set(rflags, V, S) ->
    S#s{rflags = V band 18446744073709551615};
set(fs, V, S) ->
    S#s{fs = V band 65535};
set(gs, V, S) ->
    S#s{gs = V band 65535};
set(fs_base, V, S) ->
    S#s{fs_base = V band 18446744073709551615};
set(gs_base, V, S) ->
    S#s{gs_base = V band 18446744073709551615};
set(r8, V, S) ->
    S#s{r8 = V band 18446744073709551615};
set(r9, V, S) ->
    S#s{r9 = V band 18446744073709551615};
set(r10, V, S) ->
    S#s{r10 = V band 18446744073709551615};
set(r11, V, S) ->
    S#s{r11 = V band 18446744073709551615};
set(r12, V, S) ->
    S#s{r12 = V band 18446744073709551615};
set(r13, V, S) ->
    S#s{r13 = V band 18446744073709551615};
set(r14, V, S) ->
    S#s{r14 = V band 18446744073709551615};
set(r15, V, S) ->
    S#s{r15 = V band 18446744073709551615};
set('AF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 4) bor (V band 1 bsl 4)};
set('CF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 0) bor (V band 1 bsl 0)};
set('DF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 10) bor (V band 1 bsl 10)};
set('IF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 9) bor (V band 1 bsl 9)};
set('OF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 11) bor (V band 1 bsl 11)};
set('PF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 2) bor (V band 1 bsl 2)};
set('SF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 7) bor (V band 1 bsl 7)};
set('TF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 8) bor (V band 1 bsl 8)};
set('ZF', V, S) ->
    S#s{rflags = S#s.rflags band bnot (1 bsl 6) bor (V band 1 bsl 6)};
set(ah, V, S) ->
    S#s{rax = S#s.rax band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(al, V, S) ->
    S#s{rax = S#s.rax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(ax, V, S) ->
    S#s{rax = S#s.rax band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(bh, V, S) ->
    S#s{rbx = S#s.rbx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(bl, V, S) ->
    S#s{rbx = S#s.rbx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(bp, V, S) ->
    S#s{rbp = S#s.rbp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(bpl, V, S) ->
    S#s{rbp = S#s.rbp band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(bx, V, S) ->
    S#s{rbx = S#s.rbx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(ch, V, S) ->
    S#s{rcx = S#s.rcx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(cl, V, S) ->
    S#s{rcx = S#s.rcx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(cx, V, S) ->
    S#s{rcx = S#s.rcx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(dh, V, S) ->
    S#s{rdx = S#s.rdx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
set(di, V, S) ->
    S#s{rdi = S#s.rdi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(dil, V, S) ->
    S#s{rdi = S#s.rdi band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(dl, V, S) ->
    S#s{rdx = S#s.rdx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(dx, V, S) ->
    S#s{rdx = S#s.rdx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(eax, V, S) ->
    S#s{rax = V band 4294967295};
set(ebp, V, S) ->
    S#s{rbp = V band 4294967295};
set(ebx, V, S) ->
    S#s{rbx = V band 4294967295};
set(ecx, V, S) ->
    S#s{rcx = V band 4294967295};
set(edi, V, S) ->
    S#s{rdi = V band 4294967295};
set(edx, V, S) ->
    S#s{rdx = V band 4294967295};
set(eflags, V, S) ->
    S#s{rflags =
            S#s.rflags band bnot (4294967295 bsl 0)
            bor
            (V band 4294967295 bsl 0)};
set(esi, V, S) ->
    S#s{rsi = V band 4294967295};
set(esp, V, S) ->
    S#s{rsp = V band 4294967295};
set(flags, V, S) ->
    S#s{rflags = S#s.rflags band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(fs_base_low, V, S) ->
    S#s{fs_base =
            S#s.fs_base band bnot (4294967295 bsl 0)
            bor
            (V band 4294967295 bsl 0)};
set(gs_base_low, V, S) ->
    S#s{gs_base =
            S#s.gs_base band bnot (4294967295 bsl 0)
            bor
            (V band 4294967295 bsl 0)};
set(ip, V, S) ->
    S#s{pc = S#s.pc band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r10b, V, S) ->
    S#s{r10 = S#s.r10 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r10d, V, S) ->
    S#s{r10 = V band 4294967295};
set(r10w, V, S) ->
    S#s{r10 = S#s.r10 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r11b, V, S) ->
    S#s{r11 = S#s.r11 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r11d, V, S) ->
    S#s{r11 = V band 4294967295};
set(r11w, V, S) ->
    S#s{r11 = S#s.r11 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r12b, V, S) ->
    S#s{r12 = S#s.r12 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r12d, V, S) ->
    S#s{r12 = V band 4294967295};
set(r12w, V, S) ->
    S#s{r12 = S#s.r12 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r13b, V, S) ->
    S#s{r13 = S#s.r13 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r13d, V, S) ->
    S#s{r13 = V band 4294967295};
set(r13w, V, S) ->
    S#s{r13 = S#s.r13 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r14b, V, S) ->
    S#s{r14 = S#s.r14 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r14d, V, S) ->
    S#s{r14 = V band 4294967295};
set(r14w, V, S) ->
    S#s{r14 = S#s.r14 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r15b, V, S) ->
    S#s{r15 = S#s.r15 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r15d, V, S) ->
    S#s{r15 = V band 4294967295};
set(r15w, V, S) ->
    S#s{r15 = S#s.r15 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r8b, V, S) ->
    S#s{r8 = S#s.r8 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r8d, V, S) ->
    S#s{r8 = V band 4294967295};
set(r8w, V, S) ->
    S#s{r8 = S#s.r8 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(r9b, V, S) ->
    S#s{r9 = S#s.r9 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(r9d, V, S) ->
    S#s{r9 = V band 4294967295};
set(r9w, V, S) ->
    S#s{r9 = S#s.r9 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(si, V, S) ->
    S#s{rsi = S#s.rsi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(sil, V, S) ->
    S#s{rsi = S#s.rsi band bnot (255 bsl 0) bor (V band 255 bsl 0)};
set(sp, V, S) ->
    S#s{rsp = S#s.rsp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
set(spl, V, S) ->
    S#s{rsp = S#s.rsp band bnot (255 bsl 0) bor (V band 255 bsl 0)}.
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
    (S#s.rsi bsr 0) band 65535;
rt_ea16(5, S) ->
    (S#s.rdi bsr 0) band 65535;
rt_ea16(6, S) ->
    (S#s.rbp bsr 0) band 65535;
rt_ea16(7, S) ->
    (S#s.rbx bsr 0) band 65535;
rt_ea16(_, _) ->
    0.
wt_ea16(4, V, S) ->
    S#s{rsi = S#s.rsi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(5, V, S) ->
    S#s{rdi = S#s.rdi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(6, V, S) ->
    S#s{rbp = S#s.rbp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(7, V, S) ->
    S#s{rbx = S#s.rbx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_ea16(_, _, S) ->
    S.
rt_gpr(0, S) ->
    (S#s.rax bsr 0) band 255;
rt_gpr(1, S) ->
    (S#s.rcx bsr 0) band 255;
rt_gpr(2, S) ->
    (S#s.rdx bsr 0) band 255;
rt_gpr(3, S) ->
    (S#s.rbx bsr 0) band 255;
rt_gpr(4, S) ->
    (S#s.rax bsr 8) band 255;
rt_gpr(5, S) ->
    (S#s.rcx bsr 8) band 255;
rt_gpr(6, S) ->
    (S#s.rdx bsr 8) band 255;
rt_gpr(7, S) ->
    (S#s.rbx bsr 8) band 255;
rt_gpr(16, S) ->
    (S#s.rax bsr 0) band 255;
rt_gpr(17, S) ->
    (S#s.rcx bsr 0) band 255;
rt_gpr(18, S) ->
    (S#s.rdx bsr 0) band 255;
rt_gpr(19, S) ->
    (S#s.rbx bsr 0) band 255;
rt_gpr(20, S) ->
    (S#s.rsp bsr 0) band 255;
rt_gpr(21, S) ->
    (S#s.rbp bsr 0) band 255;
rt_gpr(22, S) ->
    (S#s.rsi bsr 0) band 255;
rt_gpr(23, S) ->
    (S#s.rdi bsr 0) band 255;
rt_gpr(24, S) ->
    (S#s.r8 bsr 0) band 255;
rt_gpr(25, S) ->
    (S#s.r9 bsr 0) band 255;
rt_gpr(26, S) ->
    (S#s.r10 bsr 0) band 255;
rt_gpr(27, S) ->
    (S#s.r11 bsr 0) band 255;
rt_gpr(28, S) ->
    (S#s.r12 bsr 0) band 255;
rt_gpr(29, S) ->
    (S#s.r13 bsr 0) band 255;
rt_gpr(30, S) ->
    (S#s.r14 bsr 0) band 255;
rt_gpr(31, S) ->
    (S#s.r15 bsr 0) band 255;
rt_gpr(32, S) ->
    (S#s.rax bsr 0) band 65535;
rt_gpr(33, S) ->
    (S#s.rcx bsr 0) band 65535;
rt_gpr(34, S) ->
    (S#s.rdx bsr 0) band 65535;
rt_gpr(35, S) ->
    (S#s.rbx bsr 0) band 65535;
rt_gpr(36, S) ->
    (S#s.rsp bsr 0) band 65535;
rt_gpr(37, S) ->
    (S#s.rbp bsr 0) band 65535;
rt_gpr(38, S) ->
    (S#s.rsi bsr 0) band 65535;
rt_gpr(39, S) ->
    (S#s.rdi bsr 0) band 65535;
rt_gpr(40, S) ->
    (S#s.r8 bsr 0) band 65535;
rt_gpr(41, S) ->
    (S#s.r9 bsr 0) band 65535;
rt_gpr(42, S) ->
    (S#s.r10 bsr 0) band 65535;
rt_gpr(43, S) ->
    (S#s.r11 bsr 0) band 65535;
rt_gpr(44, S) ->
    (S#s.r12 bsr 0) band 65535;
rt_gpr(45, S) ->
    (S#s.r13 bsr 0) band 65535;
rt_gpr(46, S) ->
    (S#s.r14 bsr 0) band 65535;
rt_gpr(47, S) ->
    (S#s.r15 bsr 0) band 65535;
rt_gpr(64, S) ->
    (S#s.rax bsr 0) band 4294967295;
rt_gpr(65, S) ->
    (S#s.rcx bsr 0) band 4294967295;
rt_gpr(66, S) ->
    (S#s.rdx bsr 0) band 4294967295;
rt_gpr(67, S) ->
    (S#s.rbx bsr 0) band 4294967295;
rt_gpr(68, S) ->
    (S#s.rsp bsr 0) band 4294967295;
rt_gpr(69, S) ->
    (S#s.rbp bsr 0) band 4294967295;
rt_gpr(70, S) ->
    (S#s.rsi bsr 0) band 4294967295;
rt_gpr(71, S) ->
    (S#s.rdi bsr 0) band 4294967295;
rt_gpr(72, S) ->
    (S#s.r8 bsr 0) band 4294967295;
rt_gpr(73, S) ->
    (S#s.r9 bsr 0) band 4294967295;
rt_gpr(74, S) ->
    (S#s.r10 bsr 0) band 4294967295;
rt_gpr(75, S) ->
    (S#s.r11 bsr 0) band 4294967295;
rt_gpr(76, S) ->
    (S#s.r12 bsr 0) band 4294967295;
rt_gpr(77, S) ->
    (S#s.r13 bsr 0) band 4294967295;
rt_gpr(78, S) ->
    (S#s.r14 bsr 0) band 4294967295;
rt_gpr(79, S) ->
    (S#s.r15 bsr 0) band 4294967295;
rt_gpr(96, S) ->
    S#s.rax;
rt_gpr(97, S) ->
    S#s.rcx;
rt_gpr(98, S) ->
    S#s.rdx;
rt_gpr(99, S) ->
    S#s.rbx;
rt_gpr(100, S) ->
    S#s.rsp;
rt_gpr(101, S) ->
    S#s.rbp;
rt_gpr(102, S) ->
    S#s.rsi;
rt_gpr(103, S) ->
    S#s.rdi;
rt_gpr(104, S) ->
    S#s.r8;
rt_gpr(105, S) ->
    S#s.r9;
rt_gpr(106, S) ->
    S#s.r10;
rt_gpr(107, S) ->
    S#s.r11;
rt_gpr(108, S) ->
    S#s.r12;
rt_gpr(109, S) ->
    S#s.r13;
rt_gpr(110, S) ->
    S#s.r14;
rt_gpr(111, S) ->
    S#s.r15;
rt_gpr(_, _) ->
    0.
wt_gpr(0, V, S) ->
    S#s{rax = S#s.rax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(1, V, S) ->
    S#s{rcx = S#s.rcx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(2, V, S) ->
    S#s{rdx = S#s.rdx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(3, V, S) ->
    S#s{rbx = S#s.rbx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(4, V, S) ->
    S#s{rax = S#s.rax band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(5, V, S) ->
    S#s{rcx = S#s.rcx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(6, V, S) ->
    S#s{rdx = S#s.rdx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(7, V, S) ->
    S#s{rbx = S#s.rbx band bnot (255 bsl 8) bor (V band 255 bsl 8)};
wt_gpr(16, V, S) ->
    S#s{rax = S#s.rax band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(17, V, S) ->
    S#s{rcx = S#s.rcx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(18, V, S) ->
    S#s{rdx = S#s.rdx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(19, V, S) ->
    S#s{rbx = S#s.rbx band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(20, V, S) ->
    S#s{rsp = S#s.rsp band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(21, V, S) ->
    S#s{rbp = S#s.rbp band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(22, V, S) ->
    S#s{rsi = S#s.rsi band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(23, V, S) ->
    S#s{rdi = S#s.rdi band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(24, V, S) ->
    S#s{r8 = S#s.r8 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(25, V, S) ->
    S#s{r9 = S#s.r9 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(26, V, S) ->
    S#s{r10 = S#s.r10 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(27, V, S) ->
    S#s{r11 = S#s.r11 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(28, V, S) ->
    S#s{r12 = S#s.r12 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(29, V, S) ->
    S#s{r13 = S#s.r13 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(30, V, S) ->
    S#s{r14 = S#s.r14 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(31, V, S) ->
    S#s{r15 = S#s.r15 band bnot (255 bsl 0) bor (V band 255 bsl 0)};
wt_gpr(32, V, S) ->
    S#s{rax = S#s.rax band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(33, V, S) ->
    S#s{rcx = S#s.rcx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(34, V, S) ->
    S#s{rdx = S#s.rdx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(35, V, S) ->
    S#s{rbx = S#s.rbx band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(36, V, S) ->
    S#s{rsp = S#s.rsp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(37, V, S) ->
    S#s{rbp = S#s.rbp band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(38, V, S) ->
    S#s{rsi = S#s.rsi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(39, V, S) ->
    S#s{rdi = S#s.rdi band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(40, V, S) ->
    S#s{r8 = S#s.r8 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(41, V, S) ->
    S#s{r9 = S#s.r9 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(42, V, S) ->
    S#s{r10 = S#s.r10 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(43, V, S) ->
    S#s{r11 = S#s.r11 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(44, V, S) ->
    S#s{r12 = S#s.r12 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(45, V, S) ->
    S#s{r13 = S#s.r13 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(46, V, S) ->
    S#s{r14 = S#s.r14 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(47, V, S) ->
    S#s{r15 = S#s.r15 band bnot (65535 bsl 0) bor (V band 65535 bsl 0)};
wt_gpr(64, V, S) ->
    S#s{rax = V band 4294967295};
wt_gpr(65, V, S) ->
    S#s{rcx = V band 4294967295};
wt_gpr(66, V, S) ->
    S#s{rdx = V band 4294967295};
wt_gpr(67, V, S) ->
    S#s{rbx = V band 4294967295};
wt_gpr(68, V, S) ->
    S#s{rsp = V band 4294967295};
wt_gpr(69, V, S) ->
    S#s{rbp = V band 4294967295};
wt_gpr(70, V, S) ->
    S#s{rsi = V band 4294967295};
wt_gpr(71, V, S) ->
    S#s{rdi = V band 4294967295};
wt_gpr(72, V, S) ->
    S#s{r8 = V band 4294967295};
wt_gpr(73, V, S) ->
    S#s{r9 = V band 4294967295};
wt_gpr(74, V, S) ->
    S#s{r10 = V band 4294967295};
wt_gpr(75, V, S) ->
    S#s{r11 = V band 4294967295};
wt_gpr(76, V, S) ->
    S#s{r12 = V band 4294967295};
wt_gpr(77, V, S) ->
    S#s{r13 = V band 4294967295};
wt_gpr(78, V, S) ->
    S#s{r14 = V band 4294967295};
wt_gpr(79, V, S) ->
    S#s{r15 = V band 4294967295};
wt_gpr(96, V, S) ->
    S#s{rax = V band 18446744073709551615};
wt_gpr(97, V, S) ->
    S#s{rcx = V band 18446744073709551615};
wt_gpr(98, V, S) ->
    S#s{rdx = V band 18446744073709551615};
wt_gpr(99, V, S) ->
    S#s{rbx = V band 18446744073709551615};
wt_gpr(100, V, S) ->
    S#s{rsp = V band 18446744073709551615};
wt_gpr(101, V, S) ->
    S#s{rbp = V band 18446744073709551615};
wt_gpr(102, V, S) ->
    S#s{rsi = V band 18446744073709551615};
wt_gpr(103, V, S) ->
    S#s{rdi = V band 18446744073709551615};
wt_gpr(104, V, S) ->
    S#s{r8 = V band 18446744073709551615};
wt_gpr(105, V, S) ->
    S#s{r9 = V band 18446744073709551615};
wt_gpr(106, V, S) ->
    S#s{r10 = V band 18446744073709551615};
wt_gpr(107, V, S) ->
    S#s{r11 = V band 18446744073709551615};
wt_gpr(108, V, S) ->
    S#s{r12 = V band 18446744073709551615};
wt_gpr(109, V, S) ->
    S#s{r13 = V band 18446744073709551615};
wt_gpr(110, V, S) ->
    S#s{r14 = V band 18446744073709551615};
wt_gpr(111, V, S) ->
    S#s{r15 = V band 18446744073709551615};
wt_gpr(_, _, S) ->
    S.
rt_index_name(64, S) ->
    (S#s.rax bsr 0) band 4294967295;
rt_index_name(65, S) ->
    (S#s.rcx bsr 0) band 4294967295;
rt_index_name(66, S) ->
    (S#s.rdx bsr 0) band 4294967295;
rt_index_name(67, S) ->
    (S#s.rbx bsr 0) band 4294967295;
rt_index_name(69, S) ->
    (S#s.rbp bsr 0) band 4294967295;
rt_index_name(70, S) ->
    (S#s.rsi bsr 0) band 4294967295;
rt_index_name(71, S) ->
    (S#s.rdi bsr 0) band 4294967295;
rt_index_name(72, S) ->
    (S#s.r8 bsr 0) band 4294967295;
rt_index_name(73, S) ->
    (S#s.r9 bsr 0) band 4294967295;
rt_index_name(74, S) ->
    (S#s.r10 bsr 0) band 4294967295;
rt_index_name(75, S) ->
    (S#s.r11 bsr 0) band 4294967295;
rt_index_name(76, S) ->
    (S#s.r12 bsr 0) band 4294967295;
rt_index_name(77, S) ->
    (S#s.r13 bsr 0) band 4294967295;
rt_index_name(78, S) ->
    (S#s.r14 bsr 0) band 4294967295;
rt_index_name(79, S) ->
    (S#s.r15 bsr 0) band 4294967295;
rt_index_name(96, S) ->
    S#s.rax;
rt_index_name(97, S) ->
    S#s.rcx;
rt_index_name(98, S) ->
    S#s.rdx;
rt_index_name(99, S) ->
    S#s.rbx;
rt_index_name(101, S) ->
    S#s.rbp;
rt_index_name(102, S) ->
    S#s.rsi;
rt_index_name(103, S) ->
    S#s.rdi;
rt_index_name(104, S) ->
    S#s.r8;
rt_index_name(105, S) ->
    S#s.r9;
rt_index_name(106, S) ->
    S#s.r10;
rt_index_name(107, S) ->
    S#s.r11;
rt_index_name(108, S) ->
    S#s.r12;
rt_index_name(109, S) ->
    S#s.r13;
rt_index_name(110, S) ->
    S#s.r14;
rt_index_name(111, S) ->
    S#s.r15;
rt_index_name(_, _) ->
    0.
wt_index_name(64, V, S) ->
    S#s{rax = V band 4294967295};
wt_index_name(65, V, S) ->
    S#s{rcx = V band 4294967295};
wt_index_name(66, V, S) ->
    S#s{rdx = V band 4294967295};
wt_index_name(67, V, S) ->
    S#s{rbx = V band 4294967295};
wt_index_name(69, V, S) ->
    S#s{rbp = V band 4294967295};
wt_index_name(70, V, S) ->
    S#s{rsi = V band 4294967295};
wt_index_name(71, V, S) ->
    S#s{rdi = V band 4294967295};
wt_index_name(72, V, S) ->
    S#s{r8 = V band 4294967295};
wt_index_name(73, V, S) ->
    S#s{r9 = V band 4294967295};
wt_index_name(74, V, S) ->
    S#s{r10 = V band 4294967295};
wt_index_name(75, V, S) ->
    S#s{r11 = V band 4294967295};
wt_index_name(76, V, S) ->
    S#s{r12 = V band 4294967295};
wt_index_name(77, V, S) ->
    S#s{r13 = V band 4294967295};
wt_index_name(78, V, S) ->
    S#s{r14 = V band 4294967295};
wt_index_name(79, V, S) ->
    S#s{r15 = V band 4294967295};
wt_index_name(96, V, S) ->
    S#s{rax = V band 18446744073709551615};
wt_index_name(97, V, S) ->
    S#s{rcx = V band 18446744073709551615};
wt_index_name(98, V, S) ->
    S#s{rdx = V band 18446744073709551615};
wt_index_name(99, V, S) ->
    S#s{rbx = V band 18446744073709551615};
wt_index_name(101, V, S) ->
    S#s{rbp = V band 18446744073709551615};
wt_index_name(102, V, S) ->
    S#s{rsi = V band 18446744073709551615};
wt_index_name(103, V, S) ->
    S#s{rdi = V band 18446744073709551615};
wt_index_name(104, V, S) ->
    S#s{r8 = V band 18446744073709551615};
wt_index_name(105, V, S) ->
    S#s{r9 = V band 18446744073709551615};
wt_index_name(106, V, S) ->
    S#s{r10 = V band 18446744073709551615};
wt_index_name(107, V, S) ->
    S#s{r11 = V band 18446744073709551615};
wt_index_name(108, V, S) ->
    S#s{r12 = V band 18446744073709551615};
wt_index_name(109, V, S) ->
    S#s{r13 = V band 18446744073709551615};
wt_index_name(110, V, S) ->
    S#s{r14 = V band 18446744073709551615};
wt_index_name(111, V, S) ->
    S#s{r15 = V band 18446744073709551615};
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
    {P, R} = pfx(Code, {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}),
    NPC = S#s.pc + byte_size(Code),
    case dec(R, P, NPC, S) of
        error ->
            alone(Code, S);
        Done ->
            Done
    end.
alone(<<100:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<101:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<38:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<46:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<54:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<62:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<103:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<102:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<242:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<243:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<240:8,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(<<4:4,F_rex_w:1,F_rex_r:1,F_rex_x:1,F_rex_b:1,R/binary>>, S) ->
    {ok, S#s{npc = (S#s.pc + 1) band 18446744073709551615}};
alone(_, _) ->
    illegal.
dec(<<136:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i1_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<137:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i2_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<138:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i3_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<139:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i4_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<140:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S)
    when F_m_r < 6 ->
    case dec_rms(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i5_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<142:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S)
    when
        F_m_r < 6
        andalso
        F_m_r =/= 1 ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i6_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<22:5,F_r:3,F_i:8,R1/binary>>,
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b},
    NPC, S) ->
    i7_mov(F_r, F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<23:5,F_r:3,R1/binary>>,
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b},
    NPC, S)
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i8_mov(F_r, F_i_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<198:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i9_mov(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<199:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i10_mov(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec(<<144:8,R1/binary>>,
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x, 0},
    NPC, S) ->
    i11_nop(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<18:5,F_r:3,R1/binary>>,
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b},
    NPC, S)
    when
        F_r =/= 0
        orelse
        F_rex_b =:= 1 ->
    i12_xchg(F_r, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<134:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i13_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec(<<135:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i14_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec(<<141:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i15_lea(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec(<<215:8,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
    NPC, S) ->
    i16_xlatb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<10:5,F_r:3,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i17_push(F_r, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<11:5,F_r:3,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i18_pop(F_r, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<255:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmsv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i19_push(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec(<<143:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmsv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i20_pop(F_m_mod, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec(<<104:8,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_immsv(P, R1) of
        {F_i_ext, R2} ->
            i21_push(F_i_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec(<<106:8,F_i:8/signed,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i22_push(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<156:8,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i23_pushf(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<157:8,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i24_popf(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<200:8,F_n:16/little,F_level:8,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i25_enter(F_n, F_level, P,
              (NPC - byte_size(R1)) band 18446744073709551615,
              S);
dec(<<201:8,R1/binary>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b},
    NPC, S) ->
    i26_leave(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec(<<131:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i27_add(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec(<<131:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i28_or(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec(<<131:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i29_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec(<<131:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b},
    NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i30_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec(R, P, NPC, S) ->
    dec_2(R, P, NPC, S).
dec_2(<<131:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i31_and(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i32_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i33_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i34_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i35_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i36_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i37_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i38_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i39_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i40_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i41_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i42_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i43_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i44_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i45_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i46_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i47_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i48_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i49_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i50_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i51_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i52_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec_2(<<0:2,2:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i53_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,3:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i54_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,4:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i55_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,5:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i56_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,6:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i57_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,7:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i58_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,0:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i59_add(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_2(<<0:2,1:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i60_or(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec_2(R, P, NPC, S) ->
    dec_3(R, P, NPC, S).
dec_3(<<0:2,2:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i61_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i62_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i63_and(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i64_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,6:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i65_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,7:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i66_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,0:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i67_add(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,1:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i68_or(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,2:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i69_adc(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,3:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i70_sbb(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,4:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i71_and(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,5:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i72_sub(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,6:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i73_xor(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,7:3,4:3,F_i:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i74_cmp(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_3(<<0:2,0:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i75_add(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,1:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i76_or(F_i_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec_3(<<0:2,2:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i77_adc(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,3:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i78_sbb(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,4:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i79_and(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,5:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i80_sub(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,6:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i81_xor(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<0:2,7:3,5:3,R1/binary>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i82_cmp(F_i_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i83_add(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i84_or(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                   (NPC - byte_size(R2)) band 18446744073709551615,
                   S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i85_adc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i86_sbb(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i87_and(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i88_sub(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i89_xor(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i90_cmp(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_3(R, P, NPC, S) ->
    dec_4(R, P, NPC, S).
dec_4(<<129:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i91_add(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i92_or(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                           (NPC - byte_size(R3)) band 18446744073709551615,
                           S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i93_adc(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i94_sbb(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i95_and(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i96_sub(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i97_xor(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i98_cmp(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                            (NPC - byte_size(R3)) band 18446744073709551615,
                            S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<132:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i99_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<133:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i100_test(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(<<168:8,F_i:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i101_test(F_i, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_4(<<169:8,R1/binary>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            i102_test(F_i_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i103_inc(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i104_dec(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i105_inc(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i106_dec(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i107_test(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i108_not(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i109_neg(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i110_mul(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i111_imul(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i112_div(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i113_idiv(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i114_test(F_m_mod, F_m_rm, F_m_ext, F_i_ext, P,
                              (NPC - byte_size(R3)) band 18446744073709551615,
                              S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i115_not(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i116_neg(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i117_mul(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i118_imul(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i119_div(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i120_idiv(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_4(R, P, NPC, S) ->
    dec_5(R, P, NPC, S).
dec_5(<<105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    i121_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext, P,
                              (NPC - byte_size(R3)) band 18446744073709551615,
                              S);
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_5(<<107:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            i122_imul(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i123_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i124_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i125_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i126_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i127_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i128_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i129_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i130_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i131_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i132_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i133_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i134_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i135_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i136_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i137_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i138_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i139_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i140_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i141_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i142_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i143_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i144_rol(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i145_ror(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i146_rcl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i147_rcr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i148_shl(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i149_shr(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i150_sar(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_5(R, P, NPC, S) ->
    dec_6(R, P, NPC, S).
dec_6(<<192:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i151_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i152_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i153_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i154_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i155_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i156_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i157_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i158_rol(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i159_ror(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i160_rcl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i161_rcr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i162_shl(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i163_shr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i164_sar(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_6(<<152:8,R1/binary>>,
      P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    i165_cbw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<153:8,R1/binary>>,
      P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    i166_cwd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<164:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i167_movsb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<165:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    i168_movsw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<166:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i169_cmpsb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<167:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    i170_cmpsw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<170:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i171_stosb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<171:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b},
      NPC, S) ->
    i172_stosw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<172:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i173_lodsb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<173:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    i174_lodsw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<174:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i175_scasb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<175:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b},
      NPC, S) ->
    i176_scasw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<108:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i177_insb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<109:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b},
      NPC, S) ->
    i178_insw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<110:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i179_outsb(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(<<111:8,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    i180_outsw(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_6(R, P, NPC, S) ->
    dec_7(R, P, NPC, S).
dec_7(<<7:4,0:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i181_jo(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,1:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i182_jno(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,2:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i183_jb(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,3:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i184_jae(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,4:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i185_je(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,5:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i186_jne(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,6:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i187_jbe(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,7:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i188_ja(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,8:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i189_js(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,9:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i190_jns(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,10:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i191_jp(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,11:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i192_jnp(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,12:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i193_jl(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,13:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i194_jge(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,14:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i195_jle(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<7:4,15:4,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i196_jg(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<235:8,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i197_jmp(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<255:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmn(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i198_call(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_7(<<255:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmn(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i199_jmp(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_7(<<195:8,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i200_ret(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<194:8,F_n:16/little,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i201_ret(F_n, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<224:8,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i202_loopne(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<225:8,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i203_loope(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<226:8,F_d:8/signed,R1/binary>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i204_loop(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<204:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i205_int(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<205:8,F_n:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i206_int(F_n, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<228:8,F_n:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i207_in(F_n, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<229:8,F_n:8,R1/binary>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i208_in(F_n, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<230:8,F_n:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i209_out(F_n, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(<<231:8,F_n:8,R1/binary>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i210_out(F_n, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_7(R, P, NPC, S) ->
    dec_8(R, P, NPC, S).
dec_8(<<236:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i211_in(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<237:8,R1/binary>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i212_in(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<238:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i213_out(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<239:8,R1/binary>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i214_out(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<158:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i215_sahf(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<159:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i216_lahf(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<245:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i217_cmc(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<248:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i218_clc(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<249:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i219_stc(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<250:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i220_cli(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<251:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i221_sti(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<252:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i222_cld(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<253:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i223_std(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<155:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i224_fwait(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<244:8,R1/binary>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
      NPC, S) ->
    i225_hlt(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_8(<<15:8,182:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i226_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,183:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i227_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,190:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i228_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,191:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i229_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,0:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i230_cmovo(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,1:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i231_cmovno(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,2:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i232_cmovb(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,3:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i233_cmovae(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,4:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i234_cmove(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,5:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i235_cmovne(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,6:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i236_cmovbe(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,7:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i237_cmova(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,8:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i238_cmovs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,9:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i239_cmovns(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_8(<<15:8,4:4,10:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i240_cmovp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_8(R, P, NPC, S) ->
    dec_9(R, P, NPC, S).
dec_9(<<15:8,4:4,11:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i241_cmovnp(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,12:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i242_cmovl(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,13:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i243_cmovge(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,14:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i244_cmovle(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_9(<<15:8,4:4,15:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i245_cmovg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,0:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i246_seto(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,1:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i247_setno(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,2:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i248_setb(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,3:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i249_setae(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,4:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i250_sete(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,5:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i251_setne(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,6:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i252_setbe(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,7:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i253_seta(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,8:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i254_sets(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,9:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i255_setns(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,10:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i256_setp(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,11:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i257_setnp(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,12:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i258_setl(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,13:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i259_setge(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,14:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i260_setle(F_m_mod, F_m_rm, F_m_ext, P,
                       (NPC - byte_size(R2)) band 18446744073709551615,
                       S);
        _ ->
            error
    end;
dec_9(<<15:8,9:4,15:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i261_setg(F_m_mod, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,25:5,F_r:3,R1/binary>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S)
    when
        F_rex_w =/= 0
        orelse
        F_rex_w =:= 0
        andalso
        F_opsize =:= 0 ->
    i262_bswap(F_r, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_9(<<15:8,176:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i263_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                         (NPC - byte_size(R2)) band 18446744073709551615,
                         S);
        _ ->
            error
    end;
dec_9(<<15:8,177:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i264_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                         (NPC - byte_size(R2)) band 18446744073709551615,
                         S);
        _ ->
            error
    end;
dec_9(<<15:8,192:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i265_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,193:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b},
      NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i266_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_9(<<15:8,199:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b},
      NPC, S)
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i267_cmpxchgb(F_m_mod, F_m_rm, F_m_ext, P,
                          (NPC - byte_size(R2)) band 18446744073709551615,
                          S);
        _ ->
            error
    end;
dec_9(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i268_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_9(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i269_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_9(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b},
      NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i270_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_9(R, P, NPC, S) ->
    dec_10(R, P, NPC, S).
dec_10(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i271_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i272_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i273_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,160:8,R1/binary>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i274_push(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<15:8,161:8,R1/binary>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i275_pop(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<15:8,168:8,R1/binary>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i276_push(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<15:8,169:8,R1/binary>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i277_pop(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<152:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    i278_cwde(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<153:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    i279_cdq(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<15:8,175:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i280_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,164:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i281_shld(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,165:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i282_shld(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,172:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i283_shrd(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,173:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i284_shrd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                      (NPC - byte_size(R2)) band 18446744073709551615,
                      S);
        _ ->
            error
    end;
dec_10(<<15:8,5:3,0:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i285_bt(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_10(<<15:8,5:3,1:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i286_bts(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,5:3,2:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i287_btr(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,5:3,3:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i288_btc(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i289_bt(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                    (NPC - byte_size(R2)) band 18446744073709551615,
                    S);
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i290_bts(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i291_btr(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            i292_btc(F_m_mod, F_m_rm, F_i, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,188:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i293_bsf(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<15:8,189:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i294_bsr(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_10(<<165:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i295_movsd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<167:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i296_cmpsd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<171:8,R1/binary>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    i297_stosd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<173:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i298_lodsd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<175:8,R1/binary>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    i299_scasd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(<<109:8,R1/binary>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    i300_insd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_10(R, P, NPC, S) ->
    dec_11(R, P, NPC, S).
dec_11(<<111:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i301_outsd(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,0:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i302_jo(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,1:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i303_jno(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,2:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i304_jb(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,3:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i305_jae(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,4:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i306_je(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,5:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i307_jne(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,6:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i308_jbe(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,7:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i309_ja(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,8:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i310_js(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,9:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i311_jns(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,10:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i312_jp(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,11:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i313_jnp(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,12:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i314_jl(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,13:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i315_jge(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,14:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i316_jle(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,8:4,15:4,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i317_jg(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<233:8,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i318_jmp(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<232:8,F_d:32/signed-little,R1/binary>>,
       P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i319_call(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<227:8,F_d:8/signed,R1/binary>>,
       P = {0, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i320_jecxz(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,31:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i326_nop(F_m_mod, F_m_rm, F_m_ext, P,
                     (NPC - byte_size(R2)) band 18446744073709551615,
                     S);
        _ ->
            error
    end;
dec_11(<<144:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i327_pause(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,30:8,250:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i328_endbr(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,30:8,251:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i329_endbr(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<15:8,11:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i330_ud(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_11(<<99:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_rmd(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i356_movsxd(F_m_mod, F_m_r, F_m_rm, F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_11(<<23:5,F_r:3,F_i:64/little,R1/binary>>,
       P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    i357_movabs(F_r, F_i, P,
                (NPC - byte_size(R1)) band 18446744073709551615,
                S);
dec_11(<<160:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i358_movabs(F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_11(<<161:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i359_movabs(F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_11(<<162:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i360_movabs(F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_11(R, P, NPC, S) ->
    dec_12(R, P, NPC, S).
dec_12(<<163:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            i361_movabs(F_m_ext, P,
                        (NPC - byte_size(R2)) band 18446744073709551615,
                        S);
        _ ->
            error
    end;
dec_12(<<152:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    i362_cdqe(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<153:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b},
       NPC, S) ->
    i363_cqo(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<15:8,199:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            i364_cmpxchgb(F_m_mod, F_m_rm, F_m_ext, P,
                          (NPC - byte_size(R2)) band 18446744073709551615,
                          S);
        _ ->
            error
    end;
dec_12(<<165:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i365_movsq(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<167:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i366_cmpsq(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<171:8,R1/binary>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    i367_stosq(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<173:8,R1/binary>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S) ->
    i368_lodsq(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<175:8,R1/binary>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S) ->
    i369_scasq(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<227:8,F_d:8/signed,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i370_jrcxz(F_d, P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(<<15:8,5:8,R1/binary>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
       NPC, S) ->
    i371_syscall(P, (NPC - byte_size(R1)) band 18446744073709551615, S);
dec_12(R, P, NPC, S) ->
    error.
i1_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S2 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V1, S), S),
    {ok, S2}.
i2_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32 + F_rex_r * 8 + F_m_r,
    S6 =
        mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V5, V3), V3),
    {ok, S6}.
i3_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S4 = wt_gpr(V3, V1, S2),
    {ok, S4}.
i4_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
    S8 = wt_gpr(V7, V1, V5),
    {ok, S8}.
i5_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rms_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                       rt_sreg(F_m_r, S),
                       S),
    {ok, S1}.
i6_mov(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 = wt_sreg(F_m_r, V1, S2),
    {ok, S3}.
i7_mov(F_r, F_i,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_b * 8 + F_r,
    S2 = wt_gpr(V1, F_i, S),
    {ok, S2}.
i8_mov(F_r, F_i_ext,
       P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    {V3, V4} =
        case F_opsize =/= 0 of
            true ->
                {S2, 1};
            false ->
                {S2, 2}
        end,
    V5 = V4 * 32 + F_rex_b * 8 + F_r,
    S6 = wt_gpr(V5, V1, V3),
    {ok, S6}.
i9_mov(F_m_mod, F_m_rm, F_i, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, F_i, S),
    {ok, S1}.
i10_mov(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_immv_value(P, F_i_ext, S),
    S3 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V1, S2),
    {ok, S3}.
i11_nop(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x, 0},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i12_xchg(F_r,
         P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32,
    V6 = rt_gpr(V5, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_b * 8 + F_r,
    {V14, V15} =
        case F_rex_w =/= 0 of
            true ->
                {V9, 3};
            false ->
                {V12, V13} =
                    case F_opsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                {V12, V13}
        end,
    V16 = V15 * 32,
    S17 = wt_gpr(V16, rt_gpr(V11, V9), V14),
    {V20, V21} =
        case F_rex_w =/= 0 of
            true ->
                {S17, 3};
            false ->
                {V18, V19} =
                    case F_opsize =/= 0 of
                        true ->
                            {S17, 1};
                        false ->
                            {S17, 2}
                    end,
                {V18, V19}
        end,
    V22 = V21 * 32 + F_rex_b * 8 + F_r,
    S23 = wt_gpr(V22, V6, V20),
    {ok, S23}.
i13_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S4 =
        mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V3, S2), S2),
    V5 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S6 = wt_gpr(V5, V1, S4),
    {ok, S6}.
i14_xchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
    S8 =
        mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, rt_gpr(V7, V5), V5),
    {V11, V12} =
        case F_rex_w =/= 0 of
            true ->
                {S8, 3};
            false ->
                {V9, V10} =
                    case F_opsize =/= 0 of
                        true ->
                            {S8, 1};
                        false ->
                            {S8, 2}
                    end,
                {V9, V10}
        end,
    V13 = V12 * 32 + F_rex_r * 8 + F_m_r,
    S14 = wt_gpr(V13, V1, V11),
    {ok, S14}.
i15_lea(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, V4} =
        case F_adsize =/= 0 of
            true ->
                {S2, 2};
            false ->
                {S2, 3}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    S10 = wt_gpr(V9, V1 band (1 bsl (8 bsl V4) - 1), V7),
    {ok, S10}.
i16_xlatb(P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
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
                {V1, 2};
            false ->
                {V1, 3}
        end,
    V5 = V4 * 32 + 3,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 =
        (rt_gpr(V5, V3) + (V3#s.rax bsr 0) band 255)
        band
        (1 bsl (8 bsl V7) - 1),
    {V9, V10} =
        case F_adsize =/= 0 of
            true ->
                {V6, 2};
            false ->
                {V6, 3}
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
    V15 = (V8 band (1 bsl (8 bsl V10) - 1) + V14) band 18446744073709551615,
    {V16, S17} = rd8(V15, V13),
    S18 =
        S17#s{rax =
                  S17#s.rax band 18446744073709551360 bor (V16 band 255 bsl 0)},
    {ok, S18}.
i17_push(F_r,
         P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 3}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_b * 8 + F_r,
    V10 = rt_gpr(V9, V7),
    V11 = (V7#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V12, V13} =
        case F_adsize =/= 0 of
            true ->
                {V7, 2};
            false ->
                {V7, 3}
        end,
    V14 = (V11 band (1 bsl (8 bsl V13) - 1) + 0) band 18446744073709551615,
    {V19} =
        case V4 of
            0 ->
                S15 = wr8(V14, V10, V12),
                {S15};
            1 ->
                S16 = wr16(V14, V10, V12),
                {S16};
            2 ->
                S17 = wr32(V14, V10, V12),
                {S17};
            3 ->
                S18 = wr64(V14, V10, V12),
                {S18};
            _ ->
                {V12}
        end,
    S20 = V19#s{rsp = V11 band 18446744073709551615},
    {ok, S20}.
i18_pop(F_r,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.rsp,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 18446744073709551615,
    {V17, V18} =
        case V4 of
            0 ->
                {V9, S10} = rd8(V8, V6),
                {S10, V9};
            1 ->
                {V11, S12} = rd16(V8, V6),
                {S12, V11};
            2 ->
                {V13, S14} = rd32(V8, V6),
                {S14, V13};
            3 ->
                {V15, S16} = rd64(V8, V6),
                {S16, V15};
            _ ->
                {V6, 0}
        end,
    S19 = V17#s{rsp = (V5 + (1 bsl V4)) band 18446744073709551615},
    {V22, V23} =
        case F_rex_w =/= 0 of
            true ->
                {S19, 3};
            false ->
                {V20, V21} =
                    case F_opsize =/= 0 of
                        true ->
                            {S19, 1};
                        false ->
                            {S19, 3}
                    end,
                {V20, V21}
        end,
    V24 = V23 * 32 + F_rex_b * 8 + F_r,
    S25 = wt_gpr(V24, V18, V22),
    {ok, S25}.
i19_push(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmsv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {S6, 2};
            false ->
                {S6, 3}
        end,
    V10 = (V7 band (1 bsl (8 bsl V9) - 1) + 0) band 18446744073709551615,
    {V15} =
        case V4 of
            0 ->
                S11 = wr8(V10, V5, V8),
                {S11};
            1 ->
                S12 = wr16(V10, V5, V8),
                {S12};
            2 ->
                S13 = wr32(V10, V5, V8),
                {S13};
            3 ->
                S14 = wr64(V10, V5, V8),
                {S14};
            _ ->
                {V8}
        end,
    S16 = V15#s{rsp = V7 band 18446744073709551615},
    {ok, S16}.
i20_pop(F_m_mod, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.rsp,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 18446744073709551615,
    {V17, V18} =
        case V4 of
            0 ->
                {V9, S10} = rd8(V8, V6),
                {S10, V9};
            1 ->
                {V11, S12} = rd16(V8, V6),
                {S12, V11};
            2 ->
                {V13, S14} = rd32(V8, V6),
                {S14, V13};
            3 ->
                {V15, S16} = rd64(V8, V6),
                {S16, V15};
            _ ->
                {V6, 0}
        end,
    S19 = V17#s{rsp = (V5 + (1 bsl V4)) band 18446744073709551615},
    S20 = mw_rmsv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V18, S19),
    {ok, S20}.
i21_push(F_i_ext,
         P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_immsv_value(P, F_i_ext, V3),
    V7 = (S6#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {S6, 2};
            false ->
                {S6, 3}
        end,
    V10 = (V7 band (1 bsl (8 bsl V9) - 1) + 0) band 18446744073709551615,
    {V15} =
        case V4 of
            0 ->
                S11 = wr8(V10, V5, V8),
                {S11};
            1 ->
                S12 = wr16(V10, V5, V8),
                {S12};
            2 ->
                S13 = wr32(V10, V5, V8),
                {S13};
            3 ->
                S14 = wr64(V10, V5, V8),
                {S14};
            _ ->
                {V8}
        end,
    S16 = V15#s{rsp = V7 band 18446744073709551615},
    {ok, S16}.
i22_push(F_i,
         P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = (V3#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 18446744073709551615,
    {V13} =
        case V4 of
            0 ->
                S9 = wr8(V8, F_i, V6),
                {S9};
            1 ->
                S10 = wr16(V8, F_i, V6),
                {S10};
            2 ->
                S11 = wr32(V8, F_i, V6),
                {S11};
            3 ->
                S12 = wr64(V8, F_i, V6),
                {S12};
            _ ->
                {V6}
        end,
    S14 = V13#s{rsp = V5 band 18446744073709551615},
    {ok, S14}.
i23_pushf(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = (V3#s.rflags bsr 0) band 4294967295 band 3964885 bor 2,
    V6 = (V3#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V7, V8} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V9 = (V6 band (1 bsl (8 bsl V8) - 1) + 0) band 18446744073709551615,
    {V14} =
        case V4 of
            0 ->
                S10 = wr8(V9, V5, V7),
                {S10};
            1 ->
                S11 = wr16(V9, V5, V7),
                {S11};
            2 ->
                S12 = wr32(V9, V5, V7),
                {S12};
            3 ->
                S13 = wr64(V9, V5, V7),
                {S13};
            _ ->
                {V7}
        end,
    S15 = V14#s{rsp = V6 band 18446744073709551615},
    {ok, S15}.
i24_popf(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.rsp,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 18446744073709551615,
    {V17, V18} =
        case V4 of
            0 ->
                {V9, S10} = rd8(V8, V6),
                {S10, V9};
            1 ->
                {V11, S12} = rd16(V8, V6),
                {S12, V11};
            2 ->
                {V13, S14} = rd32(V8, V6),
                {S14, V13};
            3 ->
                {V15, S16} = rd64(V8, V6),
                {S16, V15};
            _ ->
                {V6, 0}
        end,
    S19 = V17#s{rsp = (V5 + (1 bsl V4)) band 18446744073709551615},
    {V22, V23} =
        case F_rex_w =/= 0 of
            true ->
                {S19, 3};
            false ->
                {V20, V21} =
                    case F_opsize =/= 0 of
                        true ->
                            {S19, 1};
                        false ->
                            {S19, 3}
                    end,
                {V20, V21}
        end,
    {V26} =
        case V23 =:= 1 of
            true ->
                S24 =
                    V22#s{rflags =
                              V22#s.rflags band 18446744073709486080
                              bor
                              (V18 band 32725 band 65535 bsl 0)},
                {S24};
            false ->
                S25 =
                    V22#s{rflags =
                              V22#s.rflags band 18446744069414584320
                              bor
                              (V18 band 2392021 band 4294967295 bsl 0)},
                {S25}
        end,
    {ok, V26}.
i25_enter(F_n, F_level,
          P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 3}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + 5,
    V10 = rt_gpr(V9, V7),
    V11 = (V7#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V12, V13} =
        case F_adsize =/= 0 of
            true ->
                {V7, 2};
            false ->
                {V7, 3}
        end,
    V14 = (V11 band (1 bsl (8 bsl V13) - 1) + 0) band 18446744073709551615,
    {V19} =
        case V4 of
            0 ->
                S15 = wr8(V14, V10, V12),
                {S15};
            1 ->
                S16 = wr16(V14, V10, V12),
                {S16};
            2 ->
                S17 = wr32(V14, V10, V12),
                {S17};
            3 ->
                S18 = wr64(V14, V10, V12),
                {S18};
            _ ->
                {V12}
        end,
    S20 = V19#s{rsp = V11 band 18446744073709551615},
    V21 = S20#s.rsp,
    V22 = F_level band 31,
    {V84, V85, V86} =
        case V22 > 0 of
            true ->
                {S66, V67, V68, V69} =
                    fun W23(S24, V25, V26, V27) ->
                            case V26 < V27 of
                                true ->
                                    {V30, V31} =
                                        case F_rex_w =/= 0 of
                                            true ->
                                                {S24, 3};
                                            false ->
                                                {V28, V29} =
                                                    case F_opsize =/= 0 of
                                                        true ->
                                                            {S24, 1};
                                                        false ->
                                                            {S24, 3}
                                                    end,
                                                {V28, V29}
                                        end,
                                    V32 =
                                        (S24#s.rbp - (1 bsl V31))
                                        band
                                        18446744073709551615,
                                    S33 =
                                        V30#s{rbp =
                                                  V32
                                                  band
                                                  18446744073709551615},
                                    {V36, V37} =
                                        case F_rex_w =/= 0 of
                                            true ->
                                                {S33, 3};
                                            false ->
                                                {V34, V35} =
                                                    case F_opsize =/= 0 of
                                                        true ->
                                                            {S33, 1};
                                                        false ->
                                                            {S33, 3}
                                                    end,
                                                {V34, V35}
                                        end,
                                    {V40, V41} =
                                        case F_rex_w =/= 0 of
                                            true ->
                                                {V36, 3};
                                            false ->
                                                {V38, V39} =
                                                    case F_opsize =/= 0 of
                                                        true ->
                                                            {V36, 1};
                                                        false ->
                                                            {V36, 3}
                                                    end,
                                                {V38, V39}
                                        end,
                                    {V42, V43} =
                                        case F_adsize =/= 0 of
                                            true ->
                                                {V40, 2};
                                            false ->
                                                {V40, 3}
                                        end,
                                    V44 =
                                        (V32 band (1 bsl (8 bsl V43) - 1) + 0)
                                        band
                                        18446744073709551615,
                                    {V53, V54} =
                                        case V41 of
                                            0 ->
                                                {V45, S46} = rd8(V44, V42),
                                                {S46, V45};
                                            1 ->
                                                {V47, S48} = rd16(V44, V42),
                                                {S48, V47};
                                            2 ->
                                                {V49, S50} = rd32(V44, V42),
                                                {S50, V49};
                                            3 ->
                                                {V51, S52} = rd64(V44, V42),
                                                {S52, V51};
                                            _ ->
                                                {V42, 0}
                                        end,
                                    V55 =
                                        (V53#s.rsp - (1 bsl V37))
                                        band
                                        18446744073709551615,
                                    {V56, V57} =
                                        case F_adsize =/= 0 of
                                            true ->
                                                {V53, 2};
                                            false ->
                                                {V53, 3}
                                        end,
                                    V58 =
                                        (V55 band (1 bsl (8 bsl V57) - 1) + 0)
                                        band
                                        18446744073709551615,
                                    {V63} =
                                        case V37 of
                                            0 ->
                                                S59 = wr8(V58, V54, V56),
                                                {S59};
                                            1 ->
                                                S60 = wr16(V58, V54, V56),
                                                {S60};
                                            2 ->
                                                S61 = wr32(V58, V54, V56),
                                                {S61};
                                            3 ->
                                                S62 = wr64(V58, V54, V56),
                                                {S62};
                                            _ ->
                                                {V56}
                                        end,
                                    S64 =
                                        V63#s{rsp =
                                                  V55
                                                  band
                                                  18446744073709551615},
                                    V65 = V26 + 1,
                                    W23(S64, V25, V65, V27);
                                false ->
                                    {S24, V25, V26, V27}
                            end
                    end(S20, V21, 1, V22),
                {V72, V73} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S66, 3};
                        false ->
                            {V70, V71} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S66, 1};
                                    false ->
                                        {S66, 3}
                                end,
                            {V70, V71}
                    end,
                V74 = (V72#s.rsp - (1 bsl V73)) band 18446744073709551615,
                {V75, V76} =
                    case F_adsize =/= 0 of
                        true ->
                            {V72, 2};
                        false ->
                            {V72, 3}
                    end,
                V77 =
                    (V74 band (1 bsl (8 bsl V76) - 1) + 0)
                    band
                    18446744073709551615,
                {V82} =
                    case V73 of
                        0 ->
                            S78 = wr8(V77, V67, V75),
                            {S78};
                        1 ->
                            S79 = wr16(V77, V67, V75),
                            {S79};
                        2 ->
                            S80 = wr32(V77, V67, V75),
                            {S80};
                        3 ->
                            S81 = wr64(V77, V67, V75),
                            {S81};
                        _ ->
                            {V75}
                    end,
                S83 = V82#s{rsp = V74 band 18446744073709551615},
                {S83, V67, V69};
            false ->
                {S20, V21, V22}
        end,
    {V89, V90} =
        case F_rex_w =/= 0 of
            true ->
                {V84, 3};
            false ->
                {V87, V88} =
                    case F_opsize =/= 0 of
                        true ->
                            {V84, 1};
                        false ->
                            {V84, 3}
                    end,
                {V87, V88}
        end,
    V91 = V90 * 32 + 5,
    S92 = wt_gpr(V91, V85, V89),
    S93 = S92#s{rsp = (S92#s.rsp - F_n) band 18446744073709551615},
    {ok, S93}.
i26_leave(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{rsp = S#s.rbp band 18446744073709551615},
    {V4, V5} =
        case F_rex_w =/= 0 of
            true ->
                {S1, 3};
            false ->
                {V2, V3} =
                    case F_opsize =/= 0 of
                        true ->
                            {S1, 1};
                        false ->
                            {S1, 3}
                    end,
                {V2, V3}
        end,
    V6 = V4#s.rsp,
    {V7, V8} =
        case F_adsize =/= 0 of
            true ->
                {V4, 2};
            false ->
                {V4, 3}
        end,
    V9 = (V6 band (1 bsl (8 bsl V8) - 1) + 0) band 18446744073709551615,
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
    S20 = V18#s{rsp = (V6 + (1 bsl V5)) band 18446744073709551615},
    {V23, V24} =
        case F_rex_w =/= 0 of
            true ->
                {S20, 3};
            false ->
                {V21, V22} =
                    case F_opsize =/= 0 of
                        true ->
                            {S20, 1};
                        false ->
                            {S20, 3}
                    end,
                {V21, V22}
        end,
    V25 = V24 * 32 + 5,
    S26 = wt_gpr(V25, V19, V23),
    {ok, S26}.
i27_add(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = V5 + V7 + 0,
    V9 = V8 band (1 bsl (8 bsl V4) - 1),
    S10 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V8 =/= V9) band 1 bsl 0)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V7 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V5 bxor V9) band (V7 bxor V9),
    S13 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V9 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, S20),
    {ok, S21}.
i28_or(F_m_mod, F_m_rm, F_i, F_m_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = V5 bor V7,
    S9 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V8, S18),
    {ok, S19}.
i29_adc(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = (S6#s.rflags bsr 0) band 1,
    V9 = V5 + V7 + V8,
    V10 = V9 band (1 bsl (8 bsl V4) - 1),
    S11 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V9 =/= V10) band 1 bsl 0)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V7 bxor V10 bsr 4) band 1 bsl 4)},
    V13 = (V5 bxor V10) band (V7 bxor V10),
    S14 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709549567
                  bor
                  ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551487
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551551
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V17 = V10 band 255,
    V18 = V17 bxor (V17 bsr 4),
    V19 = V18 bxor (V18 bsr 2),
    V20 = V19 bxor (V19 bsr 1),
    S21 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551611
                  bor
                  (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
    S22 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V10, S21),
    {ok, S22}.
i30_sbb(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = (S6#s.rflags bsr 0) band 1,
    V9 = V5 - V7 - V8,
    V10 = V9 band (1 bsl (8 bsl V4) - 1),
    S11 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V9 < 0) band 1 bsl 0)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V7 bxor V10 bsr 4) band 1 bsl 4)},
    V13 = (V5 bxor V7) band (V5 bxor V10),
    S14 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709549567
                  bor
                  ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551487
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551551
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V17 = V10 band 255,
    V18 = V17 bxor (V17 bsr 4),
    V19 = V18 bxor (V18 bsr 2),
    V20 = V19 bxor (V19 bsr 1),
    S21 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551611
                  bor
                  (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
    S22 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V10, S21),
    {ok, S22}.
i31_and(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = V5 band V7,
    S9 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V8, S18),
    {ok, S19}.
i32_sub(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = V5 - V7 - 0,
    V9 = V8 band (1 bsl (8 bsl V4) - 1),
    S10 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V8 < 0) band 1 bsl 0)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V7 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V5 bxor V7) band (V5 bxor V9),
    S13 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V9 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V9, S20),
    {ok, S21}.
i33_xor(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = V5 bxor V7,
    S9 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V14 = V8 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V8, S18),
    {ok, S19}.
i34_cmp(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    V7 = F_i band (1 bsl (8 bsl V4) - 1),
    V8 = V5 - V7 - 0,
    V9 = V8 band (1 bsl (8 bsl V4) - 1),
    S10 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V8 < 0) band 1 bsl 0)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V7 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V5 bxor V7) band (V5 bxor V9),
    S13 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V9 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    {ok, S20}.
i35_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 + V5 + 0,
    V7 = V6 band 255,
    S8 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i36_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 bor V5,
    S7 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i37_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = (S2#s.rflags bsr 0) band 1,
    V7 = V1 + V5 + V6,
    V8 = V7 band 255,
    S9 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709549567
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551611
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i38_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = (S2#s.rflags bsr 0) band 1,
    V7 = V1 - V5 - V6,
    V8 = V7 band 255,
    S9 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V1 bxor V5) band (V1 bxor V8),
    S12 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709549567
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551611
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i39_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 band V5,
    S7 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i40_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    S19 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7, S18),
    {ok, S19}.
i41_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 bxor V5,
    S7 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6, S16),
    {ok, S17}.
i42_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V4 band 255,
    V6 = V1 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V1 bxor V5) band (V1 bxor V7),
    S11 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i43_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = V5 + V13 + 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V14 =/= V15) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V5 bxor V15) band (V13 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V15, S26),
    {ok, S27}.
i44_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = V5 bor V13,
    S15 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V14, S24),
    {ok, S25}.
i45_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = (V9#s.rflags bsr 0) band 1,
    V15 = V5 + V13 + V14,
    V16 = V15 band (1 bsl (8 bsl V4) - 1),
    S17 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V15 =/= V16) band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V13 bxor V16 bsr 4) band 1 bsl 4)},
    V19 = (V5 bxor V16) band (V13 bxor V16),
    S20 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709549567
                  bor
                  ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S22 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V23 = V16 band 255,
    V24 = V23 bxor (V23 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S22#s{rflags =
                  S22#s.rflags band 18446744073709551611
                  bor
                  (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V16, S27),
    {ok, S28}.
i46_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = (V9#s.rflags bsr 0) band 1,
    V15 = V5 - V13 - V14,
    V16 = V15 band (1 bsl (8 bsl V4) - 1),
    S17 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V13 bxor V16 bsr 4) band 1 bsl 4)},
    V19 = (V5 bxor V13) band (V5 bxor V16),
    S20 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709549567
                  bor
                  ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S22 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V23 = V16 band 255,
    V24 = V23 bxor (V23 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S22#s{rflags =
                  S22#s.rflags band 18446744073709551611
                  bor
                  (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    S28 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V16, S27),
    {ok, S28}.
i47_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = V5 band V13,
    S15 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V14, S24),
    {ok, S25}.
i48_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = V5 - V13 - 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V5 bxor V13) band (V5 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    S27 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V15, S26),
    {ok, S27}.
i49_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = V5 bxor V13,
    S15 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    S25 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V14, S24),
    {ok, S25}.
i50_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V12 band (1 bsl (8 bsl V4) - 1),
    V14 = V5 - V13 - 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V5 bxor V13) band (V5 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {ok, S26}.
i51_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 + V5 + 0,
    V7 = V6 band 255,
    S8 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614
                 bor
                 (b2i(V6 =/= V7) band 1 bsl 0)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V7) band (V5 bxor V7),
    S11 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i52_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 bor V5,
    S7 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i53_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = (S4#s.rflags bsr 0) band 1,
    V7 = V2 + V5 + V6,
    V8 = V7 band 255,
    S9 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614
                 bor
                 (b2i(V7 =/= V8) band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551599
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V8) band (V5 bxor V8),
    S12 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709549567
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551611
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i54_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = (S4#s.rflags bsr 0) band 1,
    V7 = V2 - V5 - V6,
    V8 = V7 band 255,
    S9 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614
                 bor
                 (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551599
                 bor
                 ((V2 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (V2 bxor V5) band (V2 bxor V8),
    S12 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709549567
                  bor
                  ((V11 bsr 7) band 1 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr 7) band 1 band 1 bsl 7)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551611
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    V20 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S21 = wt_gpr(V20, V8, S19),
    {ok, S21}.
i55_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 band V5,
    S7 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i56_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614
                 bor
                 (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    V19 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S20 = wt_gpr(V19, V7, S18),
    {ok, S20}.
i57_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 bxor V5,
    S7 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V6 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V12 = V6 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    V17 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    S18 = wt_gpr(V17, V6, S16),
    {ok, S18}.
i58_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V2 = rt_gpr(V1, S),
    {V3, S4} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V5 = V3 band 255,
    V6 = V2 - V5 - 0,
    V7 = V6 band 255,
    S8 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614
                 bor
                 (b2i(V6 < 0) band 1 bsl 0)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551599
                 bor
                 ((V2 bxor V5 bxor V7 bsr 4) band 1 bsl 4)},
    V10 = (V2 bxor V5) band (V2 bxor V7),
    S11 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709549567
                 bor
                 ((V10 bsr 7) band 1 band 1 bsl 11)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551487
                  bor
                  ((V7 bsr 7) band 1 band 1 bsl 7)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551551
                  bor
                  (b2i(V7 =:= 0) band 1 bsl 6)},
    V14 = V7 band 255,
    V15 = V14 bxor (V14 bsr 4),
    V16 = V15 bxor (V15 bsr 2),
    V17 = V16 bxor (V16 bsr 1),
    S18 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551611
                  bor
                  (b2i(V17 band 1 =:= 0) band 1 bsl 2)},
    {ok, S18}.
i59_add(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 + V13 + 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V14 =/= V15) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V10 bxor V15) band (V13 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {V29, V30} =
        case F_rex_w =/= 0 of
            true ->
                {S26, 3};
            false ->
                {V27, V28} =
                    case F_opsize =/= 0 of
                        true ->
                            {S26, 1};
                        false ->
                            {S26, 2}
                    end,
                {V27, V28}
        end,
    V31 = V30 * 32 + F_rex_r * 8 + F_m_r,
    S32 = wt_gpr(V31, V15, V29),
    {ok, S32}.
i60_or(F_m_mod, F_m_r, F_m_rm, F_m_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 bor V13,
    S15 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    {V27, V28} =
        case F_rex_w =/= 0 of
            true ->
                {S24, 3};
            false ->
                {V25, V26} =
                    case F_opsize =/= 0 of
                        true ->
                            {S24, 1};
                        false ->
                            {S24, 2}
                    end,
                {V25, V26}
        end,
    V29 = V28 * 32 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V14, V27),
    {ok, S30}.
i61_adc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = (S12#s.rflags bsr 0) band 1,
    V15 = V10 + V13 + V14,
    V16 = V15 band (1 bsl (8 bsl V4) - 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V15 =/= V16) band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V16 bsr 4) band 1 bsl 4)},
    V19 = (V10 bxor V16) band (V13 bxor V16),
    S20 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709549567
                  bor
                  ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S22 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V23 = V16 band 255,
    V24 = V23 bxor (V23 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S22#s{rflags =
                  S22#s.rflags band 18446744073709551611
                  bor
                  (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    {V30, V31} =
        case F_rex_w =/= 0 of
            true ->
                {S27, 3};
            false ->
                {V28, V29} =
                    case F_opsize =/= 0 of
                        true ->
                            {S27, 1};
                        false ->
                            {S27, 2}
                    end,
                {V28, V29}
        end,
    V32 = V31 * 32 + F_rex_r * 8 + F_m_r,
    S33 = wt_gpr(V32, V16, V30),
    {ok, S33}.
i62_sbb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = (S12#s.rflags bsr 0) band 1,
    V15 = V10 - V13 - V14,
    V16 = V15 band (1 bsl (8 bsl V4) - 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V16 bsr 4) band 1 bsl 4)},
    V19 = (V10 bxor V13) band (V10 bxor V16),
    S20 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709549567
                  bor
                  ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S22 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V23 = V16 band 255,
    V24 = V23 bxor (V23 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S22#s{rflags =
                  S22#s.rflags band 18446744073709551611
                  bor
                  (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    {V30, V31} =
        case F_rex_w =/= 0 of
            true ->
                {S27, 3};
            false ->
                {V28, V29} =
                    case F_opsize =/= 0 of
                        true ->
                            {S27, 1};
                        false ->
                            {S27, 2}
                    end,
                {V28, V29}
        end,
    V32 = V31 * 32 + F_rex_r * 8 + F_m_r,
    S33 = wt_gpr(V32, V16, V30),
    {ok, S33}.
i63_and(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 band V13,
    S15 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    {V27, V28} =
        case F_rex_w =/= 0 of
            true ->
                {S24, 3};
            false ->
                {V25, V26} =
                    case F_opsize =/= 0 of
                        true ->
                            {S24, 1};
                        false ->
                            {S24, 2}
                    end,
                {V25, V26}
        end,
    V29 = V28 * 32 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V14, V27),
    {ok, S30}.
i64_sub(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 - V13 - 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V10 bxor V13) band (V10 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {V29, V30} =
        case F_rex_w =/= 0 of
            true ->
                {S26, 3};
            false ->
                {V27, V28} =
                    case F_opsize =/= 0 of
                        true ->
                            {S26, 1};
                        false ->
                            {S26, 2}
                    end,
                {V27, V28}
        end,
    V31 = V30 * 32 + F_rex_r * 8 + F_m_r,
    S32 = wt_gpr(V31, V15, V29),
    {ok, S32}.
i65_xor(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 bxor V13,
    S15 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    {V27, V28} =
        case F_rex_w =/= 0 of
            true ->
                {S24, 3};
            false ->
                {V25, V26} =
                    case F_opsize =/= 0 of
                        true ->
                            {S24, 1};
                        false ->
                            {S24, 2}
                    end,
                {V25, V26}
        end,
    V29 = V28 * 32 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V14, V27),
    {ok, S30}.
i66_cmp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 - V13 - 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V10 bxor V13) band (V10 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {ok, S26}.
i67_add(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 + V2 + 0,
    V4 = V3 band 255,
    S5 =
        S#s{rflags =
                S#s.rflags band 18446744073709551614
                bor
                (b2i(V3 =/= V4) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V4) band (V2 bxor V4),
    S8 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551611
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 =
        S15#s{rax =
                  S15#s.rax band 18446744073709551360 bor (V4 band 255 bsl 0)},
    {ok, S16}.
i68_or(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 bor V2,
    S4 =
        S#s{rflags = S#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551487
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551551
                 bor
                 (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551611
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 =
        S13#s{rax =
                  S13#s.rax band 18446744073709551360 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i69_adc(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = (S#s.rflags bsr 0) band 1,
    V4 = V1 + V2 + V3,
    V5 = V4 band 255,
    S6 =
        S#s{rflags =
                S#s.rflags band 18446744073709551614
                bor
                (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V2 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V2 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 =
        S16#s{rax =
                  S16#s.rax band 18446744073709551360 bor (V5 band 255 bsl 0)},
    {ok, S17}.
i70_sbb(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = (S#s.rflags bsr 0) band 1,
    V4 = V1 - V2 - V3,
    V5 = V4 band 255,
    S6 =
        S#s{rflags =
                S#s.rflags band 18446744073709551614
                bor
                (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V2 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V2) band (V1 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 =
        S16#s{rax =
                  S16#s.rax band 18446744073709551360 bor (V5 band 255 bsl 0)},
    {ok, S17}.
i71_and(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 band V2,
    S4 =
        S#s{rflags = S#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551487
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551551
                 bor
                 (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551611
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 =
        S13#s{rax =
                  S13#s.rax band 18446744073709551360 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i72_sub(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 - V2 - 0,
    V4 = V3 band 255,
    S5 =
        S#s{rflags =
                S#s.rflags band 18446744073709551614
                bor
                (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V2) band (V1 bxor V4),
    S8 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551611
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 =
        S15#s{rax =
                  S15#s.rax band 18446744073709551360 bor (V4 band 255 bsl 0)},
    {ok, S16}.
i73_xor(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 bxor V2,
    S4 =
        S#s{rflags = S#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551487
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551551
                 bor
                 (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551611
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 =
        S13#s{rax =
                  S13#s.rax band 18446744073709551360 bor (V3 band 255 bsl 0)},
    {ok, S14}.
i74_cmp(F_i, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    V2 = F_i band 255,
    V3 = V1 - V2 - 0,
    V4 = V3 band 255,
    S5 =
        S#s{rflags =
                S#s.rflags band 18446744073709551614
                bor
                (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V2 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (V1 bxor V2) band (V1 bxor V4),
    S8 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551611
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    {ok, S15}.
i75_add(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 + V13 + 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V14 =/= V15) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V10 bxor V15) band (V13 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {V29, V30} =
        case F_rex_w =/= 0 of
            true ->
                {S26, 3};
            false ->
                {V27, V28} =
                    case F_opsize =/= 0 of
                        true ->
                            {S26, 1};
                        false ->
                            {S26, 2}
                    end,
                {V27, V28}
        end,
    V31 = V30 * 32,
    S32 = wt_gpr(V31, V15, V29),
    {ok, S32}.
i76_or(F_i_ext,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 bor V13,
    S15 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    {V27, V28} =
        case F_rex_w =/= 0 of
            true ->
                {S24, 3};
            false ->
                {V25, V26} =
                    case F_opsize =/= 0 of
                        true ->
                            {S24, 1};
                        false ->
                            {S24, 2}
                    end,
                {V25, V26}
        end,
    V29 = V28 * 32,
    S30 = wt_gpr(V29, V14, V27),
    {ok, S30}.
i77_adc(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = (S12#s.rflags bsr 0) band 1,
    V15 = V10 + V13 + V14,
    V16 = V15 band (1 bsl (8 bsl V4) - 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V15 =/= V16) band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V16 bsr 4) band 1 bsl 4)},
    V19 = (V10 bxor V16) band (V13 bxor V16),
    S20 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709549567
                  bor
                  ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S22 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V23 = V16 band 255,
    V24 = V23 bxor (V23 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S22#s{rflags =
                  S22#s.rflags band 18446744073709551611
                  bor
                  (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    {V30, V31} =
        case F_rex_w =/= 0 of
            true ->
                {S27, 3};
            false ->
                {V28, V29} =
                    case F_opsize =/= 0 of
                        true ->
                            {S27, 1};
                        false ->
                            {S27, 2}
                    end,
                {V28, V29}
        end,
    V32 = V31 * 32,
    S33 = wt_gpr(V32, V16, V30),
    {ok, S33}.
i78_sbb(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = (S12#s.rflags bsr 0) band 1,
    V15 = V10 - V13 - V14,
    V16 = V15 band (1 bsl (8 bsl V4) - 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V15 < 0) band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V16 bsr 4) band 1 bsl 4)},
    V19 = (V10 bxor V13) band (V10 bxor V16),
    S20 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709549567
                  bor
                  ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S22 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V23 = V16 band 255,
    V24 = V23 bxor (V23 bsr 4),
    V25 = V24 bxor (V24 bsr 2),
    V26 = V25 bxor (V25 bsr 1),
    S27 =
        S22#s{rflags =
                  S22#s.rflags band 18446744073709551611
                  bor
                  (b2i(V26 band 1 =:= 0) band 1 bsl 2)},
    {V30, V31} =
        case F_rex_w =/= 0 of
            true ->
                {S27, 3};
            false ->
                {V28, V29} =
                    case F_opsize =/= 0 of
                        true ->
                            {S27, 1};
                        false ->
                            {S27, 2}
                    end,
                {V28, V29}
        end,
    V32 = V31 * 32,
    S33 = wt_gpr(V32, V16, V30),
    {ok, S33}.
i79_and(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 band V13,
    S15 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    {V27, V28} =
        case F_rex_w =/= 0 of
            true ->
                {S24, 3};
            false ->
                {V25, V26} =
                    case F_opsize =/= 0 of
                        true ->
                            {S24, 1};
                        false ->
                            {S24, 2}
                    end,
                {V25, V26}
        end,
    V29 = V28 * 32,
    S30 = wt_gpr(V29, V14, V27),
    {ok, S30}.
i80_sub(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 - V13 - 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V10 bxor V13) band (V10 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {V29, V30} =
        case F_rex_w =/= 0 of
            true ->
                {S26, 3};
            false ->
                {V27, V28} =
                    case F_opsize =/= 0 of
                        true ->
                            {S26, 1};
                        false ->
                            {S26, 2}
                    end,
                {V27, V28}
        end,
    V31 = V30 * 32,
    S32 = wt_gpr(V31, V15, V29),
    {ok, S32}.
i81_xor(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 bxor V13,
    S15 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V20 = V14 band 255,
    V21 = V20 bxor (V20 bsr 4),
    V22 = V21 bxor (V21 bsr 2),
    V23 = V22 bxor (V22 bsr 1),
    S24 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551611
                  bor
                  (b2i(V23 band 1 =:= 0) band 1 bsl 2)},
    {V27, V28} =
        case F_rex_w =/= 0 of
            true ->
                {S24, 3};
            false ->
                {V25, V26} =
                    case F_opsize =/= 0 of
                        true ->
                            {S24, 1};
                        false ->
                            {S24, 2}
                    end,
                {V25, V26}
        end,
    V29 = V28 * 32,
    S30 = wt_gpr(V29, V14, V27),
    {ok, S30}.
i82_cmp(F_i_ext,
        P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    V10 = rt_gpr(V9, V7),
    {V11, S12} = mr_immv_value(P, F_i_ext, V7),
    V13 = V11 band (1 bsl (8 bsl V4) - 1),
    V14 = V10 - V13 - 0,
    V15 = V14 band (1 bsl (8 bsl V4) - 1),
    S16 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551614
                  bor
                  (b2i(V14 < 0) band 1 bsl 0)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551599
                  bor
                  ((V10 bxor V13 bxor V15 bsr 4) band 1 bsl 4)},
    V18 = (V10 bxor V13) band (V10 bxor V15),
    S19 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567
                  bor
                  ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V15 =:= 0) band 1 bsl 6)},
    V22 = V15 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {ok, S26}.
i83_add(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 + V3 + 0,
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (V3 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i84_or(F_m_mod, F_m_rm, F_i, F_m_ext,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 bor V3,
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551611
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i85_adc(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = (S2#s.rflags bsr 0) band 1,
    V5 = V1 + V3 + V4,
    V6 = V5 band 255,
    S7 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V3 bxor V6),
    S10 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709549567
                 bor
                 ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551487
                  bor
                  ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551611
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i86_sbb(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = (S2#s.rflags bsr 0) band 1,
    V5 = V1 - V3 - V4,
    V6 = V5 band 255,
    S7 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V5 < 0) band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V3 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V3) band (V1 bxor V6),
    S10 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709549567
                 bor
                 ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551487
                  bor
                  ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551611
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    S18 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V6, S17),
    {ok, S18}.
i87_and(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 band V3,
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551611
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i88_sub(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 - V3 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V5, S16),
    {ok, S17}.
i89_xor(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 bxor V3,
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551611
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i90_cmp(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
             F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = F_i band 255,
    V4 = V1 - V3 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V3 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V3) band (V1 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    {ok, S16}.
i91_add(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = V5 + V9 + 0,
    V11 = V10 band (1 bsl (8 bsl V4) - 1),
    S12 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614
                 bor
                 (b2i(V10 =/= V11) band 1 bsl 0)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V5 bxor V11) band (V9 bxor V11),
    S15 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709549567
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551487
                  bor
                  ((V11 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551551
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551611
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V11, S22),
    {ok, S23}.
i92_or(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = V5 bor V9,
    S11 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V10, S20),
    {ok, S21}.
i93_adc(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = (S8#s.rflags bsr 0) band 1,
    V11 = V5 + V9 + V10,
    V12 = V11 band (1 bsl (8 bsl V4) - 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614
                 bor
                 (b2i(V11 =/= V12) band 1 bsl 0)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V5 bxor V12) band (V9 bxor V12),
    S16 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709549567
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551487
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551551
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551611
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    S24 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V12, S23),
    {ok, S24}.
i94_sbb(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = (S8#s.rflags bsr 0) band 1,
    V11 = V5 - V9 - V10,
    V12 = V11 band (1 bsl (8 bsl V4) - 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614
                 bor
                 (b2i(V11 < 0) band 1 bsl 0)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V9 bxor V12 bsr 4) band 1 bsl 4)},
    V15 = (V5 bxor V9) band (V5 bxor V12),
    S16 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709549567
                  bor
                  ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551487
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551551
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V19 = V12 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551611
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    S24 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V12, S23),
    {ok, S24}.
i95_and(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = V5 band V9,
    S11 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V10, S20),
    {ok, S21}.
i96_sub(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = V5 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V4) - 1),
    S12 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614
                 bor
                 (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V5 bxor V9) band (V5 bxor V11),
    S15 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709549567
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551487
                  bor
                  ((V11 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551551
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551611
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    S23 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V11, S22),
    {ok, S23}.
i97_xor(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = V5 bxor V9,
    S11 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V10 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V10 =:= 0) band 1 bsl 6)},
    V16 = V10 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 = mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V10, S20),
    {ok, S21}.
i98_cmp(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    V9 = V7 band (1 bsl (8 bsl V4) - 1),
    V10 = V5 - V9 - 0,
    V11 = V10 band (1 bsl (8 bsl V4) - 1),
    S12 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551614
                 bor
                 (b2i(V10 < 0) band 1 bsl 0)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor V9 bxor V11 bsr 4) band 1 bsl 4)},
    V14 = (V5 bxor V9) band (V5 bxor V11),
    S15 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709549567
                  bor
                  ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551487
                  bor
                  ((V11 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551551
                  bor
                  (b2i(V11 =:= 0) band 1 bsl 6)},
    V18 = V11 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551611
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {ok, S22}.
i99_test(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = V1 band rt_gpr(V3, S2),
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551611
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    {ok, S14}.
i100_test(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = V5 band rt_gpr(V11, V9),
    S13 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551487
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551551
                  bor
                  (b2i(V12 =:= 0) band 1 bsl 6)},
    V18 = V12 band 255,
    V19 = V18 bxor (V18 bsr 4),
    V20 = V19 bxor (V19 bsr 2),
    V21 = V20 bxor (V20 bsr 1),
    S22 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551611
                  bor
                  (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
    {ok, S22}.
i101_test(F_i, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255 band F_i,
    S2 =
        S#s{rflags = S#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S3 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S4 =
        S3#s{rflags =
                 S3#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551487
                 bor
                 ((V1 bsr 7) band 1 band 1 bsl 7)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551551
                 bor
                 (b2i(V1 =:= 0) band 1 bsl 6)},
    V7 = V1 band 255,
    V8 = V7 bxor (V7 bsr 4),
    V9 = V8 bxor (V8 bsr 2),
    V10 = V9 bxor (V9 bsr 1),
    S11 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551611
                 bor
                 (b2i(V10 band 1 =:= 0) band 1 bsl 2)},
    {ok, S11}.
i102_test(F_i_ext,
          P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32,
    {V10, S11} = mr_immv_value(P, F_i_ext, V7),
    {V14, V15} =
        case F_rex_w =/= 0 of
            true ->
                {S11, 3};
            false ->
                {V12, V13} =
                    case F_opsize =/= 0 of
                        true ->
                            {S11, 1};
                        false ->
                            {S11, 2}
                    end,
                {V12, V13}
        end,
    V16 = rt_gpr(V9, V7) band V10 band (1 bsl (8 bsl V15) - 1),
    S17 =
        V14#s{rflags =
                  V14#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551487
                  bor
                  ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551551
                  bor
                  (b2i(V16 =:= 0) band 1 bsl 6)},
    V22 = V16 band 255,
    V23 = V22 bxor (V22 bsr 4),
    V24 = V23 bxor (V23 bsr 2),
    V25 = V24 bxor (V24 bsr 1),
    S26 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709551611
                  bor
                  (b2i(V25 band 1 =:= 0) band 1 bsl 2)},
    {ok, S26}.
i103_inc(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rflags bsr 0) band 1,
    V4 = V1 + 1 + 0,
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 =/= V5) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor V5) band (1 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551614 bor (V3 band 1 bsl 0)},
    S18 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i104_dec(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rflags bsr 0) band 1,
    V4 = V1 - 1 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor 1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V1 bxor 1) band (V1 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551614 bor (V3 band 1 bsl 0)},
    S18 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V5, S17),
    {ok, S18}.
i105_inc(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rflags bsr 0) band 1,
    V8 = V5 + 1 + 0,
    V9 = V8 band (1 bsl (8 bsl V4) - 1),
    S10 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V8 =/= V9) band 1 bsl 0)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor 1 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V5 bxor V9) band (1 bxor V9),
    S13 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V9 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551614 bor (V7 band 1 bsl 0)},
    S22 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, S21),
    {ok, S22}.
i106_dec(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rflags bsr 0) band 1,
    V8 = V5 - 1 - 0,
    V9 = V8 band (1 bsl (8 bsl V4) - 1),
    S10 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V8 < 0) band 1 bsl 0)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551599
                  bor
                  ((V5 bxor 1 bxor V9 bsr 4) band 1 bsl 4)},
    V12 = (V5 bxor 1) band (V5 bxor V9),
    S13 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709549567
                  bor
                  ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551487
                  bor
                  ((V9 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551551
                  bor
                  (b2i(V9 =:= 0) band 1 bsl 6)},
    V16 = V9 band 255,
    V17 = V16 bxor (V16 bsr 4),
    V18 = V17 bxor (V17 bsr 2),
    V19 = V18 bxor (V18 bsr 1),
    S20 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551611
                  bor
                  (b2i(V19 band 1 =:= 0) band 1 bsl 2)},
    S21 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551614 bor (V7 band 1 bsl 0)},
    S22 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V9, S21),
    {ok, S22}.
i107_test(F_m_mod, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = V1 band F_i band 255,
    S4 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551487
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551551
                 bor
                 (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551611
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    {ok, S13}.
i108_not(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    S3 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, bnot V1, S2),
    {ok, S3}.
i109_neg(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = 0 - V1 - 0,
    V4 = V3 band 255,
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V3 < 0) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599
                 bor
                 ((0 bxor V1 bxor V4 bsr 4) band 1 bsl 4)},
    V7 = (0 bxor V1) band (0 bxor V4),
    S8 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V11 = V4 band 255,
    V12 = V11 bxor (V11 bsr 4),
    V13 = V12 bxor (V12 bsr 2),
    V14 = V13 bxor (V13 bsr 1),
    S15 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551611
                  bor
                  (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
    S16 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V4, S15),
    {ok, S16}.
i110_mul(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rax bsr 0) band 255 * V1,
    S4 =
        S2#s{rax =
                 S2#s.rax band 18446744073709486080 bor (V3 band 65535 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709551614
                 bor
                 (b2i(V3 > 255) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567
                 bor
                 (b2i(V3 > 255) band 1 bsl 11)},
    {ok, S6}.
i111_imul(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rax bsr 0) band 255,
    V4 = sext(V3, 8) * sext(V1, 8),
    S5 =
        S2#s{rax =
                 S2#s.rax band 18446744073709486080 bor (V4 band 65535 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 =/= sext(V4, 8)) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 (b2i(V4 =/= sext(V4, 8)) band 1 bsl 11)},
    V8 = V4 band 255,
    {ok, S7}.
i112_div(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
    V4 = (V3#s.rax bsr 0) band 65535,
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
    S8 =
        V5#s{rax = V5#s.rax band 18446744073709551360 bor (V6 band 255 bsl 0)},
    S9 =
        S8#s{rax = S8#s.rax band 18446744073709486335 bor (V7 band 255 bsl 8)},
    {ok, S9}.
i113_idiv(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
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
    V5 = (V3#s.rax bsr 0) band 65535,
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
    S10 =
        V8#s{rax = V8#s.rax band 18446744073709551360 bor (V7 band 255 bsl 0)},
    S11 =
        S10#s{rax =
                  S10#s.rax band 18446744073709486335 bor (V9 band 255 bsl 8)},
    {ok, S11}.
i114_test(F_m_mod, F_m_rm, F_m_ext, F_i_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    {V7, S8} = mr_immv_value(P, F_i_ext, S6),
    {V11, V12} =
        case F_rex_w =/= 0 of
            true ->
                {S8, 3};
            false ->
                {V9, V10} =
                    case F_opsize =/= 0 of
                        true ->
                            {S8, 1};
                        false ->
                            {S8, 2}
                    end,
                {V9, V10}
        end,
    V13 = V5 band V7 band (1 bsl (8 bsl V12) - 1),
    S14 =
        V11#s{rflags =
                  V11#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    S15 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551487
                  bor
                  ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S18 =
        S17#s{rflags =
                  S17#s.rflags band 18446744073709551551
                  bor
                  (b2i(V13 =:= 0) band 1 bsl 6)},
    V19 = V13 band 255,
    V20 = V19 bxor (V19 bsr 4),
    V21 = V20 bxor (V20 bsr 2),
    V22 = V21 bxor (V21 bsr 1),
    S23 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551611
                  bor
                  (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
    {ok, S23}.
i115_not(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    S3 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, bnot V1, S2),
    {ok, S3}.
i116_neg(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V3),
    V7 = 0 - V5 - 0,
    V8 = V7 band (1 bsl (8 bsl V4) - 1),
    S9 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551614
                 bor
                 (b2i(V7 < 0) band 1 bsl 0)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551599
                 bor
                 ((0 bxor V5 bxor V8 bsr 4) band 1 bsl 4)},
    V11 = (0 bxor V5) band (0 bxor V8),
    S12 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709549567
                  bor
                  ((V11 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
    S13 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551487
                  bor
                  ((V8 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551551
                  bor
                  (b2i(V8 =:= 0) band 1 bsl 6)},
    V15 = V8 band 255,
    V16 = V15 bxor (V15 bsr 4),
    V17 = V16 bxor (V16 bsr 2),
    V18 = V17 bxor (V17 bsr 1),
    S19 =
        S14#s{rflags =
                  S14#s.rflags band 18446744073709551611
                  bor
                  (b2i(V18 band 1 =:= 0) band 1 bsl 2)},
    S20 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V8, S19),
    {ok, S20}.
i117_mul(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    V7 = V4 * 32,
    V8 = rt_gpr(V7, S6) * V5,
    {V14} =
        case V4 =:= 0 of
            true ->
                S9 =
                    S6#s{rax =
                             S6#s.rax band 18446744073709486080
                             bor
                             (V8 band 65535 bsl 0)},
                {S9};
            false ->
                V10 = V4 * 32,
                S11 = wt_gpr(V10, V8, S6),
                V12 = V4 * 32 + 2,
                S13 = wt_gpr(V12, V8 bsr (8 bsl V4), S11),
                {S13}
        end,
    S15 =
        V14#s{rflags =
                  V14#s.rflags band 18446744073709551614
                  bor
                  (b2i(V8 > 1 bsl (8 bsl V4) - 1) band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709549567
                  bor
                  (b2i(V8 > 1 bsl (8 bsl V4) - 1) band 1 bsl 11)},
    {ok, S16}.
i118_imul(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    V7 = V4 * 32,
    V8 = rt_gpr(V7, S6),
    V9 = 8 bsl V4,
    V10 = 8 bsl V4,
    V11 = sext(V8, V9) * sext(V5, V10),
    {V17} =
        case V4 =:= 0 of
            true ->
                S12 =
                    S6#s{rax =
                             S6#s.rax band 18446744073709486080
                             bor
                             (V11 band 65535 bsl 0)},
                {S12};
            false ->
                V13 = V4 * 32,
                S14 = wt_gpr(V13, V11, S6),
                V15 = V4 * 32 + 2,
                S16 = wt_gpr(V15, V11 bsr (8 bsl V4), S14),
                {S16}
        end,
    V18 = 8 bsl V4,
    S19 =
        V17#s{rflags =
                  V17#s.rflags band 18446744073709551614
                  bor
                  (b2i(V11 =/= sext(V11, V18)) band 1 bsl 0)},
    V20 = 8 bsl V4,
    S21 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709549567
                  bor
                  (b2i(V11 =/= sext(V11, V20)) band 1 bsl 11)},
    V22 = V11 band (1 bsl (8 bsl V4) - 1),
    {ok, S21}.
i119_div(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V3),
    {V7} =
        case V5 =:= 0 of
            true ->
                trap(0),
                {S6};
            false ->
                {S6}
        end,
    {V10, V11} =
        case V4 =:= 0 of
            true ->
                {V7, (V7#s.rax bsr 0) band 65535};
            false ->
                V8 = V4 * 32 + 2,
                V9 = V4 * 32,
                {V7, rt_gpr(V8, V7) bsl (8 bsl V4) bor rt_gpr(V9, V7)}
        end,
    {V12} =
        case V11 div V5 > 1 bsl (8 bsl V4) - 1 of
            true ->
                trap(0),
                {V10};
            false ->
                {V10}
        end,
    V13 = V11 div V5,
    V14 = V11 rem V5,
    {V21} =
        case V4 =:= 0 of
            true ->
                S15 =
                    V12#s{rax =
                              V12#s.rax band 18446744073709551360
                              bor
                              (V13 band 255 bsl 0)},
                S16 =
                    S15#s{rax =
                              S15#s.rax band 18446744073709486335
                              bor
                              (V14 band 255 bsl 8)},
                {S16};
            false ->
                V17 = V4 * 32,
                S18 = wt_gpr(V17, V13, V12),
                V19 = V4 * 32 + 2,
                S20 = wt_gpr(V19, V14, S18),
                {S20}
        end,
    {ok, V21}.
i120_idiv(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    {V7} =
        case V5 =:= 0 of
            true ->
                trap(0),
                {S6};
            false ->
                {S6}
        end,
    V8 = 8 bsl V4,
    V9 = sext(V5, V8),
    {V12, V13} =
        case V4 =:= 0 of
            true ->
                {V7, (V7#s.rax bsr 0) band 65535};
            false ->
                V10 = V4 * 32 + 2,
                V11 = V4 * 32,
                {V7, rt_gpr(V10, V7) bsl (8 bsl V4) bor rt_gpr(V11, V7)}
        end,
    V14 = 2 * (8 bsl V4),
    V15 = sext(V13, V14),
    V16 = V15 div V9,
    V17 = 8 bsl V4,
    {V18} =
        case V16 =/= sext(V16, V17) of
            true ->
                trap(0),
                {V12};
            false ->
                {V12}
        end,
    V19 = V15 rem V9,
    {V26} =
        case V4 =:= 0 of
            true ->
                S20 =
                    V18#s{rax =
                              V18#s.rax band 18446744073709551360
                              bor
                              (V16 band 255 bsl 0)},
                S21 =
                    S20#s{rax =
                              S20#s.rax band 18446744073709486335
                              bor
                              (V19 band 255 bsl 8)},
                {S21};
            false ->
                V22 = V4 * 32,
                S23 = wt_gpr(V22, V16, V18),
                V24 = V4 * 32 + 2,
                S25 = wt_gpr(V24, V19, S23),
                {S25}
        end,
    {ok, V26}.
i121_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = 8 bsl V10,
    {V12, S13} = mr_immv_value(P, F_i_ext, V9),
    {V16, V17} =
        case F_rex_w =/= 0 of
            true ->
                {S13, 3};
            false ->
                {V14, V15} =
                    case F_opsize =/= 0 of
                        true ->
                            {S13, 1};
                        false ->
                            {S13, 2}
                    end,
                {V14, V15}
        end,
    V18 = 8 bsl V17,
    V19 = sext(V5, V11) * sext(V12, V18),
    V20 = 8 bsl V4,
    S21 =
        V16#s{rflags =
                  V16#s.rflags band 18446744073709551614
                  bor
                  (b2i(V19 =/= sext(V19, V20)) band 1 bsl 0)},
    V22 = 8 bsl V4,
    S23 =
        S21#s{rflags =
                  S21#s.rflags band 18446744073709549567
                  bor
                  (b2i(V19 =/= sext(V19, V22)) band 1 bsl 11)},
    {V26, V27} =
        case F_rex_w =/= 0 of
            true ->
                {S23, 3};
            false ->
                {V24, V25} =
                    case F_opsize =/= 0 of
                        true ->
                            {S23, 1};
                        false ->
                            {S23, 2}
                    end,
                {V24, V25}
        end,
    V28 = V27 * 32 + F_rex_r * 8 + F_m_r,
    S29 = wt_gpr(V28, V19 band (1 bsl (8 bsl V4) - 1), V26),
    {ok, S29}.
i122_imul(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = 8 bsl V10,
    {V14, V15} =
        case F_rex_w =/= 0 of
            true ->
                {V9, 3};
            false ->
                {V12, V13} =
                    case F_opsize =/= 0 of
                        true ->
                            {V9, 1};
                        false ->
                            {V9, 2}
                    end,
                {V12, V13}
        end,
    V16 = 8 bsl V15,
    V17 = sext(V5, V11) * sext(F_i, V16),
    V18 = 8 bsl V4,
    S19 =
        V14#s{rflags =
                  V14#s.rflags band 18446744073709551614
                  bor
                  (b2i(V17 =/= sext(V17, V18)) band 1 bsl 0)},
    V20 = 8 bsl V4,
    S21 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709549567
                  bor
                  (b2i(V17 =/= sext(V17, V20)) band 1 bsl 11)},
    {V24, V25} =
        case F_rex_w =/= 0 of
            true ->
                {S21, 3};
            false ->
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {S21, 1};
                        false ->
                            {S21, 2}
                    end,
                {V22, V23}
        end,
    V26 = V25 * 32 + F_rex_r * 8 + F_m_r,
    S27 = wt_gpr(V26, V17 band (1 bsl (8 bsl V4) - 1), V24),
    {ok, S27}.
i123_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsl 1 bor (V1 bsr 7)) band 255,
    S4 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (V3 band 1 band 1 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567
                 bor
                 (((V3 bsr 7) band 1 bxor V3 band 1) band 1 bsl 11)},
    S6 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3, S5),
    {ok, S6}.
i124_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (V1 bsr 1 bor (V1 bsl 7)) band 255,
    S4 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 0)},
    V5 = V3 bxor (V3 bsl 1),
    S6 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 11)},
    S7 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3, S6),
    {ok, S7}.
i125_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rflags bsr 0) band 1 bsl 8 bor V1,
    V4 = V3 bsl 1 bor (V3 bsr 8),
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 ((V4 bsr 8) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 (((V5 bsr 7) band 1 bxor (V4 bsr 8) band 1) band 1 bsl 11)},
    S8 = mw_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V5, S7),
    {ok, S8}.
i126_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rflags bsr 0) band 1 bsl 8 bor V1,
    V4 = V3 bsr 1 bor (V3 bsl 8),
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 ((V4 bsr 8) band 1 bsl 0)},
    V7 = V5 bxor (V5 bsl 1),
    S8 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709549567
                 bor
                 ((V7 bsr 7) band 1 band 1 bsl 11)},
    S9 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V5, S8),
    {ok, S9}.
i127_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsl 1,
    V4 = V3 band 255,
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 ((V3 bsr 8) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567
                 bor
                 (((V4 bsr 7) band 1 bxor (V3 bsr 8) band 1) band 1 bsl 11)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551611
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i128_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = V1 bsr 1,
    S4 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 ((V1 bsr 0) band 1 bsl 0)},
    S5 =
        S4#s{rflags =
                 S4#s.rflags band 18446744073709549567
                 bor
                 ((V1 bsr 7) band 1 band 1 bsl 11)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551487
                 bor
                 ((V3 bsr 7) band 1 band 1 bsl 7)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551551
                 bor
                 (b2i(V3 =:= 0) band 1 bsl 6)},
    V9 = V3 band 255,
    V10 = V9 bxor (V9 bsr 4),
    V11 = V10 bxor (V10 bsr 2),
    V12 = V11 bxor (V11 bsr 1),
    S13 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551611
                 bor
                 (b2i(V12 band 1 =:= 0) band 1 bsl 2)},
    S14 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3, S13),
    {ok, S14}.
i129_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = sext(V1, 8),
    V4 = (V3 bsr 1) band 255,
    S5 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 ((V3 bsr 0) band 1 bsl 0)},
    S6 =
        S5#s{rflags =
                 S5#s.rflags band 18446744073709549567 bor (0 band 1 bsl 11)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599 bor (0 band 1 bsl 4)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551487
                 bor
                 ((V4 bsr 7) band 1 band 1 bsl 7)},
    S9 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709551551
                 bor
                 (b2i(V4 =:= 0) band 1 bsl 6)},
    V10 = V4 band 255,
    V11 = V10 bxor (V10 bsr 4),
    V12 = V11 bxor (V11 bsr 2),
    V13 = V12 bxor (V12 bsr 1),
    S14 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551611
                 bor
                 (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
    S15 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V4, S14),
    {ok, S15}.
i130_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V15, V16} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem V10,
                V12 =
                    (V5 bsl V11 bor (V5 bsr (V10 - V11)))
                    band
                    (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             (V12 band 1 band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              (((V12 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                V12 band 1)
                               band
                               1
                               bsl
                               11)},
                {S14, V12}
        end,
    S17 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i131_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V16, V17} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem V10,
                V12 =
                    (V5 bsr V11 bor (V5 bsl (V10 - V11)))
                    band
                    (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 0)},
                V14 = V12 bxor (V12 bsl 1),
                S15 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                {S15, V12}
        end,
    S18 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i132_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V17, V18} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem (V10 + 1),
                V12 = (V7#s.rflags bsr 0) band 1 bsl V10 bor V5,
                V13 = V12 bsl V11 bor (V12 bsr (V10 + 1 - V11)),
                V14 = V13 band (1 bsl (8 bsl V4) - 1),
                S15 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V13 bsr V10) band 1 bsl 0)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709549567
                              bor
                              (((V14 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                (V13 bsr V10) band 1)
                               band
                               1
                               bsl
                               11)},
                {S16, V14}
        end,
    S19 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i133_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V18, V19} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem (V10 + 1),
                V12 = (V7#s.rflags bsr 0) band 1 bsl V10 bor V5,
                V13 = V12 bsr V11 bor (V12 bsl (V10 + 1 - V11)),
                V14 = V13 band (1 bsl (8 bsl V4) - 1),
                S15 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V13 bsr V10) band 1 bsl 0)},
                V16 = V14 bxor (V14 bsl 1),
                S17 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709549567
                              bor
                              ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                {S17, V14}
        end,
    S20 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V19, V18),
    {ok, S20}.
i134_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V23, V24} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V5 bsl V9,
                V12 = V11 band (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V11 bsr V10) band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              (((V12 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                (V11 bsr V10) band 1)
                               band
                               1
                               bsl
                               11)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551487
                              bor
                              ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551551
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V18 = V12 band 255,
                V19 = V18 bxor (V18 bsr 4),
                V20 = V19 bxor (V19 bsr 2),
                V21 = V20 bxor (V20 bsr 1),
                S22 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551611
                              bor
                              (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
                {S22, V12}
        end,
    S25 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V24, V23),
    {ok, S25}.
i135_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V22, V23} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V5 bsr V9,
                S12 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V5 bsr (V9 - 1)) band 1 bsl 0)},
                S13 =
                    S12#s{rflags =
                              S12#s.rflags band 18446744073709549567
                              bor
                              ((V5 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551487
                              bor
                              ((V11 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551551
                              bor
                              (b2i(V11 =:= 0) band 1 bsl 6)},
                V17 = V11 band 255,
                V18 = V17 bxor (V17 bsr 4),
                V19 = V18 bxor (V18 bsr 2),
                V20 = V19 bxor (V19 bsr 1),
                S21 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551611
                              bor
                              (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
                {S21, V11}
        end,
    S24 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V23, V22),
    {ok, S24}.
i136_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = 1 band V8,
    {V23, V24} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = sext(V5, V10),
                V12 = (V11 bsr V9) band (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V11 bsr (V9 - 1)) band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              (0 band 1 bsl 11)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551487
                              bor
                              ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551551
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V18 = V12 band 255,
                V19 = V18 bxor (V18 bsr 4),
                V20 = V19 bxor (V19 bsr 2),
                V21 = V20 bxor (V20 bsr 1),
                S22 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551611
                              bor
                              (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
                {S22, V12}
        end,
    S25 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V24, V23),
    {ok, S25}.
i137_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V9, V10} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 8,
                V6 = (V1 bsl V5 bor (V1 bsr (8 - V5))) band 255,
                S7 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             (V6 band 1 band 1 bsl 0)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709549567
                             bor
                             (((V6 bsr 7) band 1 bxor V6 band 1) band 1 bsl 11)},
                {S8, V6}
        end,
    S11 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i138_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V10, V11} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 8,
                V6 = (V1 bsr V5 bor (V1 bsl (8 - V5))) band 255,
                S7 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 0)},
                V8 = V6 bxor (V6 bsl 1),
                S9 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709549567
                             bor
                             ((V8 bsr 7) band 1 band 1 bsl 11)},
                {S9, V6}
        end,
    S12 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V11, V10),
    {ok, S12}.
i139_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V11, V12} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 9,
                V6 = (S2#s.rflags bsr 0) band 1 bsl 8 bor V1,
                V7 = V6 bsl V5 bor (V6 bsr (9 - V5)),
                V8 = V7 band 255,
                S9 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V7 bsr 8) band 1 bsl 0)},
                S10 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709549567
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
i140_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V12, V13} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V4 rem 9,
                V6 = (S2#s.rflags bsr 0) band 1 bsl 8 bor V1,
                V7 = V6 bsr V5 bor (V6 bsl (9 - V5)),
                V8 = V7 band 255,
                S9 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V7 bsr 8) band 1 bsl 0)},
                V10 = V8 bxor (V8 bsl 1),
                S11 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709549567
                             bor
                             ((V10 bsr 7) band 1 band 1 bsl 11)},
                {S11, V8}
        end,
    S14 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V13, V12),
    {ok, S14}.
i141_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsl V4,
                V6 = V5 band 255,
                S7 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V5 bsr 8) band 1 bsl 0)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709549567
                             bor
                             (((V6 bsr 7) band 1 bxor (V5 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709551599
                             bor
                             (0 band 1 bsl 4)},
                S10 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709551487
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{rflags =
                              S10#s.rflags band 18446744073709551551
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{rflags =
                              S11#s.rflags band 18446744073709551611
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i142_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V16, V17} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = V1 bsr V4,
                S6 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V1 bsr (V4 - 1)) band 1 bsl 0)},
                S7 =
                    S6#s{rflags =
                             S6#s.rflags band 18446744073709549567
                             bor
                             ((V1 bsr 7) band 1 band 1 bsl 11)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709551599
                             bor
                             (0 band 1 bsl 4)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709551487
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709551551
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{rflags =
                              S10#s.rflags band 18446744073709551611
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i143_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rcx bsr 0) band 255,
    V4 = V3 band 31,
    {V17, V18} =
        case V4 =:= 0 of
            true ->
                {S2, V1};
            false ->
                V5 = sext(V1, 8),
                V6 = (V5 bsr V4) band 255,
                S7 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V5 bsr (V4 - 1)) band 1 bsl 0)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709549567
                             bor
                             (0 band 1 bsl 11)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709551599
                             bor
                             (0 band 1 bsl 4)},
                S10 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709551487
                             bor
                             ((V6 bsr 7) band 1 band 1 bsl 7)},
                S11 =
                    S10#s{rflags =
                              S10#s.rflags band 18446744073709551551
                              bor
                              (b2i(V6 =:= 0) band 1 bsl 6)},
                V12 = V6 band 255,
                V13 = V12 bxor (V12 bsr 4),
                V14 = V13 bxor (V13 bsr 2),
                V15 = V14 bxor (V14 bsr 1),
                S16 =
                    S11#s{rflags =
                              S11#s.rflags band 18446744073709551611
                              bor
                              (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
                {S16, V6}
        end,
    S19 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i144_rol(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V16, V17} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = V10 rem V11,
                V13 =
                    (V5 bsl V12 bor (V5 bsr (V11 - V12)))
                    band
                    (1 bsl (8 bsl V4) - 1),
                S14 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             (V13 band 1 band 1 bsl 0)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709549567
                              bor
                              (((V13 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                V13 band 1)
                               band
                               1
                               bsl
                               11)},
                {S15, V13}
        end,
    S18 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i145_ror(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V17, V18} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = V10 rem V11,
                V13 =
                    (V5 bsr V12 bor (V5 bsl (V11 - V12)))
                    band
                    (1 bsl (8 bsl V4) - 1),
                S14 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 0)},
                V15 = V13 bxor (V13 bsl 1),
                S16 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709549567
                              bor
                              ((V15 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                {S16, V13}
        end,
    S19 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i146_rcl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V18, V19} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = V10 rem (V11 + 1),
                V13 = (V8#s.rflags bsr 0) band 1 bsl V11 bor V5,
                V14 = V13 bsl V12 bor (V13 bsr (V11 + 1 - V12)),
                V15 = V14 band (1 bsl (8 bsl V4) - 1),
                S16 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             ((V14 bsr V11) band 1 bsl 0)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709549567
                              bor
                              (((V15 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                (V14 bsr V11) band 1)
                               band
                               1
                               bsl
                               11)},
                {S17, V15}
        end,
    S20 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V19, V18),
    {ok, S20}.
i147_rcr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V19, V20} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = V10 rem (V11 + 1),
                V13 = (V8#s.rflags bsr 0) band 1 bsl V11 bor V5,
                V14 = V13 bsr V12 bor (V13 bsl (V11 + 1 - V12)),
                V15 = V14 band (1 bsl (8 bsl V4) - 1),
                S16 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             ((V14 bsr V11) band 1 bsl 0)},
                V17 = V15 bxor (V15 bsl 1),
                S18 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709549567
                              bor
                              ((V17 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                {S18, V15}
        end,
    S21 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V20, V19),
    {ok, S21}.
i148_shl(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V24, V25} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = V5 bsl V10,
                V13 = V12 band (1 bsl (8 bsl V4) - 1),
                S14 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             ((V12 bsr V11) band 1 bsl 0)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709549567
                              bor
                              (((V13 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                (V12 bsr V11) band 1)
                               band
                               1
                               bsl
                               11)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551487
                              bor
                              ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S18 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551551
                              bor
                              (b2i(V13 =:= 0) band 1 bsl 6)},
                V19 = V13 band 255,
                V20 = V19 bxor (V19 bsr 4),
                V21 = V20 bxor (V20 bsr 2),
                V22 = V21 bxor (V21 bsr 1),
                S23 =
                    S18#s{rflags =
                              S18#s.rflags band 18446744073709551611
                              bor
                              (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
                {S23, V13}
        end,
    S26 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V25, V24),
    {ok, S26}.
i149_shr(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V23, V24} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = V5 bsr V10,
                S13 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             ((V5 bsr (V10 - 1)) band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              ((V5 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551487
                              bor
                              ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551551
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V18 = V12 band 255,
                V19 = V18 bxor (V18 bsr 4),
                V20 = V19 bxor (V19 bsr 2),
                V21 = V20 bxor (V20 bsr 1),
                S22 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551611
                              bor
                              (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
                {S22, V12}
        end,
    S25 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V24, V23),
    {ok, S25}.
i150_sar(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    V7 = (S6#s.rcx bsr 0) band 255,
    {V8, V9} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V10 = V7 band V9,
    {V24, V25} =
        case V10 =:= 0 of
            true ->
                {V8, V5};
            false ->
                V11 = 8 bsl V4,
                V12 = sext(V5, V11),
                V13 = (V12 bsr V10) band (1 bsl (8 bsl V4) - 1),
                S14 =
                    V8#s{rflags =
                             V8#s.rflags band 18446744073709551614
                             bor
                             ((V12 bsr (V10 - 1)) band 1 bsl 0)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709549567
                              bor
                              (0 band 1 bsl 11)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551487
                              bor
                              ((V13 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S18 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551551
                              bor
                              (b2i(V13 =:= 0) band 1 bsl 6)},
                V19 = V13 band 255,
                V20 = V19 bxor (V19 bsr 4),
                V21 = V20 bxor (V20 bsr 2),
                V22 = V21 bxor (V21 bsr 1),
                S23 =
                    S18#s{rflags =
                              S18#s.rflags band 18446744073709551611
                              bor
                              (b2i(V22 band 1 =:= 0) band 1 bsl 2)},
                {S23, V13}
        end,
    S26 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V25, V24),
    {ok, S26}.
i151_rol(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             (V5 band 1 band 1 bsl 0)},
                S7 =
                    S6#s{rflags =
                             S6#s.rflags band 18446744073709549567
                             bor
                             (((V5 bsr 7) band 1 bxor V5 band 1) band 1 bsl 11)},
                {S7, V5}
        end,
    S10 = mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V9, V8),
    {ok, S10}.
i152_ror(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 0)},
                V7 = V5 bxor (V5 bsl 1),
                S8 =
                    S6#s{rflags =
                             S6#s.rflags band 18446744073709549567
                             bor
                             ((V7 bsr 7) band 1 band 1 bsl 11)},
                {S8, V5}
        end,
    S11 = mw_rmb_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V10, V9),
    {ok, S11}.
i153_rcl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                V5 = (S2#s.rflags bsr 0) band 1 bsl 8 bor V1,
                V6 = V5 bsl V4 bor (V5 bsr (9 - V4)),
                V7 = V6 band 255,
                S8 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V6 bsr 8) band 1 bsl 0)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709549567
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
i154_rcr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                V5 = (S2#s.rflags bsr 0) band 1 bsl 8 bor V1,
                V6 = V5 bsr V4 bor (V5 bsl (9 - V4)),
                V7 = V6 band 255,
                S8 =
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V6 bsr 8) band 1 bsl 0)},
                V9 = V7 bxor (V7 bsl 1),
                S10 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709549567
                             bor
                             ((V9 bsr 7) band 1 band 1 bsl 11)},
                {S10, V7}
        end,
    S13 = mw_rmb_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V12, V11),
    {ok, S13}.
i155_shl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V4 bsr 8) band 1 bsl 0)},
                S7 =
                    S6#s{rflags =
                             S6#s.rflags band 18446744073709549567
                             bor
                             (((V5 bsr 7) band 1 bxor (V4 bsr 8) band 1)
                              band
                              1
                              bsl
                              11)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709551599
                             bor
                             (0 band 1 bsl 4)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709551487
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709551551
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{rflags =
                              S10#s.rflags band 18446744073709551611
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i156_shr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V1 bsr (V3 - 1)) band 1 bsl 0)},
                S6 =
                    S5#s{rflags =
                             S5#s.rflags band 18446744073709549567
                             bor
                             ((V1 bsr 7) band 1 band 1 bsl 11)},
                S7 =
                    S6#s{rflags =
                             S6#s.rflags band 18446744073709551599
                             bor
                             (0 band 1 bsl 4)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709551487
                             bor
                             ((V4 bsr 7) band 1 band 1 bsl 7)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709551551
                             bor
                             (b2i(V4 =:= 0) band 1 bsl 6)},
                V10 = V4 band 255,
                V11 = V10 bxor (V10 bsr 4),
                V12 = V11 bxor (V11 bsr 2),
                V13 = V12 bxor (V12 bsr 1),
                S14 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709551611
                             bor
                             (b2i(V13 band 1 =:= 0) band 1 bsl 2)},
                {S14, V4}
        end,
    S17 = mw_rmb_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i157_sar(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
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
                    S2#s{rflags =
                             S2#s.rflags band 18446744073709551614
                             bor
                             ((V4 bsr (V3 - 1)) band 1 bsl 0)},
                S7 =
                    S6#s{rflags =
                             S6#s.rflags band 18446744073709549567
                             bor
                             (0 band 1 bsl 11)},
                S8 =
                    S7#s{rflags =
                             S7#s.rflags band 18446744073709551599
                             bor
                             (0 band 1 bsl 4)},
                S9 =
                    S8#s{rflags =
                             S8#s.rflags band 18446744073709551487
                             bor
                             ((V5 bsr 7) band 1 band 1 bsl 7)},
                S10 =
                    S9#s{rflags =
                             S9#s.rflags band 18446744073709551551
                             bor
                             (b2i(V5 =:= 0) band 1 bsl 6)},
                V11 = V5 band 255,
                V12 = V11 bxor (V11 bsr 4),
                V13 = V12 bxor (V12 bsr 2),
                V14 = V13 bxor (V13 bsr 1),
                S15 =
                    S10#s{rflags =
                              S10#s.rflags band 18446744073709551611
                              bor
                              (b2i(V14 band 1 =:= 0) band 1 bsl 2)},
                {S15, V5}
        end,
    S18 = mw_rmb_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i158_rol(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V15, V16} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem V10,
                V12 =
                    (V5 bsl V11 bor (V5 bsr (V10 - V11)))
                    band
                    (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             (V12 band 1 band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              (((V12 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                V12 band 1)
                               band
                               1
                               bsl
                               11)},
                {S14, V12}
        end,
    S17 = mw_rmv_operand(F_m_mod, 0, F_m_rm, P, F_m_ext, V16, V15),
    {ok, S17}.
i159_ror(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V16, V17} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem V10,
                V12 =
                    (V5 bsr V11 bor (V5 bsl (V10 - V11)))
                    band
                    (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 0)},
                V14 = V12 bxor (V12 bsl 1),
                S15 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              ((V14 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                {S15, V12}
        end,
    S18 = mw_rmv_operand(F_m_mod, 1, F_m_rm, P, F_m_ext, V17, V16),
    {ok, S18}.
i160_rcl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V17, V18} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem (V10 + 1),
                V12 = (V7#s.rflags bsr 0) band 1 bsl V10 bor V5,
                V13 = V12 bsl V11 bor (V12 bsr (V10 + 1 - V11)),
                V14 = V13 band (1 bsl (8 bsl V4) - 1),
                S15 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V13 bsr V10) band 1 bsl 0)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709549567
                              bor
                              (((V14 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                (V13 bsr V10) band 1)
                               band
                               1
                               bsl
                               11)},
                {S16, V14}
        end,
    S19 = mw_rmv_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, V18, V17),
    {ok, S19}.
i161_rcr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V18, V19} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V9 rem (V10 + 1),
                V12 = (V7#s.rflags bsr 0) band 1 bsl V10 bor V5,
                V13 = V12 bsr V11 bor (V12 bsl (V10 + 1 - V11)),
                V14 = V13 band (1 bsl (8 bsl V4) - 1),
                S15 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V13 bsr V10) band 1 bsl 0)},
                V16 = V14 bxor (V14 bsl 1),
                S17 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709549567
                              bor
                              ((V16 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                {S17, V14}
        end,
    S20 = mw_rmv_operand(F_m_mod, 3, F_m_rm, P, F_m_ext, V19, V18),
    {ok, S20}.
i162_shl(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V23, V24} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V5 bsl V9,
                V12 = V11 band (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V11 bsr V10) band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              (((V12 bsr (8 bsl V4 - 1)) band 1
                                bxor
                                (V11 bsr V10) band 1)
                               band
                               1
                               bsl
                               11)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551487
                              bor
                              ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551551
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V18 = V12 band 255,
                V19 = V18 bxor (V18 bsr 4),
                V20 = V19 bxor (V19 bsr 2),
                V21 = V20 bxor (V20 bsr 1),
                S22 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551611
                              bor
                              (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
                {S22, V12}
        end,
    S25 = mw_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V24, V23),
    {ok, S25}.
i163_shr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V22, V23} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = V5 bsr V9,
                S12 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V5 bsr (V9 - 1)) band 1 bsl 0)},
                S13 =
                    S12#s{rflags =
                              S12#s.rflags band 18446744073709549567
                              bor
                              ((V5 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551487
                              bor
                              ((V11 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551551
                              bor
                              (b2i(V11 =:= 0) band 1 bsl 6)},
                V17 = V11 band 255,
                V18 = V17 bxor (V17 bsr 4),
                V19 = V18 bxor (V18 bsr 2),
                V20 = V19 bxor (V19 bsr 1),
                S21 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551611
                              bor
                              (b2i(V20 band 1 =:= 0) band 1 bsl 2)},
                {S21, V11}
        end,
    S24 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V23, V22),
    {ok, S24}.
i164_sar(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    {V7, V8} =
        case V4 =:= 3 of
            true ->
                {S6, 63};
            false ->
                {S6, 31}
        end,
    V9 = F_i band V8,
    {V23, V24} =
        case V9 =:= 0 of
            true ->
                {V7, V5};
            false ->
                V10 = 8 bsl V4,
                V11 = sext(V5, V10),
                V12 = (V11 bsr V9) band (1 bsl (8 bsl V4) - 1),
                S13 =
                    V7#s{rflags =
                             V7#s.rflags band 18446744073709551614
                             bor
                             ((V11 bsr (V9 - 1)) band 1 bsl 0)},
                S14 =
                    S13#s{rflags =
                              S13#s.rflags band 18446744073709549567
                              bor
                              (0 band 1 bsl 11)},
                S15 =
                    S14#s{rflags =
                              S14#s.rflags band 18446744073709551599
                              bor
                              (0 band 1 bsl 4)},
                S16 =
                    S15#s{rflags =
                              S15#s.rflags band 18446744073709551487
                              bor
                              ((V12 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S17 =
                    S16#s{rflags =
                              S16#s.rflags band 18446744073709551551
                              bor
                              (b2i(V12 =:= 0) band 1 bsl 6)},
                V18 = V12 band 255,
                V19 = V18 bxor (V18 bsr 4),
                V20 = V19 bxor (V19 bsr 2),
                V21 = V20 bxor (V20 bsr 1),
                S22 =
                    S17#s{rflags =
                              S17#s.rflags band 18446744073709551611
                              bor
                              (b2i(V21 band 1 =:= 0) band 1 bsl 2)},
                {S22, V12}
        end,
    S25 = mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V24, V23),
    {ok, S25}.
i165_cbw(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
    S2 =
        S#s{rax =
                S#s.rax band 18446744073709486080
                bor
                (sext(V1, 8) band 65535 bsl 0)},
    {ok, S2}.
i166_cwd(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case (S#s.rax bsr 0) band 65535 bsr 15 =/= 0 of
            true ->
                {S, 65535};
            false ->
                {S, 0}
        end,
    S3 =
        V1#s{rdx =
                 V1#s.rdx band 18446744073709486080 bor (V2 band 65535 bsl 0)},
    {ok, S3}.
i167_movsb(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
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
                            {V16, 2};
                        false ->
                            {V16, 3}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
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
                V28 =
                    (V21 band (1 bsl (8 bsl V23) - 1) + V27)
                    band
                    18446744073709551615,
                {V29, S30} = rd8(V28, V26),
                S31 = wr8(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -1};
                        false ->
                            {S31, 1}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -1};
                        false ->
                            {S40, 1}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 2};
                        false ->
                            {V41, 3}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 2};
                        false ->
                            {V43, 3}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 2};
                                    false ->
                                        {S49, 3}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 2};
                                    false ->
                                        {V50, 3}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 2};
                                    false ->
                                        {V53, 3}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc
                                                      band
                                                      18446744073709551615},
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
i168_movsw(P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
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
                            {V16, 2};
                        false ->
                            {V16, 3}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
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
                V28 =
                    (V21 band (1 bsl (8 bsl V23) - 1) + V27)
                    band
                    18446744073709551615,
                {V29, S30} = rd16(V28, V26),
                S31 = wr16(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -2};
                        false ->
                            {S31, 2}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -2};
                        false ->
                            {S40, 2}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 2};
                        false ->
                            {V41, 3}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 2};
                        false ->
                            {V43, 3}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 2};
                                    false ->
                                        {S49, 3}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 2};
                                    false ->
                                        {V50, 3}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 2};
                                    false ->
                                        {V53, 3}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc
                                                      band
                                                      18446744073709551615},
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
i169_cmpsb(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd8(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 2};
                        false ->
                            {S23, 3}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 2};
                        false ->
                            {V24, 3}
                    end,
                V30 =
                    (V27 band (1 bsl (8 bsl V29) - 1) + 0)
                    band
                    18446744073709551615,
                {V31, S32} = rd8(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 255,
                S35 =
                    S32#s{rflags =
                              S32#s.rflags band 18446744073709551614
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{rflags =
                              S35#s.rflags band 18446744073709551599
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{rflags =
                              S36#s.rflags band 18446744073709549567
                              bor
                              ((V37 bsr 7) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{rflags =
                              S38#s.rflags band 18446744073709551487
                              bor
                              ((V34 bsr 7) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{rflags =
                              S39#s.rflags band 18446744073709551551
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{rflags =
                              S40#s.rflags band 18446744073709551611
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -1};
                        false ->
                            {S45, 1}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 2};
                        false ->
                            {V46, 3}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 2};
                        false ->
                            {V48, 3}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -1};
                        false ->
                            {S54, 1}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 2};
                        false ->
                            {V55, 3}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 2};
                        false ->
                            {V57, 3}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 2};
                                    false ->
                                        {S63, 3}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 2};
                                    false ->
                                        {V64, 3}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 2};
                                    false ->
                                        {V67, 3}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc
                                                      band
                                                      18446744073709551615},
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
i170_cmpsw(P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd16(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 2};
                        false ->
                            {S23, 3}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 2};
                        false ->
                            {V24, 3}
                    end,
                V30 =
                    (V27 band (1 bsl (8 bsl V29) - 1) + 0)
                    band
                    18446744073709551615,
                {V31, S32} = rd16(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 65535,
                S35 =
                    S32#s{rflags =
                              S32#s.rflags band 18446744073709551614
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{rflags =
                              S35#s.rflags band 18446744073709551599
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{rflags =
                              S36#s.rflags band 18446744073709549567
                              bor
                              ((V37 bsr 15) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{rflags =
                              S38#s.rflags band 18446744073709551487
                              bor
                              ((V34 bsr 15) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{rflags =
                              S39#s.rflags band 18446744073709551551
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{rflags =
                              S40#s.rflags band 18446744073709551611
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -2};
                        false ->
                            {S45, 2}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 2};
                        false ->
                            {V46, 3}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 2};
                        false ->
                            {V48, 3}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -2};
                        false ->
                            {S54, 2}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 2};
                        false ->
                            {V55, 3}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 2};
                        false ->
                            {V57, 3}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 2};
                                    false ->
                                        {S63, 3}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 2};
                                    false ->
                                        {V64, 3}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 2};
                                    false ->
                                        {V67, 3}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc
                                                      band
                                                      18446744073709551615},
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
i171_stosb(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = (V13#s.rax bsr 0) band 255,
                S17 = wr8(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -1};
                        false ->
                            {S17, 1}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 2};
                        false ->
                            {V20, 3}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 2};
                                    false ->
                                        {S26, 3}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 2};
                                    false ->
                                        {V27, 3}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 2};
                                    false ->
                                        {V30, 3}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc
                                                      band
                                                      18446744073709551615},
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
i172_stosw(P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = (V13#s.rax bsr 0) band 65535,
                S17 = wr16(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -2};
                        false ->
                            {S17, 2}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 2};
                        false ->
                            {V20, 3}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 2};
                                    false ->
                                        {S26, 3}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 2};
                                    false ->
                                        {V27, 3}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 2};
                                    false ->
                                        {V30, 3}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc
                                                      band
                                                      18446744073709551615},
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
i173_lodsb(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd8(V21, V19),
                S24 =
                    S23#s{rax =
                              S23#s.rax band 18446744073709551360
                              bor
                              (V22 band 255 bsl 0)},
                {V25, V26} =
                    case (S24#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -1};
                        false ->
                            {S24, 1}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 2};
                        false ->
                            {V25, 3}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 2};
                        false ->
                            {V27, 3}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 2};
                                    false ->
                                        {S33, 3}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 2};
                                    false ->
                                        {V34, 3}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 2};
                                    false ->
                                        {V37, 3}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc
                                                      band
                                                      18446744073709551615},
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
i174_lodsw(P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd16(V21, V19),
                S24 =
                    S23#s{rax =
                              S23#s.rax band 18446744073709486080
                              bor
                              (V22 band 65535 bsl 0)},
                {V25, V26} =
                    case (S24#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -2};
                        false ->
                            {S24, 2}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 2};
                        false ->
                            {V25, 3}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 2};
                        false ->
                            {V27, 3}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 2};
                                    false ->
                                        {S33, 3}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 2};
                                    false ->
                                        {V34, 3}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 2};
                                    false ->
                                        {V37, 3}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc
                                                      band
                                                      18446744073709551615},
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
i175_scasb(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.rax bsr 0) band 255,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V16 =
                    (V13 band (1 bsl (8 bsl V15) - 1) + 0)
                    band
                    18446744073709551615,
                {V17, S18} = rd8(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 255,
                S21 =
                    S18#s{rflags =
                              S18#s.rflags band 18446744073709551614
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{rflags =
                              S21#s.rflags band 18446744073709551599
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709549567
                              bor
                              ((V23 bsr 7) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{rflags =
                              S24#s.rflags band 18446744073709551487
                              bor
                              ((V20 bsr 7) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{rflags =
                              S25#s.rflags band 18446744073709551551
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{rflags =
                              S26#s.rflags band 18446744073709551611
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -1};
                        false ->
                            {S31, 1}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 2};
                                    false ->
                                        {S40, 3}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 2};
                                    false ->
                                        {V41, 3}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 2};
                                    false ->
                                        {V44, 3}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc
                                                      band
                                                      18446744073709551615},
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
i176_scasw(P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.rax bsr 0) band 65535,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V16 =
                    (V13 band (1 bsl (8 bsl V15) - 1) + 0)
                    band
                    18446744073709551615,
                {V17, S18} = rd16(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 65535,
                S21 =
                    S18#s{rflags =
                              S18#s.rflags band 18446744073709551614
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{rflags =
                              S21#s.rflags band 18446744073709551599
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709549567
                              bor
                              ((V23 bsr 15) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{rflags =
                              S24#s.rflags band 18446744073709551487
                              bor
                              ((V20 bsr 15) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{rflags =
                              S25#s.rflags band 18446744073709551551
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{rflags =
                              S26#s.rflags band 18446744073709551611
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -2};
                        false ->
                            {S31, 2}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 2};
                                    false ->
                                        {S40, 3}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 2};
                                    false ->
                                        {V41, 3}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 2};
                                    false ->
                                        {V44, 3}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc
                                                      band
                                                      18446744073709551615},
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
i177_insb(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = (V13#s.rdx bsr 0) band 65535,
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
                    case (S35#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -1};
                        false ->
                            {S35, 1}
                    end,
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 2};
                        false ->
                            {V36, 3}
                    end,
                V40 = V39 * 32 + 7,
                {V41, V42} =
                    case F_adsize =/= 0 of
                        true ->
                            {V38, 2};
                        false ->
                            {V38, 3}
                    end,
                V43 = V42 * 32 + 7,
                S44 = wt_gpr(V43, rt_gpr(V40, V38) + V37, V41),
                {V57} =
                    case F_rep =/= 0 of
                        true ->
                            {V45, V46} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S44, 2};
                                    false ->
                                        {S44, 3}
                                end,
                            V47 = V46 * 32 + 1,
                            {V48, V49} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V45, 2};
                                    false ->
                                        {V45, 3}
                                end,
                            V50 =
                                (rt_gpr(V47, V45) - 1)
                                band
                                (1 bsl (8 bsl V49) - 1),
                            {V51, V52} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V48, 2};
                                    false ->
                                        {V48, 3}
                                end,
                            V53 = V52 * 32 + 1,
                            S54 = wt_gpr(V53, V50, V51),
                            {V56} =
                                case V50 =/= 0 of
                                    true ->
                                        S55 =
                                            S54#s{npc =
                                                      S54#s.pc
                                                      band
                                                      18446744073709551615},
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
i178_insw(P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = (V13#s.rdx bsr 0) band 65535,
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
                    case (S35#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -2};
                        false ->
                            {S35, 2}
                    end,
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 2};
                        false ->
                            {V36, 3}
                    end,
                V40 = V39 * 32 + 7,
                {V41, V42} =
                    case F_adsize =/= 0 of
                        true ->
                            {V38, 2};
                        false ->
                            {V38, 3}
                    end,
                V43 = V42 * 32 + 7,
                S44 = wt_gpr(V43, rt_gpr(V40, V38) + V37, V41),
                {V57} =
                    case F_rep =/= 0 of
                        true ->
                            {V45, V46} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S44, 2};
                                    false ->
                                        {S44, 3}
                                end,
                            V47 = V46 * 32 + 1,
                            {V48, V49} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V45, 2};
                                    false ->
                                        {V45, 3}
                                end,
                            V50 =
                                (rt_gpr(V47, V45) - 1)
                                band
                                (1 bsl (8 bsl V49) - 1),
                            {V51, V52} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V48, 2};
                                    false ->
                                        {V48, 3}
                                end,
                            V53 = V52 * 32 + 1,
                            S54 = wt_gpr(V53, V50, V51),
                            {V56} =
                                case V50 =/= 0 of
                                    true ->
                                        S55 =
                                            S54#s{npc =
                                                      S54#s.pc
                                                      band
                                                      18446744073709551615},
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
i179_outsb(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V62} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.rdx bsr 0) band 65535,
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
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V14 = V13 * 32 + 6,
                V15 = rt_gpr(V14, V12),
                {V16, V17} =
                    case F_adsize =/= 0 of
                        true ->
                            {V12, 2};
                        false ->
                            {V12, 3}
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
                V22 =
                    (V15 band (1 bsl (8 bsl V17) - 1) + V21)
                    band
                    18446744073709551615,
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
                    case (S35#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -1};
                        false ->
                            {S35, 1}
                    end,
                {V42, V43} =
                    case F_adsize =/= 0 of
                        true ->
                            {V40, 2};
                        false ->
                            {V40, 3}
                    end,
                V44 = V43 * 32 + 6,
                {V45, V46} =
                    case F_adsize =/= 0 of
                        true ->
                            {V42, 2};
                        false ->
                            {V42, 3}
                    end,
                V47 = V46 * 32 + 6,
                S48 = wt_gpr(V47, rt_gpr(V44, V42) + V41, V45),
                {V61} =
                    case F_rep =/= 0 of
                        true ->
                            {V49, V50} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S48, 2};
                                    false ->
                                        {S48, 3}
                                end,
                            V51 = V50 * 32 + 1,
                            {V52, V53} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V49, 2};
                                    false ->
                                        {V49, 3}
                                end,
                            V54 =
                                (rt_gpr(V51, V49) - 1)
                                band
                                (1 bsl (8 bsl V53) - 1),
                            {V55, V56} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V52, 2};
                                    false ->
                                        {V52, 3}
                                end,
                            V57 = V56 * 32 + 1,
                            S58 = wt_gpr(V57, V54, V55),
                            {V60} =
                                case V54 =/= 0 of
                                    true ->
                                        S59 =
                                            S58#s{npc =
                                                      S58#s.pc
                                                      band
                                                      18446744073709551615},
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
i180_outsw(P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V62} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.rdx bsr 0) band 65535,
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
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V14 = V13 * 32 + 6,
                V15 = rt_gpr(V14, V12),
                {V16, V17} =
                    case F_adsize =/= 0 of
                        true ->
                            {V12, 2};
                        false ->
                            {V12, 3}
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
                V22 =
                    (V15 band (1 bsl (8 bsl V17) - 1) + V21)
                    band
                    18446744073709551615,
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
                    case (S35#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -2};
                        false ->
                            {S35, 2}
                    end,
                {V42, V43} =
                    case F_adsize =/= 0 of
                        true ->
                            {V40, 2};
                        false ->
                            {V40, 3}
                    end,
                V44 = V43 * 32 + 6,
                {V45, V46} =
                    case F_adsize =/= 0 of
                        true ->
                            {V42, 2};
                        false ->
                            {V42, 3}
                    end,
                V47 = V46 * 32 + 6,
                S48 = wt_gpr(V47, rt_gpr(V44, V42) + V41, V45),
                {V61} =
                    case F_rep =/= 0 of
                        true ->
                            {V49, V50} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S48, 2};
                                    false ->
                                        {S48, 3}
                                end,
                            V51 = V50 * 32 + 1,
                            {V52, V53} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V49, 2};
                                    false ->
                                        {V49, 3}
                                end,
                            V54 =
                                (rt_gpr(V51, V49) - 1)
                                band
                                (1 bsl (8 bsl V53) - 1),
                            {V55, V56} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V52, 2};
                                    false ->
                                        {V52, 3}
                                end,
                            V57 = V56 * 32 + 1,
                            S58 = wt_gpr(V57, V54, V55),
                            {V60} =
                                case V54 =/= 0 of
                                    true ->
                                        S59 =
                                            S58#s{npc =
                                                      S58#s.pc
                                                      band
                                                      18446744073709551615},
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
i181_jo(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 11) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i182_jno(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i183_jb(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 0) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i184_jae(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i185_je(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i186_jne(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i187_jbe(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 0) band 1 =/= 0
                orelse
                (S#s.rflags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i188_ja(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)
                andalso
                not ((S#s.rflags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i189_js(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 7) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i190_jns(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i191_jp(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 2) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i192_jnp(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i193_jl(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 7) band 1 =/= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i194_jge(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 7) band 1 =:= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i195_jle(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 6) band 1 =/= 0
                orelse
                (S#s.rflags bsr 7) band 1 =/= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i196_jg(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.rflags bsr 6) band 1 =/= 0)
                andalso
                (S#s.rflags bsr 7) band 1 =:= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i197_jmp(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    S2 = S#s{npc = V1 band 18446744073709551615},
    {ok, S2}.
i198_call(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmn_operand(F_m_mod, 2, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rsp - 8) band 18446744073709551615,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {S2, 2};
            false ->
                {S2, 3}
        end,
    V6 = (V3 band (1 bsl (8 bsl V5) - 1) + 0) band 18446744073709551615,
    S7 = wr64(V6, NPC, V4),
    S8 = S7#s{rsp = V3 band 18446744073709551615},
    S9 = S8#s{npc = V1 band 18446744073709551615},
    {ok, S9}.
i199_jmp(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmn_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, S),
    S3 = S2#s{npc = V1 band 18446744073709551615},
    {ok, S3}.
i200_ret(P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.rsp,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V4 = (V1 band (1 bsl (8 bsl V3) - 1) + 0) band 18446744073709551615,
    {V5, S6} = rd64(V4, V2),
    S7 = S6#s{rsp = (V1 + 8) band 18446744073709551615},
    S8 = S7#s{npc = V5 band 18446744073709551615},
    {ok, S8}.
i201_ret(F_n, P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = S#s.rsp,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V4 = (V1 band (1 bsl (8 bsl V3) - 1) + 0) band 18446744073709551615,
    {V5, S6} = rd64(V4, V2),
    S7 = S6#s{rsp = (V1 + 8) band 18446744073709551615},
    S8 = S7#s{npc = V5 band 18446744073709551615},
    S9 = S8#s{rsp = (S8#s.rsp + F_n) band 18446744073709551615},
    {ok, S9}.
i202_loopne(F_d,
            P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V4 = V3 * 32 + 1,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 2};
            false ->
                {V2, 3}
        end,
    V7 = (rt_gpr(V4, V2) - 1) band (1 bsl (8 bsl V6) - 1),
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V5, 2};
            false ->
                {V5, 3}
        end,
    V10 = V9 * 32 + 1,
    S11 = wt_gpr(V10, V7, V8),
    {V13} =
        case
            V7 =/= 0
            andalso
            not ((S11#s.rflags bsr 6) band 1 =/= 0)
        of
            true ->
                S12 = S11#s{npc = V1 band 18446744073709551615},
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i203_loope(F_d,
           P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V4 = V3 * 32 + 1,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 2};
            false ->
                {V2, 3}
        end,
    V7 = (rt_gpr(V4, V2) - 1) band (1 bsl (8 bsl V6) - 1),
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V5, 2};
            false ->
                {V5, 3}
        end,
    V10 = V9 * 32 + 1,
    S11 = wt_gpr(V10, V7, V8),
    {V13} =
        case
            V7 =/= 0
            andalso
            (S11#s.rflags bsr 6) band 1 =/= 0
        of
            true ->
                S12 = S11#s{npc = V1 band 18446744073709551615},
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i204_loop(F_d,
          P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V2, V3} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V4 = V3 * 32 + 1,
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {V2, 2};
            false ->
                {V2, 3}
        end,
    V7 = (rt_gpr(V4, V2) - 1) band (1 bsl (8 bsl V6) - 1),
    {V8, V9} =
        case F_adsize =/= 0 of
            true ->
                {V5, 2};
            false ->
                {V5, 3}
        end,
    V10 = V9 * 32 + 1,
    S11 = wt_gpr(V10, V7, V8),
    {V13} =
        case V7 =/= 0 of
            true ->
                S12 = S11#s{npc = V1 band 18446744073709551615},
                {S12};
            false ->
                {S11}
        end,
    {ok, V13}.
i205_int(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(3),
    {ok, S}.
i206_int(F_n, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(F_n),
    {ok, S}.
i207_in(F_n, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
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
    S19 =
        S14#s{rax =
                  S14#s.rax band 18446744073709551360 bor (V18 band 255 bsl 0)},
    {ok, S19}.
i208_in(F_n, P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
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
i209_out(F_n, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 255,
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
i210_out(F_n, P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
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
i211_in(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rdx bsr 0) band 65535,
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
    S20 =
        S15#s{rax =
                  S15#s.rax band 18446744073709551360 bor (V19 band 255 bsl 0)},
    {ok, S20}.
i212_in(P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V1#s.rdx bsr 0) band 65535,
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
i213_out(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rdx bsr 0) band 65535,
    V2 = (S#s.rax bsr 0) band 255,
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
i214_out(P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case F_opsize =/= 0 of
            true ->
                {S, 1};
            false ->
                {S, 2}
        end,
    V3 = (V1#s.rdx bsr 0) band 65535,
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
i215_sahf(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags =
                S#s.rflags band 18446744073709486080
                bor
                (((S#s.rflags bsr 0) band 65535 band 65280
                  bor
                  (S#s.rax bsr 8) band 255 band 213)
                 band
                 65535
                 bsl
                 0)},
    {ok, S1}.
i216_lahf(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rax =
                S#s.rax band 18446744073709486335
                bor
                (((S#s.rflags bsr 0) band 4294967295 band 3964885 bor 2)
                 band
                 255
                 bsl
                 8)},
    {ok, S1}.
i217_cmc(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags =
                S#s.rflags band 18446744073709551614
                bor
                (b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)) band 1 bsl 0)},
    {ok, S1}.
i218_clc(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags = S#s.rflags band 18446744073709551614 bor (0 band 1 bsl 0)},
    {ok, S1}.
i219_stc(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags = S#s.rflags band 18446744073709551614 bor (1 band 1 bsl 0)},
    {ok, S1}.
i220_cli(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags = S#s.rflags band 18446744073709551103 bor (0 band 1 bsl 9)},
    {ok, S1}.
i221_sti(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags = S#s.rflags band 18446744073709551103 bor (1 band 1 bsl 9)},
    {ok, S1}.
i222_cld(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags =
                S#s.rflags band 18446744073709550591 bor (0 band 1 bsl 10)},
    {ok, S1}.
i223_std(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        S#s{rflags =
                S#s.rflags band 18446744073709550591 bor (1 band 1 bsl 10)},
    {ok, S1}.
i224_fwait(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i225_hlt(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 = S#s{npc = S#s.pc band 18446744073709551615},
    {ok, S1}.
i226_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
    S8 = wt_gpr(V7, V1, V5),
    {ok, S8}.
i227_movzx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
    S8 = wt_gpr(V7, V1, V5),
    {ok, S8}.
i228_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
    S8 = wt_gpr(V7, sext(V1, 8), V5),
    {ok, S8}.
i229_movsx(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmw_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
    S8 = wt_gpr(V7, sext(V1, 16), V5),
    {ok, S8}.
i230_cmovo(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case (S2#s.rflags bsr 11) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i231_cmovno(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case b2i(not ((S2#s.rflags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i232_cmovb(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case (S2#s.rflags bsr 0) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i233_cmovae(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case b2i(not ((S2#s.rflags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i234_cmove(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case (S2#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i235_cmovne(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case b2i(not ((S2#s.rflags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i236_cmovbe(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case
            b2i((S2#s.rflags bsr 0) band 1 =/= 0
                orelse
                (S2#s.rflags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i237_cmova(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case
            b2i(not ((S2#s.rflags bsr 0) band 1 =/= 0)
                andalso
                not ((S2#s.rflags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i238_cmovs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case (S2#s.rflags bsr 7) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i239_cmovns(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case b2i(not ((S2#s.rflags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i240_cmovp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case (S2#s.rflags bsr 2) band 1 =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i241_cmovnp(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case b2i(not ((S2#s.rflags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i242_cmovl(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case
            b2i((S2#s.rflags bsr 7) band 1 =/= (S2#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i243_cmovge(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case
            b2i((S2#s.rflags bsr 7) band 1 =:= (S2#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i244_cmovle(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case
            b2i((S2#s.rflags bsr 6) band 1 =/= 0
                orelse
                (S2#s.rflags bsr 7) band 1 =/= (S2#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i245_cmovg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                F_rex_r, F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V8, V9} =
        case
            b2i(not ((S2#s.rflags bsr 6) band 1 =/= 0)
                andalso
                (S2#s.rflags bsr 7) band 1 =:= (S2#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                {S2, V1};
            false ->
                {V5, V6} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S2, 3};
                        false ->
                            {V3, V4} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S2, 1};
                                    false ->
                                        {S2, 2}
                                end,
                            {V3, V4}
                    end,
                V7 = V6 * 32 + F_rex_r * 8 + F_m_r,
                {V5, rt_gpr(V7, V5)}
        end,
    {V12, V13} =
        case F_rex_w =/= 0 of
            true ->
                {V8, 3};
            false ->
                {V10, V11} =
                    case F_opsize =/= 0 of
                        true ->
                            {V8, 1};
                        false ->
                            {V8, 2}
                    end,
                {V10, V11}
        end,
    V14 = V13 * 32 + F_rex_r * 8 + F_m_r,
    S15 = wt_gpr(V14, V9, V12),
    {ok, S15}.
i246_seto(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.rflags bsr 11) band 1,
                       S),
    {ok, S1}.
i247_setno(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 11) band 1 =/= 0)),
                       S),
    {ok, S1}.
i248_setb(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.rflags bsr 0) band 1,
                       S),
    {ok, S1}.
i249_setae(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)),
                       S),
    {ok, S1}.
i250_sete(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.rflags bsr 6) band 1,
                       S),
    {ok, S1}.
i251_setne(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 6) band 1 =/= 0)),
                       S),
    {ok, S1}.
i252_setbe(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.rflags bsr 0) band 1 =/= 0
                           orelse
                           (S#s.rflags bsr 6) band 1 =/= 0),
                       S),
    {ok, S1}.
i253_seta(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)
                           andalso
                           not ((S#s.rflags bsr 6) band 1 =/= 0)),
                       S),
    {ok, S1}.
i254_sets(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.rflags bsr 7) band 1,
                       S),
    {ok, S1}.
i255_setns(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 7) band 1 =/= 0)),
                       S),
    {ok, S1}.
i256_setp(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       (S#s.rflags bsr 2) band 1,
                       S),
    {ok, S1}.
i257_setnp(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 2) band 1 =/= 0)),
                       S),
    {ok, S1}.
i258_setl(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.rflags bsr 7) band 1
                           =/=
                           (S#s.rflags bsr 11) band 1),
                       S),
    {ok, S1}.
i259_setge(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.rflags bsr 7) band 1
                           =:=
                           (S#s.rflags bsr 11) band 1),
                       S),
    {ok, S1}.
i260_setle(F_m_mod, F_m_rm, F_m_ext,
           P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i((S#s.rflags bsr 6) band 1 =/= 0
                           orelse
                           (S#s.rflags bsr 7) band 1
                           =/=
                           (S#s.rflags bsr 11) band 1),
                       S),
    {ok, S1}.
i261_setg(F_m_mod, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    S1 =
        mw_rmb_operand(F_m_mod, 0, F_m_rm, P, F_m_ext,
                       b2i(not ((S#s.rflags bsr 6) band 1 =/= 0)
                           andalso
                           (S#s.rflags bsr 7) band 1
                           =:=
                           (S#s.rflags bsr 11) band 1),
                       S),
    {ok, S1}.
i262_bswap(F_r,
           P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32 + F_rex_b * 8 + F_r,
    V6 = rt_gpr(V5, V3),
    {S18, V19, V20, V21} =
        fun W7(S8, V9, V10, V11) ->
                {V14, V15} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S8, 3};
                        false ->
                            {V12, V13} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S8, 1};
                                    false ->
                                        {S8, 2}
                                end,
                            {V12, V13}
                    end,
                case V9 < 1 bsl V15 of
                    true ->
                        V16 = V10 bsl 8 bor (V11 bsr 8 * V9) band 255,
                        V17 = V9 + 1,
                        W7(V14, V17, V16, V11);
                    false ->
                        {V14, V9, V10, V11}
                end
        end(V3, 0, 0, V6),
    {V24, V25} =
        case F_rex_w =/= 0 of
            true ->
                {S18, 3};
            false ->
                {V22, V23} =
                    case F_opsize =/= 0 of
                        true ->
                            {S18, 1};
                        false ->
                            {S18, 2}
                    end,
                {V22, V23}
        end,
    V26 = V25 * 32 + F_rex_b * 8 + F_r,
    S27 = wt_gpr(V26, V20, V24),
    {ok, S27}.
i263_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
             P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w,
                  F_rex_r, F_rex_x, F_rex_b},
             NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = (S2#s.rax bsr 0) band 255,
    V4 = V3 - V1 - 0,
    V5 = V4 band 255,
    S6 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V4 < 0) band 1 bsl 0)},
    S7 =
        S6#s{rflags =
                 S6#s.rflags band 18446744073709551599
                 bor
                 ((V3 bxor V1 bxor V5 bsr 4) band 1 bsl 4)},
    V8 = (V3 bxor V1) band (V3 bxor V5),
    S9 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709549567
                 bor
                 ((V8 bsr 7) band 1 band 1 bsl 11)},
    S10 =
        S9#s{rflags =
                 S9#s.rflags band 18446744073709551487
                 bor
                 ((V5 bsr 7) band 1 band 1 bsl 7)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551551
                  bor
                  (b2i(V5 =:= 0) band 1 bsl 6)},
    V12 = V5 band 255,
    V13 = V12 bxor (V12 bsr 4),
    V14 = V13 bxor (V13 bsr 2),
    V15 = V14 bxor (V14 bsr 1),
    S16 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551611
                  bor
                  (b2i(V15 band 1 =:= 0) band 1 bsl 2)},
    {V20} =
        case (S16#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                V17 = F_rex * 16 + F_rex_r * 8 + F_m_r,
                S18 =
                    mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   rt_gpr(V17, S16),
                                   S16),
                {S18};
            false ->
                S19 =
                    S16#s{rax =
                              S16#s.rax band 18446744073709551360
                              bor
                              (V1 band 255 bsl 0)},
                {S19}
        end,
    {ok, V20}.
i264_cmpxchg(F_m_mod, F_m_r, F_m_rm, F_m_ext,
             P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {V5, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {V5, 1};
                        false ->
                            {V5, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32,
    V12 = rt_gpr(V11, V9),
    V13 = V12 - V1 - 0,
    V14 = V13 band (1 bsl (8 bsl V6) - 1),
    S15 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V13 < 0) band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551599
                  bor
                  ((V12 bxor V1 bxor V14 bsr 4) band 1 bsl 4)},
    V17 = (V12 bxor V1) band (V12 bxor V14),
    S18 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709549567
                  bor
                  ((V17 bsr (8 bsl V6 - 1)) band 1 band 1 bsl 11)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V6 - 1)) band 1 band 1 bsl 7)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V21 = V14 band 255,
    V22 = V21 bxor (V21 bsr 4),
    V23 = V22 bxor (V22 bsr 2),
    V24 = V23 bxor (V23 bsr 1),
    S25 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551611
                  bor
                  (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
    {V38} =
        case (S25#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                {V28, V29} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S25, 3};
                        false ->
                            {V26, V27} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S25, 1};
                                    false ->
                                        {S25, 2}
                                end,
                            {V26, V27}
                    end,
                V30 = V29 * 32 + F_rex_r * 8 + F_m_r,
                S31 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   rt_gpr(V30, V28),
                                   V28),
                {S31};
            false ->
                {V34, V35} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S25, 3};
                        false ->
                            {V32, V33} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S25, 1};
                                    false ->
                                        {S25, 2}
                                end,
                            {V32, V33}
                    end,
                V36 = V35 * 32,
                S37 = wt_gpr(V36, V1, V34),
                {S37}
        end,
    {ok, V38}.
i265_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = F_rex * 16 + F_rex_r * 8 + F_m_r,
    V4 = rt_gpr(V3, S2),
    V5 = V1 + V4 + 0,
    V6 = V5 band 255,
    S7 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551614
                 bor
                 (b2i(V5 =/= V6) band 1 bsl 0)},
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551599
                 bor
                 ((V1 bxor V4 bxor V6 bsr 4) band 1 bsl 4)},
    V9 = (V1 bxor V6) band (V4 bxor V6),
    S10 =
        S8#s{rflags =
                 S8#s.rflags band 18446744073709549567
                 bor
                 ((V9 bsr 7) band 1 band 1 bsl 11)},
    S11 =
        S10#s{rflags =
                  S10#s.rflags band 18446744073709551487
                  bor
                  ((V6 bsr 7) band 1 band 1 bsl 7)},
    S12 =
        S11#s{rflags =
                  S11#s.rflags band 18446744073709551551
                  bor
                  (b2i(V6 =:= 0) band 1 bsl 6)},
    V13 = V6 band 255,
    V14 = V13 bxor (V13 bsr 4),
    V15 = V14 bxor (V14 bsr 2),
    V16 = V15 bxor (V15 bsr 1),
    S17 =
        S12#s{rflags =
                  S12#s.rflags band 18446744073709551611
                  bor
                  (b2i(V16 band 1 =:= 0) band 1 bsl 2)},
    {V24} =
        case F_m_mod =:= 3 of
            true ->
                V18 = F_rex * 16 + F_rex_r * 8 + F_m_r,
                S19 = wt_gpr(V18, V1, S17),
                S20 =
                    mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6,
                                   S19),
                {S20};
            false ->
                S21 =
                    mw_rmb_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V6,
                                   S17),
                V22 = F_rex * 16 + F_rex_r * 8 + F_m_r,
                S23 = wt_gpr(V22, V1, S21),
                {S23}
        end,
    {ok, V24}.
i266_xadd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V5, V6} =
        case F_rex_w =/= 0 of
            true ->
                {S2, 3};
            false ->
                {V3, V4} =
                    case F_opsize =/= 0 of
                        true ->
                            {S2, 1};
                        false ->
                            {S2, 2}
                    end,
                {V3, V4}
        end,
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {V5, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {V5, 1};
                        false ->
                            {V5, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = V1 + V12 + 0,
    V14 = V13 band (1 bsl (8 bsl V6) - 1),
    S15 =
        V9#s{rflags =
                 V9#s.rflags band 18446744073709551614
                 bor
                 (b2i(V13 =/= V14) band 1 bsl 0)},
    S16 =
        S15#s{rflags =
                  S15#s.rflags band 18446744073709551599
                  bor
                  ((V1 bxor V12 bxor V14 bsr 4) band 1 bsl 4)},
    V17 = (V1 bxor V14) band (V12 bxor V14),
    S18 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709549567
                  bor
                  ((V17 bsr (8 bsl V6 - 1)) band 1 band 1 bsl 11)},
    S19 =
        S18#s{rflags =
                  S18#s.rflags band 18446744073709551487
                  bor
                  ((V14 bsr (8 bsl V6 - 1)) band 1 band 1 bsl 7)},
    S20 =
        S19#s{rflags =
                  S19#s.rflags band 18446744073709551551
                  bor
                  (b2i(V14 =:= 0) band 1 bsl 6)},
    V21 = V14 band 255,
    V22 = V21 bxor (V21 bsr 4),
    V23 = V22 bxor (V22 bsr 2),
    V24 = V23 bxor (V23 bsr 1),
    S25 =
        S20#s{rflags =
                  S20#s.rflags band 18446744073709551611
                  bor
                  (b2i(V24 band 1 =:= 0) band 1 bsl 2)},
    {V40} =
        case F_m_mod =:= 3 of
            true ->
                {V28, V29} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S25, 3};
                        false ->
                            {V26, V27} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S25, 1};
                                    false ->
                                        {S25, 2}
                                end,
                            {V26, V27}
                    end,
                V30 = V29 * 32 + F_rex_r * 8 + F_m_r,
                S31 = wt_gpr(V30, V1, V28),
                S32 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V14,
                                   S31),
                {S32};
            false ->
                S33 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V14,
                                   S25),
                {V36, V37} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S33, 3};
                        false ->
                            {V34, V35} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S33, 1};
                                    false ->
                                        {S33, 2}
                                end,
                            {V34, V35}
                    end,
                V38 = V37 * 32 + F_rex_r * 8 + F_m_r,
                S39 = wt_gpr(V38, V1, V36),
                {S39}
        end,
    {ok, V40}.
i267_cmpxchgb(F_m_mod, F_m_rm, F_m_ext,
              P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 0,
                   F_rex_r, F_rex_x, F_rex_b},
              NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, 1, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd64(V11, V9),
    S14 =
        S13#s{rflags =
                  S13#s.rflags band 18446744073709551551
                  bor
                  (b2i(V12
                       =:=
                       (S13#s.rdx bsr 0) band 4294967295 bsl 32
                       bor
                       (S13#s.rax bsr 0) band 4294967295)
                   band
                   1
                   bsl
                   6)},
    {V29} =
        case (S14#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                {V15, S16} = mr_mm_sg(F_m_mod, 1, F_m_rm, P, F_m_ext, S14),
                {V17, S18} = mr_mm_ea(F_m_mod, 1, F_m_rm, P, F_m_ext, S16),
                {V19, V20} =
                    case F_adsize =/= 0 of
                        true ->
                            {S18, 2};
                        false ->
                            {S18, 3}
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
                V25 =
                    (V17 band (1 bsl (8 bsl V20) - 1) + V24)
                    band
                    18446744073709551615,
                S26 =
                    wr64(V25,
                         (S14#s.rcx bsr 0) band 4294967295 bsl 32
                         bor
                         (S14#s.rbx bsr 0) band 4294967295,
                         V23),
                {S26};
            false ->
                S27 =
                    S14#s{rax =
                              S14#s.rax band 0 bor (V12 band 4294967295 bsl 0)},
                S28 =
                    S27#s{rdx =
                              S27#s.rdx band 0
                              bor
                              ((V12 bsr 32) band 4294967295 bsl 0)},
                {S28}
        end,
    {ok, V29}.
i268_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 2};
            false ->
                {S17, 3}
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
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 18446744073709551615,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{ss = V26 band 65535},
    V29 = 32 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i269_lss(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 2};
            false ->
                {S17, 3}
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
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 18446744073709551615,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{ss = V26 band 65535},
    V29 = 64 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i270_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 2};
            false ->
                {S17, 3}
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
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 18446744073709551615,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{fs = V26 band 65535},
    V29 = 32 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i271_lfs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 2};
            false ->
                {S17, 3}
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
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 18446744073709551615,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{fs = V26 band 65535},
    V29 = 64 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i272_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 2,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 2};
            false ->
                {S17, 3}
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
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 18446744073709551615,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{gs = V26 band 65535},
    V29 = 32 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i273_lgs(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd32(V11, V9),
    {V14, S15} = mr_mm_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S13),
    {V16, S17} = mr_mm_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
    V18 = V16 + 4,
    {V19, V20} =
        case F_adsize =/= 0 of
            true ->
                {S17, 2};
            false ->
                {S17, 3}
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
    V25 = (V18 band (1 bsl (8 bsl V20) - 1) + V24) band 18446744073709551615,
    {V26, S27} = rd16(V25, V23),
    S28 = S27#s{gs = V26 band 65535},
    V29 = 64 + F_rex_r * 8 + F_m_r,
    S30 = wt_gpr(V29, V12, S28),
    {ok, S30}.
i274_push(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.fs,
    V6 = (V3#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V7, V8} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V9 = (V6 band (1 bsl (8 bsl V8) - 1) + 0) band 18446744073709551615,
    {V14} =
        case V4 of
            0 ->
                S10 = wr8(V9, V5, V7),
                {S10};
            1 ->
                S11 = wr16(V9, V5, V7),
                {S11};
            2 ->
                S12 = wr32(V9, V5, V7),
                {S12};
            3 ->
                S13 = wr64(V9, V5, V7),
                {S13};
            _ ->
                {V7}
        end,
    S15 = V14#s{rsp = V6 band 18446744073709551615},
    {ok, S15}.
i275_pop(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.rsp,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 18446744073709551615,
    {V17, V18} =
        case V4 of
            0 ->
                {V9, S10} = rd8(V8, V6),
                {S10, V9};
            1 ->
                {V11, S12} = rd16(V8, V6),
                {S12, V11};
            2 ->
                {V13, S14} = rd32(V8, V6),
                {S14, V13};
            3 ->
                {V15, S16} = rd64(V8, V6),
                {S16, V15};
            _ ->
                {V6, 0}
        end,
    S19 = V17#s{rsp = (V5 + (1 bsl V4)) band 18446744073709551615},
    S20 = S19#s{fs = V18 band 65535},
    {ok, S20}.
i276_push(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.gs,
    V6 = (V3#s.rsp - (1 bsl V4)) band 18446744073709551615,
    {V7, V8} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V9 = (V6 band (1 bsl (8 bsl V8) - 1) + 0) band 18446744073709551615,
    {V14} =
        case V4 of
            0 ->
                S10 = wr8(V9, V5, V7),
                {S10};
            1 ->
                S11 = wr16(V9, V5, V7),
                {S11};
            2 ->
                S12 = wr32(V9, V5, V7),
                {S12};
            3 ->
                S13 = wr64(V9, V5, V7),
                {S13};
            _ ->
                {V7}
        end,
    S15 = V14#s{rsp = V6 band 18446744073709551615},
    {ok, S15}.
i277_pop(P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = V3#s.rsp,
    {V6, V7} =
        case F_adsize =/= 0 of
            true ->
                {V3, 2};
            false ->
                {V3, 3}
        end,
    V8 = (V5 band (1 bsl (8 bsl V7) - 1) + 0) band 18446744073709551615,
    {V17, V18} =
        case V4 of
            0 ->
                {V9, S10} = rd8(V8, V6),
                {S10, V9};
            1 ->
                {V11, S12} = rd16(V8, V6),
                {S12, V11};
            2 ->
                {V13, S14} = rd32(V8, V6),
                {S14, V13};
            3 ->
                {V15, S16} = rd64(V8, V6),
                {S16, V15};
            _ ->
                {V6, 0}
        end,
    S19 = V17#s{rsp = (V5 + (1 bsl V4)) band 18446744073709551615},
    S20 = S19#s{gs = V18 band 65535},
    {ok, S20}.
i278_cwde(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
               F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 65535,
    S2 = S#s{rax = S#s.rax band 0 bor (sext(V1, 16) band 4294967295 bsl 0)},
    {ok, S2}.
i279_cdq(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case (S#s.rax bsr 0) band 4294967295 bsr 31 =/= 0 of
            true ->
                {S, 4294967295};
            false ->
                {S, 0}
        end,
    S3 = V1#s{rdx = V1#s.rdx band 0 bor (V2 band 4294967295 bsl 0)},
    {ok, S3}.
i280_imul(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V7, V8} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V5, V6} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V5, V6}
        end,
    V9 = V8 * 32 + F_rex_r * 8 + F_m_r,
    V10 = rt_gpr(V9, V7),
    {V13, V14} =
        case F_rex_w =/= 0 of
            true ->
                {V7, 3};
            false ->
                {V11, V12} =
                    case F_opsize =/= 0 of
                        true ->
                            {V7, 1};
                        false ->
                            {V7, 2}
                    end,
                {V11, V12}
        end,
    V15 = 8 bsl V14,
    {V16, S17} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V13),
    {V20, V21} =
        case F_rex_w =/= 0 of
            true ->
                {S17, 3};
            false ->
                {V18, V19} =
                    case F_opsize =/= 0 of
                        true ->
                            {S17, 1};
                        false ->
                            {S17, 2}
                    end,
                {V18, V19}
        end,
    V22 = 8 bsl V21,
    V23 = sext(V10, V15) * sext(V16, V22),
    V24 = 8 bsl V4,
    S25 =
        V20#s{rflags =
                  V20#s.rflags band 18446744073709551614
                  bor
                  (b2i(V23 =/= sext(V23, V24)) band 1 bsl 0)},
    V26 = 8 bsl V4,
    S27 =
        S25#s{rflags =
                  S25#s.rflags band 18446744073709549567
                  bor
                  (b2i(V23 =/= sext(V23, V26)) band 1 bsl 11)},
    {V30, V31} =
        case F_rex_w =/= 0 of
            true ->
                {S27, 3};
            false ->
                {V28, V29} =
                    case F_opsize =/= 0 of
                        true ->
                            {S27, 1};
                        false ->
                            {S27, 2}
                    end,
                {V28, V29}
        end,
    V32 = V31 * 32 + F_rex_r * 8 + F_m_r,
    S33 = wt_gpr(V32, V23 band (1 bsl (8 bsl V4) - 1), V30),
    {ok, S33}.
i281_shld(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    {V13, V14} =
        case V4 =:= 3 of
            true ->
                {V9, 63};
            false ->
                {V9, 31}
        end,
    V15 = F_i band V14,
    {V29, V30} =
        case V15 =:= 0 of
            true ->
                {V13, V5};
            false ->
                V16 = 8 bsl V4,
                V17 = V5 bsl V16 bor V12 bsl V15,
                V18 = (V17 bsr V16) band (1 bsl (8 bsl V4) - 1),
                S19 =
                    V13#s{rflags =
                              V13#s.rflags band 18446744073709551614
                              bor
                              ((V17 bsr 2 * V16) band 1 bsl 0)},
                V20 = V5 bxor V18,
                S21 =
                    S19#s{rflags =
                              S19#s.rflags band 18446744073709549567
                              bor
                              ((V20 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S22 =
                    S21#s{rflags =
                              S21#s.rflags band 18446744073709551487
                              bor
                              ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S23 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709551551
                              bor
                              (b2i(V18 =:= 0) band 1 bsl 6)},
                V24 = V18 band 255,
                V25 = V24 bxor (V24 bsr 4),
                V26 = V25 bxor (V25 bsr 2),
                V27 = V26 bxor (V26 bsr 1),
                S28 =
                    S23#s{rflags =
                              S23#s.rflags band 18446744073709551611
                              bor
                              (b2i(V27 band 1 =:= 0) band 1 bsl 2)},
                {S28, V18}
        end,
    S31 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V30, V29),
    {ok, S31}.
i282_shld(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = (V9#s.rcx bsr 0) band 255,
    {V14, V15} =
        case V4 =:= 3 of
            true ->
                {V9, 63};
            false ->
                {V9, 31}
        end,
    V16 = V13 band V15,
    {V30, V31} =
        case V16 =:= 0 of
            true ->
                {V14, V5};
            false ->
                V17 = 8 bsl V4,
                V18 = V5 bsl V17 bor V12 bsl V16,
                V19 = (V18 bsr V17) band (1 bsl (8 bsl V4) - 1),
                S20 =
                    V14#s{rflags =
                              V14#s.rflags band 18446744073709551614
                              bor
                              ((V18 bsr 2 * V17) band 1 bsl 0)},
                V21 = V5 bxor V19,
                S22 =
                    S20#s{rflags =
                              S20#s.rflags band 18446744073709549567
                              bor
                              ((V21 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S23 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709551487
                              bor
                              ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S24 =
                    S23#s{rflags =
                              S23#s.rflags band 18446744073709551551
                              bor
                              (b2i(V19 =:= 0) band 1 bsl 6)},
                V25 = V19 band 255,
                V26 = V25 bxor (V25 bsr 4),
                V27 = V26 bxor (V26 bsr 2),
                V28 = V27 bxor (V27 bsr 1),
                S29 =
                    S24#s{rflags =
                              S24#s.rflags band 18446744073709551611
                              bor
                              (b2i(V28 band 1 =:= 0) band 1 bsl 2)},
                {S29, V19}
        end,
    S32 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V31, V30),
    {ok, S32}.
i283_shrd(F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    {V13, V14} =
        case V4 =:= 3 of
            true ->
                {V9, 63};
            false ->
                {V9, 31}
        end,
    V15 = F_i band V14,
    {V29, V30} =
        case V15 =:= 0 of
            true ->
                {V13, V5};
            false ->
                V16 = 8 bsl V4,
                V17 = V12 bsl V16 bor V5,
                V18 = (V17 bsr V15) band (1 bsl (8 bsl V4) - 1),
                S19 =
                    V13#s{rflags =
                              V13#s.rflags band 18446744073709551614
                              bor
                              ((V17 bsr (V15 - 1)) band 1 bsl 0)},
                V20 = V5 bxor V18,
                S21 =
                    S19#s{rflags =
                              S19#s.rflags band 18446744073709549567
                              bor
                              ((V20 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S22 =
                    S21#s{rflags =
                              S21#s.rflags band 18446744073709551487
                              bor
                              ((V18 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S23 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709551551
                              bor
                              (b2i(V18 =:= 0) band 1 bsl 6)},
                V24 = V18 band 255,
                V25 = V24 bxor (V24 bsr 4),
                V26 = V25 bxor (V25 bsr 2),
                V27 = V26 bxor (V26 bsr 1),
                S28 =
                    S23#s{rflags =
                              S23#s.rflags band 18446744073709551611
                              bor
                              (b2i(V27 band 1 =:= 0) band 1 bsl 2)},
                {S28, V18}
        end,
    S31 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V30, V29),
    {ok, S31}.
i284_shrd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
          P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
               F_rex_r, F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, S6} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V3),
    {V9, V10} =
        case F_rex_w =/= 0 of
            true ->
                {S6, 3};
            false ->
                {V7, V8} =
                    case F_opsize =/= 0 of
                        true ->
                            {S6, 1};
                        false ->
                            {S6, 2}
                    end,
                {V7, V8}
        end,
    V11 = V10 * 32 + F_rex_r * 8 + F_m_r,
    V12 = rt_gpr(V11, V9),
    V13 = (V9#s.rcx bsr 0) band 255,
    {V14, V15} =
        case V4 =:= 3 of
            true ->
                {V9, 63};
            false ->
                {V9, 31}
        end,
    V16 = V13 band V15,
    {V30, V31} =
        case V16 =:= 0 of
            true ->
                {V14, V5};
            false ->
                V17 = 8 bsl V4,
                V18 = V12 bsl V17 bor V5,
                V19 = (V18 bsr V16) band (1 bsl (8 bsl V4) - 1),
                S20 =
                    V14#s{rflags =
                              V14#s.rflags band 18446744073709551614
                              bor
                              ((V18 bsr (V16 - 1)) band 1 bsl 0)},
                V21 = V5 bxor V19,
                S22 =
                    S20#s{rflags =
                              S20#s.rflags band 18446744073709549567
                              bor
                              ((V21 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 11)},
                S23 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709551487
                              bor
                              ((V19 bsr (8 bsl V4 - 1)) band 1 band 1 bsl 7)},
                S24 =
                    S23#s{rflags =
                              S23#s.rflags band 18446744073709551551
                              bor
                              (b2i(V19 =:= 0) band 1 bsl 6)},
                V25 = V19 band 255,
                V26 = V25 bxor (V25 bsr 4),
                V27 = V26 bxor (V26 bsr 2),
                V28 = V27 bxor (V27 bsr 1),
                S29 =
                    S24#s{rflags =
                              S24#s.rflags band 18446744073709551611
                              bor
                              (b2i(V28 band 1 =:= 0) band 1 bsl 2)},
                {S29, V19}
        end,
    S32 = mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V31, V30),
    {ok, S32}.
i285_bt(F_m_mod, F_m_r, F_m_rm, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32 + F_rex_r * 8 + F_m_r,
    {V8, V9} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V6, V7} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V6, V7}
        end,
    V10 = rt_gpr(V5, V3) band (8 bsl V9 - 1),
    {V60, V61} =
        case F_m_mod =:= 3 of
            true ->
                {V11, S12} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                S13 =
                    S12#s{rflags =
                              S12#s.rflags band 18446744073709551614
                              bor
                              ((V11 bsr V10) band 1 bsl 0)},
                {S13, V11};
            false ->
                {V14, S15} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                {V16, S17} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S15),
                {V20, V21} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S17, 3};
                        false ->
                            {V18, V19} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S17, 1};
                                    false ->
                                        {S17, 2}
                                end,
                            {V18, V19}
                    end,
                V22 = V21 * 32 + F_rex_r * 8 + F_m_r,
                V23 = rt_gpr(V22, V20),
                {V26, V27} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V20, 3};
                        false ->
                            {V24, V25} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V20, 1};
                                    false ->
                                        {V20, 2}
                                end,
                            {V24, V25}
                    end,
                V28 = 8 bsl V27,
                {V31, V32} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V26, 3};
                        false ->
                            {V29, V30} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V26, 1};
                                    false ->
                                        {V26, 2}
                                end,
                            {V29, V30}
                    end,
                {V35, V36} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V31, 3};
                        false ->
                            {V33, V34} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V31, 1};
                                    false ->
                                        {V31, 2}
                                end,
                            {V33, V34}
                    end,
                V37 = V16 + (sext(V23, V28) bsr (3 + V32)) * (1 bsl V36),
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V35, 2};
                        false ->
                            {V35, 3}
                    end,
                {V42, V43} =
                    case V14 =:= 4 of
                        true ->
                            {V38, V38#s.fs_base};
                        false ->
                            {V40, V41} =
                                case V14 =:= 5 of
                                    true ->
                                        {V38, V38#s.gs_base};
                                    false ->
                                        {V38, 0}
                                end,
                            {V40, V41}
                    end,
                V44 =
                    (V37 band (1 bsl (8 bsl V39) - 1) + V43)
                    band
                    18446744073709551615,
                {V47, V48} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V42, 3};
                        false ->
                            {V45, V46} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V42, 1};
                                    false ->
                                        {V42, 2}
                                end,
                            {V45, V46}
                    end,
                {V57, V58} =
                    case V48 of
                        0 ->
                            {V49, S50} = rd8(V44, V47),
                            {S50, V49};
                        1 ->
                            {V51, S52} = rd16(V44, V47),
                            {S52, V51};
                        2 ->
                            {V53, S54} = rd32(V44, V47),
                            {S54, V53};
                        3 ->
                            {V55, S56} = rd64(V44, V47),
                            {S56, V55};
                        _ ->
                            {V47, 0}
                    end,
                S59 =
                    V57#s{rflags =
                              V57#s.rflags band 18446744073709551614
                              bor
                              ((V58 bsr V10) band 1 bsl 0)},
                {S59, V58}
        end,
    {ok, V60}.
i286_bts(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32 + F_rex_r * 8 + F_m_r,
    {V8, V9} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V6, V7} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V6, V7}
        end,
    V10 = rt_gpr(V5, V3) band (8 bsl V9 - 1),
    {V71, V72} =
        case F_m_mod =:= 3 of
            true ->
                {V11, S12} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                S13 =
                    S12#s{rflags =
                              S12#s.rflags band 18446744073709551614
                              bor
                              ((V11 bsr V10) band 1 bsl 0)},
                S14 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   V11 bor (1 bsl V10),
                                   S13),
                {S14, V11};
            false ->
                {V15, S16} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                {V17, S18} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S16),
                {V21, V22} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S18, 3};
                        false ->
                            {V19, V20} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S18, 1};
                                    false ->
                                        {S18, 2}
                                end,
                            {V19, V20}
                    end,
                V23 = V22 * 32 + F_rex_r * 8 + F_m_r,
                V24 = rt_gpr(V23, V21),
                {V27, V28} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V21, 3};
                        false ->
                            {V25, V26} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V21, 1};
                                    false ->
                                        {V21, 2}
                                end,
                            {V25, V26}
                    end,
                V29 = 8 bsl V28,
                {V32, V33} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V27, 3};
                        false ->
                            {V30, V31} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V27, 1};
                                    false ->
                                        {V27, 2}
                                end,
                            {V30, V31}
                    end,
                {V36, V37} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V32, 3};
                        false ->
                            {V34, V35} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V32, 1};
                                    false ->
                                        {V32, 2}
                                end,
                            {V34, V35}
                    end,
                V38 = V17 + (sext(V24, V29) bsr (3 + V33)) * (1 bsl V37),
                {V39, V40} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 2};
                        false ->
                            {V36, 3}
                    end,
                {V43, V44} =
                    case V15 =:= 4 of
                        true ->
                            {V39, V39#s.fs_base};
                        false ->
                            {V41, V42} =
                                case V15 =:= 5 of
                                    true ->
                                        {V39, V39#s.gs_base};
                                    false ->
                                        {V39, 0}
                                end,
                            {V41, V42}
                    end,
                V45 =
                    (V38 band (1 bsl (8 bsl V40) - 1) + V44)
                    band
                    18446744073709551615,
                {V48, V49} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V43, 3};
                        false ->
                            {V46, V47} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V43, 1};
                                    false ->
                                        {V43, 2}
                                end,
                            {V46, V47}
                    end,
                {V58, V59} =
                    case V49 of
                        0 ->
                            {V50, S51} = rd8(V45, V48),
                            {S51, V50};
                        1 ->
                            {V52, S53} = rd16(V45, V48),
                            {S53, V52};
                        2 ->
                            {V54, S55} = rd32(V45, V48),
                            {S55, V54};
                        3 ->
                            {V56, S57} = rd64(V45, V48),
                            {S57, V56};
                        _ ->
                            {V48, 0}
                    end,
                S60 =
                    V58#s{rflags =
                              V58#s.rflags band 18446744073709551614
                              bor
                              ((V59 bsr V10) band 1 bsl 0)},
                {V63, V64} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S60, 3};
                        false ->
                            {V61, V62} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S60, 1};
                                    false ->
                                        {S60, 2}
                                end,
                            {V61, V62}
                    end,
                V65 = V59 bor (1 bsl V10),
                {V70} =
                    case V64 of
                        0 ->
                            S66 = wr8(V45, V65, V63),
                            {S66};
                        1 ->
                            S67 = wr16(V45, V65, V63),
                            {S67};
                        2 ->
                            S68 = wr32(V45, V65, V63),
                            {S68};
                        3 ->
                            S69 = wr64(V45, V65, V63),
                            {S69};
                        _ ->
                            {V63}
                    end,
                {V70, V59}
        end,
    {ok, V71}.
i287_btr(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32 + F_rex_r * 8 + F_m_r,
    {V8, V9} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V6, V7} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V6, V7}
        end,
    V10 = rt_gpr(V5, V3) band (8 bsl V9 - 1),
    {V71, V72} =
        case F_m_mod =:= 3 of
            true ->
                {V11, S12} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                S13 =
                    S12#s{rflags =
                              S12#s.rflags band 18446744073709551614
                              bor
                              ((V11 bsr V10) band 1 bsl 0)},
                S14 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   V11 band bnot (1 bsl V10),
                                   S13),
                {S14, V11};
            false ->
                {V15, S16} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                {V17, S18} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S16),
                {V21, V22} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S18, 3};
                        false ->
                            {V19, V20} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S18, 1};
                                    false ->
                                        {S18, 2}
                                end,
                            {V19, V20}
                    end,
                V23 = V22 * 32 + F_rex_r * 8 + F_m_r,
                V24 = rt_gpr(V23, V21),
                {V27, V28} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V21, 3};
                        false ->
                            {V25, V26} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V21, 1};
                                    false ->
                                        {V21, 2}
                                end,
                            {V25, V26}
                    end,
                V29 = 8 bsl V28,
                {V32, V33} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V27, 3};
                        false ->
                            {V30, V31} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V27, 1};
                                    false ->
                                        {V27, 2}
                                end,
                            {V30, V31}
                    end,
                {V36, V37} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V32, 3};
                        false ->
                            {V34, V35} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V32, 1};
                                    false ->
                                        {V32, 2}
                                end,
                            {V34, V35}
                    end,
                V38 = V17 + (sext(V24, V29) bsr (3 + V33)) * (1 bsl V37),
                {V39, V40} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 2};
                        false ->
                            {V36, 3}
                    end,
                {V43, V44} =
                    case V15 =:= 4 of
                        true ->
                            {V39, V39#s.fs_base};
                        false ->
                            {V41, V42} =
                                case V15 =:= 5 of
                                    true ->
                                        {V39, V39#s.gs_base};
                                    false ->
                                        {V39, 0}
                                end,
                            {V41, V42}
                    end,
                V45 =
                    (V38 band (1 bsl (8 bsl V40) - 1) + V44)
                    band
                    18446744073709551615,
                {V48, V49} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V43, 3};
                        false ->
                            {V46, V47} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V43, 1};
                                    false ->
                                        {V43, 2}
                                end,
                            {V46, V47}
                    end,
                {V58, V59} =
                    case V49 of
                        0 ->
                            {V50, S51} = rd8(V45, V48),
                            {S51, V50};
                        1 ->
                            {V52, S53} = rd16(V45, V48),
                            {S53, V52};
                        2 ->
                            {V54, S55} = rd32(V45, V48),
                            {S55, V54};
                        3 ->
                            {V56, S57} = rd64(V45, V48),
                            {S57, V56};
                        _ ->
                            {V48, 0}
                    end,
                S60 =
                    V58#s{rflags =
                              V58#s.rflags band 18446744073709551614
                              bor
                              ((V59 bsr V10) band 1 bsl 0)},
                {V63, V64} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S60, 3};
                        false ->
                            {V61, V62} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S60, 1};
                                    false ->
                                        {S60, 2}
                                end,
                            {V61, V62}
                    end,
                V65 = V59 band bnot (1 bsl V10),
                {V70} =
                    case V64 of
                        0 ->
                            S66 = wr8(V45, V65, V63),
                            {S66};
                        1 ->
                            S67 = wr16(V45, V65, V63),
                            {S67};
                        2 ->
                            S68 = wr32(V45, V65, V63),
                            {S68};
                        3 ->
                            S69 = wr64(V45, V65, V63),
                            {S69};
                        _ ->
                            {V63}
                    end,
                {V70, V59}
        end,
    {ok, V71}.
i288_btc(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = V4 * 32 + F_rex_r * 8 + F_m_r,
    {V8, V9} =
        case F_rex_w =/= 0 of
            true ->
                {V3, 3};
            false ->
                {V6, V7} =
                    case F_opsize =/= 0 of
                        true ->
                            {V3, 1};
                        false ->
                            {V3, 2}
                    end,
                {V6, V7}
        end,
    V10 = rt_gpr(V5, V3) band (8 bsl V9 - 1),
    {V71, V72} =
        case F_m_mod =:= 3 of
            true ->
                {V11, S12} =
                    mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                S13 =
                    S12#s{rflags =
                              S12#s.rflags band 18446744073709551614
                              bor
                              ((V11 bsr V10) band 1 bsl 0)},
                S14 =
                    mw_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext,
                                   V11 bxor (1 bsl V10),
                                   S13),
                {S14, V11};
            false ->
                {V15, S16} = mr_rmv_sg(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, V8),
                {V17, S18} =
                    mr_rmv_ea(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S16),
                {V21, V22} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S18, 3};
                        false ->
                            {V19, V20} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S18, 1};
                                    false ->
                                        {S18, 2}
                                end,
                            {V19, V20}
                    end,
                V23 = V22 * 32 + F_rex_r * 8 + F_m_r,
                V24 = rt_gpr(V23, V21),
                {V27, V28} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V21, 3};
                        false ->
                            {V25, V26} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V21, 1};
                                    false ->
                                        {V21, 2}
                                end,
                            {V25, V26}
                    end,
                V29 = 8 bsl V28,
                {V32, V33} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V27, 3};
                        false ->
                            {V30, V31} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V27, 1};
                                    false ->
                                        {V27, 2}
                                end,
                            {V30, V31}
                    end,
                {V36, V37} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V32, 3};
                        false ->
                            {V34, V35} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V32, 1};
                                    false ->
                                        {V32, 2}
                                end,
                            {V34, V35}
                    end,
                V38 = V17 + (sext(V24, V29) bsr (3 + V33)) * (1 bsl V37),
                {V39, V40} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 2};
                        false ->
                            {V36, 3}
                    end,
                {V43, V44} =
                    case V15 =:= 4 of
                        true ->
                            {V39, V39#s.fs_base};
                        false ->
                            {V41, V42} =
                                case V15 =:= 5 of
                                    true ->
                                        {V39, V39#s.gs_base};
                                    false ->
                                        {V39, 0}
                                end,
                            {V41, V42}
                    end,
                V45 =
                    (V38 band (1 bsl (8 bsl V40) - 1) + V44)
                    band
                    18446744073709551615,
                {V48, V49} =
                    case F_rex_w =/= 0 of
                        true ->
                            {V43, 3};
                        false ->
                            {V46, V47} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {V43, 1};
                                    false ->
                                        {V43, 2}
                                end,
                            {V46, V47}
                    end,
                {V58, V59} =
                    case V49 of
                        0 ->
                            {V50, S51} = rd8(V45, V48),
                            {S51, V50};
                        1 ->
                            {V52, S53} = rd16(V45, V48),
                            {S53, V52};
                        2 ->
                            {V54, S55} = rd32(V45, V48),
                            {S55, V54};
                        3 ->
                            {V56, S57} = rd64(V45, V48),
                            {S57, V56};
                        _ ->
                            {V48, 0}
                    end,
                S60 =
                    V58#s{rflags =
                              V58#s.rflags band 18446744073709551614
                              bor
                              ((V59 bsr V10) band 1 bsl 0)},
                {V63, V64} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S60, 3};
                        false ->
                            {V61, V62} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S60, 1};
                                    false ->
                                        {S60, 2}
                                end,
                            {V61, V62}
                    end,
                V65 = V59 bxor (1 bsl V10),
                {V70} =
                    case V64 of
                        0 ->
                            S66 = wr8(V45, V65, V63),
                            {S66};
                        1 ->
                            S67 = wr16(V45, V65, V63),
                            {S67};
                        2 ->
                            S68 = wr32(V45, V65, V63),
                            {S68};
                        3 ->
                            S69 = wr64(V45, V65, V63),
                            {S69};
                        _ ->
                            {V63}
                    end,
                {V70, V59}
        end,
    {ok, V71}.
i289_bt(F_m_mod, F_m_rm, F_i, F_m_ext,
        P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = F_i band (8 bsl V4 - 1),
    {V6, S7} = mr_rmv_operand(F_m_mod, 4, F_m_rm, P, F_m_ext, V3),
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551614
                 bor
                 ((V6 bsr V5) band 1 bsl 0)},
    {ok, S8}.
i290_bts(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = F_i band (8 bsl V4 - 1),
    {V6, S7} = mr_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V3),
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551614
                 bor
                 ((V6 bsr V5) band 1 bsl 0)},
    S9 = mw_rmv_operand(F_m_mod, 5, F_m_rm, P, F_m_ext, V6 bor (1 bsl V5), S8),
    {ok, S9}.
i291_btr(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = F_i band (8 bsl V4 - 1),
    {V6, S7} = mr_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext, V3),
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551614
                 bor
                 ((V6 bsr V5) band 1 bsl 0)},
    S9 =
        mw_rmv_operand(F_m_mod, 6, F_m_rm, P, F_m_ext,
                       V6 band bnot (1 bsl V5),
                       S8),
    {ok, S9}.
i292_btc(F_m_mod, F_m_rm, F_i, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = F_i band (8 bsl V4 - 1),
    {V6, S7} = mr_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V3),
    S8 =
        S7#s{rflags =
                 S7#s.rflags band 18446744073709551614
                 bor
                 ((V6 bsr V5) band 1 bsl 0)},
    S9 =
        mw_rmv_operand(F_m_mod, 7, F_m_rm, P, F_m_ext, V6 bxor (1 bsl V5), S8),
    {ok, S9}.
i293_bsf(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551551
                 bor
                 (b2i(V1 =:= 0) band 1 bsl 6)},
    {V18, V19} =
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
                {V14, V15} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S9, 3};
                        false ->
                            {V12, V13} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S9, 1};
                                    false ->
                                        {S9, 2}
                                end,
                            {V12, V13}
                    end,
                V16 = V15 * 32 + F_rex_r * 8 + F_m_r,
                S17 = wt_gpr(V16, V10, V14),
                {S17, V11};
            false ->
                {S3, V1}
        end,
    {ok, V18}.
i294_bsr(F_m_mod, F_m_r, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmv_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    S3 =
        S2#s{rflags =
                 S2#s.rflags band 18446744073709551551
                 bor
                 (b2i(V1 =:= 0) band 1 bsl 6)},
    {V23, V24} =
        case V1 =/= 0 of
            true ->
                {V6, V7} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S3, 3};
                        false ->
                            {V4, V5} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S3, 1};
                                    false ->
                                        {S3, 2}
                                end,
                            {V4, V5}
                    end,
                V8 = 8 bsl V7 - 1,
                {S14, V15, V16} =
                    fun W9(S10, V11, V12) ->
                            case (V12 bsr V11) band 1 =:= 0 of
                                true ->
                                    V13 = V11 - 1,
                                    W9(S10, V13, V12);
                                false ->
                                    {S10, V11, V12}
                            end
                    end(V6, V8, V1),
                {V19, V20} =
                    case F_rex_w =/= 0 of
                        true ->
                            {S14, 3};
                        false ->
                            {V17, V18} =
                                case F_opsize =/= 0 of
                                    true ->
                                        {S14, 1};
                                    false ->
                                        {S14, 2}
                                end,
                            {V17, V18}
                    end,
                V21 = V20 * 32 + F_rex_r * 8 + F_m_r,
                S22 = wt_gpr(V21, V15, V19),
                {S22, V16};
            false ->
                {S3, V1}
        end,
    {ok, V23}.
i295_movsd(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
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
                            {V16, 2};
                        false ->
                            {V16, 3}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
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
                V28 =
                    (V21 band (1 bsl (8 bsl V23) - 1) + V27)
                    band
                    18446744073709551615,
                {V29, S30} = rd32(V28, V26),
                S31 = wr32(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -4};
                        false ->
                            {S31, 4}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -4};
                        false ->
                            {S40, 4}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 2};
                        false ->
                            {V41, 3}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 2};
                        false ->
                            {V43, 3}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 2};
                                    false ->
                                        {S49, 3}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 2};
                                    false ->
                                        {V50, 3}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 2};
                                    false ->
                                        {V53, 3}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc
                                                      band
                                                      18446744073709551615},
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
i296_cmpsd(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd32(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 2};
                        false ->
                            {S23, 3}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 2};
                        false ->
                            {V24, 3}
                    end,
                V30 =
                    (V27 band (1 bsl (8 bsl V29) - 1) + 0)
                    band
                    18446744073709551615,
                {V31, S32} = rd32(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 4294967295,
                S35 =
                    S32#s{rflags =
                              S32#s.rflags band 18446744073709551614
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{rflags =
                              S35#s.rflags band 18446744073709551599
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{rflags =
                              S36#s.rflags band 18446744073709549567
                              bor
                              ((V37 bsr 31) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{rflags =
                              S38#s.rflags band 18446744073709551487
                              bor
                              ((V34 bsr 31) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{rflags =
                              S39#s.rflags band 18446744073709551551
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{rflags =
                              S40#s.rflags band 18446744073709551611
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -4};
                        false ->
                            {S45, 4}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 2};
                        false ->
                            {V46, 3}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 2};
                        false ->
                            {V48, 3}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -4};
                        false ->
                            {S54, 4}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 2};
                        false ->
                            {V55, 3}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 2};
                        false ->
                            {V57, 3}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 2};
                                    false ->
                                        {S63, 3}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 2};
                                    false ->
                                        {V64, 3}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 2};
                                    false ->
                                        {V67, 3}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc
                                                      band
                                                      18446744073709551615},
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
i297_stosd(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = (V13#s.rax bsr 0) band 4294967295,
                S17 = wr32(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -4};
                        false ->
                            {S17, 4}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 2};
                        false ->
                            {V20, 3}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 2};
                                    false ->
                                        {S26, 3}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 2};
                                    false ->
                                        {V27, 3}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 2};
                                    false ->
                                        {V30, 3}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc
                                                      band
                                                      18446744073709551615},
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
i298_lodsd(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd32(V21, V19),
                S24 =
                    S23#s{rax =
                              S23#s.rax band 0 bor (V22 band 4294967295 bsl 0)},
                {V25, V26} =
                    case (S24#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -4};
                        false ->
                            {S24, 4}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 2};
                        false ->
                            {V25, 3}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 2};
                        false ->
                            {V27, 3}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 2};
                                    false ->
                                        {S33, 3}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 2};
                                    false ->
                                        {V34, 3}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 2};
                                    false ->
                                        {V37, 3}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc
                                                      band
                                                      18446744073709551615},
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
i299_scasd(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.rax bsr 0) band 4294967295,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V16 =
                    (V13 band (1 bsl (8 bsl V15) - 1) + 0)
                    band
                    18446744073709551615,
                {V17, S18} = rd32(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 4294967295,
                S21 =
                    S18#s{rflags =
                              S18#s.rflags band 18446744073709551614
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{rflags =
                              S21#s.rflags band 18446744073709551599
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709549567
                              bor
                              ((V23 bsr 31) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{rflags =
                              S24#s.rflags band 18446744073709551487
                              bor
                              ((V20 bsr 31) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{rflags =
                              S25#s.rflags band 18446744073709551551
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{rflags =
                              S26#s.rflags band 18446744073709551611
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -4};
                        false ->
                            {S31, 4}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 2};
                                    false ->
                                        {S40, 3}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 2};
                                    false ->
                                        {V41, 3}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 2};
                                    false ->
                                        {V44, 3}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc
                                                      band
                                                      18446744073709551615},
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
i300_insd(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = (V13#s.rdx bsr 0) band 65535,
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
                    case (S35#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -4};
                        false ->
                            {S35, 4}
                    end,
                {V38, V39} =
                    case F_adsize =/= 0 of
                        true ->
                            {V36, 2};
                        false ->
                            {V36, 3}
                    end,
                V40 = V39 * 32 + 7,
                {V41, V42} =
                    case F_adsize =/= 0 of
                        true ->
                            {V38, 2};
                        false ->
                            {V38, 3}
                    end,
                V43 = V42 * 32 + 7,
                S44 = wt_gpr(V43, rt_gpr(V40, V38) + V37, V41),
                {V57} =
                    case F_rep =/= 0 of
                        true ->
                            {V45, V46} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S44, 2};
                                    false ->
                                        {S44, 3}
                                end,
                            V47 = V46 * 32 + 1,
                            {V48, V49} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V45, 2};
                                    false ->
                                        {V45, 3}
                                end,
                            V50 =
                                (rt_gpr(V47, V45) - 1)
                                band
                                (1 bsl (8 bsl V49) - 1),
                            {V51, V52} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V48, 2};
                                    false ->
                                        {V48, 3}
                                end,
                            V53 = V52 * 32 + 1,
                            S54 = wt_gpr(V53, V50, V51),
                            {V56} =
                                case V50 =/= 0 of
                                    true ->
                                        S55 =
                                            S54#s{npc =
                                                      S54#s.pc
                                                      band
                                                      18446744073709551615},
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
i301_outsd(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V62} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = (V7#s.rdx bsr 0) band 65535,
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
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V14 = V13 * 32 + 6,
                V15 = rt_gpr(V14, V12),
                {V16, V17} =
                    case F_adsize =/= 0 of
                        true ->
                            {V12, 2};
                        false ->
                            {V12, 3}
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
                V22 =
                    (V15 band (1 bsl (8 bsl V17) - 1) + V21)
                    band
                    18446744073709551615,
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
                    case (S35#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S35, -4};
                        false ->
                            {S35, 4}
                    end,
                {V42, V43} =
                    case F_adsize =/= 0 of
                        true ->
                            {V40, 2};
                        false ->
                            {V40, 3}
                    end,
                V44 = V43 * 32 + 6,
                {V45, V46} =
                    case F_adsize =/= 0 of
                        true ->
                            {V42, 2};
                        false ->
                            {V42, 3}
                    end,
                V47 = V46 * 32 + 6,
                S48 = wt_gpr(V47, rt_gpr(V44, V42) + V41, V45),
                {V61} =
                    case F_rep =/= 0 of
                        true ->
                            {V49, V50} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S48, 2};
                                    false ->
                                        {S48, 3}
                                end,
                            V51 = V50 * 32 + 1,
                            {V52, V53} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V49, 2};
                                    false ->
                                        {V49, 3}
                                end,
                            V54 =
                                (rt_gpr(V51, V49) - 1)
                                band
                                (1 bsl (8 bsl V53) - 1),
                            {V55, V56} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V52, 2};
                                    false ->
                                        {V52, 3}
                                end,
                            V57 = V56 * 32 + 1,
                            S58 = wt_gpr(V57, V54, V55),
                            {V60} =
                                case V54 =/= 0 of
                                    true ->
                                        S59 =
                                            S58#s{npc =
                                                      S58#s.pc
                                                      band
                                                      18446744073709551615},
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
i302_jo(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 11) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i303_jno(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 11) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i304_jb(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 0) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i305_jae(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i306_je(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i307_jne(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 6) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i308_jbe(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 0) band 1 =/= 0
                orelse
                (S#s.rflags bsr 6) band 1 =/= 0)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i309_ja(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.rflags bsr 0) band 1 =/= 0)
                andalso
                not ((S#s.rflags bsr 6) band 1 =/= 0))
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i310_js(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 7) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i311_jns(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 7) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i312_jp(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rflags bsr 2) band 1 =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i313_jnp(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case b2i(not ((S#s.rflags bsr 2) band 1 =/= 0)) =/= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i314_jl(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 7) band 1 =/= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i315_jge(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 7) band 1 =:= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i316_jle(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i((S#s.rflags bsr 6) band 1 =/= 0
                orelse
                (S#s.rflags bsr 7) band 1 =/= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i317_jg(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case
            b2i(not ((S#s.rflags bsr 6) band 1 =/= 0)
                andalso
                (S#s.rflags bsr 7) band 1 =:= (S#s.rflags bsr 11) band 1)
            =/=
            0
        of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i318_jmp(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    S2 = S#s{npc = V1 band 18446744073709551615},
    {ok, S2}.
i319_call(F_d,
          P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    V2 = (S#s.rsp - 8) band 18446744073709551615,
    {V3, V4} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V5 = (V2 band (1 bsl (8 bsl V4) - 1) + 0) band 18446744073709551615,
    S6 = wr64(V5, NPC, V3),
    S7 = S6#s{rsp = V2 band 18446744073709551615},
    S8 = S7#s{npc = V1 band 18446744073709551615},
    {ok, S8}.
i320_jecxz(F_d, P = {0, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case (S#s.rcx bsr 0) band 4294967295 =:= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i326_nop(F_m_mod, F_m_rm, F_m_ext,
         P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
              F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i327_pause(P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i328_endbr(P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i329_endbr(P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    {ok, S}.
i330_ud(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(6),
    {ok, S}.
i356_movsxd(F_m_mod, F_m_r, F_m_rm, F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 1,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_rmd_operand(F_m_mod, F_m_r, F_m_rm, P, F_m_ext, S),
    V3 = 96 + F_rex_r * 8 + F_m_r,
    S4 = wt_gpr(V3, sext(V1, 32), S2),
    {ok, S4}.
i357_movabs(F_r, F_i,
            P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 1, F_rex_r,
                 F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = 96 + F_rex_b * 8 + F_r,
    S2 = wt_gpr(V1, F_i, S),
    {ok, S2}.
i358_movabs(F_m_ext,
            P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
            NPC, S0) ->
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd8(V11, V9),
    S14 =
        S13#s{rax =
                  S13#s.rax band 18446744073709551360 bor (V12 band 255 bsl 0)},
    {ok, S14}.
i359_movabs(F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, V6} =
        case F_seg =/= 0 of
            true ->
                {V3, F_seg - 1};
            false ->
                {V3, 3}
        end,
    {V7, S8} = mr_moffs_ea(P, F_m_ext, V5),
    {V9, V10} =
        case F_adsize =/= 0 of
            true ->
                {S8, 2};
            false ->
                {S8, 3}
        end,
    {V13, V14} =
        case V6 =:= 4 of
            true ->
                {V9, V9#s.fs_base};
            false ->
                {V11, V12} =
                    case V6 =:= 5 of
                        true ->
                            {V9, V9#s.gs_base};
                        false ->
                            {V9, 0}
                    end,
                {V11, V12}
        end,
    V15 = (V7 band (1 bsl (8 bsl V10) - 1) + V14) band 18446744073709551615,
    {V24, V25} =
        case V4 of
            0 ->
                {V16, S17} = rd8(V15, V13),
                {S17, V16};
            1 ->
                {V18, S19} = rd16(V15, V13),
                {S19, V18};
            2 ->
                {V20, S21} = rd32(V15, V13),
                {S21, V20};
            3 ->
                {V22, S23} = rd64(V15, V13),
                {S23, V22};
            _ ->
                {V13, 0}
        end,
    {V28, V29} =
        case F_rex_w =/= 0 of
            true ->
                {V24, 3};
            false ->
                {V26, V27} =
                    case F_opsize =/= 0 of
                        true ->
                            {V24, 1};
                        false ->
                            {V24, 2}
                    end,
                {V26, V27}
        end,
    V30 = V29 * 32,
    S31 = wt_gpr(V30, V25, V28),
    {ok, S31}.
i360_movabs(F_m_ext,
            P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0},
            NPC, S0) ->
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr8(V11, (S#s.rax bsr 0) band 255, V9),
    {ok, S12}.
i361_movabs(F_m_ext,
            P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
                 F_rex_r, F_rex_x, F_rex_b},
            NPC, S0) ->
    S = S0#s{npc = NPC},
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    {V5, V6} =
        case F_seg =/= 0 of
            true ->
                {V3, F_seg - 1};
            false ->
                {V3, 3}
        end,
    {V7, S8} = mr_moffs_ea(P, F_m_ext, V5),
    {V9, V10} =
        case F_adsize =/= 0 of
            true ->
                {S8, 2};
            false ->
                {S8, 3}
        end,
    {V13, V14} =
        case V6 =:= 4 of
            true ->
                {V9, V9#s.fs_base};
            false ->
                {V11, V12} =
                    case V6 =:= 5 of
                        true ->
                            {V9, V9#s.gs_base};
                        false ->
                            {V9, 0}
                    end,
                {V11, V12}
        end,
    V15 = (V7 band (1 bsl (8 bsl V10) - 1) + V14) band 18446744073709551615,
    {V18, V19} =
        case F_rex_w =/= 0 of
            true ->
                {V13, 3};
            false ->
                {V16, V17} =
                    case F_opsize =/= 0 of
                        true ->
                            {V13, 1};
                        false ->
                            {V13, 2}
                    end,
                {V16, V17}
        end,
    V20 = V19 * 32,
    V21 = rt_gpr(V20, V18),
    {V26} =
        case V4 of
            0 ->
                S22 = wr8(V15, V21, V18),
                {S22};
            1 ->
                S23 = wr16(V15, V21, V18),
                {S23};
            2 ->
                S24 = wr32(V15, V21, V18),
                {S24};
            3 ->
                S25 = wr64(V15, V21, V18),
                {S25};
            _ ->
                {V18}
        end,
    {ok, V26}.
i362_cdqe(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
               F_rex_b},
          NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (S#s.rax bsr 0) band 4294967295,
    S2 = S#s{rax = sext(V1, 32) band 18446744073709551615},
    {ok, S2}.
i363_cqo(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b},
         NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, V2} =
        case S#s.rax bsr 63 =/= 0 of
            true ->
                {S, -1};
            false ->
                {S, 0}
        end,
    S3 = V1#s{rdx = V2 band 18446744073709551615},
    {ok, S3}.
i364_cmpxchgb(F_m_mod, F_m_rm, F_m_ext,
              P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 1, F_rex_r,
                   F_rex_x, F_rex_b},
              NPC, S0) ->
    S = S0#s{npc = NPC},
    {V1, S2} = mr_mm_sg(F_m_mod, 1, F_m_rm, P, F_m_ext, S),
    {V3, S4} = mr_mm_ea(F_m_mod, 1, F_m_rm, P, F_m_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd64(V11, V9),
    V14 = V11 + 8,
    {V15, S16} = rd64(V14, S13),
    S17 =
        S16#s{rflags =
                  S16#s.rflags band 18446744073709551551
                  bor
                  (b2i(V12 =:= S16#s.rax
                       andalso
                       V15 =:= S16#s.rdx)
                   band
                   1
                   bsl
                   6)},
    {V23} =
        case (S17#s.rflags bsr 6) band 1 =/= 0 of
            true ->
                S18 = wr64(V11, S17#s.rbx, S17),
                V19 = V11 + 8,
                S20 = wr64(V19, S18#s.rcx, S18),
                {S20};
            false ->
                S21 = S17#s{rax = V12 band 18446744073709551615},
                S22 = S21#s{rdx = V15 band 18446744073709551615},
                {S22}
        end,
    {ok, V23}.
i365_movsq(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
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
                            {V16, 2};
                        false ->
                            {V16, 3}
                    end,
                V20 = V19 * 32 + 6,
                V21 = rt_gpr(V20, V18),
                {V22, V23} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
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
                V28 =
                    (V21 band (1 bsl (8 bsl V23) - 1) + V27)
                    band
                    18446744073709551615,
                {V29, S30} = rd64(V28, V26),
                S31 = wr64(V15, V29, S30),
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -8};
                        false ->
                            {S31, 8}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 6,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 6,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V41, V42} =
                    case (S40#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S40, -8};
                        false ->
                            {S40, 8}
                    end,
                {V43, V44} =
                    case F_adsize =/= 0 of
                        true ->
                            {V41, 2};
                        false ->
                            {V41, 3}
                    end,
                V45 = V44 * 32 + 7,
                {V46, V47} =
                    case F_adsize =/= 0 of
                        true ->
                            {V43, 2};
                        false ->
                            {V43, 3}
                    end,
                V48 = V47 * 32 + 7,
                S49 = wt_gpr(V48, rt_gpr(V45, V43) + V42, V46),
                {V62} =
                    case F_rep =/= 0 of
                        true ->
                            {V50, V51} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S49, 2};
                                    false ->
                                        {S49, 3}
                                end,
                            V52 = V51 * 32 + 1,
                            {V53, V54} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V50, 2};
                                    false ->
                                        {V50, 3}
                                end,
                            V55 =
                                (rt_gpr(V52, V50) - 1)
                                band
                                (1 bsl (8 bsl V54) - 1),
                            {V56, V57} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V53, 2};
                                    false ->
                                        {V53, 3}
                                end,
                            V58 = V57 * 32 + 1,
                            S59 = wt_gpr(V58, V55, V56),
                            {V61} =
                                case V55 =/= 0 of
                                    true ->
                                        S60 =
                                            S59#s{npc =
                                                      S59#s.pc
                                                      band
                                                      18446744073709551615},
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
i366_cmpsq(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd64(V21, V19),
                {V24, V25} =
                    case F_adsize =/= 0 of
                        true ->
                            {S23, 2};
                        false ->
                            {S23, 3}
                    end,
                V26 = V25 * 32 + 7,
                V27 = rt_gpr(V26, V24),
                {V28, V29} =
                    case F_adsize =/= 0 of
                        true ->
                            {V24, 2};
                        false ->
                            {V24, 3}
                    end,
                V30 =
                    (V27 band (1 bsl (8 bsl V29) - 1) + 0)
                    band
                    18446744073709551615,
                {V31, S32} = rd64(V30, V28),
                V33 = V22 - V31 - 0,
                V34 = V33 band 18446744073709551615,
                S35 =
                    S32#s{rflags =
                              S32#s.rflags band 18446744073709551614
                              bor
                              (b2i(V33 < 0) band 1 bsl 0)},
                S36 =
                    S35#s{rflags =
                              S35#s.rflags band 18446744073709551599
                              bor
                              ((V22 bxor V31 bxor V34 bsr 4) band 1 bsl 4)},
                V37 = (V22 bxor V31) band (V22 bxor V34),
                S38 =
                    S36#s{rflags =
                              S36#s.rflags band 18446744073709549567
                              bor
                              ((V37 bsr 63) band 1 band 1 bsl 11)},
                S39 =
                    S38#s{rflags =
                              S38#s.rflags band 18446744073709551487
                              bor
                              ((V34 bsr 63) band 1 band 1 bsl 7)},
                S40 =
                    S39#s{rflags =
                              S39#s.rflags band 18446744073709551551
                              bor
                              (b2i(V34 =:= 0) band 1 bsl 6)},
                V41 = V34 band 255,
                V42 = V41 bxor (V41 bsr 4),
                V43 = V42 bxor (V42 bsr 2),
                V44 = V43 bxor (V43 bsr 1),
                S45 =
                    S40#s{rflags =
                              S40#s.rflags band 18446744073709551611
                              bor
                              (b2i(V44 band 1 =:= 0) band 1 bsl 2)},
                {V46, V47} =
                    case (S45#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S45, -8};
                        false ->
                            {S45, 8}
                    end,
                {V48, V49} =
                    case F_adsize =/= 0 of
                        true ->
                            {V46, 2};
                        false ->
                            {V46, 3}
                    end,
                V50 = V49 * 32 + 6,
                {V51, V52} =
                    case F_adsize =/= 0 of
                        true ->
                            {V48, 2};
                        false ->
                            {V48, 3}
                    end,
                V53 = V52 * 32 + 6,
                S54 = wt_gpr(V53, rt_gpr(V50, V48) + V47, V51),
                {V55, V56} =
                    case (S54#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S54, -8};
                        false ->
                            {S54, 8}
                    end,
                {V57, V58} =
                    case F_adsize =/= 0 of
                        true ->
                            {V55, 2};
                        false ->
                            {V55, 3}
                    end,
                V59 = V58 * 32 + 7,
                {V60, V61} =
                    case F_adsize =/= 0 of
                        true ->
                            {V57, 2};
                        false ->
                            {V57, 3}
                    end,
                V62 = V61 * 32 + 7,
                S63 = wt_gpr(V62, rt_gpr(V59, V57) + V56, V60),
                {V76} =
                    case F_rep =/= 0 of
                        true ->
                            {V64, V65} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S63, 2};
                                    false ->
                                        {S63, 3}
                                end,
                            V66 = V65 * 32 + 1,
                            {V67, V68} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V64, 2};
                                    false ->
                                        {V64, 3}
                                end,
                            V69 =
                                (rt_gpr(V66, V64) - 1)
                                band
                                (1 bsl (8 bsl V68) - 1),
                            {V70, V71} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V67, 2};
                                    false ->
                                        {V67, 3}
                                end,
                            V72 = V71 * 32 + 1,
                            S73 = wt_gpr(V72, V69, V70),
                            {V75} =
                                case
                                    V69 =/= 0
                                    andalso
                                    (S73#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S74 =
                                            S73#s{npc =
                                                      S73#s.pc
                                                      band
                                                      18446744073709551615},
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
i367_stosq(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V11 = V10 * 32 + 7,
                V12 = rt_gpr(V11, V9),
                {V13, V14} =
                    case F_adsize =/= 0 of
                        true ->
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V15 =
                    (V12 band (1 bsl (8 bsl V14) - 1) + 0)
                    band
                    18446744073709551615,
                V16 = V13#s.rax,
                S17 = wr64(V15, V16, V13),
                {V18, V19} =
                    case (S17#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S17, -8};
                        false ->
                            {S17, 8}
                    end,
                {V20, V21} =
                    case F_adsize =/= 0 of
                        true ->
                            {V18, 2};
                        false ->
                            {V18, 3}
                    end,
                V22 = V21 * 32 + 7,
                {V23, V24} =
                    case F_adsize =/= 0 of
                        true ->
                            {V20, 2};
                        false ->
                            {V20, 3}
                    end,
                V25 = V24 * 32 + 7,
                S26 = wt_gpr(V25, rt_gpr(V22, V20) + V19, V23),
                {V39} =
                    case F_rep =/= 0 of
                        true ->
                            {V27, V28} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S26, 2};
                                    false ->
                                        {S26, 3}
                                end,
                            V29 = V28 * 32 + 1,
                            {V30, V31} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V27, 2};
                                    false ->
                                        {V27, 3}
                                end,
                            V32 =
                                (rt_gpr(V29, V27) - 1)
                                band
                                (1 bsl (8 bsl V31) - 1),
                            {V33, V34} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V30, 2};
                                    false ->
                                        {V30, 3}
                                end,
                            V35 = V34 * 32 + 1,
                            S36 = wt_gpr(V35, V32, V33),
                            {V38} =
                                case V32 =/= 0 of
                                    true ->
                                        S37 =
                                            S36#s{npc =
                                                      S36#s.pc
                                                      band
                                                      18446744073709551615},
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
i368_lodsq(P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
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
                            {V9, 2};
                        false ->
                            {V9, 3}
                    end,
                V13 = V12 * 32 + 6,
                V14 = rt_gpr(V13, V11),
                {V15, V16} =
                    case F_adsize =/= 0 of
                        true ->
                            {V11, 2};
                        false ->
                            {V11, 3}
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
                V21 =
                    (V14 band (1 bsl (8 bsl V16) - 1) + V20)
                    band
                    18446744073709551615,
                {V22, S23} = rd64(V21, V19),
                S24 = S23#s{rax = V22 band 18446744073709551615},
                {V25, V26} =
                    case (S24#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S24, -8};
                        false ->
                            {S24, 8}
                    end,
                {V27, V28} =
                    case F_adsize =/= 0 of
                        true ->
                            {V25, 2};
                        false ->
                            {V25, 3}
                    end,
                V29 = V28 * 32 + 6,
                {V30, V31} =
                    case F_adsize =/= 0 of
                        true ->
                            {V27, 2};
                        false ->
                            {V27, 3}
                    end,
                V32 = V31 * 32 + 6,
                S33 = wt_gpr(V32, rt_gpr(V29, V27) + V26, V30),
                {V46} =
                    case F_rep =/= 0 of
                        true ->
                            {V34, V35} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S33, 2};
                                    false ->
                                        {S33, 3}
                                end,
                            V36 = V35 * 32 + 1,
                            {V37, V38} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V34, 2};
                                    false ->
                                        {V34, 3}
                                end,
                            V39 =
                                (rt_gpr(V36, V34) - 1)
                                band
                                (1 bsl (8 bsl V38) - 1),
                            {V40, V41} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V37, 2};
                                    false ->
                                        {V37, 3}
                                end,
                            V42 = V41 * 32 + 1,
                            S43 = wt_gpr(V42, V39, V40),
                            {V45} =
                                case V39 =/= 0 of
                                    true ->
                                        S44 =
                                            S43#s{npc =
                                                      S43#s.pc
                                                      band
                                                      18446744073709551615},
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
i369_scasq(P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
                F_rex_x, F_rex_b},
           NPC, S0) ->
    S = S0#s{npc = NPC},
    {V7, V8} =
        case F_rep =/= 0 of
            true ->
                {V4, V5} =
                    case F_adsize =/= 0 of
                        true ->
                            {S, 2};
                        false ->
                            {S, 3}
                    end,
                V6 = V5 * 32 + 1,
                {V4, b2i(rt_gpr(V6, V4) =:= 0)};
            false ->
                {S, 0}
        end,
    {V54} =
        case not (b2i(V8 =/= 0) =/= 0) of
            true ->
                V9 = V7#s.rax,
                {V10, V11} =
                    case F_adsize =/= 0 of
                        true ->
                            {V7, 2};
                        false ->
                            {V7, 3}
                    end,
                V12 = V11 * 32 + 7,
                V13 = rt_gpr(V12, V10),
                {V14, V15} =
                    case F_adsize =/= 0 of
                        true ->
                            {V10, 2};
                        false ->
                            {V10, 3}
                    end,
                V16 =
                    (V13 band (1 bsl (8 bsl V15) - 1) + 0)
                    band
                    18446744073709551615,
                {V17, S18} = rd64(V16, V14),
                V19 = V9 - V17 - 0,
                V20 = V19 band 18446744073709551615,
                S21 =
                    S18#s{rflags =
                              S18#s.rflags band 18446744073709551614
                              bor
                              (b2i(V19 < 0) band 1 bsl 0)},
                S22 =
                    S21#s{rflags =
                              S21#s.rflags band 18446744073709551599
                              bor
                              ((V9 bxor V17 bxor V20 bsr 4) band 1 bsl 4)},
                V23 = (V9 bxor V17) band (V9 bxor V20),
                S24 =
                    S22#s{rflags =
                              S22#s.rflags band 18446744073709549567
                              bor
                              ((V23 bsr 63) band 1 band 1 bsl 11)},
                S25 =
                    S24#s{rflags =
                              S24#s.rflags band 18446744073709551487
                              bor
                              ((V20 bsr 63) band 1 band 1 bsl 7)},
                S26 =
                    S25#s{rflags =
                              S25#s.rflags band 18446744073709551551
                              bor
                              (b2i(V20 =:= 0) band 1 bsl 6)},
                V27 = V20 band 255,
                V28 = V27 bxor (V27 bsr 4),
                V29 = V28 bxor (V28 bsr 2),
                V30 = V29 bxor (V29 bsr 1),
                S31 =
                    S26#s{rflags =
                              S26#s.rflags band 18446744073709551611
                              bor
                              (b2i(V30 band 1 =:= 0) band 1 bsl 2)},
                {V32, V33} =
                    case (S31#s.rflags bsr 10) band 1 =/= 0 of
                        true ->
                            {S31, -8};
                        false ->
                            {S31, 8}
                    end,
                {V34, V35} =
                    case F_adsize =/= 0 of
                        true ->
                            {V32, 2};
                        false ->
                            {V32, 3}
                    end,
                V36 = V35 * 32 + 7,
                {V37, V38} =
                    case F_adsize =/= 0 of
                        true ->
                            {V34, 2};
                        false ->
                            {V34, 3}
                    end,
                V39 = V38 * 32 + 7,
                S40 = wt_gpr(V39, rt_gpr(V36, V34) + V33, V37),
                {V53} =
                    case F_rep =/= 0 of
                        true ->
                            {V41, V42} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {S40, 2};
                                    false ->
                                        {S40, 3}
                                end,
                            V43 = V42 * 32 + 1,
                            {V44, V45} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V41, 2};
                                    false ->
                                        {V41, 3}
                                end,
                            V46 =
                                (rt_gpr(V43, V41) - 1)
                                band
                                (1 bsl (8 bsl V45) - 1),
                            {V47, V48} =
                                case F_adsize =/= 0 of
                                    true ->
                                        {V44, 2};
                                    false ->
                                        {V44, 3}
                                end,
                            V49 = V48 * 32 + 1,
                            S50 = wt_gpr(V49, V46, V47),
                            {V52} =
                                case
                                    V46 =/= 0
                                    andalso
                                    (S50#s.rflags bsr 6) band 1 =:= F_rep - 1
                                of
                                    true ->
                                        S51 =
                                            S50#s{npc =
                                                      S50#s.pc
                                                      band
                                                      18446744073709551615},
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
i370_jrcxz(F_d, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    V1 = (NPC + F_d) band 18446744073709551615,
    {V3} =
        case S#s.rcx =:= 0 of
            true ->
                S2 = S#s{npc = V1 band 18446744073709551615},
                {S2};
            false ->
                {S}
        end,
    {ok, V3}.
i371_syscall(P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, NPC, S0) ->
    S = S0#s{npc = NPC},
    trap(256),
    {ok, S}.
pfx(<<100:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 5));
pfx(<<101:8,R/binary>>, P) when element(1, P) =:= 0 ->
    pfx(R, setelement(1, P, 6));
pfx(<<38:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 1));
pfx(<<46:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 2));
pfx(<<54:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 3));
pfx(<<62:8,R/binary>>, P) when element(2, P) =:= 0 ->
    pfx(R, setelement(2, P, 4));
pfx(<<103:8,R/binary>>, P) when element(3, P) =:= 0 ->
    pfx(R, setelement(3, P, 1));
pfx(<<102:8,R/binary>>, P) when element(4, P) =:= 0 ->
    pfx(R, setelement(4, P, 1));
pfx(<<242:8,R/binary>>, P) when element(5, P) =:= 0 ->
    pfx(R, setelement(5, P, 1));
pfx(<<243:8,R/binary>>, P) when element(5, P) =:= 0 ->
    pfx(R, setelement(5, P, 2));
pfx(<<240:8,R/binary>>, P) when element(6, P) =:= 0 ->
    pfx(R, setelement(6, P, 1));
pfx(<<4:4,F_rex_w:1,F_rex_r:1,F_rex_x:1,F_rex_b:1,R/binary>>, P)
    when element(7, P) =:= 0 ->
    {setelement(11,
                setelement(10,
                           setelement(9,
                                      setelement(8,
                                                 setelement(7, P, 1),
                                                 F_rex_w),
                                      F_rex_r),
                           F_rex_x),
                F_rex_b),
     R};
pfx(R, P) ->
    {P, R}.
dec_immsv(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
               F_rex_b},
          <<F_d:16/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immsv(P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          <<F_d:32/signed-little,R1/binary>>)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0) ->
    {{F_d}, R1};
dec_immsv(_, _) ->
    error.
dec_immv(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         <<F_d:16/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immv(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         <<F_d:32/little,R1/binary>>) ->
    {{F_d}, R1};
dec_immv(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b},
         <<F_d:32/signed-little,R1/binary>>) ->
    {{F_d}, R1};
dec_immv(_, _) ->
    error.
dec_memory(0, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/binary>>) ->
    case dec_sib(0, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, R2} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(1, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/binary>>) ->
    case dec_sib(1, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, <<F_d:8/signed,R2/binary>>} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(2, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/binary>>) ->
    case dec_sib(2, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, <<F_d:32/signed-little,R2/binary>>} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(0, 5,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_d:32/signed-little,R1/binary>>) ->
    {{F_d}, R1};
dec_memory(0, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           R1)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {{}, R1};
dec_memory(1, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_d:8/signed,R1/binary>>)
    when F_rm =/= 4 ->
    {{F_d}, R1};
dec_memory(2, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_d:32/signed-little,R1/binary>>)
    when F_rm =/= 4 ->
    {{F_d}, R1};
dec_memory(_, _, _, _) ->
    error.
dec_mm(F_mod, F_r, F_rm,
       P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_mm(_, _, _, _, _) ->
    error.
dec_moffs(P = {F_seg, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0},
          <<F_d:32/little,R1/binary>>) ->
    {{F_d}, R1};
dec_moffs(P = {F_seg, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
          <<F_d:64/little,R1/binary>>) ->
    {{F_d}, R1};
dec_moffs(_, _) ->
    error.
dec_rmb(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rmb(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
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
dec_rmd(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rmd(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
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
dec_rmd(_, _, _, _, _) ->
    error.
dec_rmn(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rmn(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmn(_, _, _, _, _) ->
    error.
dec_rms(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rms(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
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
dec_rmsv(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         R1) ->
    {{}, R1};
dec_rmsv(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmsv(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         R1)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0)
        andalso
        F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmsv(_, _, _, _, _) ->
    error.
dec_rmv(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rmv(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
             F_rex_x, F_rex_b},
        R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmv(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
             F_rex_x, F_rex_b},
        R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmv(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 1,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
    when F_mod =/= 3 ->
    case dec_memory(F_mod, F_rm, P, R1) of
        {F_a_ext, R2} ->
            {{F_a_ext}, R2};
        _ ->
            error
    end;
dec_rmv(_, _, _, _, _) ->
    error.
dec_rmw(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rmw(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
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
dec_sib(0, 0, 4, 5,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, 0, F_rex_b},
        <<F_d:32/signed-little,R1/binary>>) ->
    {{F_d}, R1};
dec_sib(0, F_ss, F_ix, 5,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        <<F_d:32/signed-little,R1/binary>>)
    when
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
    {{F_d}, R1};
dec_sib(F_mod, 0, 4, 4,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, 0, F_rex_b},
        R1) ->
    {{}, R1};
dec_sib(F_mod, F_ss, F_ix, F_bs,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        (((F_bs =/= 4
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5)
        andalso
        ((((F_mod =/= 0
            orelse
            F_bs =/= 5)
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0) ->
    {{}, R1};
dec_sib(_, _, _, _, _, _) ->
    error.
mr_immsv_value(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
                    F_rex_b},
               {F_d},
               S) ->
    V1 = sext(F_d, 64),
    {V1, S};
mr_immsv_value(P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w,
                    F_rex_r, F_rex_x, F_rex_b},
               {F_d},
               S)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0) ->
    V1 = sext(F_d, 64),
    {V1, S}.
mr_immv_value(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
                   F_rex_b},
              {F_d},
              S) ->
    V1 = sext(F_d, 64),
    {V1, S};
mr_immv_value(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
                   F_rex_b},
              {F_d},
              S) ->
    V1 = sext(F_d, 64),
    {V1, S};
mr_immv_value(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
                   F_rex_b},
              {F_d},
              S) ->
    V1 = sext(F_d, 64),
    {V1, S}.
mr_memory_b(0, 4,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {F_s_ss, F_s_ix, F_s_bs, F_s_ext},
            S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 4) band 255,
    {V3, V1};
mr_memory_b(1, 4,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
            S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 4) band 255,
    {V3, V1};
mr_memory_b(2, 4,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
            S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 4) band 255,
    {V3, V1};
mr_memory_b(0, 5,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {F_d},
            S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 5) band 255,
    {V3, V1};
mr_memory_b(0, F_rm,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {}, S)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
    {V3, V1};
mr_memory_b(1, F_rm,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {F_d},
            S)
    when F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
    {V3, V1};
mr_memory_b(2, F_rm,
            P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                 F_rex_w, F_rex_r, F_rex_x, F_rex_b},
            {F_d},
            S)
    when F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
    {V3, V1}.
mr_memory_ea(0, 4,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_s_ss, F_s_ix, F_s_bs, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_ea(0, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_memory_ea(1, 4,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_ea(1, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = (V1 + F_d) band 18446744073709551615,
    {V3, S2};
mr_memory_ea(2, 4,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_ea(2, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = (V1 + F_d) band 18446744073709551615,
    {V3, S2};
mr_memory_ea(0, 5,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_d},
             S) ->
    V1 = (S#s.npc + F_d) band 18446744073709551615,
    {V1, S};
mr_memory_ea(0, F_rm,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {}, S)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
    V4 = rt_gpr(V3, V1) band 18446744073709551615,
    {V4, V1};
mr_memory_ea(1, F_rm,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_d},
             S)
    when F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
    V4 = (rt_gpr(V3, V1) + F_d) band 18446744073709551615,
    {V4, V1};
mr_memory_ea(2, F_rm,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_d},
             S)
    when F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
    V4 = (rt_gpr(V3, V1) + F_d) band 18446744073709551615,
    {V4, V1}.
mr_memory_sg(0, 4,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_s_ss, F_s_ix, F_s_bs, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_sg(0, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_memory_sg(1, 4,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_sg(1, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_memory_sg(2, 4,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext},
             S) ->
    {V1, S2} = mr_sib_sg(2, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_memory_sg(0, 5,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
mr_memory_sg(0, F_rm,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {}, S)
    when
        F_rm =/= 5
        andalso
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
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
mr_memory_sg(1, F_rm,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_d},
             S)
    when F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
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
mr_memory_sg(2, F_rm,
             P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                  F_rex_w, F_rex_r, F_rex_x, F_rex_b},
             {F_d},
             S)
    when F_rm =/= 4 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_rm) band 255,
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
mr_mm_ea(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {F_a_ext},
         S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_mm_sg(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {F_a_ext},
         S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_moffs_ea(P = {F_seg, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S};
mr_moffs_ea(P = {F_seg, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, {F_d}, S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S}.
mr_rmb_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmb_n(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S) ->
    V1 = (F_rex * 16 + F_rex_b * 8 + F_rm) band 255,
    {V1, S}.
mr_rmb_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, S) ->
    V1 = (F_rex * 16 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmb_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd8(V11, V9),
    {V12, S13}.
mw_rmb_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, V, S) ->
    V1 = (F_rex * 16 + F_rex_b * 8 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmb_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr8(V11, V, V9),
    S12.
mr_rmb_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmd_n(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S) ->
    V1 = (64 + F_rex_b * 8 + F_rm) band 255,
    {V1, S}.
mr_rmd_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, S) ->
    V1 = (64 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmd_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd32(V11, V9),
    {V12, S13}.
mw_rmd_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, V, S) ->
    V1 = (64 + F_rex_b * 8 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmd_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr32(V11, V, V9),
    S12.
mr_rmn_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmn_n(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S) ->
    V1 = (96 + F_rex_b * 8 + F_rm) band 255,
    {V1, S}.
mr_rmn_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, S) ->
    V1 = (96 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmn_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd64(V11, V9),
    {V12, S13}.
mw_rmn_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, V, S) ->
    V1 = (96 + F_rex_b * 8 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmn_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr64(V11, V, V9),
    S12.
mr_rmn_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rms_n(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    {V5, V3}.
mr_rms_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V5, V3), V3};
mr_rms_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V12, S13}.
mw_rms_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, V, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    S6 = wt_gpr(V5, V, V3),
    S6;
mw_rms_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr16(V11, V, V9),
    S12.
mr_rmsv_ea(F_mod, F_r, F_rm,
           P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           {F_a_ext},
           S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_rmsv_ea(F_mod, F_r, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           {F_a_ext},
           S)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0)
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmsv_n(3, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    {V5, V3}.
mr_rmsv_operand(3, F_r, F_rm,
                P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                     F_rex_w, F_rex_r, F_rex_x, F_rex_b},
                {}, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V5, V3), V3};
mr_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0,
                     F_rex_r, F_rex_x, F_rex_b},
                {F_a_ext},
                S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V12, S13};
mr_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                     F_rex_w, F_rex_r, F_rex_x, F_rex_b},
                {F_a_ext},
                S)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0)
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd64(V11, V9),
    {V12, S13}.
mw_rmsv_operand(3, F_r, F_rm,
                P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                     F_rex_w, F_rex_r, F_rex_x, F_rex_b},
                {}, V, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 3}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    S6 = wt_gpr(V5, V, V3),
    S6;
mw_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0,
                     F_rex_r, F_rex_x, F_rex_b},
                {F_a_ext},
                V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr16(V11, V, V9),
    S12;
mw_rmsv_operand(F_mod, F_r, F_rm,
                P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                     F_rex_w, F_rex_r, F_rex_x, F_rex_b},
                {F_a_ext},
                V, S)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0)
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr64(V11, V, V9),
    S12.
mr_rmsv_sg(F_mod, F_r, F_rm,
           P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
                F_rex_x, F_rex_b},
           {F_a_ext},
           S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_rmsv_sg(F_mod, F_r, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           {F_a_ext},
           S)
    when
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0)
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmv_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_rmv_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2};
mr_rmv_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 1,
               F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmv_n(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    {V5, V3}.
mr_rmv_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V5, V3), V3};
mr_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0,
                    F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V12, S13};
mr_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0,
                    F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd32(V11, V9),
    {V12, S13};
mr_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    1, F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd64(V11, V9),
    {V12, S13}.
mw_rmv_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, V, S) ->
    {V3, V4} =
        case F_rex_w =/= 0 of
            true ->
                {S, 3};
            false ->
                {V1, V2} =
                    case F_opsize =/= 0 of
                        true ->
                            {S, 1};
                        false ->
                            {S, 2}
                    end,
                {V1, V2}
        end,
    V5 = (V4 * 32 + F_rex_b * 8 + F_rm) band 255,
    S6 = wt_gpr(V5, V, V3),
    S6;
mw_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0,
                    F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr16(V11, V, V9),
    S12;
mw_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0,
                    F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr32(V11, V, V9),
    S12;
mw_rmv_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    1, F_rex_r, F_rex_x, F_rex_b},
               {F_a_ext},
               V, S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    {V3, S4} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S2),
    {V5, V6} =
        case F_adsize =/= 0 of
            true ->
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr64(V11, V, V9),
    S12.
mr_rmv_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_rmv_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2};
mr_rmv_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 1,
               F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_rmw_ea(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_ea(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 18446744073709551615,
    {V3, S2}.
mr_rmw_n(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S) ->
    V1 = (32 + F_rex_b * 8 + F_rm) band 255,
    {V1, S}.
mr_rmw_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, S) ->
    V1 = (32 + F_rex_b * 8 + F_rm) band 255,
    {rt_gpr(V1, S), S};
mr_rmw_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    {V12, S13} = rd16(V11, V9),
    {V12, S13}.
mw_rmw_operand(3, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
               {}, V, S) ->
    V1 = (32 + F_rex_b * 8 + F_rm) band 255,
    S2 = wt_gpr(V1, V, S),
    S2;
mw_rmw_operand(F_mod, F_r, F_rm,
               P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                    F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
                {S4, 2};
            false ->
                {S4, 3}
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
    V11 = (V3 band (1 bsl (8 bsl V6) - 1) + V10) band 18446744073709551615,
    S12 = wr16(V11, V, V9),
    S12.
mr_rmw_sg(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext},
          S)
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {V1, S2} = mr_memory_sg(F_mod, F_rm, P, F_a_ext, S),
    V3 = V1 band 255,
    {V3, S2}.
mr_sib_b(0, 0, 4, 5,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, 0, F_rex_b},
         {F_d},
         S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 5) band 255,
    {V3, V1};
mr_sib_b(0, F_ss, F_ix, 5,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {F_d},
         S)
    when
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 5) band 255,
    {V3, V1};
mr_sib_b(F_mod, 0, 4, 4,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, 0, F_rex_b},
         {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 4) band 255,
    {V3, V1};
mr_sib_b(F_mod, F_ss, F_ix, F_bs,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        (((F_bs =/= 4
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5)
        andalso
        ((((F_mod =/= 0
            orelse
            F_bs =/= 5)
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_bs) band 255,
    {V3, V1}.
mr_sib_ea(0, 0, 4, 5,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, 0, F_rex_b},
          {F_d},
          S) ->
    V1 = F_d band 18446744073709551615,
    {V1, S};
mr_sib_ea(0, F_ss, F_ix, 5,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_d},
          S)
    when
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_x * 8 + F_ix) band 255,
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
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, 0, F_rex_b},
          {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 4) band 255,
    V4 = rt_gpr(V3, V1) band 18446744073709551615,
    {V4, V1};
mr_sib_ea(F_mod, F_ss, F_ix, F_bs,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        (((F_bs =/= 4
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5)
        andalso
        ((((F_mod =/= 0
            orelse
            F_bs =/= 5)
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_x * 8 + F_ix) band 255,
    {V4, V5} =
        case F_adsize =/= 0 of
            true ->
                {V1, 2};
            false ->
                {V1, 3}
        end,
    V6 = (V5 * 32 + F_rex_b * 8 + F_bs) band 255,
    {V7, V8} =
        case V3 rem 32 =:= 4 of
            true ->
                {V4, 0};
            false ->
                {V4, rt_gpr(V3, V4) bsl F_ss}
        end,
    V9 = (rt_gpr(V6, V4) + V8) band 18446744073709551615,
    {V9, V7}.
mr_sib_n(0, 0, 4, 5,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, 0, F_rex_b},
         {F_d},
         S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + 0 + 4) band 255,
    {V3, V1};
mr_sib_n(0, F_ss, F_ix, 5,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {F_d},
         S)
    when
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_x * 8 + F_ix) band 255,
    {V3, V1};
mr_sib_n(F_mod, 0, 4, 4,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, 0, F_rex_b},
         {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + 0 + 4) band 255,
    {V3, V1};
mr_sib_n(F_mod, F_ss, F_ix, F_bs,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        (((F_bs =/= 4
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5)
        andalso
        ((((F_mod =/= 0
            orelse
            F_bs =/= 5)
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_x * 8 + F_ix) band 255,
    {V3, V1}.
mr_sib_sg(0, 0, 4, 5,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, 0, F_rex_b},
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
mr_sib_sg(0, F_ss, F_ix, 5,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_d},
          S)
    when
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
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
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, 0, F_rex_b},
          {}, S) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + 4) band 255,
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
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}, S)
    when
        (F_bs =/= 5
         orelse
         F_mod =/= 0)
        andalso
        (((F_bs =/= 4
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0)
        andalso
        (F_mod =/= 0
         orelse
         F_bs =/= 5)
        andalso
        ((((F_mod =/= 0
            orelse
            F_bs =/= 5)
           orelse
           F_ix =/= 4)
          orelse
          F_ss =/= 0)
         orelse
         F_rex_x =/= 0) ->
    {V1, V2} =
        case F_adsize =/= 0 of
            true ->
                {S, 2};
            false ->
                {S, 3}
        end,
    V3 = (V2 * 32 + F_rex_b * 8 + F_bs) band 255,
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
