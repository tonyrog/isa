%%% Generated from the x86_64 description by isa_dis_generate. Do not edit
-module(x86_64_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
decode(Bin) ->
    {P, R} = pfx(Bin, {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}),
    case dec(R, P) of
        {Name, Args, Rest} ->
            {term(Name, Args, pairs(P)), Rest};
        error ->
            alone(Bin)
    end.
term(Name, [], []) ->
    {Name, []};
term(Name, [A], []) ->
    {Name, A};
term(Name, As, []) ->
    {Name, As};
term(Name, As, P) ->
    {Name, [{prefix, P} | As]}.
pairs({F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
       F_rex_r, F_rex_x, F_rex_b}) ->
    [ 
     FV ||
         {_, V} = FV <-
             [{seg, F_seg},
              {hint, F_hint},
              {adsize, F_adsize},
              {opsize, F_opsize},
              {rep, F_rep},
              {lock, F_lock},
              {rex, F_rex},
              {rex_w, F_rex_w},
              {rex_r, F_rex_r},
              {rex_x, F_rex_x},
              {rex_b, F_rex_b}],
         V =/= 0
    ].
alone(<<100:8,R/binary>>) ->
    {{fs, []}, R};
alone(<<101:8,R/binary>>) ->
    {{gs, []}, R};
alone(<<38:8,R/binary>>) ->
    {{es, []}, R};
alone(<<46:8,R/binary>>) ->
    {{cs, []}, R};
alone(<<54:8,R/binary>>) ->
    {{ss, []}, R};
alone(<<62:8,R/binary>>) ->
    {{ds, []}, R};
alone(<<103:8,R/binary>>) ->
    {{addr32, []}, R};
alone(<<102:8,R/binary>>) ->
    {{data16, []}, R};
alone(<<242:8,R/binary>>) ->
    {{repnz, []}, R};
alone(<<243:8,R/binary>>) ->
    {{rep, []}, R};
alone(<<240:8,R/binary>>) ->
    {{lock, []}, R};
alone(<<4:4,F_rex_w:1,F_rex_r:1,F_rex_x:1,F_rex_b:1,R/binary>>) ->
    {{rex,
      [{rex_w, F_rex_w}, {rex_r, F_rex_r}, {rex_x, F_rex_x}, {rex_b, F_rex_b}]},
     R};
alone(Bin) ->
    {error, {unknown_opcode, Bin}}.
dec(<<136:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<137:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<138:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<139:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<140:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_r < 6 ->
    case dec_rms(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<142:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when
        F_m_r < 6
        andalso
        F_m_r =/= 1 ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{sreg, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<22:5,F_r:3,F_i:8,R1/bitstring>>,
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b}) ->
    {mov, [{gpr, F_r}, {i, F_i}], R1};
dec(<<23:5,F_r:3,R1/bitstring>>,
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {mov, [{gpr, F_r}, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec(<<198:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {mov, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(<<199:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {mov,
                     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec(<<144:8,R1/bitstring>>,
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x, 0}) ->
    {nop, [], R1};
dec(<<18:5,F_r:3,R1/bitstring>>,
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_r =/= 0
        orelse
        F_rex_b =:= 1 ->
    {xchg, [{gpr, F_r}], R1};
dec(<<134:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<135:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<141:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lea, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<215:8,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {xlatb, [], R1};
dec(<<10:5,F_r:3,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {push, [{gpr, F_r}], R1};
dec(<<11:5,F_r:3,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {pop, [{gpr, F_r}], R1};
dec(<<255:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmsv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {push, [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<143:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmsv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pop, [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<104:8,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    case dec_immsv(P, R1) of
        {F_i_ext, R2} ->
            {push, [{immsv, F_i_ext}], R2};
        _ ->
            error
    end;
dec(<<106:8,F_i:8/signed,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {push, [{i, F_i}], R1};
dec(<<156:8,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {pushf, [], R1};
dec(<<157:8,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {popf, [], R1};
dec(<<200:8,F_n:16/little,F_level:8,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {enter, [{n, F_n}, {level, F_level}], R1};
dec(<<201:8,R1/bitstring>>,
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    {leave, [], R1};
dec(<<131:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {add, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(<<131:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {'or', [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(<<131:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {adc, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(<<131:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {sbb, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(R, P) ->
    dec_2(R, P).
dec_2(<<131:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {'and', [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {sub, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {'xor', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {cmp, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(R, P) ->
    dec_3(R, P).
dec_3(<<0:2,2:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,6:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,7:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,0:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {add, [al, {i, F_i}], R1};
dec_3(<<0:2,1:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {'or', [al, {i, F_i}], R1};
dec_3(<<0:2,2:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {adc, [al, {i, F_i}], R1};
dec_3(<<0:2,3:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {sbb, [al, {i, F_i}], R1};
dec_3(<<0:2,4:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {'and', [al, {i, F_i}], R1};
dec_3(<<0:2,5:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {sub, [al, {i, F_i}], R1};
dec_3(<<0:2,6:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {'xor', [al, {i, F_i}], R1};
dec_3(<<0:2,7:3,4:3,F_i:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {cmp, [al, {i, F_i}], R1};
dec_3(<<0:2,0:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {add, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'or', [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {adc, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {sbb, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'and', [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {sub, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,6:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'xor', [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,7:3,5:3,R1/bitstring>>,
      P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {cmp, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {add, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {'or', [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {adc, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sbb, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {'and', [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sub, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {'xor', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(<<128:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {cmp, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_3(R, P) ->
    dec_4(R, P).
dec_4(<<129:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {add,
                     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {'or',
                     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {adc,
                     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {sbb,
                     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {'and',
                     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {sub,
                     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {'xor',
                     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {cmp,
                     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<132:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {test, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<133:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {test, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<168:8,F_i:8,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {test, [al, {i, F_i}], R1};
dec_4(<<169:8,R1/bitstring>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {test, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {inc, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {dec, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {inc, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {dec, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {test, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'not', [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {neg, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mul, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'div', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {idiv, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {test,
                     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'not', [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {neg, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mul, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'div', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<247:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {idiv, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(R, P) ->
    dec_5(R, P).
dec_5(<<105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            case dec_immv(P, R2) of
                {F_i_ext, R3} ->
                    {imul,
                     [{gpr, F_m_r},
                      {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
                      {immv, F_i_ext}],
                     R3};
                _ ->
                    error
            end;
        _ ->
            error
    end;
dec_5(<<107:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {imul,
             [{gpr, F_m_r},
              {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<211:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(R, P) ->
    dec_6(R, P).
dec_6(<<192:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<152:8,R1/bitstring>>,
      P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {cbw, [], R1};
dec_6(<<153:8,R1/bitstring>>,
      P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {cwd, [], R1};
dec_6(<<164:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {movsb, [], R1};
dec_6(<<165:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b}) ->
    {movsw, [], R1};
dec_6(<<166:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {cmpsb, [], R1};
dec_6(<<167:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b}) ->
    {cmpsw, [], R1};
dec_6(<<170:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {stosb, [], R1};
dec_6(<<171:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b}) ->
    {stosw, [], R1};
dec_6(<<172:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {lodsb, [], R1};
dec_6(<<173:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b}) ->
    {lodsw, [], R1};
dec_6(<<174:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {scasb, [], R1};
dec_6(<<175:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b}) ->
    {scasw, [], R1};
dec_6(<<108:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {insb, [], R1};
dec_6(<<109:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b}) ->
    {insw, [], R1};
dec_6(<<110:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {outsb, [], R1};
dec_6(<<111:8,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b}) ->
    {outsw, [], R1};
dec_6(R, P) ->
    dec_7(R, P).
dec_7(<<7:4,0:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jo, [{rel8, F_d}], R1};
dec_7(<<7:4,1:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jno, [{rel8, F_d}], R1};
dec_7(<<7:4,2:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jb, [{rel8, F_d}], R1};
dec_7(<<7:4,3:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jae, [{rel8, F_d}], R1};
dec_7(<<7:4,4:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {je, [{rel8, F_d}], R1};
dec_7(<<7:4,5:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jne, [{rel8, F_d}], R1};
dec_7(<<7:4,6:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jbe, [{rel8, F_d}], R1};
dec_7(<<7:4,7:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {ja, [{rel8, F_d}], R1};
dec_7(<<7:4,8:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {js, [{rel8, F_d}], R1};
dec_7(<<7:4,9:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jns, [{rel8, F_d}], R1};
dec_7(<<7:4,10:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jp, [{rel8, F_d}], R1};
dec_7(<<7:4,11:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jnp, [{rel8, F_d}], R1};
dec_7(<<7:4,12:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jl, [{rel8, F_d}], R1};
dec_7(<<7:4,13:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jge, [{rel8, F_d}], R1};
dec_7(<<7:4,14:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jle, [{rel8, F_d}], R1};
dec_7(<<7:4,15:4,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jg, [{rel8, F_d}], R1};
dec_7(<<235:8,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jmp, [{rel8, F_d}], R1};
dec_7(<<255:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmn(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {call, [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_7(<<255:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmn(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {jmp, [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_7(<<195:8,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {ret, [], R1};
dec_7(<<194:8,F_n:16/little,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {ret, [{n, F_n}], R1};
dec_7(<<224:8,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {loopne, [{rel8, F_d}], R1};
dec_7(<<225:8,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {loope, [{rel8, F_d}], R1};
dec_7(<<226:8,F_d:8/signed,R1/bitstring>>,
      P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {loop, [{rel8, F_d}], R1};
dec_7(<<204:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {int3, [], R1};
dec_7(<<205:8,F_n:8,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {int, [{n, F_n}], R1};
dec_7(<<228:8,F_n:8,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {in, [al, {n, F_n}], R1};
dec_7(<<229:8,F_n:8,R1/bitstring>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {in, [{n, F_n}], R1};
dec_7(<<230:8,F_n:8,R1/bitstring>>,
      P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {out, [{n, F_n}, al], R1};
dec_7(<<231:8,F_n:8,R1/bitstring>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {out, [{n, F_n}], R1};
dec_7(R, P) ->
    dec_8(R, P).
dec_8(<<236:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {in, [al, dx], R1};
dec_8(<<237:8,R1/bitstring>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {in, [dx], R1};
dec_8(<<238:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {out, [dx, al], R1};
dec_8(<<239:8,R1/bitstring>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {out, [dx], R1};
dec_8(<<158:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {sahf, [], R1};
dec_8(<<159:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {lahf, [], R1};
dec_8(<<245:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {cmc, [], R1};
dec_8(<<248:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {clc, [], R1};
dec_8(<<249:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {stc, [], R1};
dec_8(<<250:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {cli, [], R1};
dec_8(<<251:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {sti, [], R1};
dec_8(<<252:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {cld, [], R1};
dec_8(<<253:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {std, [], R1};
dec_8(<<155:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {fwait, [], R1};
dec_8(<<244:8,R1/bitstring>>, P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {hlt, [], R1};
dec_8(<<15:8,182:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movzx,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,183:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movzx,
             [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,190:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsx,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,191:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsx,
             [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,0:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovo,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,1:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovno,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,2:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovb,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,3:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovae,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,4:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmove,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,5:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovne,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,6:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovbe,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,7:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmova,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,8:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovs,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,9:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovns,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<15:8,4:4,10:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(R, P) ->
    dec_9(R, P).
dec_9(<<15:8,4:4,11:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovnp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,12:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovl,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,13:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovge,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,14:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovle,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,15:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovg,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,0:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {seto, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,1:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setno, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,2:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setb, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,3:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setae, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,4:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sete, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,5:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setne, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,6:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setbe, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,7:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {seta, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,8:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sets, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,9:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setns, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,10:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setp, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,11:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setnp, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,12:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setl, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,13:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setge, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,14:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setle, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,15:4,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
           F_rex_b}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setg, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,25:5,F_r:3,R1/bitstring>>,
      P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b})
    when
        F_rex_w =/= 0
        orelse
        F_rex_w =:= 0
        andalso
        F_opsize =:= 0 ->
    {bswap, [{gpr, F_r}], R1};
dec_9(<<15:8,176:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmpxchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,177:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmpxchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,192:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
           F_rex_x, F_rex_b}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xadd, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,193:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
           F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xadd, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,199:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 0, F_rex_r,
           F_rex_x, F_rex_b})
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmpxchg8b, [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lss, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lss, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
           F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lfs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(R, P) ->
    dec_10(R, P).
dec_10(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lfs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lgs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lgs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,160:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {push, [fs], R1};
dec_10(<<15:8,161:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {pop, [fs], R1};
dec_10(<<15:8,168:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {push, [gs], R1};
dec_10(<<15:8,169:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {pop, [gs], R1};
dec_10(<<152:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {cwde, [], R1};
dec_10(<<153:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {cdq, [], R1};
dec_10(<<15:8,175:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_10(<<15:8,164:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shld, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,165:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shld, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_10(<<15:8,172:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shrd, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,173:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shrd, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_10(<<15:8,5:3,0:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bt, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,5:3,1:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bts, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,5:3,2:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {btr, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,5:3,3:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {btc, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {bt, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {bts, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {btr, [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,186:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {btc, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,188:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bsf,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_10(<<15:8,189:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'bsr',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_10(<<165:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {movsd, [], R1};
dec_10(<<167:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {cmpsd, [], R1};
dec_10(<<171:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {stosd, [], R1};
dec_10(<<173:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {lodsd, [], R1};
dec_10(<<175:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {scasd, [], R1};
dec_10(<<109:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {insd, [], R1};
dec_10(R, P) ->
    dec_11(R, P).
dec_11(<<111:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {outsd, [], R1};
dec_11(<<15:8,8:4,0:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jo, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,1:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jno, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,2:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jb, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,3:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jae, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,4:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {je, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,5:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jne, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,6:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jbe, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,7:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {ja, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,8:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {js, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,9:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jns, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,10:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jp, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,11:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jnp, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,12:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jl, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,13:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jge, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,14:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jle, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,15:4,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jg, [{rel32, F_d}], R1};
dec_11(<<233:8,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jmp, [{rel32, F_d}], R1};
dec_11(<<232:8,F_d:32/signed-little,R1/bitstring>>,
       P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {call, [{rel32, F_d}], R1};
dec_11(<<227:8,F_d:8/signed,R1/bitstring>>,
       P = {0, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jecxz, [{rel8, F_d}], R1};
dec_11(<<255:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_mm(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {call, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<255:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_mm(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {jmp, [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<203:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {retf, [], R1};
dec_11(<<202:8,F_n:16/little,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {retf, [{n, F_n}], R1};
dec_11(<<207:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {iret, [], R1};
dec_11(<<15:8,31:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {nop, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<144:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    {pause, [], R1};
dec_11(<<15:8,30:8,250:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    {endbr64, [], R1};
dec_11(<<15:8,30:8,251:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    {endbr32, [], R1};
dec_11(<<15:8,11:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {ud2, [], R1};
dec_11(R, P) ->
    dec_12(R, P).
dec_12(<<15:8,0:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rms(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sldt, [{rms, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rms(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {str, [{rms, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lldt, [{rmw, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ltr, [{rmw, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {verr, [{rmw, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {verw, [{rmw, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_mm(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sgdt, [{mm, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sidt, [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_mm(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lgdt, [{mm, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_mm(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lidt, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_rms(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {smsw, [{rms, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmw(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lmsw, [{rmw, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,1:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_mm(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {invlpg, [{mm, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,6:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {clts, [], R1};
dec_12(<<15:8,8:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {invd, [], R1};
dec_12(<<15:8,9:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {wbinvd, [], R1};
dec_12(<<15:8,48:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {wrmsr, [], R1};
dec_12(<<15:8,49:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {rdtsc, [], R1};
dec_12(<<15:8,50:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {rdmsr, [], R1};
dec_12(<<15:8,51:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {rdpmc, [], R1};
dec_12(<<15:8,162:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {cpuid, [], R1};
dec_12(<<15:8,32:8,3:2,F_c:3,F_r:3,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b})
    when
        (((F_rex_r * 8 + F_c =:= 0
           orelse
           F_rex_r * 8 + F_c =:= 2)
          orelse
          F_rex_r * 8 + F_c =:= 3)
         orelse
         F_rex_r * 8 + F_c =:= 4)
        orelse
        F_rex_r * 8 + F_c =:= 8 ->
    {mov, [{gpr, F_r}, {cr, F_c}], R1};
dec_12(<<15:8,34:8,3:2,F_c:3,F_r:3,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b})
    when
        (((F_rex_r * 8 + F_c =:= 0
           orelse
           F_rex_r * 8 + F_c =:= 2)
          orelse
          F_rex_r * 8 + F_c =:= 3)
         orelse
         F_rex_r * 8 + F_c =:= 4)
        orelse
        F_rex_r * 8 + F_c =:= 8 ->
    {mov, [{cr, F_c}, {gpr, F_r}], R1};
dec_12(<<15:8,33:8,3:2,F_c:3,F_r:3,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x, F_rex_b}) ->
    {mov, [{gpr, F_r}, {dr, F_c}], R1};
dec_12(<<15:8,35:8,3:2,F_c:3,F_r:3,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x, F_rex_b}) ->
    {mov, [{dr, F_c}, {gpr, F_r}], R1};
dec_12(<<15:8,16:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128u(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movups,
             [{xmm, F_m_r}, {xm128u, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<15:8,17:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128u(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movups, [{xm128u, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,40:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movaps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<15:8,41:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movaps, [{xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,43:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movntps, [{xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(R, P) ->
    dec_13(R, P).
dec_13(<<15:8,16:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128u(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movupd,
             [{xmm, F_m_r}, {xm128u, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,17:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128u(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movupd, [{xm128u, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,40:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movapd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,41:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movapd, [{xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,43:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movntpd, [{xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,16:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,17:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movss, [{xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,16:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,17:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsd, [{xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,18:8,3:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(3, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movhlps, [{xmm, F_m_r}, {xm64, {3, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,22:8,3:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(3, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movlhps, [{xmm, F_m_r}, {xm64, {3, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,18:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movlps,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,19:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movlps, [{xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,22:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movhps,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,23:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movhps, [{xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,18:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movlpd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,19:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movlpd, [{xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,22:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movhpd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,23:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movhpd, [{xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,110:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movd,
             [{xmm, F_m_r}, {rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,126:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movd, [{rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,110:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movq,
             [{xmm, F_m_r}, {rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,126:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movq, [{rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,126:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movq,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,214:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movq, [{xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,111:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movdqa,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,127:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movdqa, [{xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,111:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128u(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movdqu,
             [{xmm, F_m_r}, {xm128u, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<15:8,127:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128u(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movdqu, [{xm128u, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,231:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movntdq, [{xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(R, P) ->
    dec_14(R, P).
dec_14(<<15:8,195:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b})
    when F_m_mod =/= 3 ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movnti, [{rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_14(<<15:8,80:8,3:2,F_r:3,F_rm:3,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {movmskps, [{gpr, F_r}, {xmm, F_rm}], R1};
dec_14(<<15:8,80:8,3:2,F_r:3,F_rm:3,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {movmskpd, [{gpr, F_r}, {xmm, F_rm}], R1};
dec_14(<<15:8,215:8,3:2,F_r:3,F_rm:3,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {pmovmskb, [{gpr, F_r}, {xmm, F_rm}], R1};
dec_14(<<15:8,247:8,3:2,F_r:3,F_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {maskmovdqu, [{xmm, F_r}, {xmm, F_rm}], R1};
dec_14(<<15:8,196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmdw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {pinsrw,
             [{xmm, F_m_r},
              {rmdw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,197:8,3:2,F_r:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {pextrw, [{gpr, F_r}, {xmm, F_rm}, {i, F_i}], R1};
dec_14(<<15:8,88:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {addps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,88:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {addpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,88:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {addss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,88:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {addsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,89:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mulps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,89:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mulpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,89:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mulss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,89:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mulsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,92:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {subps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,92:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {subpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,92:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {subss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,92:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {subsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,93:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {minps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,93:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {minpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,93:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {minss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,93:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {minsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,94:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {divps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,94:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {divpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,94:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {divss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,94:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {divsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,95:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {maxps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,95:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {maxpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(<<15:8,95:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {maxss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_14(R, P) ->
    dec_15(R, P).
dec_15(<<15:8,95:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {maxsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,81:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sqrtps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,194:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {cmpps,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,81:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sqrtpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,194:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {cmppd,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,81:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sqrtss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,194:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {cmpss,
             [{xmm, F_m_r},
              {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,81:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sqrtsd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,194:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {cmpsd,
             [{xmm, F_m_r},
              {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,82:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rsqrtps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,83:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcpps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,82:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rsqrtss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,83:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcpss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,84:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {andps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,84:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {andpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,85:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {andnps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,85:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {andnpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,86:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {orps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,86:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {orpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,87:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xorps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,87:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xorpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,46:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ucomiss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,46:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ucomisd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,47:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {comiss,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,47:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {comisd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,42:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtsi2ss,
             [{xmm, F_m_r}, {rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,44:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvttss2si,
             [{gpr, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,45:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtss2si,
             [{gpr, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,42:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmy(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtsi2sd,
             [{xmm, F_m_r}, {rmy, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(<<15:8,44:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvttsd2si,
             [{gpr, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_15(R, P) ->
    dec_16(R, P).
dec_16(<<15:8,45:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtsd2si,
             [{gpr, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,90:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtps2pd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,90:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtpd2ps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,90:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm32(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtss2sd,
             [{xmm, F_m_r}, {xm32, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,90:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtsd2ss,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,91:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtdq2ps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,91:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtps2dq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,91:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvttps2dq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,230:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvttpd2dq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,230:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtpd2dq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,230:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm64(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cvtdq2pd,
             [{xmm, F_m_r}, {xm64, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,20:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {unpcklps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,20:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {unpcklpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,21:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {unpckhps,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,21:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {unpckhpd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,96:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpcklbw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,97:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpcklwd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpckldq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,108:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpcklqdq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,104:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpckhbw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpckhwd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,106:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpckhdq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,109:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {punpckhqdq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,198:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shufps,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,198:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shufpd,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,112:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {pshufd,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,112:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 1, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {pshuflw,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,112:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 2, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {pshufhw,
             [{xmm, F_m_r},
              {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,99:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {packsswb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(<<15:8,107:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {packssdw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_16(R, P) ->
    dec_17(R, P).
dec_17(<<15:8,103:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {packuswb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,252:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,253:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,254:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,212:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,248:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,249:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,250:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,251:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,236:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddsb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,237:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddsw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,220:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddusb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,221:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {paddusw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,232:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubsb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,233:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubsw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,216:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubusb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,217:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psubusw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,116:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pcmpeqb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,117:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pcmpeqw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,118:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pcmpeqd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,100:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pcmpgtb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,101:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pcmpgtw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,102:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pcmpgtd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,218:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pminub,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,222:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmaxub,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,234:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pminsw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,238:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmaxsw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,224:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pavgb,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,227:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pavgw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(<<15:8,213:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmullw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_17(R, P) ->
    dec_18(R, P).
dec_18(<<15:8,229:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmulhw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,228:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmulhuw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,219:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pand,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,223:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pandn,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,235:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {por,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,239:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pxor,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,244:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmuludq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,245:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pmaddwd,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,246:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psadbw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,241:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psllw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,242:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pslld,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,243:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psllq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,209:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psrlw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,210:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psrld,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,211:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psrlq,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,225:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psraw,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,226:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_xm128(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {psrad,
             [{xmm, F_m_r}, {xm128, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_18(<<15:8,113:8,3:2,6:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psllw, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,114:8,3:2,6:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {pslld, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,115:8,3:2,6:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psllq, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,113:8,3:2,2:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psrlw, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,114:8,3:2,2:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psrld, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,115:8,3:2,2:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psrlq, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,113:8,3:2,4:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psraw, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,114:8,3:2,4:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psrad, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,115:8,3:2,3:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {psrldq, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,115:8,3:2,7:3,F_rm:3,F_i:8,R1/bitstring>>,
       P = {0, F_hint, 0, 1, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {pslldq, [{xmm, F_rm}, {i, F_i}], R1};
dec_18(<<15:8,174:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m32(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ldmxcsr, [{m32, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_18(<<15:8,174:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m32(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {stmxcsr, [{m32, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_18(<<15:8,24:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m8(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {prefetchnta, [{m8, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_18(R, P) ->
    dec_19(R, P).
dec_19(<<15:8,24:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m8(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {prefetcht0, [{m8, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_19(<<15:8,24:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m8(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {prefetcht1, [{m8, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_19(<<15:8,24:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m8(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {prefetcht2, [{m8, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_19(<<15:8,174:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
            F_rex_b}) ->
    case dec_m8(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {clflush, [{m8, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_19(<<15:8,174:8,232:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {lfence, [], R1};
dec_19(<<15:8,174:8,240:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {mfence, [], R1};
dec_19(<<15:8,174:8,248:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {sfence, [], R1};
dec_19(<<99:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b}) ->
    case dec_rmd(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsxd,
             [{gpr, F_m_r}, {rmd, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_19(<<23:5,F_r:3,F_i:64/little,R1/bitstring>>,
       P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {movabs, [{gpr, F_r}, {i, F_i}], R1};
dec_19(<<160:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {movabs, [al, {moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec_19(<<161:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {movabs, [{moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec_19(<<162:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {movabs, [{moffs, F_m_ext}, al], R2};
        _ ->
            error
    end;
dec_19(<<163:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {movabs, [{moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec_19(<<152:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {cdqe, [], R1};
dec_19(<<153:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {cqo, [], R1};
dec_19(<<15:8,199:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b}) ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmpxchg16b, [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_19(<<165:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {movsq, [], R1};
dec_19(<<167:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {cmpsq, [], R1};
dec_19(<<171:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {stosq, [], R1};
dec_19(<<173:8,R1/bitstring>>,
       P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
            F_rex_x, F_rex_b}) ->
    {lodsq, [], R1};
dec_19(<<175:8,R1/bitstring>>,
       P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
            F_rex_b}) ->
    {scasq, [], R1};
dec_19(<<227:8,F_d:8/signed,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {jrcxz, [{rel8, F_d}], R1};
dec_19(<<15:8,5:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {syscall, [], R1};
dec_19(<<15:8,7:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {sysretd, [], R1};
dec_19(<<15:8,7:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {sysretq, [], R1};
dec_19(<<15:8,1:8,248:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {swapgs, [], R1};
dec_19(<<207:8,R1/bitstring>>,
       P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {iretq, [], R1};
dec_19(R, P) ->
    error.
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
          <<F_d:16/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_immsv(P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          <<F_d:32/signed-little,R1/bitstring>>)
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
         <<F_d:16/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_immv(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         <<F_d:32/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_immv(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b},
         <<F_d:32/signed-little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_immv(_, _) ->
    error.
dec_m32(F_mod, F_r, F_rm,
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
dec_m32(_, _, _, _, _) ->
    error.
dec_m8(F_mod, F_r, F_rm,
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
dec_m8(_, _, _, _, _) ->
    error.
dec_memory(0, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/bitstring>>) ->
    case dec_sib(0, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, R2} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(1, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/bitstring>>) ->
    case dec_sib(1, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, <<F_d:8/signed,R2/bitstring>>} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(2, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_s_ss:2,F_s_ix:3,F_s_bs:3,R1/bitstring>>) ->
    case dec_sib(2, F_s_ss, F_s_ix, F_s_bs, P, R1) of
        {F_s_ext, <<F_d:32/signed-little,R2/bitstring>>} ->
            {{F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}, R2};
        _ ->
            error
    end;
dec_memory(0, 5,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_d:32/signed-little,R1/bitstring>>) ->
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
           <<F_d:8/signed,R1/bitstring>>)
    when F_rm =/= 4 ->
    {{F_d}, R1};
dec_memory(2, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           <<F_d:32/signed-little,R1/bitstring>>)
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
          <<F_d:32/little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_moffs(P = {F_seg, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
          <<F_d:64/little,R1/bitstring>>) ->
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
dec_rmdw(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         R1) ->
    {{}, R1};
dec_rmdw(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
dec_rmdw(_, _, _, _, _) ->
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
dec_rmy(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        R1) ->
    {{}, R1};
dec_rmy(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 0,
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
dec_rmy(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 1,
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
dec_rmy(_, _, _, _, _) ->
    error.
dec_sib(0, 0, 4, 5,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, 0, F_rex_b},
        <<F_d:32/signed-little,R1/bitstring>>) ->
    {{F_d}, R1};
dec_sib(0, F_ss, F_ix, 5,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        <<F_d:32/signed-little,R1/bitstring>>)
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
dec_xm128(3, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          R1) ->
    {{}, R1};
dec_xm128(F_mod, F_r, F_rm,
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
dec_xm128(_, _, _, _, _) ->
    error.
dec_xm128u(3, F_r, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           R1) ->
    {{}, R1};
dec_xm128u(F_mod, F_r, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
dec_xm128u(_, _, _, _, _) ->
    error.
dec_xm32(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         R1) ->
    {{}, R1};
dec_xm32(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
dec_xm32(_, _, _, _, _) ->
    error.
dec_xm64(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         R1) ->
    {{}, R1};
dec_xm64(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
dec_xm64(_, _, _, _, _) ->
    error.
disassemble(Bin) ->
    disassemble(Bin, []).
disassemble(<<>>, Acc) ->
    lists:reverse(Acc);
disassemble(Bin, Acc) ->
    case decode(Bin) of
        {error, _} = Err ->
            {error, {lists:reverse(Acc), Err, Bin}};
        {Instr, Rest} ->
            disassemble(Rest, [Instr | Acc])
    end.
format(Instr) ->
    format(Instr, 0).
format(Instr, PC) ->
    isa_flex:format(x86_64_asm, Instr, PC).
list(PC, Bin) ->
    isa_flex:list(x86_64_dis, x86_64_asm, PC, Bin).
