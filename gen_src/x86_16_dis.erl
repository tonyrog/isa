%%% Generated from the x86_16 description by isa_dis_generate. Do not edit
-module(x86_16_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
decode(Bin) ->
    {P, R} = pfx(Bin, {0, 0, 0}),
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
pairs({F_seg, F_rep, F_lock}) ->
    [ 
     FV ||
         {_, V} = FV <- [{seg, F_seg}, {rep, F_rep}, {lock, F_lock}],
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
alone(<<242:8,R/binary>>) ->
    {{repnz, []}, R};
alone(<<243:8,R/binary>>) ->
    {{rep, []}, R};
alone(<<240:8,R/binary>>) ->
    {{lock, []}, R};
alone(Bin) ->
    {error, {unknown_opcode, Bin}}.
dec(<<136:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<137:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<138:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<139:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<140:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock})
    when F_m_r < 4 ->
    case dec_rms(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mov, [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<142:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock})
    when
        F_m_r < 4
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
dec(<<160:8,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [al, {moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec(<<161:8,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [ax, {moffs, F_m_ext}], R2};
        _ ->
            error
    end;
dec(<<162:8,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [{moffs, F_m_ext}, al], R2};
        _ ->
            error
    end;
dec(<<163:8,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_moffs(P, R1) of
        {F_m_ext, R2} ->
            {mov, [{moffs, F_m_ext}, ax], R2};
        _ ->
            error
    end;
dec(<<22:5,F_r:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {mov, [{gpr, F_r}, {i, F_i}], R1};
dec(<<23:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {mov, [{gpr, F_r}, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec(<<198:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {mov, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec(<<199:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec(<<144:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {nop, [], R1};
dec(<<18:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}) when F_r =/= 0 ->
    {xchg, [{gpr, F_r}, ax], R1};
dec(<<134:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<135:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {xchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<141:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lea, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<196:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {les, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<197:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {lds, [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<215:8,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    {xlatb, [], R1};
dec(<<10:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {push, [{gpr, F_r}], R1};
dec(<<11:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {pop, [{gpr, F_r}], R1};
dec(<<255:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmsv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {push, [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<143:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmsv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {pop, [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec(<<0:3,F_s:2,6:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {push, [{sreg, F_s}], R1};
dec(<<0:3,F_s:2,7:3,R1/bitstring>>, P = {0, 0, F_lock}) when F_s =/= 1 ->
    {pop, [{sreg, F_s}], R1};
dec(<<104:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immsv(P, R1) of
        {F_i_ext, R2} ->
            {push, [{immsv, F_i_ext}], R2};
        _ ->
            error
    end;
dec(<<106:8,F_i:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {push, [{i, F_i}], R1};
dec(R, P) ->
    dec_2(R, P).
dec_2(<<96:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {pusha, [], R1};
dec_2(<<97:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {popa, [], R1};
dec_2(<<156:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {pushf, [], R1};
dec_2(<<157:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {popf, [], R1};
dec_2(<<200:8,F_n:16/little,F_level:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {enter, [{n, F_n}, {level, F_level}], R1};
dec_2(<<201:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {leave, [], R1};
dec_2(<<131:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {add, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {'or', [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {adc, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {sbb, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {'and', [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {sub, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {'xor', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<131:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8/signed,R2/bitstring>>} ->
            {cmp, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor', [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,0:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,0:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,1:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,2:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,3:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,4:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,5:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,6:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor', [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(<<0:2,7:3,1:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_2(R, P) ->
    dec_3(R, P).
dec_3(<<0:2,0:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,6:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor',
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,7:3,2:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,0:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'or',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {adc,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sbb,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,6:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'xor',
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,7:3,3:3,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<0:2,0:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {add, [al, {i, F_i}], R1};
dec_3(<<0:2,1:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {'or', [al, {i, F_i}], R1};
dec_3(<<0:2,2:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {adc, [al, {i, F_i}], R1};
dec_3(<<0:2,3:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {sbb, [al, {i, F_i}], R1};
dec_3(<<0:2,4:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {'and', [al, {i, F_i}], R1};
dec_3(<<0:2,5:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {sub, [al, {i, F_i}], R1};
dec_3(<<0:2,6:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {'xor', [al, {i, F_i}], R1};
dec_3(<<0:2,7:3,4:3,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {cmp, [al, {i, F_i}], R1};
dec_3(<<0:2,0:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {add, [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,1:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'or', [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,2:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {adc, [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,3:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {sbb, [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,4:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'and', [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(<<0:2,5:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {sub, [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_3(R, P) ->
    dec_4(R, P).
dec_4(<<0:2,6:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {'xor', [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<0:2,7:3,5:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {cmp, [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {add, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {'or', [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {adc, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sbb, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {'and', [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sub, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {'xor', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<128:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {cmp, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<129:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_4(<<129:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
      P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {test, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<133:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {test, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<168:8,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {test, [al, {i, F_i}], R1};
dec_4(<<169:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    case dec_immv(P, R1) of
        {F_i_ext, R2} ->
            {test, [ax, {immv, F_i_ext}], R2};
        _ ->
            error
    end;
dec_4(<<8:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {inc, [{gpr, F_r}], R1};
dec_4(<<9:5,F_r:3,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {dec, [{gpr, F_r}], R1};
dec_4(<<254:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {inc, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<254:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {dec, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {inc, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<255:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {dec, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {test, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_4(<<246:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'not', [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_4(R, P) ->
    dec_5(R, P).
dec_5(<<246:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {neg, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mul, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'div', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<246:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {idiv, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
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
dec_5(<<247:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'not', [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {neg, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {mul, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {imul, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,6:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 6, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {'div', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<247:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {idiv, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_5(<<105:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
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
      P = {F_seg, 0, F_lock}) ->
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
dec_5(<<208:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<208:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<209:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(<<210:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_5(R, P) ->
    dec_6(R, P).
dec_6(<<210:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<210:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<211:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<192:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmb(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,0:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 0, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,1:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 1, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<193:8,F_m_mod:2,7:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmv(F_m_mod, 7, F_m_rm, P, R1) of
        {F_m_ext, <<F_i:8,R2/bitstring>>} ->
            {sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}], R2};
        _ ->
            error
    end;
dec_6(<<152:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {cbw, [], R1};
dec_6(<<153:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {cwd, [], R1};
dec_6(<<39:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {daa, [], R1};
dec_6(<<47:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {das, [], R1};
dec_6(R, P) ->
    dec_7(R, P).
dec_7(<<55:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {aaa, [], R1};
dec_7(<<63:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {aas, [], R1};
dec_7(<<212:8,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {aam, [{i, F_i}], R1};
dec_7(<<213:8,F_i:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {aad, [{i, F_i}], R1};
dec_7(<<164:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {movsb, [], R1};
dec_7(<<165:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {movsw, [], R1};
dec_7(<<166:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {cmpsb, [], R1};
dec_7(<<167:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {cmpsw, [], R1};
dec_7(<<170:8,R1/bitstring>>, P = {0, F_rep, F_lock}) ->
    {stosb, [], R1};
dec_7(<<171:8,R1/bitstring>>, P = {0, F_rep, F_lock}) ->
    {stosw, [], R1};
dec_7(<<172:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {lodsb, [], R1};
dec_7(<<173:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {lodsw, [], R1};
dec_7(<<174:8,R1/bitstring>>, P = {0, F_rep, F_lock}) ->
    {scasb, [], R1};
dec_7(<<175:8,R1/bitstring>>, P = {0, F_rep, F_lock}) ->
    {scasw, [], R1};
dec_7(<<108:8,R1/bitstring>>, P = {0, F_rep, F_lock}) ->
    {insb, [], R1};
dec_7(<<109:8,R1/bitstring>>, P = {0, F_rep, F_lock}) ->
    {insw, [], R1};
dec_7(<<110:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {outsb, [], R1};
dec_7(<<111:8,R1/bitstring>>, P = {F_seg, F_rep, F_lock}) ->
    {outsw, [], R1};
dec_7(<<7:4,0:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jo, [{rel8, F_d}], R1};
dec_7(<<7:4,1:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jno, [{rel8, F_d}], R1};
dec_7(<<7:4,2:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jb, [{rel8, F_d}], R1};
dec_7(<<7:4,3:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jae, [{rel8, F_d}], R1};
dec_7(<<7:4,4:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {je, [{rel8, F_d}], R1};
dec_7(<<7:4,5:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jne, [{rel8, F_d}], R1};
dec_7(<<7:4,6:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jbe, [{rel8, F_d}], R1};
dec_7(<<7:4,7:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {ja, [{rel8, F_d}], R1};
dec_7(<<7:4,8:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {js, [{rel8, F_d}], R1};
dec_7(<<7:4,9:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jns, [{rel8, F_d}], R1};
dec_7(<<7:4,10:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jp, [{rel8, F_d}], R1};
dec_7(<<7:4,11:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jnp, [{rel8, F_d}], R1};
dec_7(R, P) ->
    dec_8(R, P).
dec_8(<<7:4,12:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jl, [{rel8, F_d}], R1};
dec_8(<<7:4,13:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jge, [{rel8, F_d}], R1};
dec_8(<<7:4,14:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jle, [{rel8, F_d}], R1};
dec_8(<<7:4,15:4,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jg, [{rel8, F_d}], R1};
dec_8(<<235:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jmp, [{rel8, F_d}], R1};
dec_8(<<233:8,F_d:16/signed-little,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jmp, [{rel16, F_d}], R1};
dec_8(<<232:8,F_d:16/signed-little,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {call, [{rel16, F_d}], R1};
dec_8(<<255:8,F_m_mod:2,2:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmn(F_m_mod, 2, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {call, [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_8(<<255:8,F_m_mod:2,4:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_rmn(F_m_mod, 4, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {jmp, [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_8(<<154:8,F_o:16/little,F_s:16/little,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {call, [{s, F_s}, {o, F_o}], R1};
dec_8(<<234:8,F_o:16/little,F_s:16/little,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jmp, [{s, F_s}, {o, F_o}], R1};
dec_8(<<255:8,F_m_mod:2,3:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_mm(F_m_mod, 3, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {call, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_8(<<255:8,F_m_mod:2,5:3,F_m_rm:3,R1/bitstring>>, P = {F_seg, 0, F_lock}) ->
    case dec_mm(F_m_mod, 5, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {jmp, [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}], R2};
        _ ->
            error
    end;
dec_8(<<195:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {ret, [], R1};
dec_8(<<194:8,F_n:16/little,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {ret, [{n, F_n}], R1};
dec_8(<<203:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {retf, [], R1};
dec_8(<<202:8,F_n:16/little,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {retf, [{n, F_n}], R1};
dec_8(<<224:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {loopne, [{rel8, F_d}], R1};
dec_8(<<225:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {loope, [{rel8, F_d}], R1};
dec_8(<<226:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {loop, [{rel8, F_d}], R1};
dec_8(<<227:8,F_d:8/signed,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {jcxz, [{rel8, F_d}], R1};
dec_8(<<204:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {int3, [], R1};
dec_8(<<205:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {int, [{n, F_n}], R1};
dec_8(<<206:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {into, [], R1};
dec_8(<<207:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {iret, [], R1};
dec_8(<<98:8,F_m_mod:2,F_m_r:3,F_m_rm:3,R1/bitstring>>,
      P = {F_seg, 0, F_lock}) ->
    case dec_mm(F_m_mod, F_m_r, F_m_rm, P, R1) of
        {F_m_ext, R2} ->
            {bound,
             [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<228:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {in, [al, {n, F_n}], R1};
dec_8(<<229:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {in, [ax, {n, F_n}], R1};
dec_8(<<230:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {out, [{n, F_n}, al], R1};
dec_8(<<231:8,F_n:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {out, [{n, F_n}, ax], R1};
dec_8(R, P) ->
    dec_9(R, P).
dec_9(<<236:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {in, [al, dx], R1};
dec_9(<<237:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {in, [ax, dx], R1};
dec_9(<<238:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {out, [dx, al], R1};
dec_9(<<239:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {out, [dx, ax], R1};
dec_9(<<158:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {sahf, [], R1};
dec_9(<<159:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {lahf, [], R1};
dec_9(<<245:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {cmc, [], R1};
dec_9(<<248:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {clc, [], R1};
dec_9(<<249:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {stc, [], R1};
dec_9(<<250:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {cli, [], R1};
dec_9(<<251:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {sti, [], R1};
dec_9(<<252:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {cld, [], R1};
dec_9(<<253:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {std, [], R1};
dec_9(<<155:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {fwait, [], R1};
dec_9(<<244:8,R1/bitstring>>, P = {0, 0, F_lock}) ->
    {hlt, [], R1};
dec_9(R, P) ->
    error.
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
    isa_flex:format(x86_16_asm, Instr, PC).
list(PC, Bin) ->
    isa_flex:list(x86_16_dis, x86_16_asm, PC, Bin).
