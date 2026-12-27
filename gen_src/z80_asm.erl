%%% Generated from the z80 description by isa_asm_generate. Do not edit
-module(z80_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
string(Text) ->
    isa_asm:string(z80_asm, Text).
file(File) ->
    isa_asm:file(z80_asm, File).
info() ->
    #{addrsize => 16,
      endian => little,
      hex => "$",
      names =>
          #{"cc" =>
                [{0, "nz"},
                 {1, "z"},
                 {2, "nc"},
                 {3, "c"},
                 {4, "po"},
                 {5, "pe"},
                 {6, "p"},
                 {7, "m"}],
            "reg16" => [{0, "bc"}, {1, "de"}, {2, "hl"}, {3, "sp"}],
            "reg16_af" => [{0, "bc"}, {1, "de"}, {2, "hl"}, {3, "af"}],
            "reg16_ix" => [{0, "bc"}, {1, "de"}, {2, "ix"}, {3, "sp"}],
            "reg16_iy" => [{0, "bc"}, {1, "de"}, {2, "iy"}, {3, "sp"}],
            "reg8" =>
                [{0, "b"},
                 {1, "c"},
                 {2, "d"},
                 {3, "e"},
                 {4, "h"},
                 {5, "l"},
                 {7, "a"}],
            "reg8_ix" =>
                [{0, "b"},
                 {1, "c"},
                 {2, "d"},
                 {3, "e"},
                 {4, "ixh"},
                 {5, "ixl"},
                 {7, "a"}],
            "reg8_iy" =>
                [{0, "b"},
                 {1, "c"},
                 {2, "d"},
                 {3, "e"},
                 {4, "iyh"},
                 {5, "iyl"},
                 {7, "a"}],
            "xh" => [{0, "ixh"}, {1, "ixl"}],
            "xy" => [{0, "ix"}, {1, "iy"}],
            "yh" => [{0, "iyh"}, {1, "iyl"}]},
      pseudos => [],
      word => 16}.
encode({halt, []}) ->
    <<118:8>>;
encode({ld, [{r8, 6}, {r8, F_from_r}]})
    when
        F_from_r >= 0,
        F_from_r =< 7,
        F_from_r =/= 6,
        not (F_from_r =:= 6),
        F_from_r =/= 6 ->
    <<1:2,6:3,F_from_r:3>>;
encode({ld, [{r8, F_to_r}, {r8, 6}]})
    when
        F_to_r >= 0,
        F_to_r =< 7,
        F_to_r =/= 6,
        not (F_to_r =:= 6),
        F_to_r =/= 6 ->
    <<1:2,F_to_r:3,6:3>>;
encode({ld, [{r8, F_to_r}, {r8, F_from_r}]})
    when
        F_to_r >= 0,
        F_to_r =< 7,
        F_from_r >= 0,
        F_from_r =< 7,
        F_to_r =/= 6,
        not (F_to_r =:= 6),
        F_from_r =/= 6,
        not (F_from_r =:= 6),
        F_to_r =/= 6
        orelse
        F_from_r =/= 6 ->
    <<1:2,F_to_r:3,F_from_r:3>>;
encode({ld, [{r8, 6}, {imm8, F_m_n}]}) when F_m_n >= 0, F_m_n =< 255 ->
    <<0:2,6:3,6:3,F_m_n:8>>;
encode({ld, [{r8, F_to_r}, {imm8, F_m_n}]})
    when
        F_to_r >= 0,
        F_to_r =< 7,
        F_m_n >= 0,
        F_m_n =< 255,
        F_to_r =/= 6,
        not (F_to_r =:= 6) ->
    <<0:2,F_to_r:3,6:3,F_m_n:8>>;
encode({ld, [a, {reg16, F_rr}]}) when F_rr >= 0, F_rr =< 1 ->
    <<0:3,F_rr:1,10:4>>;
encode({ld, [{reg16, F_rr}, a]}) when F_rr >= 0, F_rr =< 1 ->
    <<0:3,F_rr:1,2:4>>;
encode({ld, [a, {abs16, F_m_nn}]}) when F_m_nn >= 0, F_m_nn =< 65535 ->
    <<58:8,F_m_nn:16/little>>;
encode({ld, [{abs16, F_m_nn}, a]}) when F_m_nn >= 0, F_m_nn =< 65535 ->
    <<50:8,F_m_nn:16/little>>;
encode({ld, [a, i]}) ->
    <<237:8,87:8>>;
encode({ld, [a, r]}) ->
    <<237:8,95:8>>;
encode({ld, [i, a]}) ->
    <<237:8,71:8>>;
encode({ld, [r, a]}) ->
    <<237:8,79:8>>;
encode({ld, [{reg8, F_r}, {xy, F_y}, {d, F_d}]})
    when
        F_y >= 0,
        F_y =< 1,
        F_r >= 0,
        F_r =< 7,
        F_d >= -128,
        F_d =< 127,
        F_r =/= 6 ->
    <<3:2,F_y:1,29:5,1:2,F_r:3,6:3,F_d:8/signed>>;
encode({ld, [{xy, F_y}, {d, F_d}, {reg8, F_r}]})
    when
        F_y >= 0,
        F_y =< 1,
        F_r >= 0,
        F_r =< 7,
        F_d >= -128,
        F_d =< 127,
        F_r =/= 6 ->
    <<3:2,F_y:1,29:5,14:5,F_r:3,F_d:8/signed>>;
encode({ld, [{xy, F_y}, {d, F_d}, {imm8, F_m_n}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127, F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,F_y:1,29:5,54:8,F_d:8/signed,F_m_n:8>>;
encode({ld, [{reg8_ix, F_r}, {reg8_ix, F_s}]})
    when
        F_r >= 0,
        F_r =< 7,
        F_s >= 0,
        F_s =< 7,
        (F_r =/= 6
         andalso
         F_s =/= 6)
        andalso
        (((F_r =:= 4
           orelse
           F_r =:= 5)
          orelse
          F_s =:= 4)
         orelse
         F_s =:= 5) ->
    <<221:8,1:2,F_r:3,F_s:3>>;
encode({ld, [{reg8_iy, F_r}, {reg8_iy, F_s}]})
    when
        F_r >= 0,
        F_r =< 7,
        F_s >= 0,
        F_s =< 7,
        (F_r =/= 6
         andalso
         F_s =/= 6)
        andalso
        (((F_r =:= 4
           orelse
           F_r =:= 5)
          orelse
          F_s =:= 4)
         orelse
         F_s =:= 5) ->
    <<253:8,1:2,F_r:3,F_s:3>>;
encode({ld, [{reg8_ix, F_r}, {imm8, F_m_n}]})
    when
        F_r >= 0,
        F_r =< 7,
        F_m_n >= 0,
        F_m_n =< 255,
        F_r =:= 4
        orelse
        F_r =:= 5 ->
    <<221:8,0:2,F_r:3,6:3,F_m_n:8>>;
encode({ld, [{reg8_iy, F_r}, {imm8, F_m_n}]})
    when
        F_r >= 0,
        F_r =< 7,
        F_m_n >= 0,
        F_m_n =< 255,
        F_r =:= 4
        orelse
        F_r =:= 5 ->
    <<253:8,0:2,F_r:3,6:3,F_m_n:8>>;
encode({ld, [{reg16, F_dd}, {imm16, F_m_nn}]})
    when F_dd >= 0, F_dd =< 3, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<0:2,F_dd:2,1:4,F_m_nn:16/little>>;
encode({ld, [{xy, F_y}, {imm16, F_m_nn}]})
    when F_y >= 0, F_y =< 1, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<3:2,F_y:1,29:5,33:8,F_m_nn:16/little>>;
encode({ld, [hl, {abs16, F_m_nn}]}) when F_m_nn >= 0, F_m_nn =< 65535 ->
    <<42:8,F_m_nn:16/little>>;
encode({ld, [{reg16, F_dd}, {abs16, F_m_nn}]})
    when F_dd >= 0, F_dd =< 3, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<237:8,1:2,F_dd:2,11:4,F_m_nn:16/little>>;
encode({ld, [{xy, F_y}, {abs16, F_m_nn}]})
    when F_y >= 0, F_y =< 1, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<3:2,F_y:1,29:5,42:8,F_m_nn:16/little>>;
encode({ld, [{abs16, F_m_nn}, hl]}) when F_m_nn >= 0, F_m_nn =< 65535 ->
    <<34:8,F_m_nn:16/little>>;
encode({ld, [{abs16, F_m_nn}, {reg16, F_dd}]})
    when F_dd >= 0, F_dd =< 3, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<237:8,1:2,F_dd:2,3:4,F_m_nn:16/little>>;
encode({ld, [{abs16, F_m_nn}, {xy, F_y}]})
    when F_y >= 0, F_y =< 1, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<3:2,F_y:1,29:5,34:8,F_m_nn:16/little>>;
encode({ld, [sp, hl]}) ->
    <<249:8>>;
encode({ld, [sp, {xy, F_y}]}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,249:8>>;
encode({push, {reg16_af, F_qq}}) when F_qq >= 0, F_qq =< 3 ->
    <<3:2,F_qq:2,5:4>>;
encode({push, {xy, F_y}}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,229:8>>;
encode({pop, {reg16_af, F_qq}}) when F_qq >= 0, F_qq =< 3 ->
    <<3:2,F_qq:2,1:4>>;
encode({pop, {xy, F_y}}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,225:8>>;
encode({ex, [de, hl]}) ->
    <<235:8>>;
encode({ex, [af, 'af\'']}) ->
    <<8:8>>;
encode({exx, []}) ->
    <<217:8>>;
encode({ex, ['(sp)', hl]}) ->
    <<227:8>>;
encode({ex, ['(sp)', {xy, F_y}]}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,227:8>>;
encode({add, [a, {r8, 6}]}) ->
    <<2:2,0:3,6:3>>;
encode({adc, [a, {r8, 6}]}) ->
    <<2:2,1:3,6:3>>;
encode({sbc, [a, {r8, 6}]}) ->
    <<2:2,3:3,6:3>>;
encode({add, [a, {r8, F_m_r}]})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,0:3,F_m_r:3>>;
encode({adc, [a, {r8, F_m_r}]})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,1:3,F_m_r:3>>;
encode({sbc, [a, {r8, F_m_r}]})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,3:3,F_m_r:3>>;
encode({sub, {r8, 6}}) ->
    <<2:2,2:3,6:3>>;
encode({'and', {r8, 6}}) ->
    <<2:2,4:3,6:3>>;
encode({'xor', {r8, 6}}) ->
    <<2:2,5:3,6:3>>;
encode({'or', {r8, 6}}) ->
    <<2:2,6:3,6:3>>;
encode({cp, {r8, 6}}) ->
    <<2:2,7:3,6:3>>;
encode({sub, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,2:3,F_m_r:3>>;
encode({'and', {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,4:3,F_m_r:3>>;
encode({'xor', {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,5:3,F_m_r:3>>;
encode({'or', {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,6:3,F_m_r:3>>;
encode({cp, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<2:2,7:3,F_m_r:3>>;
encode({add, [a, {imm8, F_m_n}]}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,0:3,6:3,F_m_n:8>>;
encode({adc, [a, {imm8, F_m_n}]}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,1:3,6:3,F_m_n:8>>;
encode({sbc, [a, {imm8, F_m_n}]}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,3:3,6:3,F_m_n:8>>;
encode({sub, {imm8, F_m_n}}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,2:3,6:3,F_m_n:8>>;
encode({'and', {imm8, F_m_n}}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,4:3,6:3,F_m_n:8>>;
encode({'xor', {imm8, F_m_n}}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,5:3,6:3,F_m_n:8>>;
encode({'or', {imm8, F_m_n}}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,6:3,6:3,F_m_n:8>>;
encode({cp, {imm8, F_m_n}}) when F_m_n >= 0, F_m_n =< 255 ->
    <<3:2,7:3,6:3,F_m_n:8>>;
encode({add, [a, {xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,0:3,6:3,F_d:8/signed>>;
encode({adc, [a, {xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,1:3,6:3,F_d:8/signed>>;
encode({sbc, [a, {xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,3:3,6:3,F_d:8/signed>>;
encode({sub, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,2:3,6:3,F_d:8/signed>>;
encode({'and', [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,4:3,6:3,F_d:8/signed>>;
encode({'xor', [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,5:3,6:3,F_d:8/signed>>;
encode({'or', [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,6:3,6:3,F_d:8/signed>>;
encode({cp, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,2:2,7:3,6:3,F_d:8/signed>>;
encode({add, [a, {xh, F_r}]}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,0:3,2:2,F_r:1>>;
encode({adc, [a, {xh, F_r}]}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,1:3,2:2,F_r:1>>;
encode({sbc, [a, {xh, F_r}]}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,3:3,2:2,F_r:1>>;
encode({sub, {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,2:3,2:2,F_r:1>>;
encode({'and', {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,4:3,2:2,F_r:1>>;
encode({'xor', {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,5:3,2:2,F_r:1>>;
encode({'or', {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,6:3,2:2,F_r:1>>;
encode({cp, {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:2,7:3,2:2,F_r:1>>;
encode({add, [a, {yh, F_r}]}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,0:3,2:2,F_r:1>>;
encode({adc, [a, {yh, F_r}]}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,1:3,2:2,F_r:1>>;
encode({sbc, [a, {yh, F_r}]}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,3:3,2:2,F_r:1>>;
encode({sub, {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,2:3,2:2,F_r:1>>;
encode({'and', {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,4:3,2:2,F_r:1>>;
encode({'xor', {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,5:3,2:2,F_r:1>>;
encode({'or', {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,6:3,2:2,F_r:1>>;
encode({cp, {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:2,7:3,2:2,F_r:1>>;
encode({inc, {r8, 6}}) ->
    <<0:2,6:3,2:2,0:1>>;
encode({dec, {r8, 6}}) ->
    <<0:2,6:3,2:2,1:1>>;
encode({inc, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<0:2,F_m_r:3,2:2,0:1>>;
encode({dec, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<0:2,F_m_r:3,2:2,1:1>>;
encode({inc, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,26:7,0:1,F_d:8/signed>>;
encode({dec, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,26:7,1:1,F_d:8/signed>>;
encode({inc, {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:4,F_r:1,2:2,0:1>>;
encode({dec, {xh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<221:8,2:4,F_r:1,2:2,1:1>>;
encode({inc, {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:4,F_r:1,2:2,0:1>>;
encode({dec, {yh, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<253:8,2:4,F_r:1,2:2,1:1>>;
encode({add, [hl, {reg16, F_ss}]}) when F_ss >= 0, F_ss =< 3 ->
    <<0:2,F_ss:2,9:4>>;
encode({adc, [hl, {reg16, F_ss}]}) when F_ss >= 0, F_ss =< 3 ->
    <<237:8,1:2,F_ss:2,10:4>>;
encode({sbc, [hl, {reg16, F_ss}]}) when F_ss >= 0, F_ss =< 3 ->
    <<237:8,1:2,F_ss:2,2:4>>;
encode({add, [ix, {reg16_ix, F_ss}]}) when F_ss >= 0, F_ss =< 3 ->
    <<221:8,0:2,F_ss:2,9:4>>;
encode({add, [iy, {reg16_iy, F_ss}]}) when F_ss >= 0, F_ss =< 3 ->
    <<253:8,0:2,F_ss:2,9:4>>;
encode({inc, {reg16, F_ss}}) when F_ss >= 0, F_ss =< 3 ->
    <<0:2,F_ss:2,0:1,3:3>>;
encode({dec, {reg16, F_ss}}) when F_ss >= 0, F_ss =< 3 ->
    <<0:2,F_ss:2,1:1,3:3>>;
encode({inc, {xy, F_y}}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,2:4,0:1,3:3>>;
encode({dec, {xy, F_y}}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,2:4,1:1,3:3>>;
encode({daa, []}) ->
    <<39:8>>;
encode({cpl, []}) ->
    <<47:8>>;
encode({neg, []}) ->
    <<237:8,68:8>>;
encode({ccf, []}) ->
    <<63:8>>;
encode({scf, []}) ->
    <<55:8>>;
encode({nop, []}) ->
    <<0:8>>;
encode({di, []}) ->
    <<243:8>>;
encode({ei, []}) ->
    <<251:8>>;
encode({im, '0'}) ->
    <<237:8,70:8>>;
encode({im, '1'}) ->
    <<237:8,86:8>>;
encode({im, '2'}) ->
    <<237:8,94:8>>;
encode({rlca, []}) ->
    <<7:8>>;
encode({rrca, []}) ->
    <<15:8>>;
encode({rla, []}) ->
    <<23:8>>;
encode({rra, []}) ->
    <<31:8>>;
encode({rlc, {r8, 6}}) ->
    <<203:8,0:2,0:3,6:3>>;
encode({rrc, {r8, 6}}) ->
    <<203:8,0:2,1:3,6:3>>;
encode({rl, {r8, 6}}) ->
    <<203:8,0:2,2:3,6:3>>;
encode({rr, {r8, 6}}) ->
    <<203:8,0:2,3:3,6:3>>;
encode({sla, {r8, 6}}) ->
    <<203:8,0:2,4:3,6:3>>;
encode({sra, {r8, 6}}) ->
    <<203:8,0:2,5:3,6:3>>;
encode({sll, {r8, 6}}) ->
    <<203:8,0:2,6:3,6:3>>;
encode({srl, {r8, 6}}) ->
    <<203:8,0:2,7:3,6:3>>;
encode({rlc, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,0:3,F_m_r:3>>;
encode({rrc, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,1:3,F_m_r:3>>;
encode({rl, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,2:3,F_m_r:3>>;
encode({rr, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,3:3,F_m_r:3>>;
encode({sla, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,4:3,F_m_r:3>>;
encode({sra, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,5:3,F_m_r:3>>;
encode({sll, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,6:3,F_m_r:3>>;
encode({srl, {r8, F_m_r}})
    when F_m_r >= 0, F_m_r =< 7, F_m_r =/= 6, not (F_m_r =:= 6) ->
    <<203:8,0:2,7:3,F_m_r:3>>;
encode({rlc, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,0:3,6:3>>;
encode({rrc, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,1:3,6:3>>;
encode({rl, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,2:3,6:3>>;
encode({rr, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,3:3,6:3>>;
encode({sla, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,4:3,6:3>>;
encode({sra, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,5:3,6:3>>;
encode({sll, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,6:3,6:3>>;
encode({srl, [{xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,7:3,6:3>>;
encode({rld, []}) ->
    <<237:8,111:8>>;
encode({rrd, []}) ->
    <<237:8,103:8>>;
encode({bit, [{n, F_n}, {r8, 6}]}) when F_n >= 0, F_n =< 7 ->
    <<203:8,1:2,F_n:3,6:3>>;
encode({bit, [{n, F_n}, {r8, F_m_r}]})
    when
        F_n >= 0,
        F_n =< 7,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_r =/= 6,
        not (F_m_r =:= 6) ->
    <<203:8,1:2,F_n:3,F_m_r:3>>;
encode({bit, [{n, F_n}, {xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127, F_n >= 0, F_n =< 7 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,1:2,F_n:3,6:3>>;
encode({res, [{n, F_n}, {r8, 6}]}) when F_n >= 0, F_n =< 7 ->
    <<203:8,2:2,F_n:3,6:3>>;
encode({set, [{n, F_n}, {r8, 6}]}) when F_n >= 0, F_n =< 7 ->
    <<203:8,3:2,F_n:3,6:3>>;
encode({res, [{n, F_n}, {r8, F_m_r}]})
    when
        F_n >= 0,
        F_n =< 7,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_r =/= 6,
        not (F_m_r =:= 6) ->
    <<203:8,2:2,F_n:3,F_m_r:3>>;
encode({set, [{n, F_n}, {r8, F_m_r}]})
    when
        F_n >= 0,
        F_n =< 7,
        F_m_r >= 0,
        F_m_r =< 7,
        F_m_r =/= 6,
        not (F_m_r =:= 6) ->
    <<203:8,3:2,F_n:3,F_m_r:3>>;
encode({res, [{n, F_n}, {xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127, F_n >= 0, F_n =< 7 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,2:2,F_n:3,6:3>>;
encode({set, [{n, F_n}, {xy, F_y}, {d, F_d}]})
    when F_y >= 0, F_y =< 1, F_d >= -128, F_d =< 127, F_n >= 0, F_n =< 7 ->
    <<3:2,F_y:1,29:5,203:8,F_d:8/signed,3:2,F_n:3,6:3>>;
encode({jp, {imm16, F_m_nn}}) when F_m_nn >= 0, F_m_nn =< 65535 ->
    <<195:8,F_m_nn:16/little>>;
encode({jp, [{cc, F_cc}, {imm16, F_m_nn}]})
    when F_cc >= 0, F_cc =< 7, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<3:2,F_cc:3,2:3,F_m_nn:16/little>>;
encode({jr, {rel8, F_m_d}}) when F_m_d >= -128, F_m_d =< 127 ->
    <<24:8,F_m_d:8/signed>>;
encode({jr, [{cc, F_cc}, {rel8, F_m_d}]})
    when F_cc >= 0, F_cc =< 3, F_m_d >= -128, F_m_d =< 127 ->
    <<1:3,F_cc:2,0:3,F_m_d:8/signed>>;
encode({jp, '(hl)'}) ->
    <<233:8>>;
encode({jp, {xy, F_y}}) when F_y >= 0, F_y =< 1 ->
    <<3:2,F_y:1,29:5,233:8>>;
encode({djnz, {rel8, F_m_d}}) when F_m_d >= -128, F_m_d =< 127 ->
    <<16:8,F_m_d:8/signed>>;
encode({call, {imm16, F_m_nn}}) when F_m_nn >= 0, F_m_nn =< 65535 ->
    <<205:8,F_m_nn:16/little>>;
encode({call, [{cc, F_cc}, {imm16, F_m_nn}]})
    when F_cc >= 0, F_cc =< 7, F_m_nn >= 0, F_m_nn =< 65535 ->
    <<3:2,F_cc:3,4:3,F_m_nn:16/little>>;
encode({ret, []}) ->
    <<201:8>>;
encode({ret, {cc, F_cc}}) when F_cc >= 0, F_cc =< 7 ->
    <<3:2,F_cc:3,0:3>>;
encode({reti, []}) ->
    <<237:8,77:8>>;
encode({retn, []}) ->
    <<237:8,69:8>>;
encode({rst, {to, F_p}}) when F_p >= 0, F_p =< 7 ->
    <<3:2,F_p:3,7:3>>;
encode({in, [a, {n, F_n}]}) when F_n >= 0, F_n =< 255 ->
    <<219:8,F_n:8>>;
encode({in, [{reg8, F_r}, '(c)']}) when F_r >= 0, F_r =< 7, F_r =/= 6 ->
    <<237:8,1:2,F_r:3,0:3>>;
encode({out, [{n, F_n}, a]}) when F_n >= 0, F_n =< 255 ->
    <<211:8,F_n:8>>;
encode({out, ['(c)', {reg8, F_r}]}) when F_r >= 0, F_r =< 7, F_r =/= 6 ->
    <<237:8,1:2,F_r:3,1:3>>;
encode({ldi, []}) ->
    <<237:8,160:8>>;
encode({ldir, []}) ->
    <<237:8,176:8>>;
encode({ldd, []}) ->
    <<237:8,168:8>>;
encode({lddr, []}) ->
    <<237:8,184:8>>;
encode({cpi, []}) ->
    <<237:8,161:8>>;
encode({cpir, []}) ->
    <<237:8,177:8>>;
encode({cpd, []}) ->
    <<237:8,169:8>>;
encode({cpdr, []}) ->
    <<237:8,185:8>>;
encode({ini, []}) ->
    <<237:8,162:8>>;
encode({inir, []}) ->
    <<237:8,178:8>>;
encode({ind, []}) ->
    <<237:8,170:8>>;
encode({indr, []}) ->
    <<237:8,186:8>>;
encode({outi, []}) ->
    <<237:8,163:8>>;
encode({otir, []}) ->
    <<237:8,179:8>>;
encode({outd, []}) ->
    <<237:8,171:8>>;
encode({otdr, []}) ->
    <<237:8,187:8>>;
encode(Insn) ->
    error({no_such_instruction, Insn}).
syntax() ->
    [{halt, 1, [], [], []},
     {ld, 1, [],
      [{r8, [{const, 6}]}, {r8, [1]}],
      [40, {id, "hl"}, 41, 44, {arg, {name, 1, "reg8"}}]},
     {ld, 1, [],
      [{r8, [1]}, {r8, [{const, 6}]}],
      [{arg, {name, 1, "reg8"}}, 44, 40, {id, "hl"}, 41]},
     {ld, 1, [],
      [{r8, [1]}, {r8, [2]}],
      [{arg, {name, 1, "reg8"}}, 44, {arg, {name, 2, "reg8"}}]},
     {ld, 2, [],
      [{r8, [{const, 6}]}, {imm8, [1]}],
      [40, {id, "hl"}, 41, 44, {arg, {field, 1, 8, any}}]},
     {ld, 2, [],
      [{r8, [1]}, {imm8, [2]}],
      [{arg, {name, 1, "reg8"}}, 44, {arg, {field, 2, 8, any}}]},
     {ld, 1, [],
      [a, {reg16, [1]}],
      [{id, "a"}, 44, 40, {arg, {name, 1, "reg16"}}, 41]},
     {ld, 1, [],
      [{reg16, [1]}, a],
      [40, {arg, {name, 1, "reg16"}}, 41, 44, {id, "a"}]},
     {ld, 3, [],
      [a, {abs16, [1]}],
      [{id, "a"}, 44, 40, {arg, {field, 1, 16, unsigned}}, 41]},
     {ld, 3, [],
      [{abs16, [1]}, a],
      [40, {arg, {field, 1, 16, unsigned}}, 41, 44, {id, "a"}]},
     {ld, 2, [], [a, i], [{id, "a"}, 44, {id, "i"}]},
     {ld, 2, [], [a, r], [{id, "a"}, 44, {id, "r"}]},
     {ld, 2, [], [i, a], [{id, "i"}, 44, {id, "a"}]},
     {ld, 2, [], [r, a], [{id, "r"}, 44, {id, "a"}]},
     {ld, 3, [],
      [{reg8, [1]}, {xy, [2]}, {d, [3]}],
      [{arg, {name, 1, "reg8"}},
       44, 40,
       {arg, {name, 2, "xy"}},
       43,
       {arg, {field, 3, 8, signed}},
       41]},
     {ld, 3, [],
      [{xy, [1]}, {d, [2]}, {reg8, [3]}],
      [40,
       {arg, {name, 1, "xy"}},
       43,
       {arg, {field, 2, 8, signed}},
       41, 44,
       {arg, {name, 3, "reg8"}}]},
     {ld, 4, [],
      [{xy, [1]}, {d, [2]}, {imm8, [3]}],
      [40,
       {arg, {name, 1, "xy"}},
       43,
       {arg, {field, 2, 8, signed}},
       41, 44,
       {arg, {field, 3, 8, any}}]},
     {ld, 2, [],
      [{reg8_ix, [1]}, {reg8_ix, [2]}],
      [{arg, {name, 1, "reg8_ix"}}, 44, {arg, {name, 2, "reg8_ix"}}]},
     {ld, 2, [],
      [{reg8_iy, [1]}, {reg8_iy, [2]}],
      [{arg, {name, 1, "reg8_iy"}}, 44, {arg, {name, 2, "reg8_iy"}}]},
     {ld, 3, [],
      [{reg8_ix, [1]}, {imm8, [2]}],
      [{arg, {name, 1, "reg8_ix"}}, 44, {arg, {field, 2, 8, any}}]},
     {ld, 3, [],
      [{reg8_iy, [1]}, {imm8, [2]}],
      [{arg, {name, 1, "reg8_iy"}}, 44, {arg, {field, 2, 8, any}}]},
     {ld, 3, [],
      [{reg16, [1]}, {imm16, [2]}],
      [{arg, {name, 1, "reg16"}}, 44, {arg, {field, 2, 16, any}}]},
     {ld, 4, [],
      [{xy, [1]}, {imm16, [2]}],
      [{arg, {name, 1, "xy"}}, 44, {arg, {field, 2, 16, any}}]},
     {ld, 3, [],
      [hl, {abs16, [1]}],
      [{id, "hl"}, 44, 40, {arg, {field, 1, 16, unsigned}}, 41]},
     {ld, 4, [],
      [{reg16, [1]}, {abs16, [2]}],
      [{arg, {name, 1, "reg16"}}, 44, 40, {arg, {field, 2, 16, unsigned}}, 41]},
     {ld, 4, [],
      [{xy, [1]}, {abs16, [2]}],
      [{arg, {name, 1, "xy"}}, 44, 40, {arg, {field, 2, 16, unsigned}}, 41]},
     {ld, 3, [],
      [{abs16, [1]}, hl],
      [40, {arg, {field, 1, 16, unsigned}}, 41, 44, {id, "hl"}]},
     {ld, 4, [],
      [{abs16, [1]}, {reg16, [2]}],
      [40, {arg, {field, 1, 16, unsigned}}, 41, 44, {arg, {name, 2, "reg16"}}]},
     {ld, 4, [],
      [{abs16, [1]}, {xy, [2]}],
      [40, {arg, {field, 1, 16, unsigned}}, 41, 44, {arg, {name, 2, "xy"}}]},
     {ld, 1, [], [sp, hl], [{id, "sp"}, 44, {id, "hl"}]},
     {ld, 2, [], [sp, {xy, [1]}], [{id, "sp"}, 44, {arg, {name, 1, "xy"}}]},
     {push, 1, [], [{reg16_af, [1]}], [{arg, {name, 1, "reg16_af"}}]},
     {push, 2, [], [{xy, [1]}], [{arg, {name, 1, "xy"}}]},
     {pop, 1, [], [{reg16_af, [1]}], [{arg, {name, 1, "reg16_af"}}]},
     {pop, 2, [], [{xy, [1]}], [{arg, {name, 1, "xy"}}]},
     {ex, 1, [], [de, hl], [{id, "de"}, 44, {id, "hl"}]},
     {ex, 1, [], [af, 'af\''], [{id, "af"}, 44, {id, "af"}, 39]},
     {exx, 1, [], [], []},
     {ex, 1, [], ['(sp)', hl], [40, {id, "sp"}, 41, 44, {id, "hl"}]},
     {ex, 2, [],
      ['(sp)', {xy, [1]}],
      [40, {id, "sp"}, 41, 44, {arg, {name, 1, "xy"}}]},
     {add, 1, [],
      [a, {r8, [{const, 6}]}],
      [{id, "a"}, 44, 40, {id, "hl"}, 41]},
     {adc, 1, [],
      [a, {r8, [{const, 6}]}],
      [{id, "a"}, 44, 40, {id, "hl"}, 41]},
     {sbc, 1, [],
      [a, {r8, [{const, 6}]}],
      [{id, "a"}, 44, 40, {id, "hl"}, 41]},
     {add, 1, [], [a, {r8, [1]}], [{id, "a"}, 44, {arg, {name, 1, "reg8"}}]},
     {adc, 1, [], [a, {r8, [1]}], [{id, "a"}, 44, {arg, {name, 1, "reg8"}}]},
     {sbc, 1, [], [a, {r8, [1]}], [{id, "a"}, 44, {arg, {name, 1, "reg8"}}]},
     {sub, 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {'and', 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {'xor', 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {'or', 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {cp, 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {sub, 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {'and', 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {'xor', 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {'or', 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {cp, 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {add, 2, [],
      [a, {imm8, [1]}],
      [{id, "a"}, 44, {arg, {field, 1, 8, any}}]},
     {adc, 2, [],
      [a, {imm8, [1]}],
      [{id, "a"}, 44, {arg, {field, 1, 8, any}}]},
     {sbc, 2, [],
      [a, {imm8, [1]}],
      [{id, "a"}, 44, {arg, {field, 1, 8, any}}]},
     {sub, 2, [], [{imm8, [1]}], [{arg, {field, 1, 8, any}}]},
     {'and', 2, [], [{imm8, [1]}], [{arg, {field, 1, 8, any}}]},
     {'xor', 2, [], [{imm8, [1]}], [{arg, {field, 1, 8, any}}]},
     {'or', 2, [], [{imm8, [1]}], [{arg, {field, 1, 8, any}}]},
     {cp, 2, [], [{imm8, [1]}], [{arg, {field, 1, 8, any}}]},
     {add, 3, [],
      [a, {xy, [1]}, {d, [2]}],
      [{id, "a"},
       44, 40,
       {arg, {name, 1, "xy"}},
       43,
       {arg, {field, 2, 8, signed}},
       41]},
     {adc, 3, [],
      [a, {xy, [1]}, {d, [2]}],
      [{id, "a"},
       44, 40,
       {arg, {name, 1, "xy"}},
       43,
       {arg, {field, 2, 8, signed}},
       41]},
     {sbc, 3, [],
      [a, {xy, [1]}, {d, [2]}],
      [{id, "a"},
       44, 40,
       {arg, {name, 1, "xy"}},
       43,
       {arg, {field, 2, 8, signed}},
       41]},
     {sub, 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {'and', 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {'xor', 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {'or', 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {cp, 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {add, 2, [], [a, {xh, [1]}], [{id, "a"}, 44, {arg, {name, 1, "xh"}}]},
     {adc, 2, [], [a, {xh, [1]}], [{id, "a"}, 44, {arg, {name, 1, "xh"}}]},
     {sbc, 2, [], [a, {xh, [1]}], [{id, "a"}, 44, {arg, {name, 1, "xh"}}]},
     {sub, 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {'and', 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {'xor', 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {'or', 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {cp, 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {add, 2, [], [a, {yh, [1]}], [{id, "a"}, 44, {arg, {name, 1, "yh"}}]},
     {adc, 2, [], [a, {yh, [1]}], [{id, "a"}, 44, {arg, {name, 1, "yh"}}]},
     {sbc, 2, [], [a, {yh, [1]}], [{id, "a"}, 44, {arg, {name, 1, "yh"}}]},
     {sub, 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {'and', 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {'xor', 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {'or', 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {cp, 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {inc, 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {dec, 1, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {inc, 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {dec, 1, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {inc, 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {dec, 3, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {inc, 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {dec, 2, [], [{xh, [1]}], [{arg, {name, 1, "xh"}}]},
     {inc, 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {dec, 2, [], [{yh, [1]}], [{arg, {name, 1, "yh"}}]},
     {add, 1, [],
      [hl, {reg16, [1]}],
      [{id, "hl"}, 44, {arg, {name, 1, "reg16"}}]},
     {adc, 2, [],
      [hl, {reg16, [1]}],
      [{id, "hl"}, 44, {arg, {name, 1, "reg16"}}]},
     {sbc, 2, [],
      [hl, {reg16, [1]}],
      [{id, "hl"}, 44, {arg, {name, 1, "reg16"}}]},
     {add, 2, [],
      [ix, {reg16_ix, [1]}],
      [{id, "ix"}, 44, {arg, {name, 1, "reg16_ix"}}]},
     {add, 2, [],
      [iy, {reg16_iy, [1]}],
      [{id, "iy"}, 44, {arg, {name, 1, "reg16_iy"}}]},
     {inc, 1, [], [{reg16, [1]}], [{arg, {name, 1, "reg16"}}]},
     {dec, 1, [], [{reg16, [1]}], [{arg, {name, 1, "reg16"}}]},
     {inc, 2, [], [{xy, [1]}], [{arg, {name, 1, "xy"}}]},
     {dec, 2, [], [{xy, [1]}], [{arg, {name, 1, "xy"}}]},
     {daa, 1, [], [], []},
     {cpl, 1, [], [], []},
     {neg, 2, [], [], []},
     {ccf, 1, [], [], []},
     {scf, 1, [], [], []},
     {nop, 1, [], [], []},
     {di, 1, [], [], []},
     {ei, 1, [], [], []},
     {im, 2, [], ['0'], [{int, 0}]},
     {im, 2, [], ['1'], [{int, 1}]},
     {im, 2, [], ['2'], [{int, 2}]},
     {rlca, 1, [], [], []},
     {rrca, 1, [], [], []},
     {rla, 1, [], [], []},
     {rra, 1, [], [], []},
     {rlc, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {rrc, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {rl, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {rr, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {sla, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {sra, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {sll, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {srl, 2, [], [{r8, [{const, 6}]}], [40, {id, "hl"}, 41]},
     {rlc, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {rrc, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {rl, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {rr, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {sla, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {sra, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {sll, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {srl, 2, [], [{r8, [1]}], [{arg, {name, 1, "reg8"}}]},
     {rlc, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {rrc, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {rl, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {rr, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {sla, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {sra, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {sll, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {srl, 4, [],
      [{xy, [1]}, {d, [2]}],
      [40, {arg, {name, 1, "xy"}}, 43, {arg, {field, 2, 8, signed}}, 41]},
     {rld, 2, [], [], []},
     {rrd, 2, [], [], []},
     {bit, 2, [],
      [{n, [1]}, {r8, [{const, 6}]}],
      [{arg, {field, 1, 3, unsigned}}, 44, 40, {id, "hl"}, 41]},
     {bit, 2, [],
      [{n, [1]}, {r8, [2]}],
      [{arg, {field, 1, 3, unsigned}}, 44, {arg, {name, 2, "reg8"}}]},
     {bit, 4, [],
      [{n, [1]}, {xy, [2]}, {d, [3]}],
      [{arg, {field, 1, 3, unsigned}},
       44, 40,
       {arg, {name, 2, "xy"}},
       43,
       {arg, {field, 3, 8, signed}},
       41]},
     {res, 2, [],
      [{n, [1]}, {r8, [{const, 6}]}],
      [{arg, {field, 1, 3, unsigned}}, 44, 40, {id, "hl"}, 41]},
     {set, 2, [],
      [{n, [1]}, {r8, [{const, 6}]}],
      [{arg, {field, 1, 3, unsigned}}, 44, 40, {id, "hl"}, 41]},
     {res, 2, [],
      [{n, [1]}, {r8, [2]}],
      [{arg, {field, 1, 3, unsigned}}, 44, {arg, {name, 2, "reg8"}}]},
     {set, 2, [],
      [{n, [1]}, {r8, [2]}],
      [{arg, {field, 1, 3, unsigned}}, 44, {arg, {name, 2, "reg8"}}]},
     {res, 4, [],
      [{n, [1]}, {xy, [2]}, {d, [3]}],
      [{arg, {field, 1, 3, unsigned}},
       44, 40,
       {arg, {name, 2, "xy"}},
       43,
       {arg, {field, 3, 8, signed}},
       41]},
     {set, 4, [],
      [{n, [1]}, {xy, [2]}, {d, [3]}],
      [{arg, {field, 1, 3, unsigned}},
       44, 40,
       {arg, {name, 2, "xy"}},
       43,
       {arg, {field, 3, 8, signed}},
       41]},
     {jp, 3, [], [{imm16, [1]}], [{arg, {field, 1, 16, any}}]},
     {jp, 3, [],
      [{cc, [1]}, {imm16, [2]}],
      [{arg, {name, 1, "cc"}}, 44, {arg, {field, 2, 16, any}}]},
     {jr, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {jr, 2, [],
      [{cc, [1]}, {rel8, [2]}],
      [{arg, {name, 1, "cc"}},
       44,
       {arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{2, 0, 7, 1}, {2, 7, 1, -128}]}],
         [{2, 8}]}}]},
     {jp, 1, [], ['(hl)'], [40, {id, "hl"}, 41]},
     {jp, 2, [], [{xy, [1]}], [40, {arg, {name, 1, "xy"}}, 41]},
     {djnz, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {call, 3, [], [{imm16, [1]}], [{arg, {field, 1, 16, any}}]},
     {call, 3, [],
      [{cc, [1]}, {imm16, [2]}],
      [{arg, {name, 1, "cc"}}, 44, {arg, {field, 2, 16, any}}]},
     {ret, 1, [], [], []},
     {ret, 1, [], [{cc, [1]}], [{arg, {name, 1, "cc"}}]},
     {reti, 2, [], [], []},
     {retn, 2, [], [], []},
     {rst, 1, [],
      [{to, [1]}],
      [{arg, {calc, 6, [{[], 0, 0, 1, [{1, 0, 3, 8}]}], []}}]},
     {in, 2, [],
      [a, {n, [1]}],
      [{id, "a"}, 44, 40, {arg, {field, 1, 8, unsigned}}, 41]},
     {in, 2, [],
      [{reg8, [1]}, '(c)'],
      [{arg, {name, 1, "reg8"}}, 44, 40, {id, "c"}, 41]},
     {out, 2, [],
      [{n, [1]}, a],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "a"}]},
     {out, 2, [],
      ['(c)', {reg8, [1]}],
      [40, {id, "c"}, 41, 44, {arg, {name, 1, "reg8"}}]},
     {ldi, 2, [], [], []},
     {ldir, 2, [], [], []},
     {ldd, 2, [], [], []},
     {lddr, 2, [], [], []},
     {cpi, 2, [], [], []},
     {cpir, 2, [], [], []},
     {cpd, 2, [], [], []},
     {cpdr, 2, [], [], []},
     {ini, 2, [], [], []},
     {inir, 2, [], [], []},
     {ind, 2, [], [], []},
     {indr, 2, [], [], []},
     {outi, 2, [], [], []},
     {otir, 2, [], [], []},
     {outd, 2, [], [], []},
     {otdr, 2, [], [], []}].
