%%% Generated from the m6800 description by isa_dis_generate. Do not edit
-module(m6800_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
decode(<<1:1,F_r:1,0:2,0:4,F_m_v:8,Rest/binary>>) ->
    {{sub, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,1:4,F_m_v:8,Rest/binary>>) ->
    {{cmp, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,2:4,F_m_v:8,Rest/binary>>) ->
    {{sbc, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,4:4,F_m_v:8,Rest/binary>>) ->
    {{'and', [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,5:4,F_m_v:8,Rest/binary>>) ->
    {{bit, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,6:4,F_m_v:8,Rest/binary>>) ->
    {{lda, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,8:4,F_m_v:8,Rest/binary>>) ->
    {{eor, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,9:4,F_m_v:8,Rest/binary>>) ->
    {{adc, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,10:4,F_m_v:8,Rest/binary>>) ->
    {{ora, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,0:2,11:4,F_m_v:8,Rest/binary>>) ->
    {{add, [{r, F_r}, {imm8, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,0:4,F_m_v:8,Rest/binary>>) ->
    {{sub, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,1:4,F_m_v:8,Rest/binary>>) ->
    {{cmp, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,2:4,F_m_v:8,Rest/binary>>) ->
    {{sbc, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,4:4,F_m_v:8,Rest/binary>>) ->
    {{'and', [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,5:4,F_m_v:8,Rest/binary>>) ->
    {{bit, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,6:4,F_m_v:8,Rest/binary>>) ->
    {{lda, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,8:4,F_m_v:8,Rest/binary>>) ->
    {{eor, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,9:4,F_m_v:8,Rest/binary>>) ->
    {{adc, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,10:4,F_m_v:8,Rest/binary>>) ->
    {{ora, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,1:2,11:4,F_m_v:8,Rest/binary>>) ->
    {{add, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,0:4,F_m_v:8,Rest/binary>>) ->
    {{sub, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,1:4,F_m_v:8,Rest/binary>>) ->
    {{cmp, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,2:4,F_m_v:8,Rest/binary>>) ->
    {{sbc, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,4:4,F_m_v:8,Rest/binary>>) ->
    {{'and', [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,5:4,F_m_v:8,Rest/binary>>) ->
    {{bit, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,6:4,F_m_v:8,Rest/binary>>) ->
    {{lda, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,8:4,F_m_v:8,Rest/binary>>) ->
    {{eor, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,9:4,F_m_v:8,Rest/binary>>) ->
    {{adc, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,10:4,F_m_v:8,Rest/binary>>) ->
    {{ora, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(<<1:1,F_r:1,2:2,11:4,F_m_v:8,Rest/binary>>) ->
    {{add, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode(Bin) ->
    decode_2(Bin).
decode_2(<<1:1,F_r:1,3:2,0:4,F_m_v:16,Rest/binary>>) ->
    {{sub, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,1:4,F_m_v:16,Rest/binary>>) ->
    {{cmp, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,2:4,F_m_v:16,Rest/binary>>) ->
    {{sbc, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,4:4,F_m_v:16,Rest/binary>>) ->
    {{'and', [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,5:4,F_m_v:16,Rest/binary>>) ->
    {{bit, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,6:4,F_m_v:16,Rest/binary>>) ->
    {{lda, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,8:4,F_m_v:16,Rest/binary>>) ->
    {{eor, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,9:4,F_m_v:16,Rest/binary>>) ->
    {{adc, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,10:4,F_m_v:16,Rest/binary>>) ->
    {{ora, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,3:2,11:4,F_m_v:16,Rest/binary>>) ->
    {{add, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,23:6,F_m_v:8,Rest/binary>>) ->
    {{sta, [{r, F_r}, {dir, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,39:6,F_m_v:8,Rest/binary>>) ->
    {{sta, [{r, F_r}, {idx, F_m_v}]}, Rest};
decode_2(<<1:1,F_r:1,55:6,F_m_v:16,Rest/binary>>) ->
    {{sta, [{r, F_r}, {ext, F_m_v}]}, Rest};
decode_2(<<2:3,F_r:1,0:4,Rest/binary>>) ->
    {{neg, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,3:4,Rest/binary>>) ->
    {{com, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,4:4,Rest/binary>>) ->
    {{lsr, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,6:4,Rest/binary>>) ->
    {{ror, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,7:4,Rest/binary>>) ->
    {{asr, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,8:4,Rest/binary>>) ->
    {{asl, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,9:4,Rest/binary>>) ->
    {{rol, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,10:4,Rest/binary>>) ->
    {{dec, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,12:4,Rest/binary>>) ->
    {{inc, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,13:4,Rest/binary>>) ->
    {{tst, {r, F_r}}, Rest};
decode_2(<<2:3,F_r:1,15:4,Rest/binary>>) ->
    {{clr, {r, F_r}}, Rest};
decode_2(<<6:4,0:4,F_m_v:8,Rest/binary>>) ->
    {{neg, {idx, F_m_v}}, Rest};
decode_2(<<6:4,3:4,F_m_v:8,Rest/binary>>) ->
    {{com, {idx, F_m_v}}, Rest};
decode_2(<<6:4,4:4,F_m_v:8,Rest/binary>>) ->
    {{lsr, {idx, F_m_v}}, Rest};
decode_2(<<6:4,6:4,F_m_v:8,Rest/binary>>) ->
    {{ror, {idx, F_m_v}}, Rest};
decode_2(<<6:4,7:4,F_m_v:8,Rest/binary>>) ->
    {{asr, {idx, F_m_v}}, Rest};
decode_2(<<6:4,8:4,F_m_v:8,Rest/binary>>) ->
    {{asl, {idx, F_m_v}}, Rest};
decode_2(Bin) ->
    decode_3(Bin).
decode_3(<<6:4,9:4,F_m_v:8,Rest/binary>>) ->
    {{rol, {idx, F_m_v}}, Rest};
decode_3(<<6:4,10:4,F_m_v:8,Rest/binary>>) ->
    {{dec, {idx, F_m_v}}, Rest};
decode_3(<<6:4,12:4,F_m_v:8,Rest/binary>>) ->
    {{inc, {idx, F_m_v}}, Rest};
decode_3(<<6:4,13:4,F_m_v:8,Rest/binary>>) ->
    {{tst, {idx, F_m_v}}, Rest};
decode_3(<<6:4,15:4,F_m_v:8,Rest/binary>>) ->
    {{clr, {idx, F_m_v}}, Rest};
decode_3(<<7:4,0:4,F_m_v:16,Rest/binary>>) ->
    {{neg, {ext, F_m_v}}, Rest};
decode_3(<<7:4,3:4,F_m_v:16,Rest/binary>>) ->
    {{com, {ext, F_m_v}}, Rest};
decode_3(<<7:4,4:4,F_m_v:16,Rest/binary>>) ->
    {{lsr, {ext, F_m_v}}, Rest};
decode_3(<<7:4,6:4,F_m_v:16,Rest/binary>>) ->
    {{ror, {ext, F_m_v}}, Rest};
decode_3(<<7:4,7:4,F_m_v:16,Rest/binary>>) ->
    {{asr, {ext, F_m_v}}, Rest};
decode_3(<<7:4,8:4,F_m_v:16,Rest/binary>>) ->
    {{asl, {ext, F_m_v}}, Rest};
decode_3(<<7:4,9:4,F_m_v:16,Rest/binary>>) ->
    {{rol, {ext, F_m_v}}, Rest};
decode_3(<<7:4,10:4,F_m_v:16,Rest/binary>>) ->
    {{dec, {ext, F_m_v}}, Rest};
decode_3(<<7:4,12:4,F_m_v:16,Rest/binary>>) ->
    {{inc, {ext, F_m_v}}, Rest};
decode_3(<<7:4,13:4,F_m_v:16,Rest/binary>>) ->
    {{tst, {ext, F_m_v}}, Rest};
decode_3(<<7:4,15:4,F_m_v:16,Rest/binary>>) ->
    {{clr, {ext, F_m_v}}, Rest};
decode_3(<<54:8,Rest/binary>>) ->
    {{psha, []}, Rest};
decode_3(<<55:8,Rest/binary>>) ->
    {{pshb, []}, Rest};
decode_3(<<50:8,Rest/binary>>) ->
    {{pula, []}, Rest};
decode_3(<<51:8,Rest/binary>>) ->
    {{pulb, []}, Rest};
decode_3(<<16:8,Rest/binary>>) ->
    {{sba, []}, Rest};
decode_3(<<17:8,Rest/binary>>) ->
    {{cba, []}, Rest};
decode_3(<<22:8,Rest/binary>>) ->
    {{tab, []}, Rest};
decode_3(<<23:8,Rest/binary>>) ->
    {{tba, []}, Rest};
decode_3(<<27:8,Rest/binary>>) ->
    {{aba, []}, Rest};
decode_3(<<25:8,Rest/binary>>) ->
    {{daa, []}, Rest};
decode_3(<<140:8,F_m_v:16,Rest/binary>>) ->
    {{cpx, {imm16, F_m_v}}, Rest};
decode_3(<<156:8,F_m_v:8,Rest/binary>>) ->
    {{cpx, {dir, F_m_v}}, Rest};
decode_3(<<172:8,F_m_v:8,Rest/binary>>) ->
    {{cpx, {idx, F_m_v}}, Rest};
decode_3(<<188:8,F_m_v:16,Rest/binary>>) ->
    {{cpx, {ext, F_m_v}}, Rest};
decode_3(Bin) ->
    decode_4(Bin).
decode_4(<<142:8,F_m_v:16,Rest/binary>>) ->
    {{lds, {imm16, F_m_v}}, Rest};
decode_4(<<158:8,F_m_v:8,Rest/binary>>) ->
    {{lds, {dir, F_m_v}}, Rest};
decode_4(<<174:8,F_m_v:8,Rest/binary>>) ->
    {{lds, {idx, F_m_v}}, Rest};
decode_4(<<190:8,F_m_v:16,Rest/binary>>) ->
    {{lds, {ext, F_m_v}}, Rest};
decode_4(<<206:8,F_m_v:16,Rest/binary>>) ->
    {{ldx, {imm16, F_m_v}}, Rest};
decode_4(<<222:8,F_m_v:8,Rest/binary>>) ->
    {{ldx, {dir, F_m_v}}, Rest};
decode_4(<<238:8,F_m_v:8,Rest/binary>>) ->
    {{ldx, {idx, F_m_v}}, Rest};
decode_4(<<254:8,F_m_v:16,Rest/binary>>) ->
    {{ldx, {ext, F_m_v}}, Rest};
decode_4(<<159:8,F_m_v:8,Rest/binary>>) ->
    {{sts, {dir, F_m_v}}, Rest};
decode_4(<<175:8,F_m_v:8,Rest/binary>>) ->
    {{sts, {idx, F_m_v}}, Rest};
decode_4(<<191:8,F_m_v:16,Rest/binary>>) ->
    {{sts, {ext, F_m_v}}, Rest};
decode_4(<<223:8,F_m_v:8,Rest/binary>>) ->
    {{stx, {dir, F_m_v}}, Rest};
decode_4(<<239:8,F_m_v:8,Rest/binary>>) ->
    {{stx, {idx, F_m_v}}, Rest};
decode_4(<<255:8,F_m_v:16,Rest/binary>>) ->
    {{stx, {ext, F_m_v}}, Rest};
decode_4(<<8:8,Rest/binary>>) ->
    {{inx, []}, Rest};
decode_4(<<9:8,Rest/binary>>) ->
    {{dex, []}, Rest};
decode_4(<<49:8,Rest/binary>>) ->
    {{ins, []}, Rest};
decode_4(<<52:8,Rest/binary>>) ->
    {{des, []}, Rest};
decode_4(<<48:8,Rest/binary>>) ->
    {{tsx, []}, Rest};
decode_4(<<53:8,Rest/binary>>) ->
    {{txs, []}, Rest};
decode_4(<<6:8,Rest/binary>>) ->
    {{tap, []}, Rest};
decode_4(<<7:8,Rest/binary>>) ->
    {{tpa, []}, Rest};
decode_4(<<10:8,Rest/binary>>) ->
    {{clv, []}, Rest};
decode_4(<<11:8,Rest/binary>>) ->
    {{sev, []}, Rest};
decode_4(<<12:8,Rest/binary>>) ->
    {{clc, []}, Rest};
decode_4(<<13:8,Rest/binary>>) ->
    {{sec, []}, Rest};
decode_4(<<14:8,Rest/binary>>) ->
    {{cli, []}, Rest};
decode_4(<<15:8,Rest/binary>>) ->
    {{sei, []}, Rest};
decode_4(<<2:4,0:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bra, {rel8, F_m_v}}, Rest};
decode_4(<<2:4,2:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bhi, {rel8, F_m_v}}, Rest};
decode_4(Bin) ->
    decode_5(Bin).
decode_5(<<2:4,3:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bls, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,4:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bcc, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,5:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bcs, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,6:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bne, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,7:4,F_m_v:8/signed,Rest/binary>>) ->
    {{beq, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,8:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bvc, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,9:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bvs, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,10:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bpl, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,11:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bmi, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,12:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bge, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,13:4,F_m_v:8/signed,Rest/binary>>) ->
    {{blt, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,14:4,F_m_v:8/signed,Rest/binary>>) ->
    {{bgt, {rel8, F_m_v}}, Rest};
decode_5(<<2:4,15:4,F_m_v:8/signed,Rest/binary>>) ->
    {{ble, {rel8, F_m_v}}, Rest};
decode_5(<<110:8,F_m_v:8,Rest/binary>>) ->
    {{jmp, {idx, F_m_v}}, Rest};
decode_5(<<126:8,F_m_v:16,Rest/binary>>) ->
    {{jmp, {ext, F_m_v}}, Rest};
decode_5(<<141:8,F_m_v:8/signed,Rest/binary>>) ->
    {{'bsr', {rel8, F_m_v}}, Rest};
decode_5(<<173:8,F_m_v:8,Rest/binary>>) ->
    {{jsr, {idx, F_m_v}}, Rest};
decode_5(<<189:8,F_m_v:16,Rest/binary>>) ->
    {{jsr, {ext, F_m_v}}, Rest};
decode_5(<<57:8,Rest/binary>>) ->
    {{rts, []}, Rest};
decode_5(<<59:8,Rest/binary>>) ->
    {{rti, []}, Rest};
decode_5(<<63:8,Rest/binary>>) ->
    {{swi, []}, Rest};
decode_5(<<62:8,Rest/binary>>) ->
    {{wai, []}, Rest};
decode_5(<<1:8,Rest/binary>>) ->
    {{nop, []}, Rest};
decode_5(Bin) ->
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
                     endian => big,
                     hex => "$",
                     names => #{"acc" => [{0, "a"}, {1, "b"}]},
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
                               endian => big,
                               hex => "$",
                               names => #{"acc" => [{0, "a"}, {1, "b"}]},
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
    [{sub, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {cmp, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {sbc, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {'and', 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {bit, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {lda, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {eor, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {adc, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {ora, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {add, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {imm8, [2]}],
      [35, {arg, {field, 2, 8, any}}]},
     {sub, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {cmp, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {sbc, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {'and', 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {bit, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {lda, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {eor, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {adc, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {ora, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {add, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {sub, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {cmp, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {sbc, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {'and', 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {bit, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {lda, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {eor, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {adc, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {ora, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {add, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {sub, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {cmp, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {sbc, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {'and', 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {bit, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {lda, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {eor, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {adc, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {ora, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {add, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {sta, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {dir, [2]}],
      [{arg, {field, 2, 8, unsigned}}]},
     {sta, 2,
      [{1, {table, "acc"}}],
      [{r, [1]}, {idx, [2]}],
      [{arg, {field, 2, 8, unsigned}}, 44, {id, "x"}]},
     {sta, 3,
      [{1, {table, "acc"}}],
      [{r, [1]}, {ext, [2]}],
      [{arg, {field, 2, 16, unsigned}}]},
     {neg, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {com, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {lsr, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {ror, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {asr, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {asl, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {rol, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {dec, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {inc, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {tst, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {clr, 1, [{1, {table, "acc"}}], [{r, [1]}], []},
     {neg, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {com, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {lsr, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {ror, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {asr, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {asl, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {rol, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {dec, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {inc, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {tst, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {clr, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {neg, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {com, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {lsr, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {ror, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {asr, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {asl, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {rol, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {dec, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {inc, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {tst, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {clr, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {psha, 1, [], [], []},
     {pshb, 1, [], [], []},
     {pula, 1, [], [], []},
     {pulb, 1, [], [], []},
     {sba, 1, [], [], []},
     {cba, 1, [], [], []},
     {tab, 1, [], [], []},
     {tba, 1, [], [], []},
     {aba, 1, [], [], []},
     {daa, 1, [], [], []},
     {cpx, 3, [], [{imm16, [1]}], [35, {arg, {field, 1, 16, any}}]},
     {cpx, 2, [], [{dir, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {cpx, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {cpx, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {lds, 3, [], [{imm16, [1]}], [35, {arg, {field, 1, 16, any}}]},
     {lds, 2, [], [{dir, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {lds, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {lds, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {ldx, 3, [], [{imm16, [1]}], [35, {arg, {field, 1, 16, any}}]},
     {ldx, 2, [], [{dir, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {ldx, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {ldx, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {sts, 2, [], [{dir, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {sts, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {sts, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {stx, 2, [], [{dir, [1]}], [{arg, {field, 1, 8, unsigned}}]},
     {stx, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {stx, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {inx, 1, [], [], []},
     {dex, 1, [], [], []},
     {ins, 1, [], [], []},
     {des, 1, [], [], []},
     {tsx, 1, [], [], []},
     {txs, 1, [], [], []},
     {tap, 1, [], [], []},
     {tpa, 1, [], [], []},
     {clv, 1, [], [], []},
     {sev, 1, [], [], []},
     {clc, 1, [], [], []},
     {sec, 1, [], [], []},
     {cli, 1, [], [], []},
     {sei, 1, [], [], []},
     {bra, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bhi, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bls, 2, [],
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
     {bge, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {blt, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {bgt, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {ble, 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {jmp, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {jmp, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {'bsr', 2, [],
      [{rel8, [1]}],
      [{arg,
        {calc,
         {address, 16},
         [{[], 1, 2, 1, [{1, 0, 7, 1}, {1, 7, 1, -128}]}],
         [{1, 8}]}}]},
     {jsr, 2, [],
      [{idx, [1]}],
      [{arg, {field, 1, 8, unsigned}}, 44, {id, "x"}]},
     {jsr, 3, [], [{ext, [1]}], [{arg, {field, 1, 16, unsigned}}]},
     {rts, 1, [], [], []},
     {rti, 1, [], [], []},
     {swi, 1, [], [], []},
     {wai, 1, [], [], []},
     {nop, 1, [], [], []}].
