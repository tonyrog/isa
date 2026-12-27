%%% Generated from the x86_32 description by isa_dis_generate. Do not edit
-module(x86_32_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
decode(Bin) ->
    {P, R} = pfx(Bin, {0, 0, 0, 0, 0}),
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
pairs({F_seg, F_adsize, F_opsize, F_rep, F_lock}) ->
    [ 
     FV ||
         {_, V} = FV <-
             [{seg, F_seg},
              {adsize, F_adsize},
              {opsize, F_opsize},
              {rep, F_rep},
              {lock, F_lock}],
         V =/= 0
    ].
alone(<<38:8,R/binary>>) ->
    {{es, []}, R};
alone(<<46:8,R/binary>>) ->
    {{cs, []}, R};
alone(<<54:8,R/binary>>) ->
    {{ss, []}, R};
alone(<<62:8,R/binary>>) ->
    {{ds, []}, R};
alone(<<100:8,R/binary>>) ->
    {{fs, []}, R};
alone(<<101:8,R/binary>>) ->
    {{gs, []}, R};
alone(<<103:8,R/binary>>) ->
    {{addr16, []}, R};
alone(<<102:8,R/binary>>) ->
    {{data16, []}, R};
alone(<<242:8,R/binary>>) ->
    {{repnz, []}, R};
alone(<<243:8,R/binary>>) ->
    {{rep, []}, R};
alone(<<240:8,R/binary>>) ->
    {{lock, []}, R};
alone(Bin) ->
    {error, {unknown_opcode, Bin}}.
dec(<<136:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<137:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<138:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<139:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<140:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_r < 6 ->
    case dec_rms(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<142:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
dec(<<160:8,R1/binary>>, P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [al, {moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec(<<161:8,R1/binary>>, P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [{moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec(<<162:8,R1/binary>>, P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [{moffs, F_m_ext}, al], R2};
        _ ->
            error
    end;
dec(<<163:8,R1/binary>>, P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [{moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec(<<22:5,F_r:3,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {mov, [{gpr, F_r}, {i, F_i}], R1};
dec(<<23:5,F_r:3,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock})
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
dec(<<198:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {mov, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(<<199:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec(<<144:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {nop, [], R1};
dec(<<18:5,F_r:3,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}) when F_r =/= 0 ->
    {xchg, [{gpr, F_r}], R1};
dec(<<134:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<135:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<141:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lea, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {les, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<197:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lds, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<215:8,R1/binary>>, P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {xlatb, [], R1};
dec(<<10:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {push, [{gpr, F_r}], R1};
dec(<<11:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {pop, [{gpr, F_r}], R1};
dec(<<255:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmsv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {push, [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<143:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
    P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmsv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pop, [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<0:3,F_s:2,6:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {push, [{sreg, F_s}], R1};
dec(<<0:3,F_s:2,7:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_s =/= 1 ->
    {pop, [{sreg, F_s}], R1};
dec(<<104:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immsv(P, R1) of
        {F_i_ext, R2} ->
            {push, [{immsv, F_i_ext}], R2};
        _ ->
            error
    end;
dec(<<106:8,F_i:8/signed,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {push, [{i, F_i}], R1};
dec(R, P) ->
    dec_2(R, P).
dec_2(<<96:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {pusha, [], R1};
dec_2(<<97:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {popa, [], R1};
dec_2(<<156:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {pushf, [], R1};
dec_2(<<157:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {popf, [], R1};
dec_2(<<200:8,F_n:16/little,F_level:8,R1/binary>>,
      P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {enter, [{n, F_n}, {level, F_level}], R1};
dec_2(<<201:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {leave, [], R1};
dec_2(<<131:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {add, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {'or', [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {adc, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {sbb, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {'and', [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {sub, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {'xor', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {cmp, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(R, P) ->
    dec_3(R, P).
dec_3(<<0:2,0:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,6:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,7:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,0:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,6:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,7:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,0:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {add, [al, {i, F_i}], R1};
dec_3(<<0:2,1:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {'or', [al, {i, F_i}], R1};
dec_3(<<0:2,2:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {adc, [al, {i, F_i}], R1};
dec_3(<<0:2,3:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {sbb, [al, {i, F_i}], R1};
dec_3(<<0:2,4:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {'and', [al, {i, F_i}], R1};
dec_3(<<0:2,5:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {sub, [al, {i, F_i}], R1};
dec_3(<<0:2,6:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {'xor', [al, {i, F_i}], R1};
dec_3(<<0:2,7:3,4:3,F_i:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {cmp, [al, {i, F_i}], R1};
dec_3(<<0:2,0:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {add, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'or', [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {adc, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {sbb, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'and', [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {sub, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(R, P) ->
    dec_4(R, P).
dec_4(<<0:2,6:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'xor', [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<0:2,7:3,5:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {cmp, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {add, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {'or', [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {adc, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {sbb, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {'and', [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {sub, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {'xor', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {cmp, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_4(<<132:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {test, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<133:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {test, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<168:8,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {test, [al, {i, F_i}], R1};
dec_4(<<169:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {test, [{immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<8:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {inc, [{gpr, F_r}], R1};
dec_4(<<9:5,F_r:3,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {dec, [{gpr, F_r}], R1};
dec_4(<<254:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {inc, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {dec, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {inc, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {dec, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {test, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'not', [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(R, P) ->
    dec_5(R, P).
dec_5(<<246:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {neg, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mul, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'div', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {idiv, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_5(<<247:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'not', [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {neg, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mul, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'div', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {idiv, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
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
dec_5(<<107:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/binary>>} ->
            {imul,
             [{gpr, F_m_r},
              {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
              {i, F_i}],
             R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(R, P) ->
    dec_6(R, P).
dec_6(<<210:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<152:8,R1/binary>>, P = {0, 0, 1, 0, F_lock}) ->
    {cbw, [], R1};
dec_6(<<153:8,R1/binary>>, P = {0, 0, 1, 0, F_lock}) ->
    {cwd, [], R1};
dec_6(<<39:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {daa, [], R1};
dec_6(<<47:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {das, [], R1};
dec_6(R, P) ->
    dec_7(R, P).
dec_7(<<55:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {aaa, [], R1};
dec_7(<<63:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {aas, [], R1};
dec_7(<<212:8,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {aam, [{i, F_i}], R1};
dec_7(<<213:8,F_i:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {aad, [{i, F_i}], R1};
dec_7(<<164:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {movsb, [], R1};
dec_7(<<165:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {movsw, [], R1};
dec_7(<<166:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {cmpsb, [], R1};
dec_7(<<167:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {cmpsw, [], R1};
dec_7(<<170:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {stosb, [], R1};
dec_7(<<171:8,R1/binary>>, P = {0, F_adsize, 1, F_rep, F_lock}) ->
    {stosw, [], R1};
dec_7(<<172:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {lodsb, [], R1};
dec_7(<<173:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {lodsw, [], R1};
dec_7(<<174:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {scasb, [], R1};
dec_7(<<175:8,R1/binary>>, P = {0, F_adsize, 1, F_rep, F_lock}) ->
    {scasw, [], R1};
dec_7(<<108:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {insb, [], R1};
dec_7(<<109:8,R1/binary>>, P = {0, F_adsize, 1, F_rep, F_lock}) ->
    {insw, [], R1};
dec_7(<<110:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {outsb, [], R1};
dec_7(<<111:8,R1/binary>>, P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {outsw, [], R1};
dec_7(<<7:4,0:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jo, [{rel8, F_d}], R1};
dec_7(<<7:4,1:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jno, [{rel8, F_d}], R1};
dec_7(<<7:4,2:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jb, [{rel8, F_d}], R1};
dec_7(<<7:4,3:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jae, [{rel8, F_d}], R1};
dec_7(<<7:4,4:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {je, [{rel8, F_d}], R1};
dec_7(<<7:4,5:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jne, [{rel8, F_d}], R1};
dec_7(<<7:4,6:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jbe, [{rel8, F_d}], R1};
dec_7(<<7:4,7:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {ja, [{rel8, F_d}], R1};
dec_7(<<7:4,8:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {js, [{rel8, F_d}], R1};
dec_7(<<7:4,9:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jns, [{rel8, F_d}], R1};
dec_7(<<7:4,10:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jp, [{rel8, F_d}], R1};
dec_7(<<7:4,11:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jnp, [{rel8, F_d}], R1};
dec_7(R, P) ->
    dec_8(R, P).
dec_8(<<7:4,12:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jl, [{rel8, F_d}], R1};
dec_8(<<7:4,13:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jge, [{rel8, F_d}], R1};
dec_8(<<7:4,14:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jle, [{rel8, F_d}], R1};
dec_8(<<7:4,15:4,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jg, [{rel8, F_d}], R1};
dec_8(<<235:8,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jmp, [{rel8, F_d}], R1};
dec_8(<<255:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmn(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {call, [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_8(<<255:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmn(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {jmp, [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_8(<<195:8,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {ret, [], R1};
dec_8(<<194:8,F_n:16/little,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {ret, [{n, F_n}], R1};
dec_8(<<224:8,F_d:8/signed,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {loopne, [{rel8, F_d}], R1};
dec_8(<<225:8,F_d:8/signed,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {loope, [{rel8, F_d}], R1};
dec_8(<<226:8,F_d:8/signed,R1/binary>>, P = {0, F_adsize, 0, 0, F_lock}) ->
    {loop, [{rel8, F_d}], R1};
dec_8(<<227:8,F_d:8/signed,R1/binary>>, P = {0, 1, 0, 0, F_lock}) ->
    {jcxz, [{rel8, F_d}], R1};
dec_8(<<204:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {int3, [], R1};
dec_8(<<205:8,F_n:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {int, [{n, F_n}], R1};
dec_8(<<206:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {into, [], R1};
dec_8(<<98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bound,
             [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<228:8,F_n:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {in, [al, {n, F_n}], R1};
dec_8(<<229:8,F_n:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}) ->
    {in, [{n, F_n}], R1};
dec_8(<<230:8,F_n:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {out, [{n, F_n}, al], R1};
dec_8(<<231:8,F_n:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}) ->
    {out, [{n, F_n}], R1};
dec_8(<<236:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {in, [al, dx], R1};
dec_8(<<237:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}) ->
    {in, [dx], R1};
dec_8(<<238:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {out, [dx, al], R1};
dec_8(<<239:8,R1/binary>>, P = {0, 0, F_opsize, 0, F_lock}) ->
    {out, [dx], R1};
dec_8(<<158:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {sahf, [], R1};
dec_8(<<159:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {lahf, [], R1};
dec_8(<<245:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {cmc, [], R1};
dec_8(<<248:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {clc, [], R1};
dec_8(<<249:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {stc, [], R1};
dec_8(R, P) ->
    dec_9(R, P).
dec_9(<<250:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {cli, [], R1};
dec_9(<<251:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {sti, [], R1};
dec_9(<<252:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {cld, [], R1};
dec_9(<<253:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {std, [], R1};
dec_9(<<155:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {fwait, [], R1};
dec_9(<<244:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {hlt, [], R1};
dec_9(<<15:8,182:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movzx,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,183:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movzx,
             [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,190:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsx,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,191:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmw(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {movsx,
             [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,0:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovo,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,1:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovno,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,2:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovb,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,3:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovae,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,4:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmove,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,5:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovne,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,6:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovbe,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,7:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmova,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,8:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovs,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,9:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovns,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,10:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,11:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovnp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,12:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovl,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,13:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovge,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,14:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovle,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,4:4,15:4,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmovg,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,0:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {seto, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,1:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setno, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,2:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setb, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(<<15:8,9:4,3:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
      P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setae, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_9(R, P) ->
    dec_10(R, P).
dec_10(<<15:8,9:4,4:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sete, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,5:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setne, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,6:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setbe, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,7:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {seta, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,8:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sets, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,9:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setns, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,10:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setp, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,11:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setnp, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,12:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setl, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,13:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setge, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,14:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setle, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,9:4,15:4,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {setg, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,25:5,F_r:3,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {bswap, [{gpr, F_r}], R1};
dec_10(<<15:8,176:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmpxchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,177:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmpxchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,192:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xadd, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,193:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xadd, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,199:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
dec_10(<<196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {les, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<197:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lds, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lss, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,178:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lss, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lfs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,180:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lfs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lgs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,181:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lgs, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_10(<<15:8,160:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {push, [fs], R1};
dec_10(<<15:8,161:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {pop, [fs], R1};
dec_10(<<15:8,168:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {push, [gs], R1};
dec_10(<<15:8,169:8,R1/binary>>, P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {pop, [gs], R1};
dec_10(R, P) ->
    dec_11(R, P).
dec_11(<<152:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {cwde, [], R1};
dec_11(<<153:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {cdq, [], R1};
dec_11(<<15:8,175:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_11(<<15:8,164:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {shld, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,165:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shld, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_11(<<15:8,172:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {shrd, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,173:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shrd, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_11(<<15:8,5:3,0:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bt, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,5:3,1:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bts, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,5:3,2:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {btr, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,5:3,3:2,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {btc, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {bt, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {bts, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {btr, [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,186:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/binary>>} ->
            {btc, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_11(<<15:8,188:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bsf,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_11(<<15:8,189:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'bsr',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_11(<<165:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {movsd, [], R1};
dec_11(<<167:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {cmpsd, [], R1};
dec_11(<<171:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {stosd, [], R1};
dec_11(<<173:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {lodsd, [], R1};
dec_11(<<175:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {scasd, [], R1};
dec_11(<<109:8,R1/binary>>, P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {insd, [], R1};
dec_11(<<111:8,R1/binary>>, P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {outsd, [], R1};
dec_11(<<15:8,8:4,0:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jo, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,1:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jno, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,2:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jb, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,3:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jae, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,4:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {je, [{rel32, F_d}], R1};
dec_11(<<15:8,8:4,5:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jne, [{rel32, F_d}], R1};
dec_11(R, P) ->
    dec_12(R, P).
dec_12(<<15:8,8:4,6:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jbe, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,7:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {ja, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,8:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {js, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,9:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jns, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,10:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jp, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,11:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jnp, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,12:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jl, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,13:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jge, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,14:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jle, [{rel32, F_d}], R1};
dec_12(<<15:8,8:4,15:4,F_d:32/signed-little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jg, [{rel32, F_d}], R1};
dec_12(<<233:8,F_d:32/signed-little,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jmp, [{rel32, F_d}], R1};
dec_12(<<232:8,F_d:32/signed-little,R1/binary>>,
       P = {0, F_adsize, 0, 0, F_lock}) ->
    {call, [{rel32, F_d}], R1};
dec_12(<<227:8,F_d:8/signed,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {jecxz, [{rel8, F_d}], R1};
dec_12(<<154:8,F_o:32/little,F_s:16/little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {call, [{s, F_s}, {o, F_o}], R1};
dec_12(<<234:8,F_o:32/little,F_s:16/little,R1/binary>>,
       P = {0, 0, 0, 0, F_lock}) ->
    {jmp, [{s, F_s}, {o, F_o}], R1};
dec_12(<<255:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {call, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<255:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {jmp, [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<203:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {retf, [], R1};
dec_12(<<202:8,F_n:16/little,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {retf, [{n, F_n}], R1};
dec_12(<<207:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {iret, [], R1};
dec_12(<<98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bound,
             [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<15:8,31:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {nop, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<144:8,R1/binary>>, P = {0, 0, 0, 2, F_lock}) ->
    {pause, [], R1};
dec_12(<<15:8,30:8,250:8,R1/binary>>, P = {0, 0, 0, 2, F_lock}) ->
    {endbr64, [], R1};
dec_12(<<15:8,30:8,251:8,R1/binary>>, P = {0, 0, 0, 2, F_lock}) ->
    {endbr32, [], R1};
dec_12(<<15:8,11:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {ud2, [], R1};
dec_12(<<15:8,0:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rms(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sldt, [{rms, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rms(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {str, [{rms, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmw(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lldt, [{rmw, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(<<15:8,0:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmw(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ltr, [{rmw, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_12(R, P) ->
    dec_13(R, P).
dec_13(<<15:8,0:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmw(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {verr, [{rmw, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,0:8,F_m_mod:2,5:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmw(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {verw, [{rmw, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,0:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sgdt, [{mm, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,1:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sidt, [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,2:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lgdt, [{mm, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,3:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lidt, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,4:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    case dec_rms(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {smsw, [{rms, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,6:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_rmw(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lmsw, [{rmw, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,1:8,F_m_mod:2,7:3,F_m_rm:3,R1/binary>>,
       P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    case dec_mm(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {invlpg, [{mm, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_13(<<15:8,6:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {clts, [], R1};
dec_13(<<15:8,8:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {invd, [], R1};
dec_13(<<15:8,9:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {wbinvd, [], R1};
dec_13(<<15:8,48:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {wrmsr, [], R1};
dec_13(<<15:8,49:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {rdtsc, [], R1};
dec_13(<<15:8,50:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {rdmsr, [], R1};
dec_13(<<15:8,51:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {rdpmc, [], R1};
dec_13(<<15:8,162:8,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {cpuid, [], R1};
dec_13(<<15:8,32:8,3:2,F_c:3,F_r:3,R1/binary>>, P = {0, 0, 0, 0, F_lock})
    when
        (((0 + F_c =:= 0
           orelse
           0 + F_c =:= 2)
          orelse
          0 + F_c =:= 3)
         orelse
         0 + F_c =:= 4)
        orelse
        0 + F_c =:= 8 ->
    {mov, [{gpr, F_r}, {cr, F_c}], R1};
dec_13(<<15:8,34:8,3:2,F_c:3,F_r:3,R1/binary>>, P = {0, 0, 0, 0, F_lock})
    when
        (((0 + F_c =:= 0
           orelse
           0 + F_c =:= 2)
          orelse
          0 + F_c =:= 3)
         orelse
         0 + F_c =:= 4)
        orelse
        0 + F_c =:= 8 ->
    {mov, [{cr, F_c}, {gpr, F_r}], R1};
dec_13(<<15:8,33:8,3:2,F_c:3,F_r:3,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {mov, [{gpr, F_r}, {dr, F_c}], R1};
dec_13(<<15:8,35:8,3:2,F_c:3,F_r:3,R1/binary>>, P = {0, 0, 0, 0, F_lock}) ->
    {mov, [{dr, F_c}, {gpr, F_r}], R1};
dec_13(R, P) ->
    error.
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
    isa_flex:format(x86_32_asm, Instr, PC).
list(PC, Bin) ->
    isa_flex:list(x86_32_dis, x86_32_asm, PC, Bin).
