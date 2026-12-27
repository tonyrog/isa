%%% Generated from the x86_64 description by isa_asm_generate. Do not edit
-module(x86_64_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
-export([form/3,mode_form/4]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
string(Text) ->
    isa_asm:string(x86_64_asm, Text).
file(File) ->
    isa_asm:file(x86_64_asm, File).
encode({Name, {prefix, L}}) ->
    encode(Name, [], L);
encode({Name, [{prefix, L} | As]}) ->
    encode(Name, As, L);
encode({Name, As}) when is_list(As) ->
    encode(Name, As, []);
encode({Name, A}) ->
    encode(Name, [A], []).
encode(fs, [], []) ->
    <<100:8>>;
encode(gs, [], []) ->
    <<101:8>>;
encode(es, [], []) ->
    <<38:8>>;
encode(cs, [], []) ->
    <<46:8>>;
encode(ss, [], []) ->
    <<54:8>>;
encode(ds, [], []) ->
    <<62:8>>;
encode(addr32, [], []) ->
    <<103:8>>;
encode(data16, [], []) ->
    <<102:8>>;
encode(repnz, [], []) ->
    <<242:8>>;
encode(rep, [], []) ->
    <<243:8>>;
encode(lock, [], []) ->
    <<240:8>>;
encode(rex,
       [{rex_w, F_rex_w},
        {rex_r, F_rex_r},
        {rex_x, F_rex_x},
        {rex_b, F_rex_b}],
       []) ->
    <<4:4,F_rex_w:1,F_rex_r:1,F_rex_x:1,F_rex_b:1>>;
encode(Name, As, L) ->
    P = {proplists:get_value(seg, L, 0),
         proplists:get_value(hint, L, 0),
         proplists:get_value(adsize, L, 0),
         proplists:get_value(opsize, L, 0),
         proplists:get_value(rep, L, 0),
         proplists:get_value(lock, L, 0),
         proplists:get_value(rex, L, 0),
         proplists:get_value(rex_w, L, 0),
         proplists:get_value(rex_r, L, 0),
         proplists:get_value(rex_x, L, 0),
         proplists:get_value(rex_b, L, 0)},
    <<(pre(P))/binary,(enc(Name, As, P))/binary>>.
pre({F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
     F_rex_r, F_rex_x, F_rex_b}) ->
    iolist_to_binary([if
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
                          F_hint =:= 1 ->
                              <<38:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_hint =:= 2 ->
                              <<46:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_hint =:= 3 ->
                              <<54:8>>;
                          true ->
                              <<>>
                      end,
                      if
                          F_hint =:= 4 ->
                              <<62:8>>;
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
                      end,
                      if
                          F_rex =:= 1
                          orelse
                          F_rex_w =/= 0
                          orelse
                          F_rex_r =/= 0
                          orelse
                          F_rex_x =/= 0
                          orelse
                          F_rex_b =/= 0 ->
                              <<4:4,F_rex_w:1,F_rex_r:1,F_rex_x:1,F_rex_b:1>>;
                          true ->
                              <<>>
                      end]).
enc(mov,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
enc(mov,
    [{gpr, F_r}, {i, F_i}],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b})
    when F_r >= 0, F_r =< 7, F_i >= 0, F_i =< 255 ->
    <<22:5,F_r:3,F_i:8>>;
enc(mov,
    [{gpr, F_r}, {immv, F_i_ext}],
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_r >= 0,
        F_r =< 7,
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    <<23:5,F_r:3,(enc_immv(P, F_i_ext))/binary>>;
enc(mov,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<199:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(nop, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x, 0}) ->
    <<144:8>>;
enc(xchg,
    [{gpr, F_r}],
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_r >= 0,
        F_r =< 7,
        F_r =/= 0
        orelse
        F_rex_b =:= 1 ->
    <<18:5,F_r:3>>;
enc(xchg,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
enc(xlatb, [], P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<215:8>>;
enc(push,
    [{gpr, F_r}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_r >= 0, F_r =< 7 ->
    <<10:5,F_r:3>>;
enc(pop,
    [{gpr, F_r}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_r >= 0, F_r =< 7 ->
    <<11:5,F_r:3>>;
enc(push,
    [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmsv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(pop,
    [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<143:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmsv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(push,
    [{immsv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<104:8,(enc_immsv(P, F_i_ext))/binary>>;
enc(push,
    [{i, F_i}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_i >= -128, F_i =< 127 ->
    <<106:8,F_i:8/signed>>;
enc(pushf, [],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<156:8>>;
enc(popf, [],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<157:8>>;
enc(enter,
    [{n, F_n}, {level, F_level}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_n >= 0, F_n =< 65535, F_level >= 0, F_level =< 255 ->
    <<200:8,F_n:16/little,F_level:8>>;
enc(leave, [],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<201:8>>;
enc(add,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
enc(add,
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,0:3,4:3,F_i:8>>;
enc('or',
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,1:3,4:3,F_i:8>>;
enc(adc,
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,2:3,4:3,F_i:8>>;
enc(sbb,
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,3:3,4:3,F_i:8>>;
enc('and',
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,4:3,4:3,F_i:8>>;
enc(sub,
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,5:3,4:3,F_i:8>>;
enc('xor',
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,6:3,4:3,F_i:8>>;
enc(cmp,
    [al, {i, F_i}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<0:2,7:3,4:3,F_i:8>>;
enc(add,
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,0:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc('or',
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,1:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(adc,
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,2:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(sbb,
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,3:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc('and',
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,4:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(sub,
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,5:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc('xor',
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,6:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(cmp,
    [{immv, F_i_ext}],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<0:2,7:3,5:3,(enc_immv(P, F_i_ext))/binary>>;
enc(add,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('or',
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(adc,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(sbb,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('and',
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(sub,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('xor',
    [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(cmp,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<129:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc(test,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
enc(test, [al, {i, F_i}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_i >= 0, F_i =< 255 ->
    <<168:8,F_i:8>>;
enc(test,
    [{immv, F_i_ext}],
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<169:8,(enc_immv(P, F_i_ext))/binary>>;
enc(inc,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<254:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(dec,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<254:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(inc,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(dec,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(test,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(neg,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(mul,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(imul,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc('div',
    [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(idiv,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<246:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(test,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary,
      (enc_immv(P, F_i_ext))/binary>>;
enc('not',
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(neg,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(mul,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(imul,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc('div',
    [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(idiv,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<247:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(imul,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<208:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<209:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<210:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(ror,
    [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(rcl,
    [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(rcr,
    [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(shl,
    [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(shr,
    [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sar,
    [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<211:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(rol,
    [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
enc(cbw, [],
    P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    <<152:8>>;
enc(cwd, [],
    P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    <<153:8>>;
enc(movsb, [], P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<164:8>>;
enc(movsw, [],
    P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<165:8>>;
enc(cmpsb, [], P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<166:8>>;
enc(cmpsw, [],
    P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<167:8>>;
enc(stosb, [], P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<170:8>>;
enc(stosw, [],
    P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<171:8>>;
enc(lodsb, [], P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<172:8>>;
enc(lodsw, [],
    P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<173:8>>;
enc(scasb, [], P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<174:8>>;
enc(scasw, [],
    P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<175:8>>;
enc(insb, [], P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<108:8>>;
enc(insw, [],
    P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<109:8>>;
enc(outsb, [], P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    <<110:8>>;
enc(outsw, [],
    P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<111:8>>;
enc(jo, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,0:4,F_d:8/signed>>;
enc(jno, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,1:4,F_d:8/signed>>;
enc(jb, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,2:4,F_d:8/signed>>;
enc(jae, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,3:4,F_d:8/signed>>;
enc(je, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,4:4,F_d:8/signed>>;
enc(jne, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,5:4,F_d:8/signed>>;
enc(jbe, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,6:4,F_d:8/signed>>;
enc(ja, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,7:4,F_d:8/signed>>;
enc(js, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,8:4,F_d:8/signed>>;
enc(jns, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,9:4,F_d:8/signed>>;
enc(jp, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,10:4,F_d:8/signed>>;
enc(jnp, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,11:4,F_d:8/signed>>;
enc(jl, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,12:4,F_d:8/signed>>;
enc(jge, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,13:4,F_d:8/signed>>;
enc(jle, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,14:4,F_d:8/signed>>;
enc(jg, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<7:4,15:4,F_d:8/signed>>;
enc(jmp, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<235:8,F_d:8/signed>>;
enc(call,
    [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmn(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(jmp,
    [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmn(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(ret, [], P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<195:8>>;
enc(ret, [{n, F_n}], P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 65535 ->
    <<194:8,F_n:16/little>>;
enc(loopne,
    [{rel8, F_d}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<224:8,F_d:8/signed>>;
enc(loope,
    [{rel8, F_d}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<225:8,F_d:8/signed>>;
enc(loop,
    [{rel8, F_d}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<226:8,F_d:8/signed>>;
enc(int3, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<204:8>>;
enc(int, [{n, F_n}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 255 ->
    <<205:8,F_n:8>>;
enc(in, [al, {n, F_n}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 255 ->
    <<228:8,F_n:8>>;
enc(in, [{n, F_n}], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 255 ->
    <<229:8,F_n:8>>;
enc(out, [{n, F_n}, al], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 255 ->
    <<230:8,F_n:8>>;
enc(out, [{n, F_n}], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 255 ->
    <<231:8,F_n:8>>;
enc(in, [al, dx], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<236:8>>;
enc(in, [dx], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<237:8>>;
enc(out, [dx, al], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<238:8>>;
enc(out, [dx], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<239:8>>;
enc(sahf, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<158:8>>;
enc(lahf, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<159:8>>;
enc(cmc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<245:8>>;
enc(clc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<248:8>>;
enc(stc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<249:8>>;
enc(cli, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<250:8>>;
enc(sti, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<251:8>>;
enc(cld, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<252:8>>;
enc(std, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<253:8>>;
enc(fwait, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<155:8>>;
enc(hlt, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<244:8>>;
enc(movzx,
    [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
         F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      9:4,
      15:4,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmb(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(bswap,
    [{gpr, F_r}],
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_r >= 0,
        F_r =< 7,
        F_rex_w =/= 0
        orelse
        F_rex_w =:= 0
        andalso
        F_opsize =:= 0 ->
    <<15:8,25:5,F_r:3>>;
enc(cmpxchg,
    [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b})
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
enc(lss,
    [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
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
enc(push,
    [fs],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<15:8,160:8>>;
enc(pop,
    [fs],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<15:8,161:8>>;
enc(push,
    [gs],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<15:8,168:8>>;
enc(pop,
    [gs],
    P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<15:8,169:8>>;
enc(cwde, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    <<152:8>>;
enc(cdq, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    <<153:8>>;
enc(imul,
    [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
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
enc(movsd, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<165:8>>;
enc(cmpsd, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<167:8>>;
enc(stosd, [],
    P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<171:8>>;
enc(lodsd, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<173:8>>;
enc(scasd, [],
    P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<175:8>>;
enc(insd, [],
    P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<109:8>>;
enc(outsd, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<111:8>>;
enc(jo, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,0:4,F_d:32/signed-little>>;
enc(jno, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,1:4,F_d:32/signed-little>>;
enc(jb, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,2:4,F_d:32/signed-little>>;
enc(jae, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,3:4,F_d:32/signed-little>>;
enc(je, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,4:4,F_d:32/signed-little>>;
enc(jne, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,5:4,F_d:32/signed-little>>;
enc(jbe, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,6:4,F_d:32/signed-little>>;
enc(ja, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,7:4,F_d:32/signed-little>>;
enc(js, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,8:4,F_d:32/signed-little>>;
enc(jns, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,9:4,F_d:32/signed-little>>;
enc(jp, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,10:4,F_d:32/signed-little>>;
enc(jnp, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,11:4,F_d:32/signed-little>>;
enc(jl, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,12:4,F_d:32/signed-little>>;
enc(jge, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,13:4,F_d:32/signed-little>>;
enc(jle, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,14:4,F_d:32/signed-little>>;
enc(jg, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<15:8,8:4,15:4,F_d:32/signed-little>>;
enc(jmp, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<233:8,F_d:32/signed-little>>;
enc(call,
    [{rel32, F_d}],
    P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<232:8,F_d:32/signed-little>>;
enc(jecxz, [{rel8, F_d}], P = {0, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<227:8,F_d:8/signed>>;
enc(call,
    [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(jmp,
    [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
         F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<255:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(retf, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<203:8>>;
enc(retf, [{n, F_n}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_n >= 0, F_n =< 65535 ->
    <<202:8,F_n:16/little>>;
enc(iret, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    <<207:8>>;
enc(nop,
    [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      31:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rmv(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(pause, [], P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    <<144:8>>;
enc(endbr64, [], P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,30:8,250:8>>;
enc(endbr32, [], P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,30:8,251:8>>;
enc(ud2, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,11:8>>;
enc(sldt,
    [{rms, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(str,
    [{rms, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(lldt,
    [{rmw, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(ltr,
    [{rmw, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(verr,
    [{rmw, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(verw,
    [{rmw, {F_m_mod, 5, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      0:8,
      F_m_mod:2,
      5:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 5, F_m_rm, P, F_m_ext))/binary>>;
enc(sgdt,
    [{mm, {F_m_mod, 0, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      0:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 0, F_m_rm, P, F_m_ext))/binary>>;
enc(sidt,
    [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(lgdt,
    [{mm, {F_m_mod, 2, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      2:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 2, F_m_rm, P, F_m_ext))/binary>>;
enc(lidt,
    [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      3:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 3, F_m_rm, P, F_m_ext))/binary>>;
enc(smsw,
    [{rms, {F_m_mod, 4, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      4:3,
      F_m_rm:3,
      (enc_rms(F_m_mod, 4, F_m_rm, P, F_m_ext))/binary>>;
enc(lmsw,
    [{rmw, {F_m_mod, 6, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      6:3,
      F_m_rm:3,
      (enc_rmw(F_m_mod, 6, F_m_rm, P, F_m_ext))/binary>>;
enc(invlpg,
    [{mm, {F_m_mod, 7, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
         F_rex_x, F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      1:8,
      F_m_mod:2,
      7:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 7, F_m_rm, P, F_m_ext))/binary>>;
enc(clts, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,6:8>>;
enc(invd, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,8:8>>;
enc(wbinvd, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,9:8>>;
enc(wrmsr, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,48:8>>;
enc(rdtsc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,49:8>>;
enc(rdmsr, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,50:8>>;
enc(rdpmc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,51:8>>;
enc(cpuid, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,162:8>>;
enc(mov,
    [{gpr, F_r}, {cr, F_c}],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_c >= 0,
        F_c =< 7,
        F_r >= 0,
        F_r =< 7,
        (((F_rex_r * 8 + F_c =:= 0
           orelse
           F_rex_r * 8 + F_c =:= 2)
          orelse
          F_rex_r * 8 + F_c =:= 3)
         orelse
         F_rex_r * 8 + F_c =:= 4)
        orelse
        F_rex_r * 8 + F_c =:= 8 ->
    <<15:8,32:8,3:2,F_c:3,F_r:3>>;
enc(mov,
    [{cr, F_c}, {gpr, F_r}],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
         F_rex_b})
    when
        F_c >= 0,
        F_c =< 7,
        F_r >= 0,
        F_r =< 7,
        (((F_rex_r * 8 + F_c =:= 0
           orelse
           F_rex_r * 8 + F_c =:= 2)
          orelse
          F_rex_r * 8 + F_c =:= 3)
         orelse
         F_rex_r * 8 + F_c =:= 4)
        orelse
        F_rex_r * 8 + F_c =:= 8 ->
    <<15:8,34:8,3:2,F_c:3,F_r:3>>;
enc(mov,
    [{gpr, F_r}, {dr, F_c}],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x, F_rex_b})
    when F_c >= 0, F_c =< 7, F_r >= 0, F_r =< 7 ->
    <<15:8,33:8,3:2,F_c:3,F_r:3>>;
enc(mov,
    [{dr, F_c}, {gpr, F_r}],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x, F_rex_b})
    when F_c >= 0, F_c =< 7, F_r >= 0, F_r =< 7 ->
    <<15:8,35:8,3:2,F_c:3,F_r:3>>;
enc(movsxd,
    [{gpr, F_m_r}, {rmd, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 1, F_rex_r,
         F_rex_x, F_rex_b})
    when
        F_m_mod >= 0,
        F_m_mod =< 3,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_rm >= 0,
        F_m_rm =< 7 ->
    <<99:8,
      F_m_mod:2,
      F_m_r:3,
      F_m_rm:3,
      (enc_rmd(F_m_mod, F_m_r, F_m_rm, P, F_m_ext))/binary>>;
enc(movabs,
    [{gpr, F_r}, {i, F_i}],
    P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
         F_rex_b})
    when F_r >= 0, F_r =< 7, F_i >= 0, F_i =< 18446744073709551615 ->
    <<23:5,F_r:3,F_i:64/little>>;
enc(movabs,
    [al, {moffs, F_m_ext}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<160:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(movabs,
    [{moffs, F_m_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    <<161:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(movabs,
    [{moffs, F_m_ext}, al],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<162:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(movabs,
    [{moffs, F_m_ext}],
    P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
         F_rex_r, F_rex_x, F_rex_b}) ->
    <<163:8,(enc_moffs(P, F_m_ext))/binary>>;
enc(cdqe, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    <<152:8>>;
enc(cqo, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    <<153:8>>;
enc(cmpxchg16b,
    [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
    P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
         F_rex_b})
    when F_m_mod >= 0, F_m_mod =< 3, F_m_rm >= 0, F_m_rm =< 7 ->
    <<15:8,
      199:8,
      F_m_mod:2,
      1:3,
      F_m_rm:3,
      (enc_mm(F_m_mod, 1, F_m_rm, P, F_m_ext))/binary>>;
enc(movsq, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<165:8>>;
enc(cmpsq, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<167:8>>;
enc(stosq, [],
    P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<171:8>>;
enc(lodsq, [],
    P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
         F_rex_x, F_rex_b}) ->
    <<173:8>>;
enc(scasq, [],
    P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
         F_rex_b}) ->
    <<175:8>>;
enc(jrcxz, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0})
    when F_d >= -128, F_d =< 127 ->
    <<227:8,F_d:8/signed>>;
enc(syscall, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,5:8>>;
enc(sysretd, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    <<15:8,7:8>>;
enc(sysretq, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    <<15:8,7:8>>;
enc(swapgs, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    <<15:8,1:8,248:8>>;
enc(iretq, [],
    P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    <<207:8>>;
enc(Name, As, P) ->
    error({no_such_instruction, {Name, As, P}}).
form(mov,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {1, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {2, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {3, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {4, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{rms, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b})
    when F_m_r < 6 ->
    {5, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{sreg, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b})
    when
        F_m_r < 6
        andalso
        F_m_r =/= 1 ->
    {6, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(mov,
     [{gpr, F_r}, {i, F_i}],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {7, [F_r, F_i]};
form(mov,
     [{gpr, F_r}, {immv, F_i_ext}],
     P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b})
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    {8, [F_r, F_i_ext]};
form(mov,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {9, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(mov,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {10, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(nop, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x, 0}) ->
    {11, []};
form(xchg,
     [{gpr, F_r}],
     P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
          F_rex_b})
    when
        F_r =/= 0
        orelse
        F_rex_b =:= 1 ->
    {12, [F_r]};
form(xchg,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {13, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xchg,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {14, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lea,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {15, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xlatb, [], P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {16, []};
form(push,
     [{gpr, F_r}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {17, [F_r]};
form(pop,
     [{gpr, F_r}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {18, [F_r]};
form(push,
     [{rmsv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {19, [F_m_mod, F_m_rm, F_m_ext]};
form(pop,
     [{rmsv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {20, [F_m_mod, F_m_rm, F_m_ext]};
form(push,
     [{immsv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {21, [F_i_ext]};
form(push,
     [{i, F_i}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {22, [F_i]};
form(pushf, [],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {23, []};
form(popf, [],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {24, []};
form(enter,
     [{n, F_n}, {level, F_level}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {25, [F_n, F_level]};
form(leave, [],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {26, []};
form(add,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {27, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('or',
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {28, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(adc,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {29, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sbb,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {30, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('and',
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {31, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sub,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {32, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('xor',
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {33, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(cmp,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {34, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(add,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {35, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {36, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {37, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {38, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {39, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {40, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {41, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {42, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {43, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {44, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {45, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {46, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {47, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {48, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {49, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {50, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {51, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {52, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {53, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {54, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {55, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {56, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {57, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {58, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {59, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('or',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {60, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(adc,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {61, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sbb,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {62, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('and',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {63, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(sub,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {64, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('xor',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {65, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmp,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {66, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(add,
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {67, [F_i]};
form('or',
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {68, [F_i]};
form(adc,
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {69, [F_i]};
form(sbb,
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {70, [F_i]};
form('and',
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {71, [F_i]};
form(sub,
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {72, [F_i]};
form('xor',
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {73, [F_i]};
form(cmp,
     [al, {i, F_i}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {74, [F_i]};
form(add,
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {75, [F_i_ext]};
form('or',
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {76, [F_i_ext]};
form(adc,
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {77, [F_i_ext]};
form(sbb,
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {78, [F_i_ext]};
form('and',
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {79, [F_i_ext]};
form(sub,
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {80, [F_i_ext]};
form('xor',
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {81, [F_i_ext]};
form(cmp,
     [{immv, F_i_ext}],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {82, [F_i_ext]};
form(add,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {83, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('or',
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {84, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(adc,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {85, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sbb,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {86, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('and',
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {87, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sub,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {88, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('xor',
     [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {89, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(cmp,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {90, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(add,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {91, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('or',
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {92, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(adc,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {93, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(sbb,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {94, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('and',
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {95, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(sub,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {96, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('xor',
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {97, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(cmp,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {98, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form(test,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {99, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(test,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {100, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(test, [al, {i, F_i}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {101, [F_i]};
form(test,
     [{immv, F_i_ext}],
     P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {102, [F_i_ext]};
form(inc,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {103, [F_m_mod, F_m_rm, F_m_ext]};
form(dec,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {104, [F_m_mod, F_m_rm, F_m_ext]};
form(inc,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {105, [F_m_mod, F_m_rm, F_m_ext]};
form(dec,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {106, [F_m_mod, F_m_rm, F_m_ext]};
form(test,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {107, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form('not',
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {108, [F_m_mod, F_m_rm, F_m_ext]};
form(neg,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {109, [F_m_mod, F_m_rm, F_m_ext]};
form(mul,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {110, [F_m_mod, F_m_rm, F_m_ext]};
form(imul,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {111, [F_m_mod, F_m_rm, F_m_ext]};
form('div',
     [{rmb, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {112, [F_m_mod, F_m_rm, F_m_ext]};
form(idiv,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {113, [F_m_mod, F_m_rm, F_m_ext]};
form(test,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {114, [F_m_mod, F_m_rm, F_m_ext, F_i_ext]};
form('not',
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {115, [F_m_mod, F_m_rm, F_m_ext]};
form(neg,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {116, [F_m_mod, F_m_rm, F_m_ext]};
form(mul,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {117, [F_m_mod, F_m_rm, F_m_ext]};
form(imul,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {118, [F_m_mod, F_m_rm, F_m_ext]};
form('div',
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {119, [F_m_mod, F_m_rm, F_m_ext]};
form(idiv,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {120, [F_m_mod, F_m_rm, F_m_ext]};
form(imul,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {immv, F_i_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {121, [F_m_mod, F_m_r, F_m_rm, F_m_ext, F_i_ext]};
form(imul,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {122, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form(rol,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {123, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {124, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {125, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {126, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {127, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {128, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {129, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {130, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {131, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {132, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {133, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {134, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {135, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, '1'],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {136, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {137, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {138, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {139, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {140, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {141, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {142, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {143, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {144, [F_m_mod, F_m_rm, F_m_ext]};
form(ror,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {145, [F_m_mod, F_m_rm, F_m_ext]};
form(rcl,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {146, [F_m_mod, F_m_rm, F_m_ext]};
form(rcr,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {147, [F_m_mod, F_m_rm, F_m_ext]};
form(shl,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {148, [F_m_mod, F_m_rm, F_m_ext]};
form(shr,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {149, [F_m_mod, F_m_rm, F_m_ext]};
form(sar,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {150, [F_m_mod, F_m_rm, F_m_ext]};
form(rol,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {151, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(ror,
     [{rmb, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {152, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcl,
     [{rmb, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {153, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcr,
     [{rmb, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {154, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shl,
     [{rmb, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {155, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shr,
     [{rmb, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {156, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sar,
     [{rmb, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {157, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rol,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {158, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(ror,
     [{rmv, {F_m_mod, 1, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {159, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcl,
     [{rmv, {F_m_mod, 2, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {160, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(rcr,
     [{rmv, {F_m_mod, 3, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {161, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shl,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {162, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(shr,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {163, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(sar,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {164, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(cbw, [],
     P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {165, []};
form(cwd, [],
     P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {166, []};
form(movsb, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {167, []};
form(movsw, [],
     P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {168, []};
form(cmpsb, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {169, []};
form(cmpsw, [],
     P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {170, []};
form(stosb, [], P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {171, []};
form(stosw, [],
     P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {172, []};
form(lodsb, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {173, []};
form(lodsw, [],
     P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {174, []};
form(scasb, [], P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {175, []};
form(scasw, [],
     P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {176, []};
form(insb, [], P = {0, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {177, []};
form(insw, [],
     P = {0, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {178, []};
form(outsb, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, 0, 0, 0, 0, 0}) ->
    {179, []};
form(outsw, [],
     P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {180, []};
form(jo, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {181, [F_d]};
form(jno, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {182, [F_d]};
form(jb, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {183, [F_d]};
form(jae, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {184, [F_d]};
form(je, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {185, [F_d]};
form(jne, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {186, [F_d]};
form(jbe, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {187, [F_d]};
form(ja, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {188, [F_d]};
form(js, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {189, [F_d]};
form(jns, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {190, [F_d]};
form(jp, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {191, [F_d]};
form(jnp, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {192, [F_d]};
form(jl, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {193, [F_d]};
form(jge, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {194, [F_d]};
form(jle, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {195, [F_d]};
form(jg, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {196, [F_d]};
form(jmp, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {197, [F_d]};
form(call,
     [{rmn, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {198, [F_m_mod, F_m_rm, F_m_ext]};
form(jmp,
     [{rmn, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {199, [F_m_mod, F_m_rm, F_m_ext]};
form(ret, [], P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {200, []};
form(ret, [{n, F_n}], P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {201, [F_n]};
form(loopne,
     [{rel8, F_d}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {202, [F_d]};
form(loope,
     [{rel8, F_d}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {203, [F_d]};
form(loop,
     [{rel8, F_d}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {204, [F_d]};
form(int3, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {205, []};
form(int, [{n, F_n}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {206, [F_n]};
form(in, [al, {n, F_n}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {207, [F_n]};
form(in, [{n, F_n}], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {208, [F_n]};
form(out, [{n, F_n}, al], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {209, [F_n]};
form(out, [{n, F_n}], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {210, [F_n]};
form(in, [al, dx], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {211, []};
form(in, [dx], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {212, []};
form(out, [dx, al], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {213, []};
form(out, [dx], P = {0, F_hint, 0, F_opsize, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {214, []};
form(sahf, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {215, []};
form(lahf, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {216, []};
form(cmc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {217, []};
form(clc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {218, []};
form(stc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {219, []};
form(cli, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {220, []};
form(sti, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {221, []};
form(cld, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {222, []};
form(std, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {223, []};
form(fwait, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {224, []};
form(hlt, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {225, []};
form(movzx,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {226, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movzx,
     [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {227, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movsx,
     [{gpr, F_m_r}, {rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {228, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movsx,
     [{gpr, F_m_r}, {rmw, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {229, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovo,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {230, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovno,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {231, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovb,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {232, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovae,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {233, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmove,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {234, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovne,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {235, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovbe,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {236, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmova,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {237, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovs,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {238, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovns,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {239, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovp,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {240, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovnp,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {241, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovl,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {242, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovge,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {243, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovle,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {244, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmovg,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {245, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(seto,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {246, [F_m_mod, F_m_rm, F_m_ext]};
form(setno,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {247, [F_m_mod, F_m_rm, F_m_ext]};
form(setb,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {248, [F_m_mod, F_m_rm, F_m_ext]};
form(setae,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {249, [F_m_mod, F_m_rm, F_m_ext]};
form(sete,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {250, [F_m_mod, F_m_rm, F_m_ext]};
form(setne,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {251, [F_m_mod, F_m_rm, F_m_ext]};
form(setbe,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {252, [F_m_mod, F_m_rm, F_m_ext]};
form(seta,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {253, [F_m_mod, F_m_rm, F_m_ext]};
form(sets,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {254, [F_m_mod, F_m_rm, F_m_ext]};
form(setns,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {255, [F_m_mod, F_m_rm, F_m_ext]};
form(setp,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {256, [F_m_mod, F_m_rm, F_m_ext]};
form(setnp,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {257, [F_m_mod, F_m_rm, F_m_ext]};
form(setl,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {258, [F_m_mod, F_m_rm, F_m_ext]};
form(setge,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {259, [F_m_mod, F_m_rm, F_m_ext]};
form(setle,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {260, [F_m_mod, F_m_rm, F_m_ext]};
form(setg,
     [{rmb, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x,
          F_rex_b}) ->
    {261, [F_m_mod, F_m_rm, F_m_ext]};
form(bswap,
     [{gpr, F_r}],
     P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r, F_rex_x,
          F_rex_b})
    when
        F_rex_w =/= 0
        orelse
        F_rex_w =:= 0
        andalso
        F_opsize =:= 0 ->
    {262, [F_r]};
form(cmpxchg,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {263, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmpxchg,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {264, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xadd,
     [{rmb, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {265, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(xadd,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {266, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(cmpxchg8b,
     [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b})
    when
        F_opsize =/= 0
        orelse
        F_opsize =:= 0 ->
    {267, [F_m_mod, F_m_rm, F_m_ext]};
form(lss,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {268, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lss,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {269, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lfs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {270, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lfs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {271, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lgs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {272, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(lgs,
     [{gpr, F_m_r}, {mm, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {273, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(push,
     [fs],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {274, []};
form(pop,
     [fs],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {275, []};
form(push,
     [gs],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {276, []};
form(pop,
     [gs],
     P = {0, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {277, []};
form(cwde, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {278, []};
form(cdq, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {279, []};
form(imul,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {280, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(shld,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {281, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form(shld,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {282, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(shrd,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {283, [F_m_mod, F_m_r, F_m_rm, F_i, F_m_ext]};
form(shrd,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}, cl],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {284, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(bt,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {285, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(bts,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {286, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(btr,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {287, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(btc,
     [{rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {288, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(bt,
     [{rmv, {F_m_mod, 4, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {289, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(bts,
     [{rmv, {F_m_mod, 5, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {290, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(btr,
     [{rmv, {F_m_mod, 6, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {291, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(btc,
     [{rmv, {F_m_mod, 7, F_m_rm, F_m_ext}}, {i, F_i}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {292, [F_m_mod, F_m_rm, F_i, F_m_ext]};
form(bsf,
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {293, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form('bsr',
     [{gpr, F_m_r}, {rmv, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {294, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movsd, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {295, []};
form(cmpsd, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {296, []};
form(stosd, [],
     P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {297, []};
form(lodsd, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {298, []};
form(scasd, [],
     P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {299, []};
form(insd, [],
     P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {300, []};
form(outsd, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {301, []};
form(jo, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {302, [F_d]};
form(jno, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {303, [F_d]};
form(jb, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {304, [F_d]};
form(jae, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {305, [F_d]};
form(je, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {306, [F_d]};
form(jne, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {307, [F_d]};
form(jbe, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {308, [F_d]};
form(ja, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {309, [F_d]};
form(js, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {310, [F_d]};
form(jns, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {311, [F_d]};
form(jp, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {312, [F_d]};
form(jnp, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {313, [F_d]};
form(jl, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {314, [F_d]};
form(jge, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {315, [F_d]};
form(jle, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {316, [F_d]};
form(jg, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {317, [F_d]};
form(jmp, [{rel32, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {318, [F_d]};
form(call,
     [{rel32, F_d}],
     P = {0, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {319, [F_d]};
form(jecxz, [{rel8, F_d}], P = {0, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {320, [F_d]};
form(call,
     [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {321, [F_m_mod, F_m_rm, F_m_ext]};
form(jmp,
     [{mm, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {322, [F_m_mod, F_m_rm, F_m_ext]};
form(retf, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {323, []};
form(retf, [{n, F_n}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {324, [F_n]};
form(iret, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {325, []};
form(nop,
     [{rmv, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {326, [F_m_mod, F_m_rm, F_m_ext]};
form(pause, [], P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    {327, []};
form(endbr64, [], P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    {328, []};
form(endbr32, [], P = {0, F_hint, 0, 0, 2, F_lock, 0, 0, 0, 0, 0}) ->
    {329, []};
form(ud2, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {330, []};
form(sldt,
     [{rms, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {331, [F_m_mod, F_m_rm, F_m_ext]};
form(str,
     [{rms, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {332, [F_m_mod, F_m_rm, F_m_ext]};
form(lldt,
     [{rmw, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {333, [F_m_mod, F_m_rm, F_m_ext]};
form(ltr,
     [{rmw, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {334, [F_m_mod, F_m_rm, F_m_ext]};
form(verr,
     [{rmw, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {335, [F_m_mod, F_m_rm, F_m_ext]};
form(verw,
     [{rmw, {F_m_mod, 5, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {336, [F_m_mod, F_m_rm, F_m_ext]};
form(sgdt,
     [{mm, {F_m_mod, 0, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {337, [F_m_mod, F_m_rm, F_m_ext]};
form(sidt,
     [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {338, [F_m_mod, F_m_rm, F_m_ext]};
form(lgdt,
     [{mm, {F_m_mod, 2, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {339, [F_m_mod, F_m_rm, F_m_ext]};
form(lidt,
     [{mm, {F_m_mod, 3, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {340, [F_m_mod, F_m_rm, F_m_ext]};
form(smsw,
     [{rms, {F_m_mod, 4, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {341, [F_m_mod, F_m_rm, F_m_ext]};
form(lmsw,
     [{rmw, {F_m_mod, 6, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {342, [F_m_mod, F_m_rm, F_m_ext]};
form(invlpg,
     [{mm, {F_m_mod, 7, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, F_rex_w, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {343, [F_m_mod, F_m_rm, F_m_ext]};
form(clts, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {344, []};
form(invd, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {345, []};
form(wbinvd, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {346, []};
form(wrmsr, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {347, []};
form(rdtsc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {348, []};
form(rdmsr, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {349, []};
form(rdpmc, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {350, []};
form(cpuid, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {351, []};
form(mov,
     [{gpr, F_r}, {cr, F_c}],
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
    {352, [F_c, F_r]};
form(mov,
     [{cr, F_c}, {gpr, F_r}],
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
    {353, [F_c, F_r]};
form(mov,
     [{gpr, F_r}, {dr, F_c}],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x, F_rex_b}) ->
    {354, [F_c, F_r]};
form(mov,
     [{dr, F_c}, {gpr, F_r}],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, F_rex_w, 0, F_rex_x, F_rex_b}) ->
    {355, [F_c, F_r]};
form(movsxd,
     [{gpr, F_m_r}, {rmd, {F_m_mod, F_m_r, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, 1, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {356, [F_m_mod, F_m_r, F_m_rm, F_m_ext]};
form(movabs,
     [{gpr, F_r}, {i, F_i}],
     P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {357, [F_r, F_i]};
form(movabs,
     [al, {moffs, F_m_ext}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {358, [F_m_ext]};
form(movabs,
     [{moffs, F_m_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {359, [F_m_ext]};
form(movabs,
     [{moffs, F_m_ext}, al],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {360, [F_m_ext]};
form(movabs,
     [{moffs, F_m_ext}],
     P = {F_seg, F_hint, F_adsize, F_opsize, 0, F_lock, F_rex, F_rex_w,
          F_rex_r, F_rex_x, F_rex_b}) ->
    {361, [F_m_ext]};
form(cdqe, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {362, []};
form(cqo, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {363, []};
form(cmpxchg16b,
     [{mm, {F_m_mod, 1, F_m_rm, F_m_ext}}],
     P = {F_seg, F_hint, F_adsize, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {364, [F_m_mod, F_m_rm, F_m_ext]};
form(movsq, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {365, []};
form(cmpsq, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {366, []};
form(stosq, [],
     P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {367, []};
form(lodsq, [],
     P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r,
          F_rex_x, F_rex_b}) ->
    {368, []};
form(scasq, [],
     P = {0, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 1, F_rex_r, F_rex_x,
          F_rex_b}) ->
    {369, []};
form(jrcxz, [{rel8, F_d}], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {370, [F_d]};
form(syscall, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {371, []};
form(sysretd, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b}) ->
    {372, []};
form(sysretq, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {373, []};
form(swapgs, [], P = {0, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}) ->
    {374, []};
form(iretq, [],
     P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b}) ->
    {375, []};
form(_, _, _) ->
    false.
enc_immsv(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
               F_rex_b},
          {F_d})
    when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_immsv(P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          {F_d})
    when
        F_d >= -2147483648,
        F_d =< 2147483647,
        (F_rex_w =/= 0
         orelse
         F_rex_w =:= 0
         andalso
         F_opsize =:= 0)
        andalso
        (F_rex_w =/= 0
         orelse
         F_opsize =:= 0) ->
    <<F_d:32/signed-little>>;
enc_immsv(_, Ext) ->
    error({no_such_instruction, {immsv, Ext}}).
enc_immv(P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         {F_d})
    when F_d >= 0, F_d =< 65535 ->
    <<F_d:16/little>>;
enc_immv(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x, F_rex_b},
         {F_d})
    when F_d >= 0, F_d =< 4294967295 ->
    <<F_d:32/little>>;
enc_immv(P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x, F_rex_b},
         {F_d})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<F_d:32/signed-little>>;
enc_immv(_, Ext) ->
    error({no_such_instruction, {immv, Ext}}).
enc_memory(0, 4,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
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
enc_memory(0, 5,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           {F_d})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<F_d:32/signed-little>>;
enc_memory(0, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           {})
    when
        F_rm =/= 5
        andalso
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    <<>>;
enc_memory(1, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           {F_d})
    when F_d >= -128, F_d =< 127, F_rm =/= 4 ->
    <<F_d:8/signed>>;
enc_memory(2, F_rm,
           P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
                F_rex_w, F_rex_r, F_rex_x, F_rex_b},
           {F_d})
    when F_d >= -2147483648, F_d =< 2147483647, F_rm =/= 4 ->
    <<F_d:32/signed-little>>;
enc_memory(_, _, _, Ext) ->
    error({no_such_instruction, {memory, Ext}}).
enc_mm(F_mod, F_r, F_rm,
       P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
            F_rex_r, F_rex_x, F_rex_b},
       {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_mm(_, _, _, _, Ext) ->
    error({no_such_instruction, {mm, Ext}}).
enc_moffs(P = {F_seg, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0}, {F_d})
    when F_d >= 0, F_d =< 4294967295 ->
    <<F_d:32/little>>;
enc_moffs(P = {F_seg, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0}, {F_d})
    when F_d >= 0, F_d =< 18446744073709551615 ->
    <<F_d:64/little>>;
enc_moffs(_, Ext) ->
    error({no_such_instruction, {moffs, Ext}}).
enc_rmb(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {}) ->
    <<>>;
enc_rmb(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmb(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmb, Ext}}).
enc_rmd(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {}) ->
    <<>>;
enc_rmd(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmd(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmd, Ext}}).
enc_rmn(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {}) ->
    <<>>;
enc_rmn(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmn(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmn, Ext}}).
enc_rms(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {}) ->
    <<>>;
enc_rms(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rms(_, _, _, _, Ext) ->
    error({no_such_instruction, {rms, Ext}}).
enc_rmsv(3, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {}) ->
    <<>>;
enc_rmsv(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
              F_rex_x, F_rex_b},
         {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmsv(F_mod, F_r, F_rm,
         P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
              F_rex_w, F_rex_r, F_rex_x, F_rex_b},
         {F_a_ext})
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
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmsv(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmsv, Ext}}).
enc_rmv(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {}) ->
    <<>>;
enc_rmv(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
             F_rex_x, F_rex_b},
        {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmv(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
             F_rex_x, F_rex_b},
        {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmv(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 1,
             F_rex_r, F_rex_x, F_rex_b},
        {F_a_ext})
    when F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmv(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmv, Ext}}).
enc_rmw(3, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {}) ->
    <<>>;
enc_rmw(F_mod, F_r, F_rm,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    <<(enc_memory(F_mod, F_rm, P, F_a_ext))/binary>>;
enc_rmw(_, _, _, _, Ext) ->
    error({no_such_instruction, {rmw, Ext}}).
enc_sib(0, 0, 4, 5,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, 0, F_rex_b},
        {F_d})
    when F_d >= -2147483648, F_d =< 2147483647 ->
    <<F_d:32/signed-little>>;
enc_sib(0, F_ss, F_ix, 5,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {F_d})
    when
        F_d >= -2147483648,
        F_d =< 2147483647,
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
    <<F_d:32/signed-little>>;
enc_sib(F_mod, 0, 4, 4,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, 0, F_rex_b},
        {}) ->
    <<>>;
enc_sib(F_mod, F_ss, F_ix, F_bs,
        P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, F_rex_w,
             F_rex_r, F_rex_x, F_rex_b},
        {})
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
    <<>>;
enc_sib(_, _, _, _, _, Ext) ->
    error({no_such_instruction, {sib, Ext}}).
mode_form(immsv, {},
          P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
               F_rex_b},
          {F_d}) ->
    {1, [F_d]};
mode_form(immsv, {},
          P = {0, F_hint, 0, F_opsize, 0, F_lock, F_rex, F_rex_w, F_rex_r,
               F_rex_x, F_rex_b},
          {F_d})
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
    {2, [F_d]};
mode_form(immv, {},
          P = {0, F_hint, 0, 1, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
               F_rex_b},
          {F_d}) ->
    {1, [F_d]};
mode_form(immv, {},
          P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 0, F_rex_r, F_rex_x,
               F_rex_b},
          {F_d}) ->
    {2, [F_d]};
mode_form(immv, {},
          P = {0, F_hint, 0, 0, 0, F_lock, F_rex, 1, F_rex_r, F_rex_x,
               F_rex_b},
          {F_d}) ->
    {3, [F_d]};
mode_form(memory,
          {0, 4},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_s_ss, F_s_ix, F_s_bs, F_s_ext}) ->
    {1, [F_s_ss, F_s_ix, F_s_bs, F_s_ext]};
mode_form(memory,
          {1, 4},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}) ->
    {2, [F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext]};
mode_form(memory,
          {2, 4},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext}) ->
    {3, [F_s_ss, F_s_ix, F_s_bs, F_d, F_s_ext]};
mode_form(memory,
          {0, 5},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_d}) ->
    {4, [F_d]};
mode_form(memory,
          {0, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {})
    when
        F_rm =/= 5
        andalso
        F_rm =/= 5
        andalso
        F_rm =/= 4 ->
    {5, []};
mode_form(memory,
          {1, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_d})
    when F_rm =/= 4 ->
    {6, [F_d]};
mode_form(memory,
          {2, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_d})
    when F_rm =/= 4 ->
    {7, [F_d]};
mode_form(mm,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when F_mod =/= 3 ->
    {1, [F_a_ext]};
mode_form(moffs, {},
          P = {F_seg, F_hint, 1, 0, 0, F_lock, 0, 0, 0, 0, 0},
          {F_d}) ->
    {1, [F_d]};
mode_form(moffs, {},
          P = {F_seg, F_hint, 0, 0, 0, F_lock, 0, 0, 0, 0, 0},
          {F_d}) ->
    {2, [F_d]};
mode_form(rmb,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rmb,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmd,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rmd,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmn,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rmn,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rms,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rms,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmsv,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rmsv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmsv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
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
    {3, [F_a_ext]};
mode_form(rmv,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rmv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, 1, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext})
    when F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(rmv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, 0, F_rep, F_lock, F_rex, 0, F_rex_r,
               F_rex_x, F_rex_b},
          {F_a_ext})
    when F_mod =/= 3 ->
    {3, [F_a_ext]};
mode_form(rmv,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex, 1,
               F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when F_mod =/= 3 ->
    {4, [F_a_ext]};
mode_form(rmw,
          {3, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {}) ->
    {1, []};
mode_form(rmw,
          {F_mod, F_r, F_rm},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_a_ext})
    when
        F_mod =/= 3
        andalso
        F_mod =/= 3 ->
    {2, [F_a_ext]};
mode_form(sib,
          {0, 0, 4, 5},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, 0, F_rex_b},
          {F_d}) ->
    {1, [F_d]};
mode_form(sib,
          {0, F_ss, F_ix, 5},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {F_d})
    when
        (F_ix =/= 4
         orelse
         F_ss =/= 0)
        orelse
        F_rex_x =/= 0 ->
    {2, [F_d]};
mode_form(sib,
          {F_mod, 0, 4, 4},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, 0, F_rex_b},
          {}) ->
    {3, []};
mode_form(sib,
          {F_mod, F_ss, F_ix, F_bs},
          P = {F_seg, F_hint, F_adsize, F_opsize, F_rep, F_lock, F_rex,
               F_rex_w, F_rex_r, F_rex_x, F_rex_b},
          {})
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
    {4, []};
mode_form(_, _, _, _) ->
    false.
info() ->
    #{addrsize => 64,
      endian => little,
      fields =>
          ["seg",
           "hint",
           "adsize",
           "opsize",
           "rep",
           "lock",
           "rex",
           "rex_w",
           "rex_r",
           "rex_x",
           "rex_b"],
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
            "gpr" =>
                [{0, "al"},
                 {1, "cl"},
                 {2, "dl"},
                 {3, "bl"},
                 {4, "ah"},
                 {5, "ch"},
                 {6, "dh"},
                 {7, "bh"},
                 {16, "al"},
                 {17, "cl"},
                 {18, "dl"},
                 {19, "bl"},
                 {20, "spl"},
                 {21, "bpl"},
                 {22, "sil"},
                 {23, "dil"},
                 {24, "r8b"},
                 {25, "r9b"},
                 {26, "r10b"},
                 {27, "r11b"},
                 {28, "r12b"},
                 {29, "r13b"},
                 {30, "r14b"},
                 {31, "r15b"},
                 {32, "ax"},
                 {33, "cx"},
                 {34, "dx"},
                 {35, "bx"},
                 {36, "sp"},
                 {37, "bp"},
                 {38, "si"},
                 {39, "di"},
                 {40, "r8w"},
                 {41, "r9w"},
                 {42, "r10w"},
                 {43, "r11w"},
                 {44, "r12w"},
                 {45, "r13w"},
                 {46, "r14w"},
                 {47, "r15w"},
                 {64, "eax"},
                 {65, "ecx"},
                 {66, "edx"},
                 {67, "ebx"},
                 {68, "esp"},
                 {69, "ebp"},
                 {70, "esi"},
                 {71, "edi"},
                 {72, "r8d"},
                 {73, "r9d"},
                 {74, "r10d"},
                 {75, "r11d"},
                 {76, "r12d"},
                 {77, "r13d"},
                 {78, "r14d"},
                 {79, "r15d"},
                 {96, "rax"},
                 {97, "rcx"},
                 {98, "rdx"},
                 {99, "rbx"},
                 {100, "rsp"},
                 {101, "rbp"},
                 {102, "rsi"},
                 {103, "rdi"},
                 {104, "r8"},
                 {105, "r9"},
                 {106, "r10"},
                 {107, "r11"},
                 {108, "r12"},
                 {109, "r13"},
                 {110, "r14"},
                 {111, "r15"}],
            "index_name" =>
                [{64, "eax"},
                 {65, "ecx"},
                 {66, "edx"},
                 {67, "ebx"},
                 {68, "eiz"},
                 {69, "ebp"},
                 {70, "esi"},
                 {71, "edi"},
                 {72, "r8d"},
                 {73, "r9d"},
                 {74, "r10d"},
                 {75, "r11d"},
                 {76, "r12d"},
                 {77, "r13d"},
                 {78, "r14d"},
                 {79, "r15d"},
                 {96, "rax"},
                 {97, "rcx"},
                 {98, "rdx"},
                 {99, "rbx"},
                 {100, "riz"},
                 {101, "rbp"},
                 {102, "rsi"},
                 {103, "rdi"},
                 {104, "r8"},
                 {105, "r9"},
                 {106, "r10"},
                 {107, "r11"},
                 {108, "r12"},
                 {109, "r13"},
                 {110, "r14"},
                 {111, "r15"}],
            "ip_name" => [{2, "eip"}, {3, "rip"}],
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
          ["fs",
           "gs",
           "es",
           "cs",
           "ss",
           "ds",
           "addr32",
           "data16",
           "repnz",
           "rep",
           "lock"],
      pseudos => [],
      set =>
          [{"fs", "seg", 5},
           {"gs", "seg", 6},
           {"es", "hint", 1},
           {"cs", "hint", 2},
           {"ss", "hint", 3},
           {"ds", "hint", 4},
           {"addr32", "adsize", 1},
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
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {2,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"mov",
       {3,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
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
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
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
        ["r", "i"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "gpr", ["r"]}, {tag, "i", ["i"]}]},
      {"mov",
       {8,
        ["r", "i.ext"],
        [{"adsize", 0}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, signed,
            [{[], 0, 64, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"opsize", 0, 1, -32}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "gpr", ["r"]}, {tag, "immv", ["i.ext"]}]},
      {"mov",
       {9,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"mov",
       {10,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"nop",
       {11, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_b", 0}, {"seg", 0}],
        []},
       []},
      {"xchg",
       {12,
        ["r"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"xchg",
       {13,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xchg",
       {14,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lea",
       {15,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xlatb",
       {16, [],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        []},
       []},
      {"push",
       {17,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}, {"rex_w", 0}],
              0, 96, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 0}, {"rex_w", 1}],
              0, 96, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 1}, {"rex_w", 0}],
              0, 32, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 1}, {"rex_w", 1}],
              0, 96, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"pop",
       {18,
        ["r"],
        [{"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}, {"rex_w", 0}],
              0, 96, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 0}, {"rex_w", 1}],
              0, 96, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 1}, {"rex_w", 0}],
              0, 32, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 1}, {"rex_w", 1}],
              0, 96, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"push",
       {19,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmsv", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmsv", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"pop",
       {20,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmsv", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmsv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"push",
       {21,
        ["i.ext"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {mode, "immsv", [], "i.ext"}}]},
       [{tag, "immsv", ["i.ext"]}]},
      {"push",
       {22, ["i"], [{"rep", 0}, {"seg", 0}], [{arg, {field, "i", 8, signed}}]},
       [{tag, "i", ["i"]}]},
      {"pushf", {23, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"popf", {24, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"enter",
       {25,
        ["n", "level"],
        [{"rep", 0}, {"seg", 0}],
        [{arg, {field, "n", 16, any}}, 44, {arg, {field, "level", 8, any}}]},
       [{tag, "n", ["n"]}, {tag, "level", ["level"]}]},
      {"leave", {26, [], [{"rep", 0}, {"seg", 0}], []}, []},
      {"add",
       {27,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"or",
       {28,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"adc",
       {29,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sbb",
       {30,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"and",
       {31,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sub",
       {32,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"xor",
       {33,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cmp",
       {34,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, signed}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"add",
       {35,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {36,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {37,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {38,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {39,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {40,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {41,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {42,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {43,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {44,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {45,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {46,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {47,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {48,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {49,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {50,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {51,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {52,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {53,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {54,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {55,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {56,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {57,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {58,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {59,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"or",
       {60,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"adc",
       {61,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sbb",
       {62,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"and",
       {63,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 4}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"sub",
       {64,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 5}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xor",
       {65,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 6}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmp",
       {66,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 7}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"add",
       {67,
        ["i"],
        [{"op", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"or",
       {68,
        ["i"],
        [{"op", 1},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"adc",
       {69,
        ["i"],
        [{"op", 2},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"sbb",
       {70,
        ["i"],
        [{"op", 3},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"and",
       {71,
        ["i"],
        [{"op", 4},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"sub",
       {72,
        ["i"],
        [{"op", 5},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"xor",
       {73,
        ["i"],
        [{"op", 6},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"cmp",
       {74,
        ["i"],
        [{"op", 7},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"add",
       {75,
        ["i.ext"],
        [{"op", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"or",
       {76,
        ["i.ext"],
        [{"op", 1}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"adc",
       {77,
        ["i.ext"],
        [{"op", 2}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"sbb",
       {78,
        ["i.ext"],
        [{"op", 3}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"and",
       {79,
        ["i.ext"],
        [{"op", 4}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"sub",
       {80,
        ["i.ext"],
        [{"op", 5}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"xor",
       {81,
        ["i.ext"],
        [{"op", 6}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"cmp",
       {82,
        ["i.ext"],
        [{"op", 7}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"add",
       {83,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"or",
       {84,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"adc",
       {85,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sbb",
       {86,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"and",
       {87,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sub",
       {88,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"xor",
       {89,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cmp",
       {90,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"add",
       {91,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"or",
       {92,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"adc",
       {93,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"sbb",
       {94,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"and",
       {95,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"sub",
       {96,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"xor",
       {97,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"cmp",
       {98,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"test",
       {99,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"test",
       {100,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"test",
       {101,
        ["i"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "i", 8, any}}]},
       [{lit, "al"}, {tag, "i", ["i"]}]},
      {"test",
       {102,
        ["i.ext"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "immv", ["i.ext"]}]},
      {"inc",
       {103,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"dec",
       {104,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"inc",
       {105,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"dec",
       {106,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"test",
       {107,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"not",
       {108,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"neg",
       {109,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"mul",
       {110,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"imul",
       {111,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"div",
       {112,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"idiv",
       {113,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]}]},
      {"test",
       {114,
        ["m.mod", "m.rm", "m.ext", "i.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {mode, "immv", [], "i.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "immv", ["i.ext"]}]},
      {"not",
       {115,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"neg",
       {116,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"mul",
       {117,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"imul",
       {118,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"div",
       {119,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"idiv",
       {120,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]}]},
      {"imul",
       {121,
        ["m.mod", "m.r", "m.rm", "m.ext", "i.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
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
       {122,
        ["m.mod", "m.r", "m.rm", "i", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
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
       {123,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"ror",
       {124,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcl",
       {125,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcr",
       {126,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shl",
       {127,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shr",
       {128,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"sar",
       {129,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rol",
       {130,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"ror",
       {131,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcl",
       {132,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rcr",
       {133,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shl",
       {134,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"shr",
       {135,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"sar",
       {136,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {int, 1}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "1"}]},
      {"rol",
       {137,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"ror",
       {138,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcl",
       {139,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcr",
       {140,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shl",
       {141,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shr",
       {142,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"sar",
       {143,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rol",
       {144,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"ror",
       {145,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcl",
       {146,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rcr",
       {147,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shl",
       {148,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shr",
       {149,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"sar",
       {150,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}}, 44, {id, "cl"}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"rol",
       {151,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"ror",
       {152,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcl",
       {153,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcr",
       {154,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shl",
       {155,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shr",
       {156,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sar",
       {157,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmb", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rol",
       {158,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"ror",
       {159,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 1, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 1}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcl",
       {160,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 2, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 2}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"rcr",
       {161,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 3, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 3}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shl",
       {162,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"shr",
       {163,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"sar",
       {164,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"cbw",
       {165, [],
        [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        []},
       []},
      {"cwd",
       {166, [],
        [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        []},
       []},
      {"movsb",
       {167, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        []},
       []},
      {"movsw", {168, [], [{"opsize", 1}, {"rex_w", 0}], []}, []},
      {"cmpsb",
       {169, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        []},
       []},
      {"cmpsw", {170, [], [{"opsize", 1}, {"rex_w", 0}], []}, []},
      {"stosb",
       {171, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"stosw", {172, [], [{"opsize", 1}, {"rex_w", 0}, {"seg", 0}], []}, []},
      {"lodsb",
       {173, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        []},
       []},
      {"lodsw", {174, [], [{"opsize", 1}, {"rex_w", 0}], []}, []},
      {"scasb",
       {175, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"scasw", {176, [], [{"opsize", 1}, {"rex_w", 0}, {"seg", 0}], []}, []},
      {"insb",
       {177, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"insw", {178, [], [{"opsize", 1}, {"rex_w", 0}, {"seg", 0}], []}, []},
      {"outsb",
       {179, [],
        [{"opsize", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        []},
       []},
      {"outsw", {180, [], [{"opsize", 1}, {"rex_w", 0}], []}, []},
      {"jo",
       {181,
        ["d"],
        [{"adsize", 0},
         {"c", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jno",
       {182,
        ["d"],
        [{"adsize", 0},
         {"c", 1},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jb",
       {183,
        ["d"],
        [{"adsize", 0},
         {"c", 2},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jae",
       {184,
        ["d"],
        [{"adsize", 0},
         {"c", 3},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"je",
       {185,
        ["d"],
        [{"adsize", 0},
         {"c", 4},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jne",
       {186,
        ["d"],
        [{"adsize", 0},
         {"c", 5},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jbe",
       {187,
        ["d"],
        [{"adsize", 0},
         {"c", 6},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"ja",
       {188,
        ["d"],
        [{"adsize", 0},
         {"c", 7},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"js",
       {189,
        ["d"],
        [{"adsize", 0},
         {"c", 8},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jns",
       {190,
        ["d"],
        [{"adsize", 0},
         {"c", 9},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jp",
       {191,
        ["d"],
        [{"adsize", 0},
         {"c", 10},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jnp",
       {192,
        ["d"],
        [{"adsize", 0},
         {"c", 11},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jl",
       {193,
        ["d"],
        [{"adsize", 0},
         {"c", 12},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jge",
       {194,
        ["d"],
        [{"adsize", 0},
         {"c", 13},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jle",
       {195,
        ["d"],
        [{"adsize", 0},
         {"c", 14},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jg",
       {196,
        ["d"],
        [{"adsize", 0},
         {"c", 15},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"jmp",
       {197,
        ["d"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"call",
       {198,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmn", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmn", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"jmp",
       {199,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmn", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmn", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"ret",
       {200, [],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"ret",
       {201,
        ["n"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg, {field, "n", 16, any}}]},
       [{tag, "n", ["n"]}]},
      {"loopne",
       {202,
        ["d"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"loope",
       {203,
        ["d"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"loop",
       {204,
        ["d"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"int3",
       {205, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"int",
       {206,
        ["n"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg, {field, "n", 8, any}}]},
       [{tag, "n", ["n"]}]},
      {"in",
       {207,
        ["n"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {arg, {field, "n", 8, any}}]},
       [{lit, "al"}, {tag, "n", ["n"]}]},
      {"in",
       {208,
        ["n"],
        [{"adsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {arg, {field, "n", 8, any}}]},
       [{tag, "n", ["n"]}]},
      {"out",
       {209,
        ["n"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg, {field, "n", 8, any}}, 44, {id, "al"}]},
       [{tag, "n", ["n"]}, {lit, "al"}]},
      {"out",
       {210,
        ["n"],
        [{"adsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg, {field, "n", 8, any}},
         44,
         {arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}}]},
       [{tag, "n", ["n"]}]},
      {"in",
       {211, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "al"}, 44, {id, "dx"}]},
       [{lit, "al"}, {lit, "dx"}]},
      {"in",
       {212, [],
        [{"adsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}},
         44,
         {id, "dx"}]},
       [{lit, "dx"}]},
      {"out",
       {213, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "dx"}, 44, {id, "al"}]},
       [{lit, "dx"}, {lit, "al"}]},
      {"out",
       {214, [],
        [{"adsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{id, "dx"},
         44,
         {arg,
          {name,
           {calc, signed, [{[], 0, 64, -1, [{"opsize", 0, 1, 32}]}], []},
           "gpr"}}]},
       [{lit, "dx"}]},
      {"sahf",
       {215, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"lahf",
       {216, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"cmc",
       {217, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"clc",
       {218, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"stc",
       {219, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"cli",
       {220, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"sti",
       {221, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"cld",
       {222, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"std",
       {223, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"fwait",
       {224, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"hlt",
       {225, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"movzx",
       {226,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movzx",
       {227,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmw", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmw", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movsx",
       {228,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movsx",
       {229,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmw", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmw", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovo",
       {230,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 0}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovno",
       {231,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 1}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovb",
       {232,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 2}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovae",
       {233,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 3}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmove",
       {234,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 4}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovne",
       {235,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 5}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovbe",
       {236,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 6}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmova",
       {237,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 7}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovs",
       {238,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 8}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovns",
       {239,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 9}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovp",
       {240,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 10}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovnp",
       {241,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 11}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovl",
       {242,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 12}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovge",
       {243,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 13}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovle",
       {244,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 14}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmovg",
       {245,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"c", 15}, {"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"seto",
       {246,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 0}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setno",
       {247,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 1}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setb",
       {248,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 2}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setae",
       {249,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 3}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"sete",
       {250,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 4}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setne",
       {251,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 5}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setbe",
       {252,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 6}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"seta",
       {253,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 7}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"sets",
       {254,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 8}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setns",
       {255,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 9}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setp",
       {256,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 10}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setnp",
       {257,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 11}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setl",
       {258,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 12}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setge",
       {259,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 13}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setle",
       {260,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 14}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"setg",
       {261,
        ["m.mod", "m.rm", "m.ext"],
        [{"c", 15}, {"m.r", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}],
        [{arg, {mode, "rmb", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmb", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"bswap",
       {262,
        ["r"],
        [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "gpr", ["r"]}]},
      {"cmpxchg",
       {263,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmpxchg",
       {264,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xadd",
       {265,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmb", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 5,
            [{[], 0, 0, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex", 0, 1, 16}]}],
            []},
           "gpr"}}]},
       [{tag, "rmb", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"xadd",
       {266,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"cmpxchg8b",
       {267,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}, {"rex_w", 0}],
        [{id, "qword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"lss",
       {268,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}, {"rex_w", 0}],
        [{arg,
          {name,
           {calc, 9,
            [{[], 0, 32, 1, [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lss",
       {269,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}, {"rex_w", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lfs",
       {270,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}, {"rex_w", 0}],
        [{arg,
          {name,
           {calc, 9,
            [{[], 0, 32, 1, [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lfs",
       {271,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}, {"rex_w", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lgs",
       {272,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 1}, {"rep", 0}, {"rex_w", 0}],
        [{arg,
          {name,
           {calc, 9,
            [{[], 0, 32, 1, [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {id, "dword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"lgs",
       {273,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"opsize", 0}, {"rep", 0}, {"rex_w", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[], 0, 64, 1, [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]}, {tag, "mm", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"push",
       {274, [], [{"rep", 0}, {"seg", 0}], [{id, "fs"}]},
       [{lit, "fs"}]},
      {"pop",
       {275, [], [{"rep", 0}, {"seg", 0}], [{id, "fs"}]},
       [{lit, "fs"}]},
      {"push",
       {276, [], [{"rep", 0}, {"seg", 0}], [{id, "gs"}]},
       [{lit, "gs"}]},
      {"pop",
       {277, [], [{"rep", 0}, {"seg", 0}], [{id, "gs"}]},
       [{lit, "gs"}]},
      {"cwde",
       {278, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        []},
       []},
      {"cdq",
       {279, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        []},
       []},
      {"imul",
       {280,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"shld",
       {281,
        ["m.mod", "m.r", "m.rm", "i", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {tag, "i", ["i"]}]},
      {"shld",
       {282,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {id, "cl"}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"shrd",
       {283,
        ["m.mod", "m.r", "m.rm", "i", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {tag, "i", ["i"]}]},
      {"shrd",
       {284,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {id, "cl"}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}, {lit, "cl"}]},
      {"bt",
       {285,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"bts",
       {286,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 1}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"btr",
       {287,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 2}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"btc",
       {288,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"op", 3}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"bt",
       {289,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 4, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 4}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"bts",
       {290,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 5}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 5, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 5}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"btr",
       {291,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 6}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 6, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 6}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"btc",
       {292,
        ["m.mod", "m.rm", "i", "m.ext"],
        [{"m.r", 7}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 7, "m.rm"], "m.ext"}},
         44,
         {arg, {field, "i", 8, any}}]},
       [{tag, "rmv", ["m.mod", {const, 7}, "m.rm", "m.ext"]},
        {tag, "i", ["i"]}]},
      {"bsf",
       {293,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"bsr",
       {294,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 64, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}],
              0, 32, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmv", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmv", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movsd", {295, [], [{"opsize", 0}, {"rex_w", 0}], []}, []},
      {"cmpsd", {296, [], [{"opsize", 0}, {"rex_w", 0}], []}, []},
      {"stosd", {297, [], [{"opsize", 0}, {"rex_w", 0}, {"seg", 0}], []}, []},
      {"lodsd", {298, [], [{"opsize", 0}, {"rex_w", 0}], []}, []},
      {"scasd", {299, [], [{"opsize", 0}, {"rex_w", 0}, {"seg", 0}], []}, []},
      {"insd", {300, [], [{"opsize", 0}, {"rex_w", 0}, {"seg", 0}], []}, []},
      {"outsd", {301, [], [{"opsize", 0}, {"rex_w", 0}], []}, []},
      {"jo",
       {302,
        ["d"],
        [{"adsize", 0},
         {"c", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jno",
       {303,
        ["d"],
        [{"adsize", 0},
         {"c", 1},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jb",
       {304,
        ["d"],
        [{"adsize", 0},
         {"c", 2},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jae",
       {305,
        ["d"],
        [{"adsize", 0},
         {"c", 3},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"je",
       {306,
        ["d"],
        [{"adsize", 0},
         {"c", 4},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jne",
       {307,
        ["d"],
        [{"adsize", 0},
         {"c", 5},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jbe",
       {308,
        ["d"],
        [{"adsize", 0},
         {"c", 6},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"ja",
       {309,
        ["d"],
        [{"adsize", 0},
         {"c", 7},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"js",
       {310,
        ["d"],
        [{"adsize", 0},
         {"c", 8},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jns",
       {311,
        ["d"],
        [{"adsize", 0},
         {"c", 9},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jp",
       {312,
        ["d"],
        [{"adsize", 0},
         {"c", 10},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jnp",
       {313,
        ["d"],
        [{"adsize", 0},
         {"c", 11},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jl",
       {314,
        ["d"],
        [{"adsize", 0},
         {"c", 12},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jge",
       {315,
        ["d"],
        [{"adsize", 0},
         {"c", 13},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jle",
       {316,
        ["d"],
        [{"adsize", 0},
         {"c", 14},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jg",
       {317,
        ["d"],
        [{"adsize", 0},
         {"c", 15},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jmp",
       {318,
        ["d"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"call",
       {319,
        ["d"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 31, 1}, {"d", 31, 1, -2147483648}]}],
           [{"d", 32}]}}]},
       [{tag, "rel32", ["d"]}]},
      {"jecxz",
       {320,
        ["d"],
        [{"adsize", 1},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"call",
       {321,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}],
        [{id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"jmp",
       {322,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}],
        [{id, "fword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"retf",
       {323, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"retf",
       {324,
        ["n"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg, {field, "n", 16, any}}]},
       [{tag, "n", ["n"]}]},
      {"iret",
       {325, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        []},
       []},
      {"nop",
       {326,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rmv", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rmv", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"pause",
       {327, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 2},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"endbr64",
       {328, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 2},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"endbr32",
       {329, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 2},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"ud2",
       {330, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"sldt",
       {331,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "rms", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"str",
       {332,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "rms", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"lldt",
       {333,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"ltr",
       {334,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"verr",
       {335,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"verw",
       {336,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 5}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 5, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 5}, "m.rm", "m.ext"]}]},
      {"sgdt",
       {337,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 0}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 0, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 0}, "m.rm", "m.ext"]}]},
      {"sidt",
       {338,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"lgdt",
       {339,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 2}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 2, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 2}, "m.rm", "m.ext"]}]},
      {"lidt",
       {340,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 3}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 3, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 3}, "m.rm", "m.ext"]}]},
      {"smsw",
       {341,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 4}, {"rep", 0}],
        [{arg, {mode, "rms", ["m.mod", 4, "m.rm"], "m.ext"}}]},
       [{tag, "rms", ["m.mod", {const, 4}, "m.rm", "m.ext"]}]},
      {"lmsw",
       {342,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 6}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "rmw", ["m.mod", 6, "m.rm"], "m.ext"}}]},
       [{tag, "rmw", ["m.mod", {const, 6}, "m.rm", "m.ext"]}]},
      {"invlpg",
       {343,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 7}, {"opsize", 0}, {"rep", 0}],
        [{arg, {mode, "mm", ["m.mod", 7, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 7}, "m.rm", "m.ext"]}]},
      {"clts",
       {344, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"invd",
       {345, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"wbinvd",
       {346, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"wrmsr",
       {347, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"rdtsc",
       {348, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"rdmsr",
       {349, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"rdpmc",
       {350, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"cpuid",
       {351, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"mov",
       {352,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[], 0, 96, 1, [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {arg,
          {name,
           {calc, 4,
            [{[], 0, 0, 1, [{"c", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "cr"}}]},
       [{tag, "gpr", ["r"]}, {tag, "cr", ["c"]}]},
      {"mov",
       {353,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 4,
            [{[], 0, 0, 1, [{"c", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "cr"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[], 0, 96, 1, [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}}]},
       [{tag, "cr", ["c"]}, {tag, "gpr", ["r"]}]},
      {"mov",
       {354,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[], 0, 96, 1, [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {arg, {name, {calc, 3, [{[], 0, 0, 1, [{"c", 0, 3, 1}]}], []}, "dr"}}]},
       [{tag, "gpr", ["r"]}, {tag, "dr", ["c"]}]},
      {"mov",
       {355,
        ["c", "r"],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_r", 0}, {"seg", 0}],
        [{arg, {name, {calc, 3, [{[], 0, 0, 1, [{"c", 0, 3, 1}]}], []}, "dr"}},
         44,
         {arg,
          {name,
           {calc, 10,
            [{[], 0, 96, 1, [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}}]},
       [{tag, "dr", ["c"]}, {tag, "gpr", ["r"]}]},
      {"movsxd",
       {356,
        ["m.mod", "m.r", "m.rm", "m.ext"],
        [{"rep", 0}, {"rex_w", 1}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}],
              0, 96, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]},
             {[{"opsize", 1}],
              0, 96, 1,
              [{"m.r", 0, 3, 1}, {"rex_r", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "rmd", ["m.mod", "m.r", "m.rm"], "m.ext"}}]},
       [{tag, "gpr", ["m.r"]},
        {tag, "rmd", ["m.mod", "m.r", "m.rm", "m.ext"]}]},
      {"movabs",
       {357,
        ["r", "i"],
        [{"adsize", 0}, {"rep", 0}, {"rex_w", 1}, {"seg", 0}],
        [{arg,
          {name,
           {calc, 10,
            [{[{"opsize", 0}], 0, 96, 1, [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
             {[{"opsize", 1}], 0, 96, 1, [{"r", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
            []},
           "gpr"}},
         44,
         {arg, {field, "i", 64, any}}]},
       [{tag, "gpr", ["r"]}, {tag, "i", ["i"]}]},
      {"movabs",
       {358,
        ["m.ext"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        [{id, "al"}, 44, {arg, {mode, "moffs", [], "m.ext"}}]},
       [{lit, "al"}, {tag, "moffs", ["m.ext"]}]},
      {"movabs",
       {359,
        ["m.ext"],
        [{"rep", 0}],
        [{arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}},
         44,
         {arg, {mode, "moffs", [], "m.ext"}}]},
       [{tag, "moffs", ["m.ext"]}]},
      {"movabs",
       {360,
        ["m.ext"],
        [{"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0}],
        [{arg, {mode, "moffs", [], "m.ext"}}, 44, {id, "al"}]},
       [{tag, "moffs", ["m.ext"]}, {lit, "al"}]},
      {"movabs",
       {361,
        ["m.ext"],
        [{"rep", 0}],
        [{arg, {mode, "moffs", [], "m.ext"}},
         44,
         {arg,
          {name,
           {calc, 8,
            [{[{"opsize", 0}], 0, 64, 1, [{"rex_w", 0, 1, 32}]},
             {[{"opsize", 1}], 0, 32, 1, [{"rex_w", 0, 1, 64}]}],
            []},
           "gpr"}}]},
       [{tag, "moffs", ["m.ext"]}]},
      {"cdqe",
       {362, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 1}, {"seg", 0}],
        []},
       []},
      {"cqo",
       {363, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 1}, {"seg", 0}],
        []},
       []},
      {"cmpxchg16b",
       {364,
        ["m.mod", "m.rm", "m.ext"],
        [{"m.r", 1}, {"opsize", 0}, {"rep", 0}, {"rex_w", 1}],
        [{id, "xmmword"},
         {id, "ptr"},
         {arg, {mode, "mm", ["m.mod", 1, "m.rm"], "m.ext"}}]},
       [{tag, "mm", ["m.mod", {const, 1}, "m.rm", "m.ext"]}]},
      {"movsq", {365, [], [{"opsize", 0}, {"rex_w", 1}], []}, []},
      {"cmpsq", {366, [], [{"opsize", 0}, {"rex_w", 1}], []}, []},
      {"stosq", {367, [], [{"opsize", 0}, {"rex_w", 1}, {"seg", 0}], []}, []},
      {"lodsq", {368, [], [{"opsize", 0}, {"rex_w", 1}], []}, []},
      {"scasq", {369, [], [{"opsize", 0}, {"rex_w", 1}, {"seg", 0}], []}, []},
      {"jrcxz",
       {370,
        ["d"],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        [{arg,
          {calc,
           {address, 64},
           [{[], 1, 0, 1, [{"d", 0, 7, 1}, {"d", 7, 1, -128}]}],
           [{"d", 8}]}}]},
       [{tag, "rel8", ["d"]}]},
      {"syscall",
       {371, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"sysretd",
       {372, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
        []},
       []},
      {"sysretq",
       {373, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 1}, {"seg", 0}],
        []},
       []},
      {"swapgs",
       {374, [],
        [{"adsize", 0},
         {"opsize", 0},
         {"rep", 0},
         {"rex", 0},
         {"rex_b", 0},
         {"rex_r", 0},
         {"rex_w", 0},
         {"rex_x", 0},
         {"seg", 0}],
        []},
       []},
      {"iretq",
       {375, [],
        [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 1}, {"seg", 0}],
        []},
       []}],
     [{"immsv",
       [],
       [{1,
         ["d"],
         [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
         [{arg, {field, "d", 16, any}}]},
        {2,
         ["d"],
         [{"adsize", 0}, {"rep", 0}, {"seg", 0}],
         [{arg, {field, "d", 32, signed}}]}]},
      {"immv",
       [],
       [{1,
         ["d"],
         [{"adsize", 0}, {"opsize", 1}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
         [{arg, {field, "d", 16, any}}]},
        {2,
         ["d"],
         [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 0}, {"seg", 0}],
         [{arg, {field, "d", 32, any}}]},
        {3,
         ["d"],
         [{"adsize", 0}, {"opsize", 0}, {"rep", 0}, {"rex_w", 1}, {"seg", 0}],
         [{arg, {field, "d", 32, signed}}]}]},
      {"memory",
       ["mod", "rm"],
       [{1,
         ["s.ss", "s.ix", "s.bs", "s.ext"],
         [{"mod", 0}, {"rm", 4}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg, {mode, "sib", [0, "s.ss", "s.ix", "s.bs"], "s.ext"}},
          93]},
        {2,
         ["s.ss", "s.ix", "s.bs", "d", "s.ext"],
         [{"mod", 1}, {"rm", 4}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg, {mode, "sib", [1, "s.ss", "s.ix", "s.bs"], "s.ext"}},
          43,
          {arg, {field, "d", 8, signed}},
          93]},
        {3,
         ["s.ss", "s.ix", "s.bs", "d", "s.ext"],
         [{"mod", 2}, {"rm", 4}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg, {mode, "sib", [2, "s.ss", "s.ix", "s.bs"], "s.ext"}},
          43,
          {arg, {field, "d", 32, signed}},
          93]},
        {4,
         ["d"],
         [{"mod", 0}, {"rm", 5}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name,
            {calc, signed, [{[], 0, 3, -1, [{"adsize", 0, 1, 1}]}], []},
            "ip_name"}},
          43,
          {arg, {field, "d", 32, signed}},
          93]},
        {5, [],
         [{"mod", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name,
            {calc, signed,
             [{[], 0, 96, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "gpr"}},
          93]},
        {6,
         ["d"],
         [{"mod", 1}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name,
            {calc, signed,
             [{[], 0, 96, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "gpr"}},
          43,
          {arg, {field, "d", 8, signed}},
          93]},
        {7,
         ["d"],
         [{"mod", 2}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_name"}},
          91,
          {arg,
           {name,
            {calc, signed,
             [{[], 0, 96, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "gpr"}},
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
         [{"adsize", 1},
          {"opsize", 0},
          {"rep", 0},
          {"rex", 0},
          {"rex_b", 0},
          {"rex_r", 0},
          {"rex_w", 0},
          {"rex_x", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 32, any}},
          93]},
        {2,
         ["d"],
         [{"adsize", 0},
          {"opsize", 0},
          {"rep", 0},
          {"rex", 0},
          {"rex_b", 0},
          {"rex_r", 0},
          {"rex_w", 0},
          {"rex_x", 0}],
         [{arg,
           {name,
            {calc, 3, [{[], 0, 0, 1, [{"seg", 0, 3, 1}]}], []},
            "seg_abs"}},
          91,
          {arg, {field, "d", 64, any}},
          93]}]},
      {"rmb",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, 5,
             [{[], 0, 0, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex", 0, 1, 16}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "byte"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmd",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, 10,
             [{[], 0, 64, 1, [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "dword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmn",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, 10,
             [{[], 0, 96, 1, [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [],
         [{id, "qword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rms",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, 10,
             [{[{"opsize", 0}],
               0, 64, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
              {[{"opsize", 1}],
               0, 32, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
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
            {calc, 10,
             [{[{"opsize", 0}, {"rex_w", 0}],
               0, 96, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
              {[{"opsize", 0}, {"rex_w", 1}],
               0, 96, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
              {[{"opsize", 1}, {"rex_w", 0}],
               0, 32, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]},
              {[{"opsize", 1}, {"rex_w", 1}],
               0, 96, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [{"opsize", 1}, {"rex_w", 0}],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]},
        {3,
         ["a.ext"],
         [],
         [{id, "qword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmv",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, 10,
             [{[{"opsize", 0}],
               0, 64, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 32}]},
              {[{"opsize", 1}],
               0, 32, 1,
               [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"rex_w", 0, 1, 64}]}],
             []},
            "gpr"}}]},
        {2,
         ["a.ext"],
         [{"opsize", 1}, {"rex_w", 0}],
         [{id, "word"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]},
        {3,
         ["a.ext"],
         [{"opsize", 0}, {"rex_w", 0}],
         [{id, "dword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]},
        {4,
         ["a.ext"],
         [{"rex_w", 1}],
         [{id, "qword"},
          {id, "ptr"},
          {arg, {mode, "memory", ["mod", "rm"], "a.ext"}}]}]},
      {"rmw",
       ["mod", "r", "rm"],
       [{1, [],
         [{"mod", 3}],
         [{arg,
           {name,
            {calc, 9,
             [{[], 0, 32, 1, [{"rm", 0, 3, 1}, {"rex_b", 0, 1, 8}]}],
             []},
            "gpr"}}]},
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
         [{"bs", 5}, {"ix", 4}, {"mod", 0}, {"rex_x", 0}, {"ss", 0}],
         [{arg, {field, "d", 32, signed}}]},
        {2,
         ["d"],
         [{"bs", 5}, {"mod", 0}],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 96, 1,
               [{"ix", 0, 3, 1}, {"rex_x", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "index_name"}},
          {arg,
           {name, {calc, 2, [{[], 0, 0, 1, [{"ss", 0, 2, 1}]}], []}, "scale"}},
          43,
          {arg, {field, "d", 32, signed}}]},
        {3, [],
         [{"bs", 4}, {"ix", 4}, {"rex_x", 0}, {"ss", 0}],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 100, 1, [{"rex_b", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "gpr"}}]},
        {4, [], [],
         [{arg,
           {name,
            {calc, signed,
             [{[], 0, 96, 1,
               [{"bs", 0, 3, 1}, {"rex_b", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "gpr"}},
          43,
          {arg,
           {name,
            {calc, signed,
             [{[], 0, 96, 1,
               [{"ix", 0, 3, 1}, {"rex_x", 0, 1, 8}, {"adsize", 0, 1, -32}]}],
             []},
            "index_name"}},
          {arg,
           {name, {calc, 2, [{[], 0, 0, 1, [{"ss", 0, 2, 1}]}], []}, "scale"}}]}]}]}.
