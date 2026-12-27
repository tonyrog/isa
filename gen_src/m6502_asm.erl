%%% Generated from the m6502 description by isa_asm_generate. Do not edit
-module(m6502_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
string(Text) ->
    isa_asm:string(m6502_asm, Text).
file(File) ->
    isa_asm:file(m6502_asm, File).
info() ->
    #{addrsize => 16,
      endian => little,
      hex => "$",
      names => #{},
      pseudos => [],
      word => 16}.
encode({lda, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<169:8,F_m_v:8>>;
encode({lda, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<165:8,F_m_v:8>>;
encode({lda, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<181:8,F_m_v:8>>;
encode({lda, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<173:8,F_m_v:16/little>>;
encode({lda, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<189:8,F_m_v:16/little>>;
encode({lda, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<185:8,F_m_v:16/little>>;
encode({lda, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<161:8,F_m_v:8>>;
encode({lda, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<177:8,F_m_v:8>>;
encode({ldx, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<162:8,F_m_v:8>>;
encode({ldx, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<166:8,F_m_v:8>>;
encode({ldx, {abs8_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<182:8,F_m_v:8>>;
encode({ldx, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<174:8,F_m_v:16/little>>;
encode({ldx, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<190:8,F_m_v:16/little>>;
encode({ldy, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<160:8,F_m_v:8>>;
encode({ldy, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<164:8,F_m_v:8>>;
encode({ldy, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<180:8,F_m_v:8>>;
encode({ldy, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<172:8,F_m_v:16/little>>;
encode({ldy, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<188:8,F_m_v:16/little>>;
encode({sta, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<133:8,F_m_v:8>>;
encode({sta, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<149:8,F_m_v:8>>;
encode({sta, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<141:8,F_m_v:16/little>>;
encode({sta, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<157:8,F_m_v:16/little>>;
encode({sta, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<153:8,F_m_v:16/little>>;
encode({sta, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<129:8,F_m_v:8>>;
encode({sta, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<145:8,F_m_v:8>>;
encode({stx, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<134:8,F_m_v:8>>;
encode({stx, {abs8_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<150:8,F_m_v:8>>;
encode({stx, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<142:8,F_m_v:16/little>>;
encode({sty, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<132:8,F_m_v:8>>;
encode({sty, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<148:8,F_m_v:8>>;
encode({sty, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<140:8,F_m_v:16/little>>;
encode({tax, []}) ->
    <<170:8>>;
encode({txa, []}) ->
    <<138:8>>;
encode({tay, []}) ->
    <<168:8>>;
encode({tya, []}) ->
    <<152:8>>;
encode({tsx, []}) ->
    <<186:8>>;
encode({txs, []}) ->
    <<154:8>>;
encode({pha, []}) ->
    <<72:8>>;
encode({pla, []}) ->
    <<104:8>>;
encode({php, []}) ->
    <<8:8>>;
encode({plp, []}) ->
    <<40:8>>;
encode({adc, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<105:8,F_m_v:8>>;
encode({adc, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<101:8,F_m_v:8>>;
encode({adc, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<117:8,F_m_v:8>>;
encode({adc, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<109:8,F_m_v:16/little>>;
encode({adc, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<125:8,F_m_v:16/little>>;
encode({adc, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<121:8,F_m_v:16/little>>;
encode({adc, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<97:8,F_m_v:8>>;
encode({adc, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<113:8,F_m_v:8>>;
encode({sbc, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<233:8,F_m_v:8>>;
encode({sbc, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<229:8,F_m_v:8>>;
encode({sbc, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<245:8,F_m_v:8>>;
encode({sbc, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<237:8,F_m_v:16/little>>;
encode({sbc, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<253:8,F_m_v:16/little>>;
encode({sbc, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<249:8,F_m_v:16/little>>;
encode({sbc, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<225:8,F_m_v:8>>;
encode({sbc, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<241:8,F_m_v:8>>;
encode({inx, []}) ->
    <<232:8>>;
encode({iny, []}) ->
    <<200:8>>;
encode({dex, []}) ->
    <<202:8>>;
encode({dey, []}) ->
    <<136:8>>;
encode({inc, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<230:8,F_m_v:8>>;
encode({inc, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<246:8,F_m_v:8>>;
encode({inc, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<238:8,F_m_v:16/little>>;
encode({inc, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<254:8,F_m_v:16/little>>;
encode({dec, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<198:8,F_m_v:8>>;
encode({dec, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<214:8,F_m_v:8>>;
encode({dec, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<206:8,F_m_v:16/little>>;
encode({dec, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<222:8,F_m_v:16/little>>;
encode({'and', {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<41:8,F_m_v:8>>;
encode({'and', {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<37:8,F_m_v:8>>;
encode({'and', {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<53:8,F_m_v:8>>;
encode({'and', {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<45:8,F_m_v:16/little>>;
encode({'and', {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<61:8,F_m_v:16/little>>;
encode({'and', {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<57:8,F_m_v:16/little>>;
encode({'and', {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<33:8,F_m_v:8>>;
encode({'and', {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<49:8,F_m_v:8>>;
encode({ora, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<9:8,F_m_v:8>>;
encode({ora, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<5:8,F_m_v:8>>;
encode({ora, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<21:8,F_m_v:8>>;
encode({ora, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<13:8,F_m_v:16/little>>;
encode({ora, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<29:8,F_m_v:16/little>>;
encode({ora, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<25:8,F_m_v:16/little>>;
encode({ora, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<1:8,F_m_v:8>>;
encode({ora, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<17:8,F_m_v:8>>;
encode({eor, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<73:8,F_m_v:8>>;
encode({eor, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<69:8,F_m_v:8>>;
encode({eor, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<85:8,F_m_v:8>>;
encode({eor, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<77:8,F_m_v:16/little>>;
encode({eor, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<93:8,F_m_v:16/little>>;
encode({eor, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<89:8,F_m_v:16/little>>;
encode({eor, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<65:8,F_m_v:8>>;
encode({eor, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<81:8,F_m_v:8>>;
encode({cmp, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<201:8,F_m_v:8>>;
encode({cmp, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<197:8,F_m_v:8>>;
encode({cmp, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<213:8,F_m_v:8>>;
encode({cmp, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<205:8,F_m_v:16/little>>;
encode({cmp, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<221:8,F_m_v:16/little>>;
encode({cmp, {abs16_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<217:8,F_m_v:16/little>>;
encode({cmp, {ind_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<193:8,F_m_v:8>>;
encode({cmp, {ind_y, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<209:8,F_m_v:8>>;
encode({cpx, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<224:8,F_m_v:8>>;
encode({cpx, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<228:8,F_m_v:8>>;
encode({cpx, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<236:8,F_m_v:16/little>>;
encode({cpy, {immediate, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<192:8,F_m_v:8>>;
encode({cpy, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<196:8,F_m_v:8>>;
encode({cpy, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<204:8,F_m_v:16/little>>;
encode({asl, a}) ->
    <<10:8>>;
encode({asl, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:8,F_m_v:8>>;
encode({asl, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<22:8,F_m_v:8>>;
encode({asl, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<14:8,F_m_v:16/little>>;
encode({asl, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<30:8,F_m_v:16/little>>;
encode({lsr, a}) ->
    <<74:8>>;
encode({lsr, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<70:8,F_m_v:8>>;
encode({lsr, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<86:8,F_m_v:8>>;
encode({lsr, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<78:8,F_m_v:16/little>>;
encode({lsr, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<94:8,F_m_v:16/little>>;
encode({rol, a}) ->
    <<42:8>>;
encode({rol, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<38:8,F_m_v:8>>;
encode({rol, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<54:8,F_m_v:8>>;
encode({rol, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<46:8,F_m_v:16/little>>;
encode({rol, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<62:8,F_m_v:16/little>>;
encode({ror, a}) ->
    <<106:8>>;
encode({ror, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<102:8,F_m_v:8>>;
encode({ror, {abs8_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<118:8,F_m_v:8>>;
encode({ror, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<110:8,F_m_v:16/little>>;
encode({ror, {abs16_x, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<126:8,F_m_v:16/little>>;
encode({bit, {abs8, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<36:8,F_m_v:8>>;
encode({bit, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<44:8,F_m_v:16/little>>;
encode({bpl, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<16:8,F_m_v:8/signed>>;
encode({bmi, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<48:8,F_m_v:8/signed>>;
encode({bvc, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<80:8,F_m_v:8/signed>>;
encode({bvs, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<112:8,F_m_v:8/signed>>;
encode({bcc, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<144:8,F_m_v:8/signed>>;
encode({bcs, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<176:8,F_m_v:8/signed>>;
encode({bne, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<208:8,F_m_v:8/signed>>;
encode({beq, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<240:8,F_m_v:8/signed>>;
encode({jmp, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<76:8,F_m_v:16/little>>;
encode({jmp, {ind16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<108:8,F_m_v:16/little>>;
encode({jsr, {abs16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<32:8,F_m_v:16/little>>;
encode({rts, []}) ->
    <<96:8>>;
encode({rti, []}) ->
    <<64:8>>;
encode({clc, []}) ->
    <<24:8>>;
encode({sec, []}) ->
    <<56:8>>;
encode({cli, []}) ->
    <<88:8>>;
encode({sei, []}) ->
    <<120:8>>;
encode({clv, []}) ->
    <<184:8>>;
encode({cld, []}) ->
    <<216:8>>;
encode({sed, []}) ->
    <<248:8>>;
encode({nop, []}) ->
    <<234:8>>;
encode({brk, []}) ->
    <<0:8>>;
encode(Insn) ->
    error({no_such_instruction, Insn}).
syntax() ->
    [{lda, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {lda, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {lda, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {lda, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {lda, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {lda, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {lda, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {lda, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {ldx, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {ldx, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {ldx, 2, [],
      [{abs8_y, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "y"}]},
     {ldx, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {ldx, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {ldy, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {ldy, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {ldy, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {ldy, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {ldy, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {sta, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {sta, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {sta, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {sta, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {sta, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {sta, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {sta, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {stx, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {stx, 2, [],
      [{abs8_y, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "y"}]},
     {stx, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {sty, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {sty, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {sty, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {tax, 1, [], [], []},
     {txa, 1, [], [], []},
     {tay, 1, [], [], []},
     {tya, 1, [], [], []},
     {tsx, 1, [], [], []},
     {txs, 1, [], [], []},
     {pha, 1, [], [], []},
     {pla, 1, [], [], []},
     {php, 1, [], [], []},
     {plp, 1, [], [], []},
     {adc, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {adc, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {adc, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {adc, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {adc, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {adc, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {adc, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {adc, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {sbc, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {sbc, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {sbc, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {sbc, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {sbc, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {sbc, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {sbc, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {sbc, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {inx, 1, [], [], []},
     {iny, 1, [], [], []},
     {dex, 1, [], [], []},
     {dey, 1, [], [], []},
     {inc, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {inc, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {inc, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {inc, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {dec, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {dec, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {dec, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {dec, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {'and', 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {'and', 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {'and', 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {'and', 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {'and', 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {'and', 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {'and', 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {'and', 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {ora, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {ora, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {ora, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {ora, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {ora, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {ora, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {ora, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {ora, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {eor, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {eor, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {eor, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {eor, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {eor, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {eor, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {eor, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {eor, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {cmp, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {cmp, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {cmp, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {cmp, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {cmp, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {cmp, 3, [],
      [{abs16_y, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "y"}]},
     {cmp, 2, [],
      [{ind_x, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 44, {id, "x"}, 41]},
     {cmp, 2, [],
      [{ind_y, [1]}],
      [40, {arg, {field, 1, 8, unsigned}}, 41, 44, {id, "y"}]},
     {cpx, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {cpx, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {cpx, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {cpy, 2, [], [{immediate, [1]}], [35, {arg, {field, 1, 8, any}}]},
     {cpy, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {cpy, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {asl, 1, [], [a], [{id, "a"}]},
     {asl, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {asl, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {asl, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {asl, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {lsr, 1, [], [a], [{id, "a"}]},
     {lsr, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {lsr, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {lsr, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {lsr, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {rol, 1, [], [a], [{id, "a"}]},
     {rol, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {rol, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {rol, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {rol, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {ror, 1, [], [a], [{id, "a"}]},
     {ror, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {ror, 2, [],
      [{abs8_x, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {ror, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {ror, 3, [],
      [{abs16_x, [1]}],
      [{arg, {field, 1, 16, unsigned}}, 44, {id, "x"}]},
     {bit, 2, [], [{abs8, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {bit, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {bpl, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bmi, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bvc, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bvs, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bcc, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bcs, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bne, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {beq, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {jmp, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {jmp, 3, [], [{ind16, [1]}], [40, {arg, {field, 1, 16, unsigned}}, 41]},
     {jsr, 3, [], [{abs16, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {rts, 1, [], [], []},
     {rti, 1, [], [], []},
     {clc, 1, [], [], []},
     {sec, 1, [], [], []},
     {cli, 1, [], [], []},
     {sei, 1, [], [], []},
     {clv, 1, [], [], []},
     {cld, 1, [], [], []},
     {sed, 1, [], [], []},
     {nop, 1, [], [], []},
     {brk, 1, [], [], []}].
