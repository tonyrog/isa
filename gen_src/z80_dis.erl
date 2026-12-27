%%% Generated from the z80 description by isa_dis_generate. Do not edit
-module(z80_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
decode(<<118:8,Rest/binary>>) ->
    {{halt, []}, Rest};
decode(<<1:2,6:3,F_from_r:3,Rest/binary>>)
    when F_from_r =/= 6, not (F_from_r =:= 6), F_from_r =/= 6 ->
    {{ld, [{r8, 6}, {r8, F_from_r}]}, Rest};
decode(<<1:2,F_to_r:3,6:3,Rest/binary>>)
    when F_to_r =/= 6, not (F_to_r =:= 6), F_to_r =/= 6 ->
    {{ld, [{r8, F_to_r}, {r8, 6}]}, Rest};
decode(<<1:2,F_to_r:3,F_from_r:3,Rest/binary>>)
    when
        F_to_r =/= 6,
        not (F_to_r =:= 6),
        F_from_r =/= 6,
        not (F_from_r =:= 6),
        F_to_r =/= 6
        orelse
        F_from_r =/= 6 ->
    {{ld, [{r8, F_to_r}, {r8, F_from_r}]}, Rest};
decode(<<0:2,6:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{ld, [{r8, 6}, {imm8, F_m_n}]}, Rest};
decode(<<0:2,F_to_r:3,6:3,F_m_n:8,Rest/binary>>)
    when F_to_r =/= 6, not (F_to_r =:= 6) ->
    {{ld, [{r8, F_to_r}, {imm8, F_m_n}]}, Rest};
decode(<<0:3,F_rr:1,10:4,Rest/binary>>) ->
    {{ld, [a, {reg16, F_rr}]}, Rest};
decode(<<0:3,F_rr:1,2:4,Rest/binary>>) ->
    {{ld, [{reg16, F_rr}, a]}, Rest};
decode(<<58:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [a, {abs16, F_m_nn}]}, Rest};
decode(<<50:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{abs16, F_m_nn}, a]}, Rest};
decode(<<237:8,87:8,Rest/binary>>) ->
    {{ld, [a, i]}, Rest};
decode(<<237:8,95:8,Rest/binary>>) ->
    {{ld, [a, r]}, Rest};
decode(<<237:8,71:8,Rest/binary>>) ->
    {{ld, [i, a]}, Rest};
decode(<<237:8,79:8,Rest/binary>>) ->
    {{ld, [r, a]}, Rest};
decode(<<3:2,F_y:1,29:5,1:2,F_r:3,6:3,F_d:8/signed,Rest/binary>>)
    when F_r =/= 6 ->
    {{ld, [{reg8, F_r}, {xy, F_y}, {d, F_d}]}, Rest};
decode(<<3:2,F_y:1,29:5,14:5,F_r:3,F_d:8/signed,Rest/binary>>) when F_r =/= 6 ->
    {{ld, [{xy, F_y}, {d, F_d}, {reg8, F_r}]}, Rest};
decode(<<3:2,F_y:1,29:5,54:8,F_d:8/signed,F_m_n:8,Rest/binary>>) ->
    {{ld, [{xy, F_y}, {d, F_d}, {imm8, F_m_n}]}, Rest};
decode(<<221:8,1:2,F_r:3,F_s:3,Rest/binary>>)
    when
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
    {{ld, [{reg8_ix, F_r}, {reg8_ix, F_s}]}, Rest};
decode(<<253:8,1:2,F_r:3,F_s:3,Rest/binary>>)
    when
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
    {{ld, [{reg8_iy, F_r}, {reg8_iy, F_s}]}, Rest};
decode(<<221:8,0:2,F_r:3,6:3,F_m_n:8,Rest/binary>>)
    when
        F_r =:= 4
        orelse
        F_r =:= 5 ->
    {{ld, [{reg8_ix, F_r}, {imm8, F_m_n}]}, Rest};
decode(<<253:8,0:2,F_r:3,6:3,F_m_n:8,Rest/binary>>)
    when
        F_r =:= 4
        orelse
        F_r =:= 5 ->
    {{ld, [{reg8_iy, F_r}, {imm8, F_m_n}]}, Rest};
decode(<<0:2,F_dd:2,1:4,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{reg16, F_dd}, {imm16, F_m_nn}]}, Rest};
decode(<<3:2,F_y:1,29:5,33:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{xy, F_y}, {imm16, F_m_nn}]}, Rest};
decode(<<42:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [hl, {abs16, F_m_nn}]}, Rest};
decode(<<237:8,1:2,F_dd:2,11:4,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{reg16, F_dd}, {abs16, F_m_nn}]}, Rest};
decode(<<3:2,F_y:1,29:5,42:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{xy, F_y}, {abs16, F_m_nn}]}, Rest};
decode(<<34:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{abs16, F_m_nn}, hl]}, Rest};
decode(<<237:8,1:2,F_dd:2,3:4,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{abs16, F_m_nn}, {reg16, F_dd}]}, Rest};
decode(<<3:2,F_y:1,29:5,34:8,F_m_nn:16/little,Rest/binary>>) ->
    {{ld, [{abs16, F_m_nn}, {xy, F_y}]}, Rest};
decode(<<249:8,Rest/binary>>) ->
    {{ld, [sp, hl]}, Rest};
decode(Bin) ->
    decode_2(Bin).
decode_2(<<3:2,F_y:1,29:5,249:8,Rest/binary>>) ->
    {{ld, [sp, {xy, F_y}]}, Rest};
decode_2(<<3:2,F_qq:2,5:4,Rest/binary>>) ->
    {{push, {reg16_af, F_qq}}, Rest};
decode_2(<<3:2,F_y:1,29:5,229:8,Rest/binary>>) ->
    {{push, {xy, F_y}}, Rest};
decode_2(<<3:2,F_qq:2,1:4,Rest/binary>>) ->
    {{pop, {reg16_af, F_qq}}, Rest};
decode_2(<<3:2,F_y:1,29:5,225:8,Rest/binary>>) ->
    {{pop, {xy, F_y}}, Rest};
decode_2(<<235:8,Rest/binary>>) ->
    {{ex, [de, hl]}, Rest};
decode_2(<<8:8,Rest/binary>>) ->
    {{ex, [af, 'af\'']}, Rest};
decode_2(<<217:8,Rest/binary>>) ->
    {{exx, []}, Rest};
decode_2(<<227:8,Rest/binary>>) ->
    {{ex, ['(sp)', hl]}, Rest};
decode_2(<<3:2,F_y:1,29:5,227:8,Rest/binary>>) ->
    {{ex, ['(sp)', {xy, F_y}]}, Rest};
decode_2(<<2:2,0:3,6:3,Rest/binary>>) ->
    {{add, [a, {r8, 6}]}, Rest};
decode_2(<<2:2,1:3,6:3,Rest/binary>>) ->
    {{adc, [a, {r8, 6}]}, Rest};
decode_2(<<2:2,3:3,6:3,Rest/binary>>) ->
    {{sbc, [a, {r8, 6}]}, Rest};
decode_2(<<2:2,0:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{add, [a, {r8, F_m_r}]}, Rest};
decode_2(<<2:2,1:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{adc, [a, {r8, F_m_r}]}, Rest};
decode_2(<<2:2,3:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{sbc, [a, {r8, F_m_r}]}, Rest};
decode_2(<<2:2,2:3,6:3,Rest/binary>>) ->
    {{sub, {r8, 6}}, Rest};
decode_2(<<2:2,4:3,6:3,Rest/binary>>) ->
    {{'and', {r8, 6}}, Rest};
decode_2(<<2:2,5:3,6:3,Rest/binary>>) ->
    {{'xor', {r8, 6}}, Rest};
decode_2(<<2:2,6:3,6:3,Rest/binary>>) ->
    {{'or', {r8, 6}}, Rest};
decode_2(<<2:2,7:3,6:3,Rest/binary>>) ->
    {{cp, {r8, 6}}, Rest};
decode_2(<<2:2,2:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{sub, {r8, F_m_r}}, Rest};
decode_2(<<2:2,4:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{'and', {r8, F_m_r}}, Rest};
decode_2(<<2:2,5:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{'xor', {r8, F_m_r}}, Rest};
decode_2(<<2:2,6:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{'or', {r8, F_m_r}}, Rest};
decode_2(<<2:2,7:3,F_m_r:3,Rest/binary>>) when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{cp, {r8, F_m_r}}, Rest};
decode_2(<<3:2,0:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{add, [a, {imm8, F_m_n}]}, Rest};
decode_2(<<3:2,1:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{adc, [a, {imm8, F_m_n}]}, Rest};
decode_2(<<3:2,3:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{sbc, [a, {imm8, F_m_n}]}, Rest};
decode_2(<<3:2,2:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{sub, {imm8, F_m_n}}, Rest};
decode_2(Bin) ->
    decode_3(Bin).
decode_3(<<3:2,4:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{'and', {imm8, F_m_n}}, Rest};
decode_3(<<3:2,5:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{'xor', {imm8, F_m_n}}, Rest};
decode_3(<<3:2,6:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{'or', {imm8, F_m_n}}, Rest};
decode_3(<<3:2,7:3,6:3,F_m_n:8,Rest/binary>>) ->
    {{cp, {imm8, F_m_n}}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,0:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{add, [a, {xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,1:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{adc, [a, {xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,3:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{sbc, [a, {xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,2:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{sub, [{xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,4:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{'and', [{xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,5:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{'xor', [{xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,6:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{'or', [{xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<3:2,F_y:1,29:5,2:2,7:3,6:3,F_d:8/signed,Rest/binary>>) ->
    {{cp, [{xy, F_y}, {d, F_d}]}, Rest};
decode_3(<<221:8,2:2,0:3,2:2,F_r:1,Rest/binary>>) ->
    {{add, [a, {xh, F_r}]}, Rest};
decode_3(<<221:8,2:2,1:3,2:2,F_r:1,Rest/binary>>) ->
    {{adc, [a, {xh, F_r}]}, Rest};
decode_3(<<221:8,2:2,3:3,2:2,F_r:1,Rest/binary>>) ->
    {{sbc, [a, {xh, F_r}]}, Rest};
decode_3(<<221:8,2:2,2:3,2:2,F_r:1,Rest/binary>>) ->
    {{sub, {xh, F_r}}, Rest};
decode_3(<<221:8,2:2,4:3,2:2,F_r:1,Rest/binary>>) ->
    {{'and', {xh, F_r}}, Rest};
decode_3(<<221:8,2:2,5:3,2:2,F_r:1,Rest/binary>>) ->
    {{'xor', {xh, F_r}}, Rest};
decode_3(<<221:8,2:2,6:3,2:2,F_r:1,Rest/binary>>) ->
    {{'or', {xh, F_r}}, Rest};
decode_3(<<221:8,2:2,7:3,2:2,F_r:1,Rest/binary>>) ->
    {{cp, {xh, F_r}}, Rest};
decode_3(<<253:8,2:2,0:3,2:2,F_r:1,Rest/binary>>) ->
    {{add, [a, {yh, F_r}]}, Rest};
decode_3(<<253:8,2:2,1:3,2:2,F_r:1,Rest/binary>>) ->
    {{adc, [a, {yh, F_r}]}, Rest};
decode_3(<<253:8,2:2,3:3,2:2,F_r:1,Rest/binary>>) ->
    {{sbc, [a, {yh, F_r}]}, Rest};
decode_3(<<253:8,2:2,2:3,2:2,F_r:1,Rest/binary>>) ->
    {{sub, {yh, F_r}}, Rest};
decode_3(<<253:8,2:2,4:3,2:2,F_r:1,Rest/binary>>) ->
    {{'and', {yh, F_r}}, Rest};
decode_3(<<253:8,2:2,5:3,2:2,F_r:1,Rest/binary>>) ->
    {{'xor', {yh, F_r}}, Rest};
decode_3(<<253:8,2:2,6:3,2:2,F_r:1,Rest/binary>>) ->
    {{'or', {yh, F_r}}, Rest};
decode_3(<<253:8,2:2,7:3,2:2,F_r:1,Rest/binary>>) ->
    {{cp, {yh, F_r}}, Rest};
decode_3(<<0:2,6:3,2:2,0:1,Rest/binary>>) ->
    {{inc, {r8, 6}}, Rest};
decode_3(<<0:2,6:3,2:2,1:1,Rest/binary>>) ->
    {{dec, {r8, 6}}, Rest};
decode_3(Bin) ->
    decode_4(Bin).
decode_4(<<0:2,F_m_r:3,2:2,0:1,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{inc, {r8, F_m_r}}, Rest};
decode_4(<<0:2,F_m_r:3,2:2,1:1,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{dec, {r8, F_m_r}}, Rest};
decode_4(<<3:2,F_y:1,29:5,26:7,0:1,F_d:8/signed,Rest/binary>>) ->
    {{inc, [{xy, F_y}, {d, F_d}]}, Rest};
decode_4(<<3:2,F_y:1,29:5,26:7,1:1,F_d:8/signed,Rest/binary>>) ->
    {{dec, [{xy, F_y}, {d, F_d}]}, Rest};
decode_4(<<221:8,2:4,F_r:1,2:2,0:1,Rest/binary>>) ->
    {{inc, {xh, F_r}}, Rest};
decode_4(<<221:8,2:4,F_r:1,2:2,1:1,Rest/binary>>) ->
    {{dec, {xh, F_r}}, Rest};
decode_4(<<253:8,2:4,F_r:1,2:2,0:1,Rest/binary>>) ->
    {{inc, {yh, F_r}}, Rest};
decode_4(<<253:8,2:4,F_r:1,2:2,1:1,Rest/binary>>) ->
    {{dec, {yh, F_r}}, Rest};
decode_4(<<0:2,F_ss:2,9:4,Rest/binary>>) ->
    {{add, [hl, {reg16, F_ss}]}, Rest};
decode_4(<<237:8,1:2,F_ss:2,10:4,Rest/binary>>) ->
    {{adc, [hl, {reg16, F_ss}]}, Rest};
decode_4(<<237:8,1:2,F_ss:2,2:4,Rest/binary>>) ->
    {{sbc, [hl, {reg16, F_ss}]}, Rest};
decode_4(<<221:8,0:2,F_ss:2,9:4,Rest/binary>>) ->
    {{add, [ix, {reg16_ix, F_ss}]}, Rest};
decode_4(<<253:8,0:2,F_ss:2,9:4,Rest/binary>>) ->
    {{add, [iy, {reg16_iy, F_ss}]}, Rest};
decode_4(<<0:2,F_ss:2,0:1,3:3,Rest/binary>>) ->
    {{inc, {reg16, F_ss}}, Rest};
decode_4(<<0:2,F_ss:2,1:1,3:3,Rest/binary>>) ->
    {{dec, {reg16, F_ss}}, Rest};
decode_4(<<3:2,F_y:1,29:5,2:4,0:1,3:3,Rest/binary>>) ->
    {{inc, {xy, F_y}}, Rest};
decode_4(<<3:2,F_y:1,29:5,2:4,1:1,3:3,Rest/binary>>) ->
    {{dec, {xy, F_y}}, Rest};
decode_4(<<39:8,Rest/binary>>) ->
    {{daa, []}, Rest};
decode_4(<<47:8,Rest/binary>>) ->
    {{cpl, []}, Rest};
decode_4(<<237:8,68:8,Rest/binary>>) ->
    {{neg, []}, Rest};
decode_4(<<63:8,Rest/binary>>) ->
    {{ccf, []}, Rest};
decode_4(<<55:8,Rest/binary>>) ->
    {{scf, []}, Rest};
decode_4(<<0:8,Rest/binary>>) ->
    {{nop, []}, Rest};
decode_4(<<243:8,Rest/binary>>) ->
    {{di, []}, Rest};
decode_4(<<251:8,Rest/binary>>) ->
    {{ei, []}, Rest};
decode_4(<<237:8,70:8,Rest/binary>>) ->
    {{im, '0'}, Rest};
decode_4(<<237:8,86:8,Rest/binary>>) ->
    {{im, '1'}, Rest};
decode_4(<<237:8,94:8,Rest/binary>>) ->
    {{im, '2'}, Rest};
decode_4(<<7:8,Rest/binary>>) ->
    {{rlca, []}, Rest};
decode_4(<<15:8,Rest/binary>>) ->
    {{rrca, []}, Rest};
decode_4(Bin) ->
    decode_5(Bin).
decode_5(<<23:8,Rest/binary>>) ->
    {{rla, []}, Rest};
decode_5(<<31:8,Rest/binary>>) ->
    {{rra, []}, Rest};
decode_5(<<203:8,0:2,0:3,6:3,Rest/binary>>) ->
    {{rlc, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,1:3,6:3,Rest/binary>>) ->
    {{rrc, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,2:3,6:3,Rest/binary>>) ->
    {{rl, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,3:3,6:3,Rest/binary>>) ->
    {{rr, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,4:3,6:3,Rest/binary>>) ->
    {{sla, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,5:3,6:3,Rest/binary>>) ->
    {{sra, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,6:3,6:3,Rest/binary>>) ->
    {{sll, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,7:3,6:3,Rest/binary>>) ->
    {{srl, {r8, 6}}, Rest};
decode_5(<<203:8,0:2,0:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{rlc, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,1:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{rrc, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,2:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{rl, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,3:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{rr, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,4:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{sla, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,5:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{sra, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,6:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{sll, {r8, F_m_r}}, Rest};
decode_5(<<203:8,0:2,7:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{srl, {r8, F_m_r}}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,0:3,6:3,Rest/binary>>) ->
    {{rlc, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,1:3,6:3,Rest/binary>>) ->
    {{rrc, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,2:3,6:3,Rest/binary>>) ->
    {{rl, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,3:3,6:3,Rest/binary>>) ->
    {{rr, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,4:3,6:3,Rest/binary>>) ->
    {{sla, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,5:3,6:3,Rest/binary>>) ->
    {{sra, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,6:3,6:3,Rest/binary>>) ->
    {{sll, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,0:2,7:3,6:3,Rest/binary>>) ->
    {{srl, [{xy, F_y}, {d, F_d}]}, Rest};
decode_5(<<237:8,111:8,Rest/binary>>) ->
    {{rld, []}, Rest};
decode_5(<<237:8,103:8,Rest/binary>>) ->
    {{rrd, []}, Rest};
decode_5(<<203:8,1:2,F_n:3,6:3,Rest/binary>>) ->
    {{bit, [{n, F_n}, {r8, 6}]}, Rest};
decode_5(<<203:8,1:2,F_n:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{bit, [{n, F_n}, {r8, F_m_r}]}, Rest};
decode_5(Bin) ->
    decode_6(Bin).
decode_6(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,1:2,F_n:3,6:3,Rest/binary>>) ->
    {{bit, [{n, F_n}, {xy, F_y}, {d, F_d}]}, Rest};
decode_6(<<203:8,2:2,F_n:3,6:3,Rest/binary>>) ->
    {{res, [{n, F_n}, {r8, 6}]}, Rest};
decode_6(<<203:8,3:2,F_n:3,6:3,Rest/binary>>) ->
    {{set, [{n, F_n}, {r8, 6}]}, Rest};
decode_6(<<203:8,2:2,F_n:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{res, [{n, F_n}, {r8, F_m_r}]}, Rest};
decode_6(<<203:8,3:2,F_n:3,F_m_r:3,Rest/binary>>)
    when F_m_r =/= 6, not (F_m_r =:= 6) ->
    {{set, [{n, F_n}, {r8, F_m_r}]}, Rest};
decode_6(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,2:2,F_n:3,6:3,Rest/binary>>) ->
    {{res, [{n, F_n}, {xy, F_y}, {d, F_d}]}, Rest};
decode_6(<<3:2,F_y:1,29:5,203:8,F_d:8/signed,3:2,F_n:3,6:3,Rest/binary>>) ->
    {{set, [{n, F_n}, {xy, F_y}, {d, F_d}]}, Rest};
decode_6(<<195:8,F_m_nn:16/little,Rest/binary>>) ->
    {{jp, {imm16, F_m_nn}}, Rest};
decode_6(<<3:2,F_cc:3,2:3,F_m_nn:16/little,Rest/binary>>) ->
    {{jp, [{cc, F_cc}, {imm16, F_m_nn}]}, Rest};
decode_6(<<24:8,F_m_d:8/signed,Rest/binary>>) ->
    {{jr, {rel8, F_m_d}}, Rest};
decode_6(<<1:3,F_cc:2,0:3,F_m_d:8/signed,Rest/binary>>) ->
    {{jr, [{cc, F_cc}, {rel8, F_m_d}]}, Rest};
decode_6(<<233:8,Rest/binary>>) ->
    {{jp, '(hl)'}, Rest};
decode_6(<<3:2,F_y:1,29:5,233:8,Rest/binary>>) ->
    {{jp, {xy, F_y}}, Rest};
decode_6(<<16:8,F_m_d:8/signed,Rest/binary>>) ->
    {{djnz, {rel8, F_m_d}}, Rest};
decode_6(<<205:8,F_m_nn:16/little,Rest/binary>>) ->
    {{call, {imm16, F_m_nn}}, Rest};
decode_6(<<3:2,F_cc:3,4:3,F_m_nn:16/little,Rest/binary>>) ->
    {{call, [{cc, F_cc}, {imm16, F_m_nn}]}, Rest};
decode_6(<<201:8,Rest/binary>>) ->
    {{ret, []}, Rest};
decode_6(<<3:2,F_cc:3,0:3,Rest/binary>>) ->
    {{ret, {cc, F_cc}}, Rest};
decode_6(<<237:8,77:8,Rest/binary>>) ->
    {{reti, []}, Rest};
decode_6(<<237:8,69:8,Rest/binary>>) ->
    {{retn, []}, Rest};
decode_6(<<3:2,F_p:3,7:3,Rest/binary>>) ->
    {{rst, {to, F_p}}, Rest};
decode_6(<<219:8,F_n:8,Rest/binary>>) ->
    {{in, [a, {n, F_n}]}, Rest};
decode_6(<<237:8,1:2,F_r:3,0:3,Rest/binary>>) when F_r =/= 6 ->
    {{in, [{reg8, F_r}, '(c)']}, Rest};
decode_6(<<211:8,F_n:8,Rest/binary>>) ->
    {{out, [{n, F_n}, a]}, Rest};
decode_6(<<237:8,1:2,F_r:3,1:3,Rest/binary>>) when F_r =/= 6 ->
    {{out, ['(c)', {reg8, F_r}]}, Rest};
decode_6(<<237:8,160:8,Rest/binary>>) ->
    {{ldi, []}, Rest};
decode_6(<<237:8,176:8,Rest/binary>>) ->
    {{ldir, []}, Rest};
decode_6(<<237:8,168:8,Rest/binary>>) ->
    {{ldd, []}, Rest};
decode_6(<<237:8,184:8,Rest/binary>>) ->
    {{lddr, []}, Rest};
decode_6(<<237:8,161:8,Rest/binary>>) ->
    {{cpi, []}, Rest};
decode_6(Bin) ->
    decode_7(Bin).
decode_7(<<237:8,177:8,Rest/binary>>) ->
    {{cpir, []}, Rest};
decode_7(<<237:8,169:8,Rest/binary>>) ->
    {{cpd, []}, Rest};
decode_7(<<237:8,185:8,Rest/binary>>) ->
    {{cpdr, []}, Rest};
decode_7(<<237:8,162:8,Rest/binary>>) ->
    {{ini, []}, Rest};
decode_7(<<237:8,178:8,Rest/binary>>) ->
    {{inir, []}, Rest};
decode_7(<<237:8,170:8,Rest/binary>>) ->
    {{ind, []}, Rest};
decode_7(<<237:8,186:8,Rest/binary>>) ->
    {{indr, []}, Rest};
decode_7(<<237:8,163:8,Rest/binary>>) ->
    {{outi, []}, Rest};
decode_7(<<237:8,179:8,Rest/binary>>) ->
    {{otir, []}, Rest};
decode_7(<<237:8,171:8,Rest/binary>>) ->
    {{outd, []}, Rest};
decode_7(<<237:8,187:8,Rest/binary>>) ->
    {{otdr, []}, Rest};
decode_7(Bin) ->
    {error, {unknown_opcode, Bin}}.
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
    isa_asm:format(Instr, PC,
                   syntax(),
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
                           "reg16" =>
                               [{0, "bc"}, {1, "de"}, {2, "hl"}, {3, "sp"}],
                           "reg16_af" =>
                               [{0, "bc"}, {1, "de"}, {2, "hl"}, {3, "af"}],
                           "reg16_ix" =>
                               [{0, "bc"}, {1, "de"}, {2, "ix"}, {3, "sp"}],
                           "reg16_iy" =>
                               [{0, "bc"}, {1, "de"}, {2, "iy"}, {3, "sp"}],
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
                     word => 16}).
list(_, <<>>) ->
    ok;
list(PC, Bin) ->
    {Text, Rest} =
        case decode(Bin) of
            {error, _} ->
                isa_asm:data(Bin, 1,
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
                                     "reg16" =>
                                         [{0, "bc"},
                                          {1, "de"},
                                          {2, "hl"},
                                          {3, "sp"}],
                                     "reg16_af" =>
                                         [{0, "bc"},
                                          {1, "de"},
                                          {2, "hl"},
                                          {3, "af"}],
                                     "reg16_ix" =>
                                         [{0, "bc"},
                                          {1, "de"},
                                          {2, "ix"},
                                          {3, "sp"}],
                                     "reg16_iy" =>
                                         [{0, "bc"},
                                          {1, "de"},
                                          {2, "iy"},
                                          {3, "sp"}],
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
                               word => 16});
            {Instr, Rest0} ->
                {format(Instr, PC), Rest0}
        end,
    N = byte_size(Bin) - byte_size(Rest),
    Bytes =
        [ 
         io_lib:format("~2.16.0b ", [X]) ||
             <<X>> <= binary:part(Bin, 0, N)
        ],
    io:format("~*.16.0b  ~-*s ~s~n", [4, PC, 12, lists:flatten(Bytes), Text]),
    list(PC + N, Rest).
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
