%%% Generated from the x86_32 description by isa_asm_generate. Do not edit
-module(x86_32_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
-export([form/3,mode_form/4]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
string(Text) ->
    isa_asm:string(x86_32_asm, Text).
file(File) ->
    isa_asm:file(x86_32_asm, File).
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
encode(fs, [], []) ->
    <<100:8>>;
encode(gs, [], []) ->
    <<101:8>>;
encode(addr16, [], []) ->
    <<103:8>>;
encode(data16, [], []) ->
    <<102:8>>;
encode(repnz, [], []) ->
    <<242:8>>;
encode(rep, [], []) ->
    <<243:8>>;
encode(lock, [], []) ->
    <<240:8>>;
encode(Name, As, L) ->
    P = {proplists:get_value(seg, L, 0),
         proplists:get_value(adsize, L, 0),
         proplists:get_value(opsize, L, 0),
         proplists:get_value(rep, L, 0),
         proplists:get_value(lock, L, 0)},
    <<(pre(P))/binary,(enc(Name, As, P))/binary>>.
pre({F_seg, F_adsize, F_opsize, F_rep, F_lock}) ->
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
                          F_seg =:= 5 ->
                              <<100:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_seg =:= 6 ->
                              <<101:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_adsize =:= 1 ->
                              <<103:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_opsize =:= 1 ->
                              <<102:8>>;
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
enc(mov,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(mov,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(mov,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(mov,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(mov,
    [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_m_r < 6 ->
    <<140:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(mov,
    [{sreg, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_m_r < 6
        andalso
        F_m_r =/= 1 ->
    <<142:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(mov, [al, {moffs, F_m_ext}], P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    <<160:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(mov, [{moffs, F_m_ext}], P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    <<161:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(mov, [{moffs, F_m_ext}, al], P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    <<162:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(mov, [{moffs, F_m_ext}], P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    <<163:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(mov, [{gpr, F_r}, {i, F_i}], P = {0, 0, 0, 0, F_lock})
    when F_r >= 0, F_r =< 7, F_i >= 0, F_i =< 255 ->
    <<22:5,F_r:3,F_i:8>>;
enc(mov, [{gpr, F_r}, {immv, F_i_ext}], P = {0, 0, F_opsize, 0, F_lock})
    when
        F_r >= 0,
        F_r =< 7,
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    <<23:5,F_r:3,(enc_immv(P, F_i_ext))/binary>>;
enc(mov,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(mov,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<199:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(nop, [], P = {0, 0, 0, 0, F_lock}) ->
    <<144:8>>;
enc(xchg, [{gpr, F_r}], P = {0, 0, F_opsize, 0, F_lock})
    when F_r >= 0, F_r =< 7, F_r =/= 0 ->
    <<18:5,F_r:3>>;
enc(xchg,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(xchg,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lea,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(les,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 1, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lds,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 1, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(xlatb, [], P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    <<215:8>>;
enc(push, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_r >= 0, F_r =< 7 ->
    <<10:5,F_r:3>>;
enc(pop, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_r >= 0, F_r =< 7 ->
    <<11:5,F_r:3>>;
enc(push,
    [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmsv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(pop,
    [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<143:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmsv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(push, [{sreg, F_s}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_s >= 0, F_s =< 3 ->
    <<0:3,F_s:2,6:3>>;
enc(pop, [{sreg, F_s}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_s >= 0, F_s =< 3, F_s =/= 1 ->
    <<0:3,F_s:2,7:3>>;
enc(push, [{immsv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<104:8,(enc_immsv(P, F_i_ext))/binary>>;
enc(push, [{i, F_i}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_i >= -128, F_i =< 127 ->
    <<106:8,F_i:8/signed>>;
enc(pusha, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<96:8>>;
enc(popa, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<97:8>>;
enc(pushf, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<156:8>>;
enc(popf, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<157:8>>;
enc(enter,
    [{n, F_n}, {level, F_level}],
    P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_n >= 0, F_n =< 65535, F_level >= 0, F_level =< 255 ->
    <<200:8,F_n:16/little,F_level:8>>;
enc(leave, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<201:8>>;
enc(add,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc('or',
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc(adc,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc(sbb,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc('and',
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc(sub,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc('xor',
    [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc(cmp,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc(add,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('or',
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(adc,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sbb,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('and',
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sub,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('xor',
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmp,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(add,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('or',
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(adc,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sbb,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('and',
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sub,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('xor',
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmp,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(add,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('or',
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(adc,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sbb,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('and',
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sub,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('xor',
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmp,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(add,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('or',
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(adc,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sbb,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('and',
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(sub,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('xor',
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmp,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(add, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,0:3,4:3,F_i:8>>;
enc('or', [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,1:3,4:3,F_i:8>>;
enc(adc, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,2:3,4:3,F_i:8>>;
enc(sbb, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,3:3,4:3,F_i:8>>;
enc('and', [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,4:3,4:3,F_i:8>>;
enc(sub, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,5:3,4:3,F_i:8>>;
enc('xor', [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,6:3,4:3,F_i:8>>;
enc(cmp, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,7:3,4:3,F_i:8>>;
enc(add, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,0:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc('or', [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,1:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(adc, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,2:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(sbb, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,3:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc('and', [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,4:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(sub, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,5:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc('xor', [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,6:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(cmp, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<0:2,7:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(add,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc('or',
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(adc,
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(sbb,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc('and',
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(sub,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc('xor',
    [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(cmp,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(add,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('or',
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(adc,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(sbb,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('and',
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(sub,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('xor',
    [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(cmp,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(test,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(test,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(test, [al, {i, F_i}], P = {0, 0, 0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<168:8,F_i:8>>;
enc(test, [{immv, F_i_ext}], P = {0, 0, F_opsize, 0, F_lock}) ->
    <<169:8,(enc_immv(P, F_i_ext))/binary>>;
enc(inc, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_r >= 0, F_r =< 7 ->
    <<8:5,F_r:3>>;
enc(dec, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_r >= 0, F_r =< 7 ->
    <<9:5,F_r:3>>;
enc(inc,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<254:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(dec,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<254:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(inc,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(dec,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(test,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc('not',
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(neg,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(mul,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(imul,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc('div',
    [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(idiv,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(test,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('not',
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(neg,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(mul,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(imul,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc('div',
    [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(idiv,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(imul,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(imul,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary,
      F_i:8/signed>>;
enc(rol,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(ror,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(rcl,
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(rcr,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(shl,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(shr,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(sar,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(rol,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(ror,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(rcl,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(rcr,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(shl,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(shr,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(sar,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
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
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(cbw, [], P = {0, 0, 1, 0, F_lock}) ->
    <<152:8>>;
enc(cwd, [], P = {0, 0, 1, 0, F_lock}) ->
    <<153:8>>;
enc(daa, [], P = {0, 0, 0, 0, F_lock}) ->
    <<39:8>>;
enc(das, [], P = {0, 0, 0, 0, F_lock}) ->
    <<47:8>>;
enc(aaa, [], P = {0, 0, 0, 0, F_lock}) ->
    <<55:8>>;
enc(aas, [], P = {0, 0, 0, 0, F_lock}) ->
    <<63:8>>;
enc(aam, [{i, F_i}], P = {0, 0, 0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<212:8,F_i:8>>;
enc(aad, [{i, F_i}], P = {0, 0, 0, 0, F_lock}) when F_i >= 0, F_i =< 255 ->
    <<213:8,F_i:8>>;
enc(movsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<164:8>>;
enc(movsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    <<165:8>>;
enc(cmpsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<166:8>>;
enc(cmpsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    <<167:8>>;
enc(stosb, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    <<170:8>>;
enc(stosw, [], P = {0, F_adsize, 1, F_rep, F_lock}) ->
    <<171:8>>;
enc(lodsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<172:8>>;
enc(lodsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    <<173:8>>;
enc(scasb, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    <<174:8>>;
enc(scasw, [], P = {0, F_adsize, 1, F_rep, F_lock}) ->
    <<175:8>>;
enc(insb, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    <<108:8>>;
enc(insw, [], P = {0, F_adsize, 1, F_rep, F_lock}) ->
    <<109:8>>;
enc(outsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<110:8>>;
enc(outsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    <<111:8>>;
enc(jo, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,0:4,F_d:8/signed>>;
enc(jno, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,1:4,F_d:8/signed>>;
enc(jb, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,2:4,F_d:8/signed>>;
enc(jae, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,3:4,F_d:8/signed>>;
enc(je, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,4:4,F_d:8/signed>>;
enc(jne, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,5:4,F_d:8/signed>>;
enc(jbe, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,6:4,F_d:8/signed>>;
enc(ja, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,7:4,F_d:8/signed>>;
enc(js, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,8:4,F_d:8/signed>>;
enc(jns, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,9:4,F_d:8/signed>>;
enc(jp, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,10:4,F_d:8/signed>>;
enc(jnp, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,11:4,F_d:8/signed>>;
enc(jl, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,12:4,F_d:8/signed>>;
enc(jge, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,13:4,F_d:8/signed>>;
enc(jle, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,14:4,F_d:8/signed>>;
enc(jg, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<7:4,15:4,F_d:8/signed>>;
enc(jmp, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) when F_d >= -128, F_d =< 127 ->
    <<235:8,F_d:8/signed>>;
enc(call,
    [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmn(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(jmp,
    [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmn(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(ret, [], P = {0, F_adsize, 0, 0, F_lock}) ->
    <<195:8>>;
enc(ret, [{n, F_n}], P = {0, F_adsize, 0, 0, F_lock})
    when F_n >= 0, F_n =< 65535 ->
    <<194:8,F_n:16/little>>;
enc(loopne, [{rel8, F_d}], P = {0, F_adsize, 0, 0, F_lock})
    when F_d >= -128, F_d =< 127 ->
    <<224:8,F_d:8/signed>>;
enc(loope, [{rel8, F_d}], P = {0, F_adsize, 0, 0, F_lock})
    when F_d >= -128, F_d =< 127 ->
    <<225:8,F_d:8/signed>>;
enc(loop, [{rel8, F_d}], P = {0, F_adsize, 0, 0, F_lock})
    when F_d >= -128, F_d =< 127 ->
    <<226:8,F_d:8/signed>>;
enc(jcxz, [{rel8, F_d}], P = {0, 1, 0, 0, F_lock})
    when F_d >= -128, F_d =< 127 ->
    <<227:8,F_d:8/signed>>;
enc(int3, [], P = {0, 0, 0, 0, F_lock}) ->
    <<204:8>>;
enc(int, [{n, F_n}], P = {0, 0, 0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<205:8,F_n:8>>;
enc(into, [], P = {0, 0, 0, 0, F_lock}) ->
    <<206:8>>;
enc(bound,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 1, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(in, [al, {n, F_n}], P = {0, 0, 0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<228:8,F_n:8>>;
enc(in, [{n, F_n}], P = {0, 0, F_opsize, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<229:8,F_n:8>>;
enc(out, [{n, F_n}, al], P = {0, 0, 0, 0, F_lock}) when F_n >= 0, F_n =< 255 ->
    <<230:8,F_n:8>>;
enc(out, [{n, F_n}], P = {0, 0, F_opsize, 0, F_lock})
    when F_n >= 0, F_n =< 255 ->
    <<231:8,F_n:8>>;
enc(in, [al, dx], P = {0, 0, 0, 0, F_lock}) ->
    <<236:8>>;
enc(in, [dx], P = {0, 0, F_opsize, 0, F_lock}) ->
    <<237:8>>;
enc(out, [dx, al], P = {0, 0, 0, 0, F_lock}) ->
    <<238:8>>;
enc(out, [dx], P = {0, 0, F_opsize, 0, F_lock}) ->
    <<239:8>>;
enc(sahf, [], P = {0, 0, 0, 0, F_lock}) ->
    <<158:8>>;
enc(lahf, [], P = {0, 0, 0, 0, F_lock}) ->
    <<159:8>>;
enc(cmc, [], P = {0, 0, 0, 0, F_lock}) ->
    <<245:8>>;
enc(clc, [], P = {0, 0, 0, 0, F_lock}) ->
    <<248:8>>;
enc(stc, [], P = {0, 0, 0, 0, F_lock}) ->
    <<249:8>>;
enc(cli, [], P = {0, 0, 0, 0, F_lock}) ->
    <<250:8>>;
enc(sti, [], P = {0, 0, 0, 0, F_lock}) ->
    <<251:8>>;
enc(cld, [], P = {0, 0, 0, 0, F_lock}) ->
    <<252:8>>;
enc(std, [], P = {0, 0, 0, 0, F_lock}) ->
    <<253:8>>;
enc(fwait, [], P = {0, 0, 0, 0, F_lock}) ->
    <<155:8>>;
enc(hlt, [], P = {0, 0, 0, 0, F_lock}) ->
    <<244:8>>;
enc(movzx,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      182:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(movzx,
    [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      183:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(movsx,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      190:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(movsx,
    [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      191:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovo,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      0:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovno,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      1:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovb,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      2:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovae,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      3:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmove,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      4:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovne,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      5:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovbe,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      6:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmova,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      7:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovs,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      8:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovns,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      9:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovp,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      10:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovnp,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      11:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovl,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      12:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovge,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      13:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovle,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      14:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmovg,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      4:4,
      15:4,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(seto,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      0:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setno,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      1:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setb,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      2:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setae,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      3:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(sete,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      4:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setne,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      5:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setbe,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      6:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(seta,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      7:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(sets,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      8:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setns,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      9:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setp,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      10:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setnp,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      11:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setl,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      12:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setge,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      13:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setle,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      14:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(setg,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      15:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(bswap, [{gpr, F_r}], P = {0, 0, 0, 0, F_lock}) when F_r >= 0, F_r =< 7 ->
    <<15:8,25:5,F_r:3>>;
enc(cmpxchg,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      176:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmpxchg,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      177:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(xadd,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      192:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(xadd,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      193:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(cmpxchg8b,
    [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    <<15:8,
      199:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(les,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lds,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lss,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 1, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      178:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lss,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      178:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lfs,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 1, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      180:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lfs,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      180:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lgs,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 1, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      181:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(lgs,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      181:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(push, [fs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<15:8,160:8>>;
enc(pop, [fs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<15:8,161:8>>;
enc(push, [gs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<15:8,168:8>>;
enc(pop, [gs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    <<15:8,169:8>>;
enc(cwde, [], P = {0, 0, 0, 0, F_lock}) ->
    <<152:8>>;
enc(cdq, [], P = {0, 0, 0, 0, F_lock}) ->
    <<153:8>>;
enc(imul,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      175:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(shld,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<15:8,
      164:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(shld,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      165:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(shrd,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<15:8,
      172:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(shrd,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      173:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(bt,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      5:3,
      0:2,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(bts,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      5:3,
      1:2,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(btr,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      5:3,
      2:2,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(btc,
    [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      5:3,
      3:2,
      3:3,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(bt,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<15:8,
      186:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(bts,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<15:8,
      186:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(btr,
    [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<15:8,
      186:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(btc,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_rm >= 0,
        F_m_rm =< 7,
        F_i >= 0,
        F_i =< 255 ->
    <<15:8,
      186:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      F_i:8>>;
enc(bsf,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      188:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc('bsr',
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<15:8,
      189:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(movsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<165:8>>;
enc(cmpsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<167:8>>;
enc(stosd, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    <<171:8>>;
enc(lodsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<173:8>>;
enc(scasd, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    <<175:8>>;
enc(insd, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    <<109:8>>;
enc(outsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    <<111:8>>;
enc(jo, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,0:4,F_d:32/signed-little>>;
enc(jno, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,1:4,F_d:32/signed-little>>;
enc(jb, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,2:4,F_d:32/signed-little>>;
enc(jae, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,3:4,F_d:32/signed-little>>;
enc(je, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,4:4,F_d:32/signed-little>>;
enc(jne, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,5:4,F_d:32/signed-little>>;
enc(jbe, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,6:4,F_d:32/signed-little>>;
enc(ja, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,7:4,F_d:32/signed-little>>;
enc(js, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,8:4,F_d:32/signed-little>>;
enc(jns, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,9:4,F_d:32/signed-little>>;
enc(jp, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,10:4,F_d:32/signed-little>>;
enc(jnp, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,11:4,F_d:32/signed-little>>;
enc(jl, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,12:4,F_d:32/signed-little>>;
enc(jge, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,13:4,F_d:32/signed-little>>;
enc(jle, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,14:4,F_d:32/signed-little>>;
enc(jg, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,15:4,F_d:32/signed-little>>;
enc(jmp, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<233:8,F_d:32/signed-little>>;
enc(call, [{rel32, F_d}], P = {0, F_adsize, 0, 0, F_lock})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<232:8,F_d:32/signed-little>>;
enc(jecxz, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock})
    when F_d >= -128, F_d =< 127 ->
    <<227:8,F_d:8/signed>>;
enc(call, [{s, F_s}, {o, F_o}], P = {0, 0, 0, 0, F_lock})
    when F_o >= 0, F_o =< 4294967295, F_s >= 0, F_s =< 65535 ->
    <<154:8,F_o:32/little,F_s:16/little>>;
enc(jmp, [{s, F_s}, {o, F_o}], P = {0, 0, 0, 0, F_lock})
    when F_o >= 0, F_o =< 4294967295, F_s >= 0, F_s =< 65535 ->
    <<234:8,F_o:32/little,F_s:16/little>>;
enc(call,
    [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(jmp,
    [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(retf, [], P = {0, 0, 0, 0, F_lock}) ->
    <<203:8>>;
enc(retf, [{n, F_n}], P = {0, 0, 0, 0, F_lock}) when F_n >= 0, F_n =< 65535 ->
    <<202:8,F_n:16/little>>;
enc(iret, [], P = {0, 0, 0, 0, F_lock}) ->
    <<207:8>>;
enc(bound,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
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
      (enc_mm(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(nop,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      31:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(pause, [], P = {0, 0, 0, 2, F_lock}) ->
    <<144:8>>;
enc(endbr64, [], P = {0, 0, 0, 2, F_lock}) ->
    <<15:8,30:8,250:8>>;
enc(endbr32, [], P = {0, 0, 0, 2, F_lock}) ->
    <<15:8,30:8,251:8>>;
enc(ud2, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,11:8>>;
enc(sldt,
    [{rms, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(str,
    [{rms, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(lldt,
    [{rmw, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(ltr,
    [{rmw, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(verr,
    [{rmw, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(verw,
    [{rmw, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sgdt,
    [{mm, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(sidt,
    [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(lgdt,
    [{mm, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(lidt,
    [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(smsw,
    [{rms, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(lmsw,
    [{rmw, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(invlpg,
    [{mm, {F_m_mod, 7, F_m_rm, F_m_ext}}],
    P = {F_seg, F_adsize, 0, 0, F_lock})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(clts, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,6:8>>;
enc(invd, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,8:8>>;
enc(wbinvd, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,9:8>>;
enc(wrmsr, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,48:8>>;
enc(rdtsc, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,49:8>>;
enc(rdmsr, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,50:8>>;
enc(rdpmc, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,51:8>>;
enc(cpuid, [], P = {0, 0, 0, 0, F_lock}) ->
    <<15:8,162:8>>;
enc(mov, [{gpr, F_r}, {cr, F_c}], P = {0, 0, 0, 0, F_lock})
    when
        F_c >= 0,
        F_c =< 7,
        F_r >= 0,
        F_r =< 7,
        (((0 + F_c =:= 0
           orelse
           0 + F_c =:= 2)
          orelse
          0 + F_c =:= 3)
         orelse
         0 + F_c =:= 4)
        orelse
        0 + F_c =:= 8 ->
    <<15:8,32:8,3:2,F_c:3,F_r:3>>;
enc(mov, [{cr, F_c}, {gpr, F_r}], P = {0, 0, 0, 0, F_lock})
    when
        F_c >= 0,
        F_c =< 7,
        F_r >= 0,
        F_r =< 7,
        (((0 + F_c =:= 0
           orelse
           0 + F_c =:= 2)
          orelse
          0 + F_c =:= 3)
         orelse
         0 + F_c =:= 4)
        orelse
        0 + F_c =:= 8 ->
    <<15:8,34:8,3:2,F_c:3,F_r:3>>;
enc(mov, [{gpr, F_r}, {dr, F_c}], P = {0, 0, 0, 0, F_lock})
    when F_c >= 0, F_c =< 7, F_r >= 0, F_r =< 7 ->
    <<15:8,33:8,3:2,F_c:3,F_r:3>>;
enc(mov, [{dr, F_c}, {gpr, F_r}], P = {0, 0, 0, 0, F_lock})
    when F_c >= 0, F_c =< 7, F_r >= 0, F_r =< 7 ->
    <<15:8,35:8,3:2,F_c:3,F_r:3>>;
enc(Name, As, P) ->
    error({no_such_instruction, {Name, As, P}}).
form(mov,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {1, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {2, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {3, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {4, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when F_m_r < 6 ->
    {5, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{sreg, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock})
    when
        F_m_r < 6
        andalso
        F_m_r =/= 1 ->
    {6, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov, [al, {moffs, F_m_ext}], P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {7, [F_m_ext]};
form(mov, [{moffs, F_m_ext}], P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {8, [F_m_ext]};
form(mov, [{moffs, F_m_ext}, al], P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {9, [F_m_ext]};
form(mov, [{moffs, F_m_ext}], P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {10, [F_m_ext]};
form(mov, [{gpr, F_r}, {i, F_i}], P = {0, 0, 0, 0, F_lock}) ->
    {11, [F_r, F_i]};
form(mov, [{gpr, F_r}, {immv, F_i_ext}], P = {0, 0, F_opsize, 0, F_lock})
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    {12, [F_r, F_i_ext]};
form(mov,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {13, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(mov,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {14, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(nop, [], P = {0, 0, 0, 0, F_lock}) ->
    {15, []};
form(xchg, [{gpr, F_r}], P = {0, 0, F_opsize, 0, F_lock}) when F_r =/= 0 ->
    {16, [F_r]};
form(xchg,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {17, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xchg,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {18, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lea,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {19, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(les,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    {20, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lds,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    {21, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xlatb, [], P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {22, []};
form(push, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {23, [F_r]};
form(pop, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {24, [F_r]};
form(push,
     [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {25, [F_m_mod, F_m_rm, F_m_ext]};
form(pop,
     [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {26, [F_m_mod, F_m_rm, F_m_ext]};
form(push, [{sreg, F_s}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {27, [F_s]};
form(pop, [{sreg, F_s}], P = {0, F_adsize, F_opsize, 0, F_lock})
    when F_s =/= 1 ->
    {28, [F_s]};
form(push, [{immsv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {29, [F_i_ext]};
form(push, [{i, F_i}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {30, [F_i]};
form(pusha, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {31, []};
form(popa, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {32, []};
form(pushf, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {33, []};
form(popf, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {34, []};
form(enter,
     [{n, F_n}, {level, F_level}],
     P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {35, [F_n, F_level]};
form(leave, [], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {36, []};
form(add,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {37, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('or',
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {38, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(adc,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {39, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sbb,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {40, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('and',
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {41, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sub,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {42, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('xor',
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {43, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(cmp,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {44, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(add,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {45, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {46, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {47, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {48, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {49, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {50, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {51, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {52, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {53, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {54, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {55, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {56, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {57, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {58, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {59, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {60, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {61, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {62, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {63, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {64, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {65, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {66, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {67, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {68, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {69, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {70, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {71, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {72, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {73, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {74, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {75, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {76, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {77, [F_i]};
form('or', [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {78, [F_i]};
form(adc, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {79, [F_i]};
form(sbb, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {80, [F_i]};
form('and', [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {81, [F_i]};
form(sub, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {82, [F_i]};
form('xor', [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {83, [F_i]};
form(cmp, [al, {i, F_i}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {84, [F_i]};
form(add, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {85, [F_i_ext]};
form('or', [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {86, [F_i_ext]};
form(adc, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {87, [F_i_ext]};
form(sbb, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {88, [F_i_ext]};
form('and', [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {89, [F_i_ext]};
form(sub, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {90, [F_i_ext]};
form('xor', [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {91, [F_i_ext]};
form(cmp, [{immv, F_i_ext}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {92, [F_i_ext]};
form(add,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {93, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('or',
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {94, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(adc,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {95, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sbb,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {96, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('and',
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {97, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sub,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {98, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('xor',
     [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {99, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(cmp,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {100, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(add,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {101, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('or',
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {102, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(adc,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {103, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(sbb,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {104, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('and',
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {105, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(sub,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {106, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('xor',
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {107, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(cmp,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {108, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(test,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {109, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(test,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {110, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(test, [al, {i, F_i}], P = {0, 0, 0, 0, F_lock}) ->
    {111, [F_i]};
form(test, [{immv, F_i_ext}], P = {0, 0, F_opsize, 0, F_lock}) ->
    {112, [F_i_ext]};
form(inc, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {113, [F_r]};
form(dec, [{gpr, F_r}], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {114, [F_r]};
form(inc,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {115, [F_m_mod, F_m_rm, F_m_ext]};
form(dec,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {116, [F_m_mod, F_m_rm, F_m_ext]};
form(inc,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {117, [F_m_mod, F_m_rm, F_m_ext]};
form(dec,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {118, [F_m_mod, F_m_rm, F_m_ext]};
form(test,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {119, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('not',
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {120, [F_m_mod, F_m_rm, F_m_ext]};
form(neg,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {121, [F_m_mod, F_m_rm, F_m_ext]};
form(mul,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {122, [F_m_mod, F_m_rm, F_m_ext]};
form(imul,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {123, [F_m_mod, F_m_rm, F_m_ext]};
form('div',
     [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {124, [F_m_mod, F_m_rm, F_m_ext]};
form(idiv,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {125, [F_m_mod, F_m_rm, F_m_ext]};
form(test,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {126, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('not',
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {127, [F_m_mod, F_m_rm, F_m_ext]};
form(neg,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {128, [F_m_mod, F_m_rm, F_m_ext]};
form(mul,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {129, [F_m_mod, F_m_rm, F_m_ext]};
form(imul,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {130, [F_m_mod, F_m_rm, F_m_ext]};
form('div',
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {131, [F_m_mod, F_m_rm, F_m_ext]};
form(idiv,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {132, [F_m_mod, F_m_rm, F_m_ext]};
form(imul,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {133, [F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext]};
form(imul,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {134, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form(rol,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {135, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {136, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {137, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {138, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {139, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {140, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {141, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {142, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {143, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {144, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {145, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {146, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {147, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {148, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {149, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {150, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {151, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {152, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {153, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {154, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {155, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {156, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {157, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {158, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {159, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {160, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {161, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {162, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {163, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(ror,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {164, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcl,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {165, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcr,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {166, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shl,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {167, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shr,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {168, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sar,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {169, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rol,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {170, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(ror,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {171, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcl,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {172, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcr,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {173, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shl,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {174, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shr,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {175, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sar,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {176, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(cbw, [], P = {0, 0, 1, 0, F_lock}) ->
    {177, []};
form(cwd, [], P = {0, 0, 1, 0, F_lock}) ->
    {178, []};
form(daa, [], P = {0, 0, 0, 0, F_lock}) ->
    {179, []};
form(das, [], P = {0, 0, 0, 0, F_lock}) ->
    {180, []};
form(aaa, [], P = {0, 0, 0, 0, F_lock}) ->
    {181, []};
form(aas, [], P = {0, 0, 0, 0, F_lock}) ->
    {182, []};
form(aam, [{i, F_i}], P = {0, 0, 0, 0, F_lock}) ->
    {183, [F_i]};
form(aad, [{i, F_i}], P = {0, 0, 0, 0, F_lock}) ->
    {184, [F_i]};
form(movsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {185, []};
form(movsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {186, []};
form(cmpsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {187, []};
form(cmpsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {188, []};
form(stosb, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {189, []};
form(stosw, [], P = {0, F_adsize, 1, F_rep, F_lock}) ->
    {190, []};
form(lodsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {191, []};
form(lodsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {192, []};
form(scasb, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {193, []};
form(scasw, [], P = {0, F_adsize, 1, F_rep, F_lock}) ->
    {194, []};
form(insb, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {195, []};
form(insw, [], P = {0, F_adsize, 1, F_rep, F_lock}) ->
    {196, []};
form(outsb, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {197, []};
form(outsw, [], P = {F_seg, F_adsize, 1, F_rep, F_lock}) ->
    {198, []};
form(jo, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {199, [F_d]};
form(jno, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {200, [F_d]};
form(jb, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {201, [F_d]};
form(jae, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {202, [F_d]};
form(je, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {203, [F_d]};
form(jne, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {204, [F_d]};
form(jbe, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {205, [F_d]};
form(ja, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {206, [F_d]};
form(js, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {207, [F_d]};
form(jns, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {208, [F_d]};
form(jp, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {209, [F_d]};
form(jnp, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {210, [F_d]};
form(jl, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {211, [F_d]};
form(jge, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {212, [F_d]};
form(jle, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {213, [F_d]};
form(jg, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {214, [F_d]};
form(jmp, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {215, [F_d]};
form(call,
     [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {216, [F_m_mod, F_m_rm, F_m_ext]};
form(jmp,
     [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {217, [F_m_mod, F_m_rm, F_m_ext]};
form(ret, [], P = {0, F_adsize, 0, 0, F_lock}) ->
    {218, []};
form(ret, [{n, F_n}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {219, [F_n]};
form(loopne, [{rel8, F_d}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {220, [F_d]};
form(loope, [{rel8, F_d}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {221, [F_d]};
form(loop, [{rel8, F_d}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {222, [F_d]};
form(jcxz, [{rel8, F_d}], P = {0, 1, 0, 0, F_lock}) ->
    {223, [F_d]};
form(int3, [], P = {0, 0, 0, 0, F_lock}) ->
    {224, []};
form(int, [{n, F_n}], P = {0, 0, 0, 0, F_lock}) ->
    {225, [F_n]};
form(into, [], P = {0, 0, 0, 0, F_lock}) ->
    {226, []};
form(bound,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    {227, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(in, [al, {n, F_n}], P = {0, 0, 0, 0, F_lock}) ->
    {228, [F_n]};
form(in, [{n, F_n}], P = {0, 0, F_opsize, 0, F_lock}) ->
    {229, [F_n]};
form(out, [{n, F_n}, al], P = {0, 0, 0, 0, F_lock}) ->
    {230, [F_n]};
form(out, [{n, F_n}], P = {0, 0, F_opsize, 0, F_lock}) ->
    {231, [F_n]};
form(in, [al, dx], P = {0, 0, 0, 0, F_lock}) ->
    {232, []};
form(in, [dx], P = {0, 0, F_opsize, 0, F_lock}) ->
    {233, []};
form(out, [dx, al], P = {0, 0, 0, 0, F_lock}) ->
    {234, []};
form(out, [dx], P = {0, 0, F_opsize, 0, F_lock}) ->
    {235, []};
form(sahf, [], P = {0, 0, 0, 0, F_lock}) ->
    {236, []};
form(lahf, [], P = {0, 0, 0, 0, F_lock}) ->
    {237, []};
form(cmc, [], P = {0, 0, 0, 0, F_lock}) ->
    {238, []};
form(clc, [], P = {0, 0, 0, 0, F_lock}) ->
    {239, []};
form(stc, [], P = {0, 0, 0, 0, F_lock}) ->
    {240, []};
form(cli, [], P = {0, 0, 0, 0, F_lock}) ->
    {241, []};
form(sti, [], P = {0, 0, 0, 0, F_lock}) ->
    {242, []};
form(cld, [], P = {0, 0, 0, 0, F_lock}) ->
    {243, []};
form(std, [], P = {0, 0, 0, 0, F_lock}) ->
    {244, []};
form(fwait, [], P = {0, 0, 0, 0, F_lock}) ->
    {245, []};
form(hlt, [], P = {0, 0, 0, 0, F_lock}) ->
    {246, []};
form(movzx,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {247, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movzx,
     [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {248, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movsx,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {249, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movsx,
     [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {250, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovo,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {251, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovno,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {252, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovb,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {253, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovae,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {254, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmove,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {255, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovne,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {256, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovbe,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {257, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmova,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {258, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovs,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {259, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovns,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {260, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovp,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {261, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovnp,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {262, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovl,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {263, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovge,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {264, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovle,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {265, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovg,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {266, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(seto,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {267, [F_m_mod, F_m_rm, F_m_ext]};
form(setno,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {268, [F_m_mod, F_m_rm, F_m_ext]};
form(setb,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {269, [F_m_mod, F_m_rm, F_m_ext]};
form(setae,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {270, [F_m_mod, F_m_rm, F_m_ext]};
form(sete,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {271, [F_m_mod, F_m_rm, F_m_ext]};
form(setne,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {272, [F_m_mod, F_m_rm, F_m_ext]};
form(setbe,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {273, [F_m_mod, F_m_rm, F_m_ext]};
form(seta,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {274, [F_m_mod, F_m_rm, F_m_ext]};
form(sets,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {275, [F_m_mod, F_m_rm, F_m_ext]};
form(setns,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {276, [F_m_mod, F_m_rm, F_m_ext]};
form(setp,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {277, [F_m_mod, F_m_rm, F_m_ext]};
form(setnp,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {278, [F_m_mod, F_m_rm, F_m_ext]};
form(setl,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {279, [F_m_mod, F_m_rm, F_m_ext]};
form(setge,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {280, [F_m_mod, F_m_rm, F_m_ext]};
form(setle,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {281, [F_m_mod, F_m_rm, F_m_ext]};
form(setg,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {282, [F_m_mod, F_m_rm, F_m_ext]};
form(bswap, [{gpr, F_r}], P = {0, 0, 0, 0, F_lock}) ->
    {283, [F_r]};
form(cmpxchg,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {284, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmpxchg,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {285, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xadd,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {286, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xadd,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {287, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmpxchg8b,
     [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock})
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    {288, [F_m_mod, F_m_rm, F_m_ext]};
form(les,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {289, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lds,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {290, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lss,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    {291, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lss,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {292, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lfs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    {293, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lfs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {294, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lgs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 1, 0, F_lock}) ->
    {295, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lgs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {296, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(push, [fs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {297, []};
form(pop, [fs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {298, []};
form(push, [gs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {299, []};
form(pop, [gs], P = {0, F_adsize, F_opsize, 0, F_lock}) ->
    {300, []};
form(cwde, [], P = {0, 0, 0, 0, F_lock}) ->
    {301, []};
form(cdq, [], P = {0, 0, 0, 0, F_lock}) ->
    {302, []};
form(imul,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {303, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(shld,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {304, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form(shld,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {305, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(shrd,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {306, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form(shrd,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {307, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(bt,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {308, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(bts,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {309, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(btr,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {310, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(btc,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {311, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(bt,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {312, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(bts,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {313, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(btr,
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {314, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(btc,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {315, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(bsf,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {316, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('bsr',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {317, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {318, []};
form(cmpsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {319, []};
form(stosd, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {320, []};
form(lodsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {321, []};
form(scasd, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {322, []};
form(insd, [], P = {0, F_adsize, 0, F_rep, F_lock}) ->
    {323, []};
form(outsd, [], P = {F_seg, F_adsize, 0, F_rep, F_lock}) ->
    {324, []};
form(jo, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {325, [F_d]};
form(jno, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {326, [F_d]};
form(jb, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {327, [F_d]};
form(jae, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {328, [F_d]};
form(je, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {329, [F_d]};
form(jne, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {330, [F_d]};
form(jbe, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {331, [F_d]};
form(ja, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {332, [F_d]};
form(js, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {333, [F_d]};
form(jns, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {334, [F_d]};
form(jp, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {335, [F_d]};
form(jnp, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {336, [F_d]};
form(jl, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {337, [F_d]};
form(jge, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {338, [F_d]};
form(jle, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {339, [F_d]};
form(jg, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {340, [F_d]};
form(jmp, [{rel32, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {341, [F_d]};
form(call, [{rel32, F_d}], P = {0, F_adsize, 0, 0, F_lock}) ->
    {342, [F_d]};
form(jecxz, [{rel8, F_d}], P = {0, 0, 0, 0, F_lock}) ->
    {343, [F_d]};
form(call, [{s, F_s}, {o, F_o}], P = {0, 0, 0, 0, F_lock}) ->
    {344, [F_o, F_s]};
form(jmp, [{s, F_s}, {o, F_o}], P = {0, 0, 0, 0, F_lock}) ->
    {345, [F_o, F_s]};
form(call,
     [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {346, [F_m_mod, F_m_rm, F_m_ext]};
form(jmp,
     [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {347, [F_m_mod, F_m_rm, F_m_ext]};
form(retf, [], P = {0, 0, 0, 0, F_lock}) ->
    {348, []};
form(retf, [{n, F_n}], P = {0, 0, 0, 0, F_lock}) ->
    {349, [F_n]};
form(iret, [], P = {0, 0, 0, 0, F_lock}) ->
    {350, []};
form(bound,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {351, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(nop,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {352, [F_m_mod, F_m_rm, F_m_ext]};
form(pause, [], P = {0, 0, 0, 2, F_lock}) ->
    {353, []};
form(endbr64, [], P = {0, 0, 0, 2, F_lock}) ->
    {354, []};
form(endbr32, [], P = {0, 0, 0, 2, F_lock}) ->
    {355, []};
form(ud2, [], P = {0, 0, 0, 0, F_lock}) ->
    {356, []};
form(sldt,
     [{rms, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {357, [F_m_mod, F_m_rm, F_m_ext]};
form(str,
     [{rms, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {358, [F_m_mod, F_m_rm, F_m_ext]};
form(lldt,
     [{rmw, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {359, [F_m_mod, F_m_rm, F_m_ext]};
form(ltr,
     [{rmw, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {360, [F_m_mod, F_m_rm, F_m_ext]};
form(verr,
     [{rmw, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {361, [F_m_mod, F_m_rm, F_m_ext]};
form(verw,
     [{rmw, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {362, [F_m_mod, F_m_rm, F_m_ext]};
form(sgdt,
     [{mm, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {363, [F_m_mod, F_m_rm, F_m_ext]};
form(sidt,
     [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {364, [F_m_mod, F_m_rm, F_m_ext]};
form(lgdt,
     [{mm, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {365, [F_m_mod, F_m_rm, F_m_ext]};
form(lidt,
     [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {366, [F_m_mod, F_m_rm, F_m_ext]};
form(smsw,
     [{rms, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, F_opsize, 0, F_lock}) ->
    {367, [F_m_mod, F_m_rm, F_m_ext]};
form(lmsw,
     [{rmw, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {368, [F_m_mod, F_m_rm, F_m_ext]};
form(invlpg,
     [{mm, {F_m_mod, 7, F_m_rm, F_m_ext}}],
     P = {F_seg, F_adsize, 0, 0, F_lock}) ->
    {369, [F_m_mod, F_m_rm, F_m_ext]};
form(clts, [], P = {0, 0, 0, 0, F_lock}) ->
    {370, []};
form(invd, [], P = {0, 0, 0, 0, F_lock}) ->
    {371, []};
form(wbinvd, [], P = {0, 0, 0, 0, F_lock}) ->
    {372, []};
form(wrmsr, [], P = {0, 0, 0, 0, F_lock}) ->
    {373, []};
form(rdtsc, [], P = {0, 0, 0, 0, F_lock}) ->
    {374, []};
form(rdmsr, [], P = {0, 0, 0, 0, F_lock}) ->
    {375, []};
form(rdpmc, [], P = {0, 0, 0, 0, F_lock}) ->
    {376, []};
form(cpuid, [], P = {0, 0, 0, 0, F_lock}) ->
    {377, []};
form(mov, [{gpr, F_r}, {cr, F_c}], P = {0, 0, 0, 0, F_lock})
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
    {378, [F_c, F_r]};
form(mov, [{cr, F_c}, {gpr, F_r}], P = {0, 0, 0, 0, F_lock})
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
    {379, [F_c, F_r]};
form(mov, [{gpr, F_r}, {dr, F_c}], P = {0, 0, 0, 0, F_lock}) ->
    {380, [F_c, F_r]};
form(mov, [{dr, F_c}, {gpr, F_r}], P = {0, 0, 0, 0, F_lock}) ->
    {381, [F_c, F_r]};
form(_, _, _) ->
    false.
enc_immsv(P = {0, 0, 1, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_immsv(P = {0, 0, 0, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 4294967295 ->
    <<F_d:32/little>>;
enc_immsv(_, Ext) ->
    error({no_such_instruction, {immsv, Ext}}).
enc_immv(P = {0, 0, 1, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_immv(P = {0, 0, 0, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 4294967295 ->
    <<F_d:32/little>>;
enc_immv(_, Ext) ->
    error({no_such_instruction, {immv, Ext}}).
enc_memory(0, 6, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d})
    when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_memory(0, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {})
    when F_rm =/= 6 ->
    <<>>;
enc_memory(1, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d})
    when F_d >= -128, F_d =< 127 ->
    <<F_d:8/signed>>;
enc_memory(2, F_rm, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d})
    when F_d >= -32768, F_d =< 32767 ->
    <<F_d:16/signed-little>>;
enc_memory(0, 4,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           {F_s_ss, F_s_ix, F_s_bs, F_s_ext})
    when
        F_s_ss >= 0,
        F_s_ss =< 3,
        F_s_ix >= 0,
        F_s_ix =< 7,
        F_s_bs >= 0,
        F_s_bs =< 7 ->
    <<F_s_ss:2,
      F_s_ix:3,
      F_s_bs:3,
      (enc_sib(0, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext))/binary>>;
enc_memory(1, 4,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext})
    when
        F_s_ss >= 0,
        F_s_ss =< 3,
        F_s_ix >= 0,
        F_s_ix =< 7,
        F_s_bs >= 0,
        F_s_bs =< 7,
        F_d >= -128,
        F_d =< 127 ->
    <<F_s_ss:2,
      F_s_ix:3,
      F_s_bs:3,
      (enc_sib(1, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext))/binary,
      F_d:8/signed>>;
enc_memory(2, 4,
           P = {F_seg, 0, F_opsize, F_rep, F_lock},
           {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext})
    when
        F_s_ss >= 0,
        F_s_ss =< 3,
        F_s_ix >= 0,
        F_s_ix =< 7,
        F_s_bs >= 0,
        F_s_bs =< 7,
        F_d >= -2147483648,
        F_d =< 2147483647 ->
    <<F_s_ss:2,
      F_s_ix:3,
      F_s_bs:3,
      (enc_sib(2, F_s_ss, F_s_ix, F_s_bs, P, F_s_ext))/binary,
      F_d:32/signed-little>>;
enc_memory(0, 5, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d})
    when F_d >= 0, F_d =< 4294967295 ->
    <<F_d:32/little>>;
enc_memory(0, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {})
    when
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    <<>>;
enc_memory(1, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d})
    when F_d >= -128, F_d =< 127, F_rm =/= 4 ->
    <<F_d:8/signed>>;
enc_memory(2, F_rm, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d})
    when F_d >= -2147483648, F_d =< 2147483647, F_rm =/= 4 ->
    <<F_d:32/signed-little>>;
enc_memory(_, _, _, Ext) ->
    error({no_such_instruction, {memory, Ext}}).
enc_mm(F_mod, F_r, F_rm,
       P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
       {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_mm(_, _, _, _, Ext) ->
    error({no_such_instruction, {mm, Ext}}).
enc_moffs(P = {F_seg, 1, 0, 0, F_lock}, {F_d}) when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_moffs(P = {F_seg, 0, 0, 0, F_lock}, {F_d})
    when F_d >= 0, F_d =< 4294967295 ->
    <<F_d:32/little>>;
enc_moffs(_, Ext) ->
    error({no_such_instruction, {moffs, Ext}}).
enc_rmb(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmb(F_mod, F_r, F_rm,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmb(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmb, Ext}}).
enc_rmn(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmn(F_mod, F_r, F_rm,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmn(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmn, Ext}}).
enc_rms(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_rms(F_mod, F_r, F_rm,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rms(_, _, _, _, Ext) ->
    error({no_such_instruction, {rms, Ext}}).
enc_rmsv(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmsv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 1, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmsv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 0, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmsv(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmsv, Ext}}).
enc_rmv(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 1, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmv(F_mod, F_r, F_rm, P = {F_seg, F_adsize, 0, F_rep, F_lock}, {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmv(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmv, Ext}}).
enc_rmw(3, F_r, F_rm, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_rmw(F_mod, F_r, F_rm,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmw(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmw, Ext}}).
enc_sib(0, F_ss, F_ix, 5,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        {F_d})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<F_d:32/signed-little>>;
enc_sib(F_mod, 0, 4, 4, P = {F_seg, F_adsize, F_opsize, F_rep, F_lock}, {}) ->
    <<>>;
enc_sib(F_mod, F_ss, F_ix, F_bs,
        P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
        {})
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
    <<>>;
enc_sib(_, _, _, _, _, Ext) ->
    error({no_such_instruction, {sib, Ext}}).
mode_form(immsv, {}, P = {0, 0, 1, 0, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(immsv, {}, P = {0, 0, 0, 0, F_lock}, {F_d}) ->
    {2, [F_d]};
mode_form(immv, {}, P = {0, 0, 1, 0, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(immv, {}, P = {0, 0, 0, 0, F_lock}, {F_d}) ->
    {2, [F_d]};
mode_form(memory, {0, 6}, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(memory, {0, F_rm}, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {})
    when F_rm =/= 6 ->
    {2, []};
mode_form(memory, {1, F_rm}, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}) ->
    {3, [F_d]};
mode_form(memory, {2, F_rm}, P = {F_seg, 1, F_opsize, F_rep, F_lock}, {F_d}) ->
    {4, [F_d]};
mode_form(memory,
          {0, 4},
          P = {F_seg, 0, F_opsize, F_rep, F_lock},
          {F_s_ss, F_s_ix, F_s_bs, F_s_ext}) ->
    {5, [F_s_ss, F_s_ix, F_s_bs, F_s_ext]};
mode_form(memory,
          {1, 4},
          P = {F_seg, 0, F_opsize, F_rep, F_lock},
          {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}) ->
    {6, [F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext]};
mode_form(memory,
          {2, 4},
          P = {F_seg, 0, F_opsize, F_rep, F_lock},
          {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}) ->
    {7, [F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext]};
mode_form(memory, {0, 5}, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d}) ->
    {8, [F_d]};
mode_form(memory, {0, F_rm}, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {})
    when
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {9, []};
mode_form(memory, {1, F_rm}, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d})
    when F_rm =/= 4 ->
    {10, [F_d]};
mode_form(memory, {2, F_rm}, P = {F_seg, 0, F_opsize, F_rep, F_lock}, {F_d})
    when F_rm =/= 4 ->
    {11, [F_d]};
mode_form(mm,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext})
    when F_mod =/= 3 ->
    {1, [F_a_ext]};
mode_form(moffs, {}, P = {F_seg, 1, 0, 0, F_lock}, {F_d}) ->
    {1, [F_d]};
mode_form(moffs, {}, P = {F_seg, 0, 0, 0, F_lock}, {F_d}) ->
    {2, [F_d]};
mode_form(rmb,
          {3, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {1, []};
mode_form(rmb,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmn,
          {3, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {1, []};
mode_form(rmn,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rms,
          {3, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {1, []};
mode_form(rms,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmsv,
          {3, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {1, []};
mode_form(rmsv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, 1, F_rep, F_lock},
          {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmsv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, 0, F_rep, F_lock},
          {F_a_ext})
    when F_mod =/= 3 ->
    {3, [F_a_ext]};
mode_form(rmv,
          {3, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {1, []};
mode_form(rmv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, 1, F_rep, F_lock},
          {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, 0, F_rep, F_lock},
          {F_a_ext})
    when F_mod =/= 3 ->
    {3, [F_a_ext]};
mode_form(rmw,
          {3, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {1, []};
mode_form(rmw,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(sib,
          {0, F_ss, F_ix, 5},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {F_d}) ->
    {1, [F_d]};
mode_form(sib,
          {F_mod, 0, 4, 4},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {}) ->
    {2, []};
mode_form(sib,
          {F_mod, F_ss, F_ix, F_bs},
          P = {F_seg, F_adsize, F_opsize, F_rep, F_lock},
          {})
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
    {3, []};
mode_form(_, _, _, _) ->
    false.
info() ->
    #{addrsize => 32,
      endian => little,
      fields => ["seg", "adsize", "opsize", "rep", "lock"],
      hex => "0x",
      names =>
          #{"cr" =>
                [{0, "cr0"}, {2, "cr2"}, {3, "cr3"}, {4, "cr4"}, {8, "cr8"}],
            "dr" =>
                [{0, "dr0"},
                 {1, "dr1"},
                 {2, "dr2"},
                 {3, "dr3"},
                 {4, "dr4"},
                 {5, "dr5"},
                 {6, "dr6"},
                 {7, "dr7"}],
            "ea16" =>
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
                 {39, "di"},
                 {64, "eax"},
                 {65, "ecx"},
                 {66, "edx"},
                 {67, "ebx"},
                 {68, "esp"},
                 {69, "ebp"},
                 {70, "esi"},
                 {71, "edi"}],
            "index_name" =>
                [{64, "eax"},
                 {65, "ecx"},
                 {66, "edx"},
                 {67, "ebx"},
                 {68, "eiz"},
                 {69, "ebp"},
                 {70, "esi"},
                 {71, "edi"}],
            "scale" => [{0, "*1"}, {1, "*2"}, {2, "*4"}, {3, "*8"}],
            "seg_abs" =>
                [{0, "ds:"},
                 {1, "es:"},
                 {2, "cs:"},
                 {3, "ss:"},
                 {4, "ds:"},
                 {5, "fs:"},
                 {6, "gs:"}],
            "seg_name" =>
                [{0, []},
                 {1, "es:"},
                 {2, "cs:"},
                 {3, "ss:"},
                 {4, "ds:"},
                 {5, "fs:"},
                 {6, "gs:"}],
            "sreg" =>
                [{0, "es"},
                 {1, "cs"},
                 {2, "ss"},
                 {3, "ds"},
                 {4, "fs"},
                 {5, "gs"}]},
      prefixes =>
          ["es",
           "cs",
           "ss",
           "ds",
           "fs",
           "gs",
           "addr16",
           "data16",
           "repnz",
           "rep",
           "lock"],
      pseudos => [],
      set =>
          [{"es", "seg", 1},
           {"cs", "seg", 2},
           {"ss", "seg", 3},
           {"ds", "seg", 4},
           {"fs", "seg", 5},
           {"gs", "seg", 6},
           {"addr16", "adsize", 1},
           {"data16", "opsize", 1},
           {"repnz", "rep", 1},
           {"rep", "rep", 2},
           {"lock", "lock", 1}],
      word => 16}.
syntax() ->
    {[{"mov",
       {1,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {3,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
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
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "sreg"}},
         44,
         {arg, {mode, "rmw", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "sreg", ["m.r"]},
        {tag, "rmw", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {7,
        ["m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{id, "al"}, 44, {arg, {mode, "moffs", [], "m.ext"}}]},
       [{lit, "al"}, {tag, "moffs", ["m.ext"]}]},
      {"mov",
       {8,
        ["m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "moffs", [], "m.ext"}}]},
       [{tag, "moffs", ["m.ext"]}]},
      {"mov",
       {9,
        ["m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "moffs", [], "m.ext"}}, 44, {id, "al"}]},
       [{tag, "moffs", ["m.ext"]}, {lit, "al"}]},
      {"mov",
       {10,
        ["m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "moffs", [], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}}]},
       [{tag, "moffs", ["m.ext"]}]},
      {"mov",
       {11,
        ["r", "i"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "gpr", ["r"]}, {tag, "i", ["i"]}]},
      {"mov",
       {12,
        ["r", "i.ext"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "gpr", ["r"]}, {tag, "immv", ["i.ext"]}]},
      {"mov",
       {13,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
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
      {"nop",
       {15, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"xchg",
       {16,
        ["r"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"xchg",
       {17,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lea",
       {19,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"les",
       {20,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}],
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
        [{"opsize", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xlatb", {22, [], [{"opsize", 0}, {"rep", 0}], []}, []},
      {"push",
       {23,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"pop",
       {24,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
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
        [{"op", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {46,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {47,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {48,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {49,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {50,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {51,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {52,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {54,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {55,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {56,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {57,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {58,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {59,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {60,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {61,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {62,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {63,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {64,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {65,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {66,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {67,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {68,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {70,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {71,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {72,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {73,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {74,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {75,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {76,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {77,
        ["i"],
        [{"op", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"or",
       {78,
        ["i"],
        [{"op", 1}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"adc",
       {79,
        ["i"],
        [{"op", 2}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"sbb",
       {80,
        ["i"],
        [{"op", 3}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"and",
       {81,
        ["i"],
        [{"op", 4}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"sub",
       {82,
        ["i"],
        [{"op", 5}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"xor",
       {83,
        ["i"],
        [{"op", 6}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"cmp",
       {84,
        ["i"],
        [{"op", 7}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"add",
       {85,
        ["i.ext"],
        [{"op", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"or",
       {86,
        ["i.ext"],
        [{"op", 1}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"adc",
       {87,
        ["i.ext"],
        [{"op", 2}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"sbb",
       {88,
        ["i.ext"],
        [{"op", 3}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"and",
       {89,
        ["i.ext"],
        [{"op", 4}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"sub",
       {90,
        ["i.ext"],
        [{"op", 5}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"xor",
       {91,
        ["i.ext"],
        [{"op", 6}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"cmp",
       {92,
        ["i.ext"],
        [{"op", 7}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"add",
       {93,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"or",
       {94,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"adc",
       {95,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sbb",
       {96,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"and",
       {97,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sub",
       {98,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"xor",
       {99,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cmp",
       {100,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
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
        [{"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"test",
       {111,
        ["i"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"test",
       {112,
        ["i.ext"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"inc",
       {113,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"dec",
       {114,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"inc",
       {115,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"dec",
       {116,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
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
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"not",
       {120,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"neg",
       {121,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"mul",
       {122,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"imul",
       {123,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"div",
       {124,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"idiv",
       {125,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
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
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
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
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"ror",
       {136,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcl",
       {137,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcr",
       {138,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shl",
       {139,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shr",
       {140,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"sar",
       {141,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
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
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"ror",
       {150,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcl",
       {151,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcr",
       {152,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shl",
       {153,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shr",
       {154,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"sar",
       {155,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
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
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"ror",
       {164,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcl",
       {165,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcr",
       {166,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shl",
       {167,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shr",
       {168,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sar",
       {169,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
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
      {"cbw",
       {177, [], [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"cwd",
       {178, [], [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"daa",
       {179, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"das",
       {180, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"aaa",
       {181, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"aas",
       {182, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"aam",
       {183,
        ["i"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "i", 8, any}}]},
       [{tag, "i", ["i"]}]},
      {"aad",
       {184,
        ["i"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "i", 8, any}}]},
       [{tag, "i", ["i"]}]},
      {"movsb", {185, [], [{"opsize", 0}], []}, []},
      {"movsw", {186, [], [{"opsize", 1}], []}, []},
      {"cmpsb", {187, [], [{"opsize", 0}], []}, []},
      {"cmpsw", {188, [], [{"opsize", 1}], []}, []},
      {"stosb", {189, [], [{"opsize", 0}, {"seg", 0}], []}, []},
      {"stosw", {190, [], [{"opsize", 1}, {"seg", 0}], []}, []},
      {"lodsb", {191, [], [{"opsize", 0}], []}, []},
      {"lodsw", {192, [], [{"opsize", 1}], []}, []},
      {"scasb", {193, [], [{"opsize", 0}, {"seg", 0}], []}, []},
      {"scasw", {194, [], [{"opsize", 1}, {"seg", 0}], []}, []},
      {"insb", {195, [], [{"opsize", 0}, {"seg", 0}], []}, []},
      {"insw", {196, [], [{"opsize", 1}, {"seg", 0}], []}, []},
      {"outsb", {197, [], [{"opsize", 0}], []}, []},
      {"outsw", {198, [], [{"opsize", 1}], []}, []},
      {"jo",
       {199,
        ["d"],
        [{"adsize", 0}, {"c", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jno",
       {200,
        ["d"],
        [{"adsize", 0}, {"c", 1}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jb",
       {201,
        ["d"],
        [{"adsize", 0}, {"c", 2}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jae",
       {202,
        ["d"],
        [{"adsize", 0}, {"c", 3}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"je",
       {203,
        ["d"],
        [{"adsize", 0}, {"c", 4}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jne",
       {204,
        ["d"],
        [{"adsize", 0}, {"c", 5}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jbe",
       {205,
        ["d"],
        [{"adsize", 0}, {"c", 6}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"ja",
       {206,
        ["d"],
        [{"adsize", 0}, {"c", 7}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"js",
       {207,
        ["d"],
        [{"adsize", 0}, {"c", 8}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jns",
       {208,
        ["d"],
        [{"adsize", 0}, {"c", 9}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jp",
       {209,
        ["d"],
        [{"adsize", 0}, {"c", 10}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jnp",
       {210,
        ["d"],
        [{"adsize", 0}, {"c", 11}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jl",
       {211,
        ["d"],
        [{"adsize", 0}, {"c", 12}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jge",
       {212,
        ["d"],
        [{"adsize", 0}, {"c", 13}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jle",
       {213,
        ["d"],
        [{"adsize", 0}, {"c", 14}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jg",
       {214,
        ["d"],
        [{"adsize", 0}, {"c", 15}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jmp",
       {215,
        ["d"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"call",
       {216,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmn", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmn", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"jmp",
       {217,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmn", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmn", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"ret", {218, [], [{"opsize", 0}, {"rep", 0}, {"seg", 0}], []}, []},
      {"ret",
       {219,
        ["n"],
        [{"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 16, any}}]},
       [{tag, "n", ["n"]}]},
      {"loopne",
       {220,
        ["d"],
        [{"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"loope",
       {221,
        ["d"],
        [{"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"loop",
       {222,
        ["d"],
        [{"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jcxz",
       {223,
        ["d"],
        [{"adsize", 1}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"int3",
       {224, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"int",
       {225,
        ["n"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 8, any}}]},
       [{tag, "n", ["n"]}]},
      {"into",
       {226, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"bound",
       {227,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"in",
       {228,
        ["n"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "n", 8, any}}]},
       [{lit, "al"}, {tag, "n", ["n"]}]},
      {"in",
       {229,
        ["n"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {field, "n", 8, any}}]},
       [{tag, "n", ["n"]}]},
      {"out",
       {230,
        ["n"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 8, any}}, 44, {id, "al"}]},
       [{tag, "n", ["n"]}, {lit, "al"}]},
      {"out",
       {231,
        ["n"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 8, any}},
         44,
         {arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}}]},
       [{tag, "n", ["n"]}]},
      {"in",
       {232, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "al"}, 44, {id, "dx"}]},
       [{lit, "al"}, {lit, "dx"}]},
      {"in",
       {233, [],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {id, "dx"}]},
       [{lit, "dx"}]},
      {"out",
       {234, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "dx"}, 44, {id, "al"}]},
       [{lit, "dx"}, {lit, "al"}]},
      {"out",
       {235, [],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{id, "dx"},
         44,
         {arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}}]},
       [{lit, "dx"}]},
      {"sahf",
       {236, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"lahf",
       {237, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"cmc",
       {238, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"clc",
       {239, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"stc",
       {240, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"cli",
       {241, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"sti",
       {242, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"cld",
       {243, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"std",
       {244, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"fwait",
       {245, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"hlt",
       {246, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"movzx",
       {247,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movzx",
       {248,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmw", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmw", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movsx",
       {249,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movsx",
       {250,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmw", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmw", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovo",
       {251,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovno",
       {252,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 1}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovb",
       {253,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 2}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovae",
       {254,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 3}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmove",
       {255,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 4}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovne",
       {256,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 5}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovbe",
       {257,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 6}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmova",
       {258,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 7}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovs",
       {259,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 8}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovns",
       {260,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 9}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovp",
       {261,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 10}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovnp",
       {262,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 11}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovl",
       {263,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 12}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovge",
       {264,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 13}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovle",
       {265,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 14}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovg",
       {266,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 15}, {"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"seto",
       {267,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 0}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setno",
       {268,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 1}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setb",
       {269,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 2}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setae",
       {270,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 3}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"sete",
       {271,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 4}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setne",
       {272,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 5}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setbe",
       {273,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 6}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"seta",
       {274,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 7}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"sets",
       {275,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 8}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setns",
       {276,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 9}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setp",
       {277,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 10}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setnp",
       {278,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 11}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setl",
       {279,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 12}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setge",
       {280,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 13}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setle",
       {281,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 14}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setg",
       {282,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 15}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"bswap",
       {283,
        ["r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"cmpxchg",
       {284,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmpxchg",
       {285,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xadd",
       {286,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name, {calc, 3, [{[], 0, 0, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xadd",
       {287,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmpxchg8b",
       {288,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{id, "qword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"les",
       {289,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lds",
       {290,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lss",
       {291,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lss",
       {292,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lfs",
       {293,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lfs",
       {294,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lgs",
       {295,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}],
        [{arg,
          {name, {calc, 9, [{[], 0, 32, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lgs",
       {296,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"push",
       {297, [], [{"rep", 0}, {"seg", 0}], [{id, "fs"}]},
       [{lit, "fs"}]},
      {"pop",
       {298, [], [{"rep", 0}, {"seg", 0}], [{id, "fs"}]},
       [{lit, "fs"}]},
      {"push",
       {299, [], [{"rep", 0}, {"seg", 0}], [{id, "gs"}]},
       [{lit, "gs"}]},
      {"pop",
       {300, [], [{"rep", 0}, {"seg", 0}], [{id, "gs"}]},
       [{lit, "gs"}]},
      {"cwde",
       {301, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"cdq",
       {302, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"imul",
       {303,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"shld",
       {304,
        ["m.mod", "m.r", "m.rm", "i", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {tag, "i", ["i"]}]},
      {"shld",
       {305,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {id, "cl"}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shrd",
       {306,
        ["m.mod", "m.r", "m.rm", "i", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {tag, "i", ["i"]}]},
      {"shrd",
       {307,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {id, "cl"}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"bt",
       {308,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"bts",
       {309,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"btr",
       {310,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"btc",
       {311,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"bt",
       {312,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"bts",
       {313,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"btr",
       {314,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"btc",
       {315,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"bsf",
       {316,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"bsr",
       {317,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movsd", {318, [], [{"opsize", 0}], []}, []},
      {"cmpsd", {319, [], [{"opsize", 0}], []}, []},
      {"stosd", {320, [], [{"opsize", 0}, {"seg", 0}], []}, []},
      {"lodsd", {321, [], [{"opsize", 0}], []}, []},
      {"scasd", {322, [], [{"opsize", 0}, {"seg", 0}], []}, []},
      {"insd", {323, [], [{"opsize", 0}, {"seg", 0}], []}, []},
      {"outsd", {324, [], [{"opsize", 0}], []}, []},
      {"jo",
       {325,
        ["d"],
        [{"adsize", 0}, {"c", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jno",
       {326,
        ["d"],
        [{"adsize", 0}, {"c", 1}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jb",
       {327,
        ["d"],
        [{"adsize", 0}, {"c", 2}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jae",
       {328,
        ["d"],
        [{"adsize", 0}, {"c", 3}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"je",
       {329,
        ["d"],
        [{"adsize", 0}, {"c", 4}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jne",
       {330,
        ["d"],
        [{"adsize", 0}, {"c", 5}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jbe",
       {331,
        ["d"],
        [{"adsize", 0}, {"c", 6}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"ja",
       {332,
        ["d"],
        [{"adsize", 0}, {"c", 7}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"js",
       {333,
        ["d"],
        [{"adsize", 0}, {"c", 8}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jns",
       {334,
        ["d"],
        [{"adsize", 0}, {"c", 9}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jp",
       {335,
        ["d"],
        [{"adsize", 0}, {"c", 10}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jnp",
       {336,
        ["d"],
        [{"adsize", 0}, {"c", 11}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jl",
       {337,
        ["d"],
        [{"adsize", 0}, {"c", 12}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jge",
       {338,
        ["d"],
        [{"adsize", 0}, {"c", 13}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jle",
       {339,
        ["d"],
        [{"adsize", 0}, {"c", 14}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jg",
       {340,
        ["d"],
        [{"adsize", 0}, {"c", 15}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jmp",
       {341,
        ["d"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"call",
       {342,
        ["d"],
        [{"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jecxz",
       {343,
        ["d"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {calc,
           {address, 32},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"call",
       {344,
        ["o", "s"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "s", 16, any}}, 58, {arg, {field, "o", 32, any}}]},
       [{tag, "s", ["s"]}, {tag, "o", ["o"]}]},
      {"jmp",
       {345,
        ["o", "s"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "s", 16, any}}, 58, {arg, {field, "o", 32, any}}]},
       [{tag, "s", ["s"]}, {tag, "o", ["o"]}]},
      {"call",
       {346,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"jmp",
       {347,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"retf",
       {348, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"retf",
       {349,
        ["n"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 16, any}}]},
       [{tag, "n", ["n"]}]},
      {"iret",
       {350, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"bound",
       {351,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"m.r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {id, "qword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"nop",
       {352,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"pause",
       {353, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 2}, {"seg", 0}], []},
       []},
      {"endbr64",
       {354, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 2}, {"seg", 0}], []},
       []},
      {"endbr32",
       {355, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 2}, {"seg", 0}], []},
       []},
      {"ud2",
       {356, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"sldt",
       {357,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rms", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"str",
       {358,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "rms", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"lldt",
       {359,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"ltr",
       {360,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"verr",
       {361,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"verw",
       {362,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"sgdt",
       {363,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"sidt",
       {364,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"lgdt",
       {365,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"lidt",
       {366,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"smsw",
       {367,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rms", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"lmsw",
       {368,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"invlpg",
       {369,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 7, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 7}, "m.rm", "m.ext"]}]},
      {"clts",
       {370, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"invd",
       {371, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"wbinvd",
       {372, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"wrmsr",
       {373, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"rdtsc",
       {374, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"rdmsr",
       {375, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"rdpmc",
       {376, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"cpuid",
       {377, [], [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}], []},
       []},
      {"mov",
       {378,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {name, {calc, 3, [{[], 0, 0, 1, [{"c", 0, 3, 1}]}], []}, "cr"}}]},
       [{tag, "gpr", ["r"]}, {tag, "cr", ["c"]}]},
      {"mov",
       {379,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {name, {calc, 3, [{[], 0, 0, 1, [{"c", 0, 3, 1}]}], []}, "cr"}},
         44,
         {arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "cr", ["c"]}, {tag, "gpr", ["r"]}]},
      {"mov",
       {380,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}},
         44,
         {arg, {name, {calc, 3, [{[], 0, 0, 1, [{"c", 0, 3, 1}]}], []}, "dr"}}]},
       [{tag, "gpr", ["r"]}, {tag, "dr", ["c"]}]},
      {"mov",
       {381,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg, {name, {calc, 3, [{[], 0, 0, 1, [{"c", 0, 3, 1}]}], []}, "dr"}},
         44,
         {arg,
          {name, {calc, 10, [{[], 0, 64, 1, [{"r", 0, 3, 1}]}], []}, "gpr"}}]},
       [{tag, "dr", ["c"]}, {tag, "gpr", ["r"]}]}],
     [{"immsv",
       [],
       [{1,
         ["d"],
         [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"seg", 0}],
         [{arg, {field, "d", 16, any}}]},
        {2,
         ["d"],
         [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
         [{arg, {field, "d", 32, any}}]}]},
      {"immv",
       [],
       [{1,
         ["d"],
         [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"seg", 0}],
         [{arg, {field, "d", 16, any}}]},
        {2,
         ["d"],
         [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
         [{arg, {field, "d", 32, any}}]}]},
      {"memory",
       ["mod", "rm"],
       [{1,
         ["d"],
         [{"adsize", 1}, {"mod", 0}, {"rm", 6}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 16, any}},
          93]},
        {2, [],
         [{"adsize", 1}, {"mod", 0}],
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
         [{"adsize", 1}, {"mod", 1}],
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
         [{"adsize", 1}, {"mod", 2}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 3, [{[], 0, 0, 1, [{"rm", 0, 3, 1}]}], []}, "ea16"}},
          43,
          {arg, {field, "d", 16, signed}},
          93]},
        {5,
         ["s.ss", "s.ix", "s.bs", "s.ext"],
         [{"adsize", 0}, {"mod", 0}, {"rm", 4}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg, {mode, "sib", [0, "s.ss", "s.ix", "s.bs"], "s.ext"}},
          93]},
        {6,
         ["s.ss", "s.ix", "s.bs", "d", "s.ext"],
         [{"adsize", 0}, {"mod", 1}, {"rm", 4}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg, {mode, "sib", [1, "s.ss", "s.ix", "s.bs"], "s.ext"}},
          43,
          {arg, {field, "d", 8, signed}},
          93]},
        {7,
         ["s.ss", "s.ix", "s.bs", "d", "s.ext"],
         [{"adsize", 0}, {"mod", 2}, {"rm", 4}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg, {mode, "sib", [2, "s.ss", "s.ix", "s.bs"], "s.ext"}},
          43,
          {arg, {field, "d", 32, signed}},
          93]},
        {8,
         ["d"],
         [{"adsize", 0}, {"mod", 0}, {"rm", 5}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 32, any}},
          93]},
        {9, [],
         [{"adsize", 0}, {"mod", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 10, [{[], 0, 64, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}},
          93]},
        {10,
         ["d"],
         [{"adsize", 0}, {"mod", 1}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 10, [{[], 0, 64, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}},
          43,
          {arg, {field, "d", 8, signed}},
          93]},
        {11,
         ["d"],
         [{"adsize", 0}, {"mod", 2}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name, {calc, 10, [{[], 0, 64, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}},
          43,
          {arg, {field, "d", 32, signed}},
          93]}]},
      {"mm",
       ["mod", "r", "rm"],
       [{1, ["a.ext"], [], [{arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"moffs",
       [],
       [{1,
         ["d"],
         [{"adsize", 1}, {"opsize", 0}, {"rep", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 16, any}},
          93]},
        {2,
         ["d"],
         [{"adsize", 0}, {"opsize", 0}, {"rep", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 32, any}},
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
           {name, {calc, 10, [{[], 0, 64, 1, [{"rm", 0, 3, 1}]}], []}, "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "dword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rms",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 64, 1, [{"rm", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
             []},
            "gpr"}}]},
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
           {name,
            {calc, signed,
             [{[], 0, 64, 1, [{"rm", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [{"opsize", 1}],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]},
        {3,
         ["a.ext"],
         [{"opsize", 0}],
         [{id, "dword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmv",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 64, 1, [{"rm", 0, 3, 1}, {"opsize", 0, 1, -32}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [{"opsize", 1}],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]},
        {3,
         ["a.ext"],
         [{"opsize", 0}],
         [{id, "dword"},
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
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"sib",
       ["mod", "ss", "ix", "bs"],
       [{1,
         ["d"],
         [{"bs", 5}, {"mod", 0}],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 64, 1, [{"ix", 0, 3, 1}, {"adsize", 0, 1, -32}]}],
             []},
            "index_name"}},
          {arg,
           {name, {calc, 2, [{[], 0, 0, 1, [{"ss", 0, 2, 1}]}], []}, "scale"}},
          43,
          {arg, {field, "d", 32, signed}}]},
        {2, [],
         [{"bs", 4}, {"ix", 4}, {"ss", 0}],
         [{arg,
           {name,
            {calc, signed, [{[], 0, 68, -1, [{"adsize", 0, 1, 32}]}], []},
            "gpr"}}]},
        {3, [], [],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 64, 1, [{"bs", 0, 3, 1}, {"adsize", 0, 1, -32}]}],
             []},
            "gpr"}},
          43,
          {arg,
           {name,
            {calc, signed,
             [{[], 0, 64, 1, [{"ix", 0, 3, 1}, {"adsize", 0, 1, -32}]}],
             []},
            "index_name"}},
          {arg,
           {name, {calc, 2, [{[], 0, 0, 1, [{"ss", 0, 2, 1}]}], []}, "scale"}}]}]}]}.
