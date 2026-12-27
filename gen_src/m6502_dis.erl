%%% Generated from the m6502 description by isa_dis_generate. Do not edit
-module(m6502_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
decode(<<169:8,F_m_v:8,Rest/binary>>) ->
    {{lda, {immediate, F_m_v}}, Rest};
decode(<<165:8,F_m_v:8,Rest/binary>>) ->
    {{lda, {abs8, F_m_v}}, Rest};
decode(<<181:8,F_m_v:8,Rest/binary>>) ->
    {{lda, {abs8_x, F_m_v}}, Rest};
decode(<<173:8,F_m_v:16/little,Rest/binary>>) ->
    {{lda, {abs16, F_m_v}}, Rest};
decode(<<189:8,F_m_v:16/little,Rest/binary>>) ->
    {{lda, {abs16_x, F_m_v}}, Rest};
decode(<<185:8,F_m_v:16/little,Rest/binary>>) ->
    {{lda, {abs16_y, F_m_v}}, Rest};
decode(<<161:8,F_m_v:8,Rest/binary>>) ->
    {{lda, {ind_x, F_m_v}}, Rest};
decode(<<177:8,F_m_v:8,Rest/binary>>) ->
    {{lda, {ind_y, F_m_v}}, Rest};
decode(<<162:8,F_m_v:8,Rest/binary>>) ->
    {{ldx, {immediate, F_m_v}}, Rest};
decode(<<166:8,F_m_v:8,Rest/binary>>) ->
    {{ldx, {abs8, F_m_v}}, Rest};
decode(<<182:8,F_m_v:8,Rest/binary>>) ->
    {{ldx, {abs8_y, F_m_v}}, Rest};
decode(<<174:8,F_m_v:16/little,Rest/binary>>) ->
    {{ldx, {abs16, F_m_v}}, Rest};
decode(<<190:8,F_m_v:16/little,Rest/binary>>) ->
    {{ldx, {abs16_y, F_m_v}}, Rest};
decode(<<160:8,F_m_v:8,Rest/binary>>) ->
    {{ldy, {immediate, F_m_v}}, Rest};
decode(<<164:8,F_m_v:8,Rest/binary>>) ->
    {{ldy, {abs8, F_m_v}}, Rest};
decode(<<180:8,F_m_v:8,Rest/binary>>) ->
    {{ldy, {abs8_x, F_m_v}}, Rest};
decode(<<172:8,F_m_v:16/little,Rest/binary>>) ->
    {{ldy, {abs16, F_m_v}}, Rest};
decode(<<188:8,F_m_v:16/little,Rest/binary>>) ->
    {{ldy, {abs16_x, F_m_v}}, Rest};
decode(<<133:8,F_m_v:8,Rest/binary>>) ->
    {{sta, {abs8, F_m_v}}, Rest};
decode(<<149:8,F_m_v:8,Rest/binary>>) ->
    {{sta, {abs8_x, F_m_v}}, Rest};
decode(<<141:8,F_m_v:16/little,Rest/binary>>) ->
    {{sta, {abs16, F_m_v}}, Rest};
decode(<<157:8,F_m_v:16/little,Rest/binary>>) ->
    {{sta, {abs16_x, F_m_v}}, Rest};
decode(<<153:8,F_m_v:16/little,Rest/binary>>) ->
    {{sta, {abs16_y, F_m_v}}, Rest};
decode(<<129:8,F_m_v:8,Rest/binary>>) ->
    {{sta, {ind_x, F_m_v}}, Rest};
decode(<<145:8,F_m_v:8,Rest/binary>>) ->
    {{sta, {ind_y, F_m_v}}, Rest};
decode(<<134:8,F_m_v:8,Rest/binary>>) ->
    {{stx, {abs8, F_m_v}}, Rest};
decode(<<150:8,F_m_v:8,Rest/binary>>) ->
    {{stx, {abs8_y, F_m_v}}, Rest};
decode(<<142:8,F_m_v:16/little,Rest/binary>>) ->
    {{stx, {abs16, F_m_v}}, Rest};
decode(<<132:8,F_m_v:8,Rest/binary>>) ->
    {{sty, {abs8, F_m_v}}, Rest};
decode(<<148:8,F_m_v:8,Rest/binary>>) ->
    {{sty, {abs8_x, F_m_v}}, Rest};
decode(Bin) ->
    decode_2(Bin).
decode_2(<<140:8,F_m_v:16/little,Rest/binary>>) ->
    {{sty, {abs16, F_m_v}}, Rest};
decode_2(<<170:8,Rest/binary>>) ->
    {{tax, []}, Rest};
decode_2(<<138:8,Rest/binary>>) ->
    {{txa, []}, Rest};
decode_2(<<168:8,Rest/binary>>) ->
    {{tay, []}, Rest};
decode_2(<<152:8,Rest/binary>>) ->
    {{tya, []}, Rest};
decode_2(<<186:8,Rest/binary>>) ->
    {{tsx, []}, Rest};
decode_2(<<154:8,Rest/binary>>) ->
    {{txs, []}, Rest};
decode_2(<<72:8,Rest/binary>>) ->
    {{pha, []}, Rest};
decode_2(<<104:8,Rest/binary>>) ->
    {{pla, []}, Rest};
decode_2(<<8:8,Rest/binary>>) ->
    {{php, []}, Rest};
decode_2(<<40:8,Rest/binary>>) ->
    {{plp, []}, Rest};
decode_2(<<105:8,F_m_v:8,Rest/binary>>) ->
    {{adc, {immediate, F_m_v}}, Rest};
decode_2(<<101:8,F_m_v:8,Rest/binary>>) ->
    {{adc, {abs8, F_m_v}}, Rest};
decode_2(<<117:8,F_m_v:8,Rest/binary>>) ->
    {{adc, {abs8_x, F_m_v}}, Rest};
decode_2(<<109:8,F_m_v:16/little,Rest/binary>>) ->
    {{adc, {abs16, F_m_v}}, Rest};
decode_2(<<125:8,F_m_v:16/little,Rest/binary>>) ->
    {{adc, {abs16_x, F_m_v}}, Rest};
decode_2(<<121:8,F_m_v:16/little,Rest/binary>>) ->
    {{adc, {abs16_y, F_m_v}}, Rest};
decode_2(<<97:8,F_m_v:8,Rest/binary>>) ->
    {{adc, {ind_x, F_m_v}}, Rest};
decode_2(<<113:8,F_m_v:8,Rest/binary>>) ->
    {{adc, {ind_y, F_m_v}}, Rest};
decode_2(<<233:8,F_m_v:8,Rest/binary>>) ->
    {{sbc, {immediate, F_m_v}}, Rest};
decode_2(<<229:8,F_m_v:8,Rest/binary>>) ->
    {{sbc, {abs8, F_m_v}}, Rest};
decode_2(<<245:8,F_m_v:8,Rest/binary>>) ->
    {{sbc, {abs8_x, F_m_v}}, Rest};
decode_2(<<237:8,F_m_v:16/little,Rest/binary>>) ->
    {{sbc, {abs16, F_m_v}}, Rest};
decode_2(<<253:8,F_m_v:16/little,Rest/binary>>) ->
    {{sbc, {abs16_x, F_m_v}}, Rest};
decode_2(<<249:8,F_m_v:16/little,Rest/binary>>) ->
    {{sbc, {abs16_y, F_m_v}}, Rest};
decode_2(<<225:8,F_m_v:8,Rest/binary>>) ->
    {{sbc, {ind_x, F_m_v}}, Rest};
decode_2(<<241:8,F_m_v:8,Rest/binary>>) ->
    {{sbc, {ind_y, F_m_v}}, Rest};
decode_2(<<232:8,Rest/binary>>) ->
    {{inx, []}, Rest};
decode_2(<<200:8,Rest/binary>>) ->
    {{iny, []}, Rest};
decode_2(<<202:8,Rest/binary>>) ->
    {{dex, []}, Rest};
decode_2(Bin) ->
    decode_3(Bin).
decode_3(<<136:8,Rest/binary>>) ->
    {{dey, []}, Rest};
decode_3(<<230:8,F_m_v:8,Rest/binary>>) ->
    {{inc, {abs8, F_m_v}}, Rest};
decode_3(<<246:8,F_m_v:8,Rest/binary>>) ->
    {{inc, {abs8_x, F_m_v}}, Rest};
decode_3(<<238:8,F_m_v:16/little,Rest/binary>>) ->
    {{inc, {abs16, F_m_v}}, Rest};
decode_3(<<254:8,F_m_v:16/little,Rest/binary>>) ->
    {{inc, {abs16_x, F_m_v}}, Rest};
decode_3(<<198:8,F_m_v:8,Rest/binary>>) ->
    {{dec, {abs8, F_m_v}}, Rest};
decode_3(<<214:8,F_m_v:8,Rest/binary>>) ->
    {{dec, {abs8_x, F_m_v}}, Rest};
decode_3(<<206:8,F_m_v:16/little,Rest/binary>>) ->
    {{dec, {abs16, F_m_v}}, Rest};
decode_3(<<222:8,F_m_v:16/little,Rest/binary>>) ->
    {{dec, {abs16_x, F_m_v}}, Rest};
decode_3(<<41:8,F_m_v:8,Rest/binary>>) ->
    {{'and', {immediate, F_m_v}}, Rest};
decode_3(<<37:8,F_m_v:8,Rest/binary>>) ->
    {{'and', {abs8, F_m_v}}, Rest};
decode_3(<<53:8,F_m_v:8,Rest/binary>>) ->
    {{'and', {abs8_x, F_m_v}}, Rest};
decode_3(<<45:8,F_m_v:16/little,Rest/binary>>) ->
    {{'and', {abs16, F_m_v}}, Rest};
decode_3(<<61:8,F_m_v:16/little,Rest/binary>>) ->
    {{'and', {abs16_x, F_m_v}}, Rest};
decode_3(<<57:8,F_m_v:16/little,Rest/binary>>) ->
    {{'and', {abs16_y, F_m_v}}, Rest};
decode_3(<<33:8,F_m_v:8,Rest/binary>>) ->
    {{'and', {ind_x, F_m_v}}, Rest};
decode_3(<<49:8,F_m_v:8,Rest/binary>>) ->
    {{'and', {ind_y, F_m_v}}, Rest};
decode_3(<<9:8,F_m_v:8,Rest/binary>>) ->
    {{ora, {immediate, F_m_v}}, Rest};
decode_3(<<5:8,F_m_v:8,Rest/binary>>) ->
    {{ora, {abs8, F_m_v}}, Rest};
decode_3(<<21:8,F_m_v:8,Rest/binary>>) ->
    {{ora, {abs8_x, F_m_v}}, Rest};
decode_3(<<13:8,F_m_v:16/little,Rest/binary>>) ->
    {{ora, {abs16, F_m_v}}, Rest};
decode_3(<<29:8,F_m_v:16/little,Rest/binary>>) ->
    {{ora, {abs16_x, F_m_v}}, Rest};
decode_3(<<25:8,F_m_v:16/little,Rest/binary>>) ->
    {{ora, {abs16_y, F_m_v}}, Rest};
decode_3(<<1:8,F_m_v:8,Rest/binary>>) ->
    {{ora, {ind_x, F_m_v}}, Rest};
decode_3(<<17:8,F_m_v:8,Rest/binary>>) ->
    {{ora, {ind_y, F_m_v}}, Rest};
decode_3(<<73:8,F_m_v:8,Rest/binary>>) ->
    {{eor, {immediate, F_m_v}}, Rest};
decode_3(<<69:8,F_m_v:8,Rest/binary>>) ->
    {{eor, {abs8, F_m_v}}, Rest};
decode_3(<<85:8,F_m_v:8,Rest/binary>>) ->
    {{eor, {abs8_x, F_m_v}}, Rest};
decode_3(<<77:8,F_m_v:16/little,Rest/binary>>) ->
    {{eor, {abs16, F_m_v}}, Rest};
decode_3(<<93:8,F_m_v:16/little,Rest/binary>>) ->
    {{eor, {abs16_x, F_m_v}}, Rest};
decode_3(Bin) ->
    decode_4(Bin).
decode_4(<<89:8,F_m_v:16/little,Rest/binary>>) ->
    {{eor, {abs16_y, F_m_v}}, Rest};
decode_4(<<65:8,F_m_v:8,Rest/binary>>) ->
    {{eor, {ind_x, F_m_v}}, Rest};
decode_4(<<81:8,F_m_v:8,Rest/binary>>) ->
    {{eor, {ind_y, F_m_v}}, Rest};
decode_4(<<201:8,F_m_v:8,Rest/binary>>) ->
    {{cmp, {immediate, F_m_v}}, Rest};
decode_4(<<197:8,F_m_v:8,Rest/binary>>) ->
    {{cmp, {abs8, F_m_v}}, Rest};
decode_4(<<213:8,F_m_v:8,Rest/binary>>) ->
    {{cmp, {abs8_x, F_m_v}}, Rest};
decode_4(<<205:8,F_m_v:16/little,Rest/binary>>) ->
    {{cmp, {abs16, F_m_v}}, Rest};
decode_4(<<221:8,F_m_v:16/little,Rest/binary>>) ->
    {{cmp, {abs16_x, F_m_v}}, Rest};
decode_4(<<217:8,F_m_v:16/little,Rest/binary>>) ->
    {{cmp, {abs16_y, F_m_v}}, Rest};
decode_4(<<193:8,F_m_v:8,Rest/binary>>) ->
    {{cmp, {ind_x, F_m_v}}, Rest};
decode_4(<<209:8,F_m_v:8,Rest/binary>>) ->
    {{cmp, {ind_y, F_m_v}}, Rest};
decode_4(<<224:8,F_m_v:8,Rest/binary>>) ->
    {{cpx, {immediate, F_m_v}}, Rest};
decode_4(<<228:8,F_m_v:8,Rest/binary>>) ->
    {{cpx, {abs8, F_m_v}}, Rest};
decode_4(<<236:8,F_m_v:16/little,Rest/binary>>) ->
    {{cpx, {abs16, F_m_v}}, Rest};
decode_4(<<192:8,F_m_v:8,Rest/binary>>) ->
    {{cpy, {immediate, F_m_v}}, Rest};
decode_4(<<196:8,F_m_v:8,Rest/binary>>) ->
    {{cpy, {abs8, F_m_v}}, Rest};
decode_4(<<204:8,F_m_v:16/little,Rest/binary>>) ->
    {{cpy, {abs16, F_m_v}}, Rest};
decode_4(<<10:8,Rest/binary>>) ->
    {{asl, a}, Rest};
decode_4(<<6:8,F_m_v:8,Rest/binary>>) ->
    {{asl, {abs8, F_m_v}}, Rest};
decode_4(<<22:8,F_m_v:8,Rest/binary>>) ->
    {{asl, {abs8_x, F_m_v}}, Rest};
decode_4(<<14:8,F_m_v:16/little,Rest/binary>>) ->
    {{asl, {abs16, F_m_v}}, Rest};
decode_4(<<30:8,F_m_v:16/little,Rest/binary>>) ->
    {{asl, {abs16_x, F_m_v}}, Rest};
decode_4(<<74:8,Rest/binary>>) ->
    {{lsr, a}, Rest};
decode_4(<<70:8,F_m_v:8,Rest/binary>>) ->
    {{lsr, {abs8, F_m_v}}, Rest};
decode_4(<<86:8,F_m_v:8,Rest/binary>>) ->
    {{lsr, {abs8_x, F_m_v}}, Rest};
decode_4(<<78:8,F_m_v:16/little,Rest/binary>>) ->
    {{lsr, {abs16, F_m_v}}, Rest};
decode_4(<<94:8,F_m_v:16/little,Rest/binary>>) ->
    {{lsr, {abs16_x, F_m_v}}, Rest};
decode_4(<<42:8,Rest/binary>>) ->
    {{rol, a}, Rest};
decode_4(<<38:8,F_m_v:8,Rest/binary>>) ->
    {{rol, {abs8, F_m_v}}, Rest};
decode_4(<<54:8,F_m_v:8,Rest/binary>>) ->
    {{rol, {abs8_x, F_m_v}}, Rest};
decode_4(Bin) ->
    decode_5(Bin).
decode_5(<<46:8,F_m_v:16/little,Rest/binary>>) ->
    {{rol, {abs16, F_m_v}}, Rest};
decode_5(<<62:8,F_m_v:16/little,Rest/binary>>) ->
    {{rol, {abs16_x, F_m_v}}, Rest};
decode_5(<<106:8,Rest/binary>>) ->
    {{ror, a}, Rest};
decode_5(<<102:8,F_m_v:8,Rest/binary>>) ->
    {{ror, {abs8, F_m_v}}, Rest};
decode_5(<<118:8,F_m_v:8,Rest/binary>>) ->
    {{ror, {abs8_x, F_m_v}}, Rest};
decode_5(<<110:8,F_m_v:16/little,Rest/binary>>) ->
    {{ror, {abs16, F_m_v}}, Rest};
decode_5(<<126:8,F_m_v:16/little,Rest/binary>>) ->
    {{ror, {abs16_x, F_m_v}}, Rest};
decode_5(<<36:8,F_m_v:8,Rest/binary>>) ->
    {{bit, {abs8, F_m_v}}, Rest};
decode_5(<<44:8,F_m_v:16/little,Rest/binary>>) ->
    {{bit, {abs16, F_m_v}}, Rest};
decode_5(<<16:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bpl, {rel8, F_m_v}}, Rest};
decode_5(<<48:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bmi, {rel8, F_m_v}}, Rest};
decode_5(<<80:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bvc, {rel8, F_m_v}}, Rest};
decode_5(<<112:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bvs, {rel8, F_m_v}}, Rest};
decode_5(<<144:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bcc, {rel8, F_m_v}}, Rest};
decode_5(<<176:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bcs, {rel8, F_m_v}}, Rest};
decode_5(<<208:8,F_m_v:8/signed,Rest/binary>>) ->
    {{bne, {rel8, F_m_v}}, Rest};
decode_5(<<240:8,F_m_v:8/signed,Rest/binary>>) ->
    {{beq, {rel8, F_m_v}}, Rest};
decode_5(<<76:8,F_m_v:16/little,Rest/binary>>) ->
    {{jmp, {abs16, F_m_v}}, Rest};
decode_5(<<108:8,F_m_v:16/little,Rest/binary>>) ->
    {{jmp, {ind16, F_m_v}}, Rest};
decode_5(<<32:8,F_m_v:16/little,Rest/binary>>) ->
    {{jsr, {abs16, F_m_v}}, Rest};
decode_5(<<96:8,Rest/binary>>) ->
    {{rts, []}, Rest};
decode_5(<<64:8,Rest/binary>>) ->
    {{rti, []}, Rest};
decode_5(<<24:8,Rest/binary>>) ->
    {{clc, []}, Rest};
decode_5(<<56:8,Rest/binary>>) ->
    {{sec, []}, Rest};
decode_5(<<88:8,Rest/binary>>) ->
    {{cli, []}, Rest};
decode_5(<<120:8,Rest/binary>>) ->
    {{sei, []}, Rest};
decode_5(<<184:8,Rest/binary>>) ->
    {{clv, []}, Rest};
decode_5(<<216:8,Rest/binary>>) ->
    {{cld, []}, Rest};
decode_5(<<248:8,Rest/binary>>) ->
    {{sed, []}, Rest};
decode_5(<<234:8,Rest/binary>>) ->
    {{nop, []}, Rest};
decode_5(Bin) ->
    decode_6(Bin).
decode_6(<<0:8,Rest/binary>>) ->
    {{brk, []}, Rest};
decode_6(Bin) ->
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
                     names => #{},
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
                               names => #{},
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
    io:format("~*.16.0b  ~-*s ~s~n", [4, PC, 9, lists:flatten(Bytes), Text]),
    list(PC + N, Rest).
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
