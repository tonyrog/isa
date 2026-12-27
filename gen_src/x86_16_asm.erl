%%% Generated from the x86_16 description by isa_asm_generate. Do not edit
-module(x86_16_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
-export([form/3,mode_form/4]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
string(Text) ->
    isa_asm:string(x86_16_asm, Text).
file(File) ->
    isa_asm:file(x86_16_asm, File).
encode({Name, {prefix, L}}) ->
    encode(Name, [], L);
encode({Name, [{prefix, L} | As]}) ->
    encode(Name, As, L);
encode({Name, As}) when is_list(As) ->
    encode(Name, As, []);
encode({Name, A}) ->
    encode(Name, [A], []).
encode(es, [], []) ->
    <<38:8>>;
encode(cs, [], []) ->
    <<46:8>>;
encode(ss, [], []) ->
    <<54:8>>;
encode(ds, [], []) ->
    <<62:8>>;
encode(repnz, [], []) ->
    <<242:8>>;
encode(rep, [], []) ->
    <<243:8>>;
encode(lock, [], []) ->
    <<240:8>>;
encode(Name, As, L) ->
    P = {proplists:get_value(seg, L, 0),
         proplists:get_value(rep, L, 0),
         proplists:get_value(lock, L, 0)},
    <<(pre(P))/binary,(enc(Name, As, P))/binary>>.
pre({F_seg, F_rep, F_lock}) ->
    iolist_to_binary([if
                          F_seg =:= 1 ->
                              <<38:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_seg =:= 2 ->
                              <<46:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_seg =:= 3 ->
                              <<54:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_seg =:= 4 ->
                              <<62:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_rep =:= 1 ->
                              <<242:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_rep =:= 2 ->
                              <<243:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_lock =:= 1 ->
                              <<240:8>>;
                          true ->
                              <<>>
                      end]).
enc(mov, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<136:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(mov, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<137:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(mov,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<138:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(mov,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<139:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(mov, [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_m_r < 4 ->
    <<140:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(mov,
    [{sreg, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_m_r < 4
        andalso
        F_m_r =/= 1 ->
    <<142:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(mov, [al, {moffs, F_m_ext}], P = {F_seg, 0, F_lock}) ->
    <<160:8,(enc_moffs(P, F_m_ext))/bitstring>>;
enc(mov, [ax, {moffs, F_m_ext}], P = {F_seg, 0, F_lock}) ->
    <<161:8,(enc_moffs(P, F_m_ext))/bitstring>>;
enc(mov, [{moffs, F_m_ext}, al], P = {F_seg, 0, F_lock}) ->
    <<162:8,(enc_moffs(P, F_m_ext))/bitstring>>;
enc(mov, [{moffs, F_m_ext}, ax], P = {F_seg, 0, F_lock}) ->
    <<163:8,(enc_moffs(P, F_m_ext))/bitstring>>;
enc(mov, [{gpr, F_r}, {i, F_i}], P = {0, 0, F_lock})
    when F_r >= 0, F_r =< 7, F_i >= 0, F_i =< 255 ->
    <<22:5,F_r:3,F_i:8>>;
enc(mov, [{gpr, F_r}, {immv, F_i_ext}], P = {0, 0, F_lock})
    when F_r >= 0, F_r =< 7 ->
    <<23:5,F_r:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc(mov,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<198:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc(mov,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<199:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc(nop, [], P = {0, 0, F_lock}) ->
    <<144:8>>;
enc(xchg, [{gpr, F_r}, ax], P = {0, 0, F_lock})
    when F_r >= 0, F_r =< 7, F_r =/= 0 ->
    <<18:5,F_r:3>>;
enc(xchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<134:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(xchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<135:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(lea,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<141:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(les,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<196:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(lds,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<197:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc(xlatb, [], P = {F_seg, 0, F_lock}) ->
    <<215:8>>;
enc(push, [{gpr, F_r}], P = {0, 0, F_lock}) when F_r >= 0, F_r =< 7 ->
    <<10:5,F_r:3>>;
enc(pop, [{gpr, F_r}], P = {0, 0, F_lock}) when F_r >= 0, F_r =< 7 ->
    <<11:5,F_r:3>>;
enc(push, [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmsv(F_m_mod, 6, F_m_rm, P, F_m_ext))/bitstring>>;
enc(pop, [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<143:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmsv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc(push, [{sreg, F_s}], P = {0, 0, F_lock}) when F_s >= 0, F_s =< 3 ->
    <<0:3,F_s:2,6:3>>;
enc(pop, [{sreg, F_s}], P = {0, 0, F_lock}) when F_s >= 0, F_s =< 3, F_s =/= 1 ->
    <<0:3,F_s:2,7:3>>;
enc(push, [{immsv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<104:8,(enc_immsv(P, F_i_ext))/bitstring>>;
enc(push, [{i, F_i}], P = {0, 0, F_lock}) when F_i >= -128, F_i =< 127 ->
    <<106:8,F_i:8/signed>>;
enc(Name, As, P) ->
    enc_2(Name, As, P).
enc_2(pusha, [], P = {0, 0, F_lock}) ->
    <<96:8>>;
enc_2(popa, [], P = {0, 0, F_lock}) ->
    <<97:8>>;
enc_2(pushf, [], P = {0, 0, F_lock}) ->
    <<156:8>>;
enc_2(popf, [], P = {0, 0, F_lock}) ->
    <<157:8>>;
enc_2(enter, [{n, F_n}, {level, F_level}], P = {0, 0, F_lock})
    when F_n >= 0, F_n =< 65535, F_level >= 0, F_level =< 255 ->
    <<200:8,F_n:16/little,F_level:8>>;
enc_2(leave, [], P = {0, 0, F_lock}) ->
    <<201:8>>;
enc_2(add,
      [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2('or',
      [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2(adc,
      [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2(sbb,
      [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2('and',
      [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2(sub,
      [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2('xor',
      [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2(cmp,
      [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<131:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_2(add, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      0:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2('or',
      [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      1:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(adc, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      2:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(sbb, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      3:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2('and',
      [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      4:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(sub, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      5:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2('xor',
      [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      6:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(cmp, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      7:3,
      0:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(add, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      0:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2('or',
      [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      1:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(adc, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      2:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(sbb, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      3:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2('and',
      [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      4:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(sub, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      5:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2('xor',
      [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      6:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(cmp, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      7:3,
      1:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_2(Name, As, P) ->
    enc_3(Name, As, P).
enc_3(add,
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      0:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3('or',
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      1:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(adc,
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      2:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(sbb,
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      3:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3('and',
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      4:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(sub,
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      5:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3('xor',
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      6:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(cmp,
      [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      7:3,
      2:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(add,
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      0:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3('or',
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      1:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(adc,
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      2:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(sbb,
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      3:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3('and',
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      4:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(sub,
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      5:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3('xor',
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      6:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(cmp,
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<0:2,
      7:3,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_3(add, [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,0:3,4:3,F_i:8>>;
enc_3('or', [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,1:3,4:3,F_i:8>>;
enc_3(adc, [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,2:3,4:3,F_i:8>>;
enc_3(sbb, [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,3:3,4:3,F_i:8>>;
enc_3('and', [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,4:3,4:3,F_i:8>>;
enc_3(sub, [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,5:3,4:3,F_i:8>>;
enc_3('xor', [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,6:3,4:3,F_i:8>>;
enc_3(cmp, [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<0:2,7:3,4:3,F_i:8>>;
enc_3(add, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,0:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_3('or', [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,1:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_3(adc, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,2:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_3(sbb, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,3:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_3('and', [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,4:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_3(sub, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,5:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_3(Name, As, P) ->
    enc_4(Name, As, P).
enc_4('xor', [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,6:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_4(cmp, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<0:2,7:3,5:3,(enc_immv(P, F_i_ext))/bitstring>>;
enc_4(add,
      [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4('or',
      [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4(adc,
      [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4(sbb,
      [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4('and',
      [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4(sub,
      [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4('xor',
      [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 6, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4(cmp,
      [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<128:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4(add,
      [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4('or',
      [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4(adc,
      [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4(sbb,
      [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4('and',
      [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4(sub,
      [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4('xor',
      [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4(cmp,
      [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_4(test,
      [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<132:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(test,
      [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<133:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(test, [al, {i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<168:8,F_i:8>>;
enc_4(test, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    <<169:8,(enc_immv(P, F_i_ext))/bitstring>>;
enc_4(inc, [{gpr, F_r}], P = {0, 0, F_lock}) when F_r >= 0, F_r =< 7 ->
    <<8:5,F_r:3>>;
enc_4(dec, [{gpr, F_r}], P = {0, 0, F_lock}) when F_r >= 0, F_r =< 7 ->
    <<9:5,F_r:3>>;
enc_4(inc, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<254:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(dec, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<254:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(inc, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(dec, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(test,
      [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<246:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_4('not', [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_4(Name, As, P) ->
    enc_5(Name, As, P).
enc_5(neg, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(mul, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(imul, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5('div', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 6, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(idiv, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(test,
      [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_5('not', [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(neg, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(mul, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(imul, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5('div', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(idiv, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(imul,
      [{gpr, F_m_r},
       {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
       {immv, F_i_ext}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<105:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring,
      (enc_immv(P, F_i_ext))/bitstring>>;
enc_5(imul,
      [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= -128,
        F_i =< 127 ->
    <<107:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8/signed>>;
enc_5(rol,
      [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(ror,
      [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(rcl,
      [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(rcr,
      [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(shl,
      [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(shr,
      [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(sar,
      [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(rol,
      [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(ror,
      [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(rcl,
      [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(rcr,
      [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(shl,
      [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(shr,
      [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(sar,
      [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
      P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(rol, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(ror, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring>>;
enc_5(Name, As, P) ->
    enc_6(Name, As, P).
enc_6(rcl, [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(rcr, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(shl, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(shr, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(sar, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(rol, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(ror, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(rcl, [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(rcr, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(shl, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(shr, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(sar, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring>>;
enc_6(rol,
      [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(ror,
      [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(rcl,
      [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(rcr,
      [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(shl,
      [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(shr,
      [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(sar,
      [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<192:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(rol,
      [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(ror,
      [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(rcl,
      [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(rcr,
      [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(shl,
      [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(shr,
      [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(sar,
      [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<193:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/bitstring,
      F_i:8>>;
enc_6(cbw, [], P = {0, 0, F_lock}) ->
    <<152:8>>;
enc_6(cwd, [], P = {0, 0, F_lock}) ->
    <<153:8>>;
enc_6(daa, [], P = {0, 0, F_lock}) ->
    <<39:8>>;
enc_6(das, [], P = {0, 0, F_lock}) ->
    <<47:8>>;
enc_6(Name, As, P) ->
    enc_7(Name, As, P).
enc_7(aaa, [], P = {0, 0, F_lock}) ->
    <<55:8>>;
enc_7(aas, [], P = {0, 0, F_lock}) ->
    <<63:8>>;
enc_7(aam, [{i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<212:8,F_i:8>>;
enc_7(aad, [{i, F_i}], P = {0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<213:8,F_i:8>>;
enc_7(movsb, [], P = {F_seg, F_rep, F_lock}) ->
    <<164:8>>;
enc_7(movsw, [], P = {F_seg, F_rep, F_lock}) ->
    <<165:8>>;
enc_7(cmpsb, [], P = {F_seg, F_rep, F_lock}) ->
    <<166:8>>;
enc_7(cmpsw, [], P = {F_seg, F_rep, F_lock}) ->
    <<167:8>>;
enc_7(stosb, [], P = {0, F_rep, F_lock}) ->
    <<170:8>>;
enc_7(stosw, [], P = {0, F_rep, F_lock}) ->
    <<171:8>>;
enc_7(lodsb, [], P = {F_seg, F_rep, F_lock}) ->
    <<172:8>>;
enc_7(lodsw, [], P = {F_seg, F_rep, F_lock}) ->
    <<173:8>>;
enc_7(scasb, [], P = {0, F_rep, F_lock}) ->
    <<174:8>>;
enc_7(scasw, [], P = {0, F_rep, F_lock}) ->
    <<175:8>>;
enc_7(insb, [], P = {0, F_rep, F_lock}) ->
    <<108:8>>;
enc_7(insw, [], P = {0, F_rep, F_lock}) ->
    <<109:8>>;
enc_7(outsb, [], P = {F_seg, F_rep, F_lock}) ->
    <<110:8>>;
enc_7(outsw, [], P = {F_seg, F_rep, F_lock}) ->
    <<111:8>>;
enc_7(jo, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,0:4,F_d:8/signed>>;
enc_7(jno, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,1:4,F_d:8/signed>>;
enc_7(jb, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,2:4,F_d:8/signed>>;
enc_7(jae, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,3:4,F_d:8/signed>>;
enc_7(je, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,4:4,F_d:8/signed>>;
enc_7(jne, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,5:4,F_d:8/signed>>;
enc_7(jbe, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,6:4,F_d:8/signed>>;
enc_7(ja, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,7:4,F_d:8/signed>>;
enc_7(js, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,8:4,F_d:8/signed>>;
enc_7(jns, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,9:4,F_d:8/signed>>;
enc_7(jp, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,10:4,F_d:8/signed>>;
enc_7(jnp, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,11:4,F_d:8/signed>>;
enc_7(Name, As, P) ->
    enc_8(Name, As, P).
enc_8(jl, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,12:4,F_d:8/signed>>;
enc_8(jge, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,13:4,F_d:8/signed>>;
enc_8(jle, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,14:4,F_d:8/signed>>;
enc_8(jg, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,15:4,F_d:8/signed>>;
enc_8(jmp, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<235:8,F_d:8/signed>>;
enc_8(jmp, [{rel16, F_d}], P = {0, 0, F_lock})
    when F_d >= -32768, F_d =< 32767 ->
    <<233:8,F_d:16/signed-little>>;
enc_8(call, [{rel16, F_d}], P = {0, 0, F_lock})
    when F_d >= -32768, F_d =< 32767 ->
    <<232:8,F_d:16/signed-little>>;
enc_8(call, [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmn(F_m_mod, 2, F_m_rm, P, F_m_ext))/bitstring>>;
enc_8(jmp, [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmn(F_m_mod, 4, F_m_rm, P, F_m_ext))/bitstring>>;
enc_8(call, [{s, F_s}, {o, F_o}], P = {0, 0, F_lock})
    when F_o >= 0, F_o =< 65535, F_s >= 0, F_s =< 65535 ->
    <<154:8,F_o:16/little,F_s:16/little>>;
enc_8(jmp, [{s, F_s}, {o, F_o}], P = {0, 0, F_lock})
    when F_o >= 0, F_o =< 65535, F_s >= 0, F_s =< 65535 ->
    <<234:8,F_o:16/little,F_s:16/little>>;
enc_8(call, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 3, F_m_rm, P, F_m_ext))/bitstring>>;
enc_8(jmp, [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 5, F_m_rm, P, F_m_ext))/bitstring>>;
enc_8(ret, [], P = {0, 0, F_lock}) ->
    <<195:8>>;
enc_8(ret, [{n, F_n}], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 65535 ->
    <<194:8,F_n:16/little>>;
enc_8(retf, [], P = {0, 0, F_lock}) ->
    <<203:8>>;
enc_8(retf, [{n, F_n}], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 65535 ->
    <<202:8,F_n:16/little>>;
enc_8(loopne, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<224:8,F_d:8/signed>>;
enc_8(loope, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<225:8,F_d:8/signed>>;
enc_8(loop, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<226:8,F_d:8/signed>>;
enc_8(jcxz, [{rel8, F_d}], P = {0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<227:8,F_d:8/signed>>;
enc_8(int3, [], P = {0, 0, F_lock}) ->
    <<204:8>>;
enc_8(int, [{n, F_n}], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<205:8,F_n:8>>;
enc_8(into, [], P = {0, 0, F_lock}) ->
    <<206:8>>;
enc_8(iret, [], P = {0, 0, F_lock}) ->
    <<207:8>>;
enc_8(bound,
      [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
      P = {F_seg, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<98:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/bitstring>>;
enc_8(in, [al, {n, F_n}], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<228:8,F_n:8>>;
enc_8(in, [ax, {n, F_n}], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<229:8,F_n:8>>;
enc_8(out, [{n, F_n}, al], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<230:8,F_n:8>>;
enc_8(out, [{n, F_n}, ax], P = {0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<231:8,F_n:8>>;
enc_8(Name, As, P) ->
    enc_9(Name, As, P).
enc_9(in, [al, dx], P = {0, 0, F_lock}) ->
    <<236:8>>;
enc_9(in, [ax, dx], P = {0, 0, F_lock}) ->
    <<237:8>>;
enc_9(out, [dx, al], P = {0, 0, F_lock}) ->
    <<238:8>>;
enc_9(out, [dx, ax], P = {0, 0, F_lock}) ->
    <<239:8>>;
enc_9(sahf, [], P = {0, 0, F_lock}) ->
    <<158:8>>;
enc_9(lahf, [], P = {0, 0, F_lock}) ->
    <<159:8>>;
enc_9(cmc, [], P = {0, 0, F_lock}) ->
    <<245:8>>;
enc_9(clc, [], P = {0, 0, F_lock}) ->
    <<248:8>>;
enc_9(stc, [], P = {0, 0, F_lock}) ->
    <<249:8>>;
enc_9(cli, [], P = {0, 0, F_lock}) ->
    <<250:8>>;
enc_9(sti, [], P = {0, 0, F_lock}) ->
    <<251:8>>;
enc_9(cld, [], P = {0, 0, F_lock}) ->
    <<252:8>>;
enc_9(std, [], P = {0, 0, F_lock}) ->
    <<253:8>>;
enc_9(fwait, [], P = {0, 0, F_lock}) ->
    <<155:8>>;
enc_9(hlt, [], P = {0, 0, F_lock}) ->
    <<244:8>>;
enc_9(Name, As, P) ->
    error({no_such_instruction, {Name, As, P}}).
form(mov, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {1, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {2, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, 0, F_lock}) ->
    {3, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, 0, F_lock}) ->
    {4, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov, [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock})
    when F_m_r < 4 ->
    {5, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{sreg, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, 0, F_lock})
    when
        F_m_r < 4
        andalso
        F_m_r =/= 1 ->
    {6, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov, [al, {moffs, F_m_ext}], P = {F_seg, 0, F_lock}) ->
    {7, [F_m_ext]};
form(mov, [ax, {moffs, F_m_ext}], P = {F_seg, 0, F_lock}) ->
    {8, [F_m_ext]};
form(mov, [{moffs, F_m_ext}, al], P = {F_seg, 0, F_lock}) ->
    {9, [F_m_ext]};
form(mov, [{moffs, F_m_ext}, ax], P = {F_seg, 0, F_lock}) ->
    {10, [F_m_ext]};
form(mov, [{gpr, F_r}, {i, F_i}], P = {0, 0, F_lock}) ->
    {11, [F_r, F_i]};
form(mov, [{gpr, F_r}, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {12, [F_r, F_i_ext]};
form(mov,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, 0, F_lock}) ->
    {13, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(mov,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, 0, F_lock}) ->
    {14, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(nop, [], P = {0, 0, F_lock}) ->
    {15, []};
form(xchg, [{gpr, F_r}, ax], P = {0, 0, F_lock}) when F_r =/= 0 ->
    {16, [F_r]};
form(xchg, [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {17, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xchg, [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {18, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lea,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, 0, F_lock}) ->
    {19, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(les,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, 0, F_lock}) ->
    {20, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lds,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, 0, F_lock}) ->
    {21, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xlatb, [], P = {F_seg, 0, F_lock}) ->
    {22, []};
form(push, [{gpr, F_r}], P = {0, 0, F_lock}) ->
    {23, [F_r]};
form(pop, [{gpr, F_r}], P = {0, 0, F_lock}) ->
    {24, [F_r]};
form(push, [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {25, [F_m_mod, F_m_rm, F_m_ext]};
form(pop, [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {26, [F_m_mod, F_m_rm, F_m_ext]};
form(push, [{sreg, F_s}], P = {0, 0, F_lock}) ->
    {27, [F_s]};
form(pop, [{sreg, F_s}], P = {0, 0, F_lock}) when F_s =/= 1 ->
    {28, [F_s]};
form(push, [{immsv, F_i_ext}], P = {0, 0, F_lock}) ->
    {29, [F_i_ext]};
form(push, [{i, F_i}], P = {0, 0, F_lock}) ->
    {30, [F_i]};
form(Name, As, P) ->
    form_2(Name, As, P).
form_2(pusha, [], P = {0, 0, F_lock}) ->
    {31, []};
form_2(popa, [], P = {0, 0, F_lock}) ->
    {32, []};
form_2(pushf, [], P = {0, 0, F_lock}) ->
    {33, []};
form_2(popf, [], P = {0, 0, F_lock}) ->
    {34, []};
form_2(enter, [{n, F_n}, {level, F_level}], P = {0, 0, F_lock}) ->
    {35, [F_n, F_level]};
form_2(leave, [], P = {0, 0, F_lock}) ->
    {36, []};
form_2(add,
       [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {37, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2('or',
       [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {38, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2(adc,
       [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {39, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2(sbb,
       [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {40, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2('and',
       [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {41, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2(sub,
       [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {42, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2('xor',
       [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {43, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2(cmp,
       [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {44, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_2(add,
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {45, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2('or',
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {46, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(adc,
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {47, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(sbb,
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {48, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2('and',
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {49, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(sub,
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {50, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2('xor',
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {51, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(cmp,
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {52, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(add,
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {53, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2('or',
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {54, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(adc,
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {55, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(sbb,
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {56, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2('and',
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {57, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(sub,
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {58, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2('xor',
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {59, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(cmp,
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {60, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_2(Name, As, P) ->
    form_3(Name, As, P).
form_3(add,
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {61, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3('or',
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {62, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(adc,
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {63, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(sbb,
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {64, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3('and',
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {65, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(sub,
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {66, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3('xor',
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {67, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(cmp,
       [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {68, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(add,
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {69, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3('or',
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {70, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(adc,
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {71, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(sbb,
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {72, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3('and',
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {73, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(sub,
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {74, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3('xor',
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {75, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(cmp,
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {76, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_3(add, [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {77, [F_i]};
form_3('or', [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {78, [F_i]};
form_3(adc, [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {79, [F_i]};
form_3(sbb, [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {80, [F_i]};
form_3('and', [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {81, [F_i]};
form_3(sub, [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {82, [F_i]};
form_3('xor', [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {83, [F_i]};
form_3(cmp, [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {84, [F_i]};
form_3(add, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {85, [F_i_ext]};
form_3('or', [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {86, [F_i_ext]};
form_3(adc, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {87, [F_i_ext]};
form_3(sbb, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {88, [F_i_ext]};
form_3('and', [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {89, [F_i_ext]};
form_3(sub, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {90, [F_i_ext]};
form_3(Name, As, P) ->
    form_4(Name, As, P).
form_4('xor', [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {91, [F_i_ext]};
form_4(cmp, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {92, [F_i_ext]};
form_4(add,
       [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {93, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4('or',
       [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {94, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4(adc,
       [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {95, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4(sbb,
       [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {96, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4('and',
       [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {97, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4(sub,
       [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {98, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4('xor',
       [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {99, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4(cmp,
       [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {100, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4(add,
       [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {101, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4('or',
       [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {102, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4(adc,
       [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {103, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4(sbb,
       [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {104, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4('and',
       [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {105, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4(sub,
       [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {106, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4('xor',
       [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {107, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4(cmp,
       [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {108, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_4(test,
       [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {109, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_4(test,
       [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {110, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_4(test, [al, {i, F_i}], P = {0, 0, F_lock}) ->
    {111, [F_i]};
form_4(test, [ax, {immv, F_i_ext}], P = {0, 0, F_lock}) ->
    {112, [F_i_ext]};
form_4(inc, [{gpr, F_r}], P = {0, 0, F_lock}) ->
    {113, [F_r]};
form_4(dec, [{gpr, F_r}], P = {0, 0, F_lock}) ->
    {114, [F_r]};
form_4(inc, [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {115, [F_m_mod, F_m_rm, F_m_ext]};
form_4(dec, [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {116, [F_m_mod, F_m_rm, F_m_ext]};
form_4(inc, [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {117, [F_m_mod, F_m_rm, F_m_ext]};
form_4(dec, [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {118, [F_m_mod, F_m_rm, F_m_ext]};
form_4(test,
       [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {119, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_4('not', [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {120, [F_m_mod, F_m_rm, F_m_ext]};
form_4(Name, As, P) ->
    form_5(Name, As, P).
form_5(neg, [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {121, [F_m_mod, F_m_rm, F_m_ext]};
form_5(mul, [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {122, [F_m_mod, F_m_rm, F_m_ext]};
form_5(imul, [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {123, [F_m_mod, F_m_rm, F_m_ext]};
form_5('div', [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {124, [F_m_mod, F_m_rm, F_m_ext]};
form_5(idiv, [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {125, [F_m_mod, F_m_rm, F_m_ext]};
form_5(test,
       [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {126, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form_5('not', [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {127, [F_m_mod, F_m_rm, F_m_ext]};
form_5(neg, [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {128, [F_m_mod, F_m_rm, F_m_ext]};
form_5(mul, [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {129, [F_m_mod, F_m_rm, F_m_ext]};
form_5(imul, [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {130, [F_m_mod, F_m_rm, F_m_ext]};
form_5('div', [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {131, [F_m_mod, F_m_rm, F_m_ext]};
form_5(idiv, [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {132, [F_m_mod, F_m_rm, F_m_ext]};
form_5(imul,
       [{gpr, F_m_r},
        {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}},
        {immv, F_i_ext}],
       P = {F_seg, 0, F_lock}) ->
    {133, [F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext]};
form_5(imul,
       [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {134, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form_5(rol,
       [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {135, [F_m_mod, F_m_rm, F_m_ext]};
form_5(ror,
       [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {136, [F_m_mod, F_m_rm, F_m_ext]};
form_5(rcl,
       [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {137, [F_m_mod, F_m_rm, F_m_ext]};
form_5(rcr,
       [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {138, [F_m_mod, F_m_rm, F_m_ext]};
form_5(shl,
       [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {139, [F_m_mod, F_m_rm, F_m_ext]};
form_5(shr,
       [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {140, [F_m_mod, F_m_rm, F_m_ext]};
form_5(sar,
       [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {141, [F_m_mod, F_m_rm, F_m_ext]};
form_5(rol,
       [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {142, [F_m_mod, F_m_rm, F_m_ext]};
form_5(ror,
       [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {143, [F_m_mod, F_m_rm, F_m_ext]};
form_5(rcl,
       [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {144, [F_m_mod, F_m_rm, F_m_ext]};
form_5(rcr,
       [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {145, [F_m_mod, F_m_rm, F_m_ext]};
form_5(shl,
       [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {146, [F_m_mod, F_m_rm, F_m_ext]};
form_5(shr,
       [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {147, [F_m_mod, F_m_rm, F_m_ext]};
form_5(sar,
       [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
       P = {F_seg, 0, F_lock}) ->
    {148, [F_m_mod, F_m_rm, F_m_ext]};
form_5(rol,
       [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {149, [F_m_mod, F_m_rm, F_m_ext]};
form_5(ror,
       [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {150, [F_m_mod, F_m_rm, F_m_ext]};
form_5(Name, As, P) ->
    form_6(Name, As, P).
form_6(rcl,
       [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {151, [F_m_mod, F_m_rm, F_m_ext]};
form_6(rcr,
       [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {152, [F_m_mod, F_m_rm, F_m_ext]};
form_6(shl,
       [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {153, [F_m_mod, F_m_rm, F_m_ext]};
form_6(shr,
       [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {154, [F_m_mod, F_m_rm, F_m_ext]};
form_6(sar,
       [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {155, [F_m_mod, F_m_rm, F_m_ext]};
form_6(rol,
       [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {156, [F_m_mod, F_m_rm, F_m_ext]};
form_6(ror,
       [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {157, [F_m_mod, F_m_rm, F_m_ext]};
form_6(rcl,
       [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {158, [F_m_mod, F_m_rm, F_m_ext]};
form_6(rcr,
       [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {159, [F_m_mod, F_m_rm, F_m_ext]};
form_6(shl,
       [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {160, [F_m_mod, F_m_rm, F_m_ext]};
form_6(shr,
       [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {161, [F_m_mod, F_m_rm, F_m_ext]};
form_6(sar,
       [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
       P = {F_seg, 0, F_lock}) ->
    {162, [F_m_mod, F_m_rm, F_m_ext]};
form_6(rol,
       [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {163, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(ror,
       [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {164, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(rcl,
       [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {165, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(rcr,
       [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {166, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(shl,
       [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {167, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(shr,
       [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {168, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(sar,
       [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {169, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(rol,
       [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {170, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(ror,
       [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {171, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(rcl,
       [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {172, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(rcr,
       [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {173, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(shl,
       [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {174, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(shr,
       [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {175, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(sar,
       [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
       P = {F_seg, 0, F_lock}) ->
    {176, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form_6(cbw, [], P = {0, 0, F_lock}) ->
    {177, []};
form_6(cwd, [], P = {0, 0, F_lock}) ->
    {178, []};
form_6(daa, [], P = {0, 0, F_lock}) ->
    {179, []};
form_6(das, [], P = {0, 0, F_lock}) ->
    {180, []};
form_6(Name, As, P) ->
    form_7(Name, As, P).
form_7(aaa, [], P = {0, 0, F_lock}) ->
    {181, []};
form_7(aas, [], P = {0, 0, F_lock}) ->
    {182, []};
form_7(aam, [{i, F_i}], P = {0, 0, F_lock}) ->
    {183, [F_i]};
form_7(aad, [{i, F_i}], P = {0, 0, F_lock}) ->
    {184, [F_i]};
form_7(movsb, [], P = {F_seg, F_rep, F_lock}) ->
    {185, []};
form_7(movsw, [], P = {F_seg, F_rep, F_lock}) ->
    {186, []};
form_7(cmpsb, [], P = {F_seg, F_rep, F_lock}) ->
    {187, []};
form_7(cmpsw, [], P = {F_seg, F_rep, F_lock}) ->
    {188, []};
form_7(stosb, [], P = {0, F_rep, F_lock}) ->
    {189, []};
form_7(stosw, [], P = {0, F_rep, F_lock}) ->
    {190, []};
form_7(lodsb, [], P = {F_seg, F_rep, F_lock}) ->
    {191, []};
form_7(lodsw, [], P = {F_seg, F_rep, F_lock}) ->
    {192, []};
form_7(scasb, [], P = {0, F_rep, F_lock}) ->
    {193, []};
form_7(scasw, [], P = {0, F_rep, F_lock}) ->
    {194, []};
form_7(insb, [], P = {0, F_rep, F_lock}) ->
    {195, []};
form_7(insw, [], P = {0, F_rep, F_lock}) ->
    {196, []};
form_7(outsb, [], P = {F_seg, F_rep, F_lock}) ->
    {197, []};
form_7(outsw, [], P = {F_seg, F_rep, F_lock}) ->
    {198, []};
form_7(jo, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {199, [F_d]};
form_7(jno, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {200, [F_d]};
form_7(jb, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {201, [F_d]};
form_7(jae, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {202, [F_d]};
form_7(je, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {203, [F_d]};
form_7(jne, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {204, [F_d]};
form_7(jbe, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {205, [F_d]};
form_7(ja, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {206, [F_d]};
form_7(js, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {207, [F_d]};
form_7(jns, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {208, [F_d]};
form_7(jp, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {209, [F_d]};
form_7(jnp, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {210, [F_d]};
form_7(Name, As, P) ->
    form_8(Name, As, P).
form_8(jl, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {211, [F_d]};
form_8(jge, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {212, [F_d]};
form_8(jle, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {213, [F_d]};
form_8(jg, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {214, [F_d]};
form_8(jmp, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {215, [F_d]};
form_8(jmp, [{rel16, F_d}], P = {0, 0, F_lock}) ->
    {216, [F_d]};
form_8(call, [{rel16, F_d}], P = {0, 0, F_lock}) ->
    {217, [F_d]};
form_8(call, [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {218, [F_m_mod, F_m_rm, F_m_ext]};
form_8(jmp, [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {219, [F_m_mod, F_m_rm, F_m_ext]};
form_8(call, [{s, F_s}, {o, F_o}], P = {0, 0, F_lock}) ->
    {220, [F_o, F_s]};
form_8(jmp, [{s, F_s}, {o, F_o}], P = {0, 0, F_lock}) ->
    {221, [F_o, F_s]};
form_8(call, [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {222, [F_m_mod, F_m_rm, F_m_ext]};
form_8(jmp, [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}], P = {F_seg, 0, F_lock}) ->
    {223, [F_m_mod, F_m_rm, F_m_ext]};
form_8(ret, [], P = {0, 0, F_lock}) ->
    {224, []};
form_8(ret, [{n, F_n}], P = {0, 0, F_lock}) ->
    {225, [F_n]};
form_8(retf, [], P = {0, 0, F_lock}) ->
    {226, []};
form_8(retf, [{n, F_n}], P = {0, 0, F_lock}) ->
    {227, [F_n]};
form_8(loopne, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {228, [F_d]};
form_8(loope, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {229, [F_d]};
form_8(loop, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {230, [F_d]};
form_8(jcxz, [{rel8, F_d}], P = {0, 0, F_lock}) ->
    {231, [F_d]};
form_8(int3, [], P = {0, 0, F_lock}) ->
    {232, []};
form_8(int, [{n, F_n}], P = {0, 0, F_lock}) ->
    {233, [F_n]};
form_8(into, [], P = {0, 0, F_lock}) ->
    {234, []};
form_8(iret, [], P = {0, 0, F_lock}) ->
    {235, []};
form_8(bound,
       [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
       P = {F_seg, 0, F_lock}) ->
    {236, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form_8(in, [al, {n, F_n}], P = {0, 0, F_lock}) ->
    {237, [F_n]};
form_8(in, [ax, {n, F_n}], P = {0, 0, F_lock}) ->
    {238, [F_n]};
form_8(out, [{n, F_n}, al], P = {0, 0, F_lock}) ->
    {239, [F_n]};
form_8(out, [{n, F_n}, ax], P = {0, 0, F_lock}) ->
    {240, [F_n]};
form_8(Name, As, P) ->
    form_9(Name, As, P).
form_9(in, [al, dx], P = {0, 0, F_lock}) ->
    {241, []};
form_9(in, [ax, dx], P = {0, 0, F_lock}) ->
    {242, []};
form_9(out, [dx, al], P = {0, 0, F_lock}) ->
    {243, []};
form_9(out, [dx, ax], P = {0, 0, F_lock}) ->
    {244, []};
form_9(sahf, [], P = {0, 0, F_lock}) ->
    {245, []};
form_9(lahf, [], P = {0, 0, F_lock}) ->
    {246, []};
form_9(cmc, [], P = {0, 0, F_lock}) ->
    {247, []};
form_9(clc, [], P = {0, 0, F_lock}) ->
    {248, []};
form_9(stc, [], P = {0, 0, F_lock}) ->
    {249, []};
form_9(cli, [], P = {0, 0, F_lock}) ->
    {250, []};
form_9(sti, [], P = {0, 0, F_lock}) ->
    {251, []};
form_9(cld, [], P = {0, 0, F_lock}) ->
    {252, []};
form_9(std, [], P = {0, 0, F_lock}) ->
    {253, []};
form_9(fwait, [], P = {0, 0, F_lock}) ->
    {254, []};
form_9(hlt, [], P = {0, 0, F_lock}) ->
    {255, []};
form_9(Name, As, P) ->
    false.
enc_immsv(P = {0, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_immsv(_, Ext) ->
    error({no_such_instruction, {immsv, Ext}}).
enc_immv(P = {0, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_immv(_, Ext) ->
    error({no_such_instruction, {immv, Ext}}).
enc_memory(0, 6, P = {F_seg, F_rep, F_lock}, {F_d})
    when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_memory(0, F_rm, P = {F_seg, F_rep, F_lock}, {}) when F_rm =/= 6 ->
    <<>>;
enc_memory(1, F_rm, P = {F_seg, F_rep, F_lock}, {F_d})
    when F_d >= -128, F_d =< 127 ->
    <<F_d:8/signed>>;
enc_memory(2, F_rm, P = {F_seg, F_rep, F_lock}, {F_d})
    when F_d >= -32768, F_d =< 32767 ->
    <<F_d:16/signed-little>>;
enc_memory(_, _, _, Ext) ->
    error({no_such_instruction, {memory, Ext}}).
enc_mm(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_mm(_, _, _, _, Ext) ->
    error({no_such_instruction, {mm, Ext}}).
enc_moffs(P = {F_seg, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_moffs(_, Ext) ->
    error({no_such_instruction, {moffs, Ext}}).
enc_rmb(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmb(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_rmb(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmb, Ext}}).
enc_rmn(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmn(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_rmn(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmn, Ext}}).
enc_rms(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}) ->
    <<>>;
enc_rms(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_rms(_, _, _, _, Ext) ->
    error({no_such_instruction, {rms, Ext}}).
enc_rmsv(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmsv(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_rmsv(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmsv, Ext}}).
enc_rmv(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmv(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_rmv(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmv, Ext}}).
enc_rmw(3, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmw(F_mod, F_r, F_rm, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/bitstring>>;
enc_rmw(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmw, Ext}}).
mode_form(immsv, {}, P = {0, 0, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(immv, {}, P = {0, 0, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(memory, {0, 6}, P = {F_seg, F_rep, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(memory, {0, F_rm}, P = {F_seg, F_rep, F_lock}, {}) when F_rm =/= 6 ->
    {2, []};
mode_form(memory, {1, F_rm}, P = {F_seg, F_rep, F_lock}, {F_d}) ->
    {3, [F_d]};
mode_form(memory, {2, F_rm}, P = {F_seg, F_rep, F_lock}, {F_d}) ->
    {4, [F_d]};
mode_form(mm, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    {1, [F_a_ext]};
mode_form(moffs, {}, P = {F_seg, 0, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(rmb, {3, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {}) ->
    {1, []};
mode_form(rmb, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmn, {3, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {}) ->
    {1, []};
mode_form(rmn, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rms, {3, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {}) ->
    {1, []};
mode_form(rms, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmsv, {3, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {}) ->
    {1, []};
mode_form(rmsv, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmv, {3, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {}) ->
    {1, []};
mode_form(rmv, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmw, {3, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {}) ->
    {1, []};
mode_form(rmw, {F_mod, F_r, F_rm}, P = {F_seg, F_rep, F_lock}, {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(_, _, _, _) ->
    false.
info() ->
    #{addrsize => 20,
      endian => little,
      fields => ["seg", "rep", "lock"],
      hex => "0x",
      names =>
          #{"ea16" =>
                [{0, "bx+si"},
                 {1, "bx+di"},
                 {2, "bp+si"},
                 {3, "bp+di"},
                 {4, "si"},
                 {5, "di"},
                 {6, "bp"},
                 {7, "bx"}],
            "gpr" =>
                [{0, "al"},
                 {1, "cl"},
                 {2, "dl"},
                 {3, "bl"},
                 {4, "ah"},
                 {5, "ch"},
                 {6, "dh"},
                 {7, "bh"},
                 {32, "ax"},
                 {33, "cx"},
                 {34, "dx"},
                 {35, "bx"},
                 {36, "sp"},
                 {37, "bp"},
                 {38, "si"},
                 {39, "di"}],
            "seg_abs" =>
                [{0, "ds:"}, {1, "es:"}, {2, "cs:"}, {3, "ss:"}, {4, "ds:"}],
            "seg_name" =>
                [{0, []}, {1, "es:"}, {2, "cs:"}, {3, "ss:"}, {4, "ds:"}],
            "sreg" => [{0, "es"}, {1, "cs"}, {2, "ss"}, {3, "ds"}]},
      prefixes => ["es", "cs", "ss", "ds", "repnz", "rep", "lock"],
      pseudos => [],
      set =>
          [{"es", "seg", 1},
           {"cs", "seg", 2},
           {"ss", "seg", 3},
           {"ds", "seg", 4},
           {"repnz", "rep", 1},
           {"rep", "rep", 2},
           {"lock", "lock", 1}],
      unit => 1,
      word => 16}.
syntax() ->
    {[{"mov",
       {1,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {2,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {3,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {4,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {5,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "sreg"}}]},
       [{tag, "rms", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {6,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "sreg"}},
         44,
         {arg, {mode, "rmw", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "sreg", ["m.r"]},
        {tag, "rmw", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {7,
        ["m.ext"],
        [{"rep", 0}],
        [{id, "al"}, 44, {arg, {mode, "moffs", [], "m.ext"}}]},
       [{lit, "al"}, {tag, "moffs", ["m.ext"]}]},
      {"mov",
       {8,
        ["m.ext"],
        [{"rep", 0}],
        [{id, "ax"}, 44, {arg, {mode, "moffs", [], "m.ext"}}]},
       [{lit, "ax"}, {tag, "moffs", ["m.ext"]}]},
      {"mov",
       {9,
        ["m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "moffs", [], "m.ext"}}, 44, {id, "al"}]},
       [{tag, "moffs", ["m.ext"]}, {lit, "al"}]},
      {"mov",
       {10,
        ["m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "moffs", [], "m.ext"}}, 44, {id, "ax"}]},
       [{tag, "moffs", ["m.ext"]}, {lit, "ax"}]},
      {"mov",
       {11,
        ["r", "i"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "gpr", ["r"]}, {tag, "i", ["i"]}]},
      {"mov",
       {12,
        ["r", "i.ext"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "gpr", ["r"]}, {tag, "immv", ["i.ext"]}]},
      {"mov",
       {13,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"mov",
       {14,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"nop", {15, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"xchg",
       {16,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "ax"}]},
       [{tag, "gpr", ["r"]}, {lit, "ax"}]},
      {"xchg",
       {17,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xchg",
       {18,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lea",
       {19,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"les",
       {20,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lds",
       {21,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xlatb", {22, [], [{"rep", 0}], []}, []},
      {"push",
       {23,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"pop",
       {24,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"push",
       {25,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmsv", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmsv", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"pop",
       {26,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmsv", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmsv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"push",
       {27,
        ["s"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 2, [{[], 0, 0, 1, [{"s", 0, 2, 1}]}], []}, "sreg"}}]},
       [{tag, "sreg", ["s"]}]},
      {"pop",
       {28,
        ["s"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 2, [{[], 0, 0, 1, [{"s", 0, 2, 1}]}], []}, "sreg"}}]},
       [{tag, "sreg", ["s"]}]},
      {"push",
       {29,
        ["i.ext"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {mode, "immsv", [], "i.ext"}}]},
       [{tag, "immsv", ["i.ext"]}]},
      {"push",
       {30, ["i"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "i", 8, signed}}]},
       [{tag, "i", ["i"]}]},
      {"pusha", {31, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"popa", {32, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"pushf", {33, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"popf", {34, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"enter",
       {35,
        ["n", "level"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 16, any}}, 44, {arg, {field, "level", 8, any}}]},
       [{tag, "n", ["n"]}, {tag, "level", ["level"]}]},
      {"leave", {36, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"add",
       {37,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"or",
       {38,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"adc",
       {39,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sbb",
       {40,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"and",
       {41,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sub",
       {42,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"xor",
       {43,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cmp",
       {44,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"add",
       {45,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {46,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {47,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {48,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {49,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {50,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {51,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {52,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {53,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {54,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {55,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {56,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {57,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {58,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {59,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {60,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {61,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {62,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {63,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {64,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {65,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {66,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {67,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {68,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {69,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {70,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {71,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {72,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {73,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {74,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {75,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {76,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {77,
        ["i"],
        [{"op", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"or",
       {78,
        ["i"],
        [{"op", 1}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"adc",
       {79,
        ["i"],
        [{"op", 2}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"sbb",
       {80,
        ["i"],
        [{"op", 3}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"and",
       {81,
        ["i"],
        [{"op", 4}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"sub",
       {82,
        ["i"],
        [{"op", 5}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"xor",
       {83,
        ["i"],
        [{"op", 6}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"cmp",
       {84,
        ["i"],
        [{"op", 7}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"add",
       {85,
        ["i.ext"],
        [{"op", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"or",
       {86,
        ["i.ext"],
        [{"op", 1}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"adc",
       {87,
        ["i.ext"],
        [{"op", 2}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"sbb",
       {88,
        ["i.ext"],
        [{"op", 3}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"and",
       {89,
        ["i.ext"],
        [{"op", 4}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"sub",
       {90,
        ["i.ext"],
        [{"op", 5}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"xor",
       {91,
        ["i.ext"],
        [{"op", 6}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"cmp",
       {92,
        ["i.ext"],
        [{"op", 7}, {"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"add",
       {93,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"or",
       {94,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"adc",
       {95,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sbb",
       {96,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"and",
       {97,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sub",
       {98,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"xor",
       {99,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cmp",
       {100,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"add",
       {101,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"or",
       {102,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"adc",
       {103,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"sbb",
       {104,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"and",
       {105,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"sub",
       {106,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"xor",
       {107,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"cmp",
       {108,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"test",
       {109,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"test",
       {110,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"test",
       {111,
        ["i"],
        [{"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"test",
       {112,
        ["i.ext"],
        [{"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {mode, "immv", [], "i.ext"}}]},
       [{lit, "ax"}, {tag, "immv", ["i.ext"]}]},
      {"inc",
       {113,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"dec",
       {114,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"inc",
       {115,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"dec",
       {116,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"inc",
       {117,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"dec",
       {118,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"test",
       {119,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"not",
       {120,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"neg",
       {121,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"mul",
       {122,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"imul",
       {123,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"div",
       {124,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"idiv",
       {125,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]}]},
      {"test",
       {126,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"not",
       {127,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"neg",
       {128,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"mul",
       {129,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"imul",
       {130,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"div",
       {131,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"idiv",
       {132,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]}]},
      {"imul",
       {133,
        ["m.mod", "m.r", "m.rm", "m.ext", "i.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"imul",
       {134,
        ["m.mod", "m.r", "m.rm", "i", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rol",
       {135,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"ror",
       {136,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcl",
       {137,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcr",
       {138,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shl",
       {139,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shr",
       {140,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"sar",
       {141,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rol",
       {142,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"ror",
       {143,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcl",
       {144,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcr",
       {145,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shl",
       {146,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shr",
       {147,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"sar",
       {148,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rol",
       {149,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"ror",
       {150,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcl",
       {151,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcr",
       {152,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shl",
       {153,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shr",
       {154,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"sar",
       {155,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rol",
       {156,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"ror",
       {157,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcl",
       {158,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcr",
       {159,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shl",
       {160,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shr",
       {161,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"sar",
       {162,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rol",
       {163,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"ror",
       {164,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcl",
       {165,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcr",
       {166,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shl",
       {167,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shr",
       {168,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sar",
       {169,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rol",
       {170,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"ror",
       {171,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcl",
       {172,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcr",
       {173,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shl",
       {174,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shr",
       {175,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sar",
       {176,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cbw", {177, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"cwd", {178, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"daa", {179, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"das", {180, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"aaa", {181, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"aas", {182, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"aam",
       {183, ["i"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "i", 8, any}}]},
       [{tag, "i", ["i"]}]},
      {"aad",
       {184, ["i"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "i", 8, any}}]},
       [{tag, "i", ["i"]}]},
      {"movsb", {185, [], [], []}, []},
      {"movsw", {186, [], [], []}, []},
      {"cmpsb", {187, [], [], []}, []},
      {"cmpsw", {188, [], [], []}, []},
      {"stosb", {189, [], [{"seg", 0}], []}, []},
      {"stosw", {190, [], [{"seg", 0}], []}, []},
      {"lodsb", {191, [], [], []}, []},
      {"lodsw", {192, [], [], []}, []},
      {"scasb", {193, [], [{"seg", 0}], []}, []},
      {"scasw", {194, [], [{"seg", 0}], []}, []},
      {"insb", {195, [], [{"seg", 0}], []}, []},
      {"insw", {196, [], [{"seg", 0}], []}, []},
      {"outsb", {197, [], [], []}, []},
      {"outsw", {198, [], [], []}, []},
      {"jo",
       {199,
        ["d"],
        [{"c", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jno",
       {200,
        ["d"],
        [{"c", 1}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jb",
       {201,
        ["d"],
        [{"c", 2}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jae",
       {202,
        ["d"],
        [{"c", 3}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"je",
       {203,
        ["d"],
        [{"c", 4}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jne",
       {204,
        ["d"],
        [{"c", 5}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jbe",
       {205,
        ["d"],
        [{"c", 6}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"ja",
       {206,
        ["d"],
        [{"c", 7}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"js",
       {207,
        ["d"],
        [{"c", 8}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jns",
       {208,
        ["d"],
        [{"c", 9}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jp",
       {209,
        ["d"],
        [{"c", 10}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jnp",
       {210,
        ["d"],
        [{"c", 11}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jl",
       {211,
        ["d"],
        [{"c", 12}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jge",
       {212,
        ["d"],
        [{"c", 13}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jle",
       {213,
        ["d"],
        [{"c", 14}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jg",
       {214,
        ["d"],
        [{"c", 15}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jmp",
       {215,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jmp",
       {216,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 15, 1}, {"d", 15, 1, -32768}]}],
           [{"d", 16}]}}]},
       [{tag, "rel16", ["d"]}]},
      {"call",
       {217,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 15, 1}, {"d", 15, 1, -32768}]}],
           [{"d", 16}]}}]},
       [{tag, "rel16", ["d"]}]},
      {"call",
       {218,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmn", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmn", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"jmp",
       {219,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmn", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmn", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"call",
       {220,
        ["o", "s"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {field, "s", 16, any}}, 58, {arg, {field, "o", 16, any}}]},
       [{tag, "s", ["s"]}, {tag, "o", ["o"]}]},
      {"jmp",
       {221,
        ["o", "s"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {field, "s", 16, any}}, 58, {arg, {field, "o", 16, any}}]},
       [{tag, "s", ["s"]}, {tag, "o", ["o"]}]},
      {"call",
       {222,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"jmp",
       {223,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"ret", {224, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"ret",
       {225, ["n"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "n", 16, any}}]},
       [{tag, "n", ["n"]}]},
      {"retf", {226, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"retf",
       {227, ["n"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "n", 16, any}}]},
       [{tag, "n", ["n"]}]},
      {"loopne",
       {228,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"loope",
       {229,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"loop",
       {230,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jcxz",
       {231,
        ["d"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 16},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"int3", {232, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"int",
       {233, ["n"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "n", 8, any}}]},
       [{tag, "n", ["n"]}]},
      {"into", {234, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"iret", {235, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"bound",
       {236,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"in",
       {237,
        ["n"],
        [{"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "n", 8, any}}]},
       [{lit, "al"}, {tag, "n", ["n"]}]},
      {"in",
       {238,
        ["n"],
        [{"rep", 0}, {"seg", 0}],
        [{id, "ax"}, 44, {arg, {field, "n", 8, any}}]},
       [{lit, "ax"}, {tag, "n", ["n"]}]},
      {"out",
       {239,
        ["n"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 8, any}}, 44, {id, "al"}]},
       [{tag, "n", ["n"]}, {lit, "al"}]},
      {"out",
       {240,
        ["n"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 8, any}}, 44, {id, "ax"}]},
       [{tag, "n", ["n"]}, {lit, "ax"}]},
      {"in",
       {241, [], [{"rep", 0}, {"seg", 0}], [{id, "al"}, 44, {id, "dx"}]},
       [{lit, "al"}, {lit, "dx"}]},
      {"in",
       {242, [], [{"rep", 0}, {"seg", 0}], [{id, "ax"}, 44, {id, "dx"}]},
       [{lit, "ax"}, {lit, "dx"}]},
      {"out",
       {243, [], [{"rep", 0}, {"seg", 0}], [{id, "dx"}, 44, {id, "al"}]},
       [{lit, "dx"}, {lit, "al"}]},
      {"out",
       {244, [], [{"rep", 0}, {"seg", 0}], [{id, "dx"}, 44, {id, "ax"}]},
       [{lit, "dx"}, {lit, "ax"}]},
      {"sahf", {245, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"lahf", {246, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"cmc", {247, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"clc", {248, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"stc", {249, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"cli", {250, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"sti", {251, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"cld", {252, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"std", {253, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"fwait", {254, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"hlt", {255, [], [{"rep", 0}, {"seg", 0}], []}, []}],
     [{"immsv",
       [],
       [{1, ["d"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "d", 16, any}}]}]},
      {"immv",
       [],
       [{1, ["d"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "d", 16, any}}]}]},
      {"memory",
       ["mod", "rm"],
       [{1,
         ["d"],
         [{"mod", 0}, {"rm", 6}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 16, any}},
          93]},
        {2, [],
         [{"mod", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 3, [{[], 0, 0, 1, [{"rm", 0, 3, 1}]}], []}, "ea16"}},
          93]},
        {3,
         ["d"],
         [{"mod", 1}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 3, [{[], 0, 0, 1, [{"rm", 0, 3, 1}]}], []}, "ea16"}},
          43,
          {arg, {field, "d", 8, signed}},
          93]},
        {4,
         ["d"],
         [{"mod", 2}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 3, [{[], 0, 0, 1, [{"rm", 0, 3, 1}]}], []}, "ea16"}},
          43,
          {arg, {field, "d", 16, signed}},
          93]}]},
      {"mm",
       ["mod", "r", "rm"],
       [{1, ["a.ext"], [], [{arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"moffs",
       [],
       [{1,
         ["d"],
         [{"rep", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 16, any}},
          93]}]},
      {"rmb",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name, {calc, 3, [{[], 0, 0, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "byte"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmn",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name, {calc, 9, [{[], 0, 32, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rms",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name, {calc, 9, [{[], 0, 32, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmsv",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name, {calc, 9, [{[], 0, 32, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmv",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name, {calc, 9, [{[], 0, 32, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmw",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name, {calc, 9, [{[], 0, 32, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]}]}.
