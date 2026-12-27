%%% Generated from the m6800 description by isa_asm_generate. Do not edit
-module(m6800_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
string(Text) ->
    isa_asm:string(m6800_asm, Text).
file(File) ->
    isa_asm:file(m6800_asm, File).
info() ->
    #{addrsize => 16,
      endian => big,
      hex => "$",
      names => #{"acc" => [{0, "a"}, {1, "b"}]},
      pseudos => [],
      word => 16}.
encode({sub, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,0:4,F_m_v:8>>;
encode({cmp, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,1:4,F_m_v:8>>;
encode({sbc, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,2:4,F_m_v:8>>;
encode({'and', [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,4:4,F_m_v:8>>;
encode({bit, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,5:4,F_m_v:8>>;
encode({lda, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,6:4,F_m_v:8>>;
encode({eor, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,8:4,F_m_v:8>>;
encode({adc, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,9:4,F_m_v:8>>;
encode({ora, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,10:4,F_m_v:8>>;
encode({add, [{r, F_r}, {imm8, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,0:2,11:4,F_m_v:8>>;
encode({sub, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,0:4,F_m_v:8>>;
encode({cmp, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,1:4,F_m_v:8>>;
encode({sbc, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,2:4,F_m_v:8>>;
encode({'and', [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,4:4,F_m_v:8>>;
encode({bit, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,5:4,F_m_v:8>>;
encode({lda, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,6:4,F_m_v:8>>;
encode({eor, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,8:4,F_m_v:8>>;
encode({adc, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,9:4,F_m_v:8>>;
encode({ora, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,10:4,F_m_v:8>>;
encode({add, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,1:2,11:4,F_m_v:8>>;
encode({sub, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,0:4,F_m_v:8>>;
encode({cmp, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,1:4,F_m_v:8>>;
encode({sbc, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,2:4,F_m_v:8>>;
encode({'and', [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,4:4,F_m_v:8>>;
encode({bit, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,5:4,F_m_v:8>>;
encode({lda, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,6:4,F_m_v:8>>;
encode({eor, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,8:4,F_m_v:8>>;
encode({adc, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,9:4,F_m_v:8>>;
encode({ora, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,10:4,F_m_v:8>>;
encode({add, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,2:2,11:4,F_m_v:8>>;
encode({sub, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,0:4,F_m_v:16>>;
encode({cmp, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,1:4,F_m_v:16>>;
encode({sbc, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,2:4,F_m_v:16>>;
encode({'and', [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,4:4,F_m_v:16>>;
encode({bit, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,5:4,F_m_v:16>>;
encode({lda, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,6:4,F_m_v:16>>;
encode({eor, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,8:4,F_m_v:16>>;
encode({adc, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,9:4,F_m_v:16>>;
encode({ora, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,10:4,F_m_v:16>>;
encode({add, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,3:2,11:4,F_m_v:16>>;
encode({sta, [{r, F_r}, {dir, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,23:6,F_m_v:8>>;
encode({sta, [{r, F_r}, {idx, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 255 ->
    <<1:1,F_r:1,39:6,F_m_v:8>>;
encode({sta, [{r, F_r}, {ext, F_m_v}]})
    when F_r >= 0, F_r =< 1, F_m_v >= 0, F_m_v =< 65535 ->
    <<1:1,F_r:1,55:6,F_m_v:16>>;
encode({neg, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,0:4>>;
encode({com, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,3:4>>;
encode({lsr, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,4:4>>;
encode({ror, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,6:4>>;
encode({asr, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,7:4>>;
encode({asl, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,8:4>>;
encode({rol, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,9:4>>;
encode({dec, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,10:4>>;
encode({inc, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,12:4>>;
encode({tst, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,13:4>>;
encode({clr, {r, F_r}}) when F_r >= 0, F_r =< 1 ->
    <<2:3,F_r:1,15:4>>;
encode({neg, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,0:4,F_m_v:8>>;
encode({com, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,3:4,F_m_v:8>>;
encode({lsr, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,4:4,F_m_v:8>>;
encode({ror, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,6:4,F_m_v:8>>;
encode({asr, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,7:4,F_m_v:8>>;
encode({asl, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,8:4,F_m_v:8>>;
encode({rol, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,9:4,F_m_v:8>>;
encode({dec, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,10:4,F_m_v:8>>;
encode({inc, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,12:4,F_m_v:8>>;
encode({tst, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,13:4,F_m_v:8>>;
encode({clr, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<6:4,15:4,F_m_v:8>>;
encode({neg, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,0:4,F_m_v:16>>;
encode({com, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,3:4,F_m_v:16>>;
encode({lsr, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,4:4,F_m_v:16>>;
encode({ror, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,6:4,F_m_v:16>>;
encode({asr, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,7:4,F_m_v:16>>;
encode({asl, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,8:4,F_m_v:16>>;
encode({rol, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,9:4,F_m_v:16>>;
encode({dec, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,10:4,F_m_v:16>>;
encode({inc, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,12:4,F_m_v:16>>;
encode({tst, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,13:4,F_m_v:16>>;
encode({clr, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<7:4,15:4,F_m_v:16>>;
encode({psha, []}) ->
    <<54:8>>;
encode({pshb, []}) ->
    <<55:8>>;
encode({pula, []}) ->
    <<50:8>>;
encode({pulb, []}) ->
    <<51:8>>;
encode({sba, []}) ->
    <<16:8>>;
encode({cba, []}) ->
    <<17:8>>;
encode({tab, []}) ->
    <<22:8>>;
encode({tba, []}) ->
    <<23:8>>;
encode({aba, []}) ->
    <<27:8>>;
encode({daa, []}) ->
    <<25:8>>;
encode({cpx, {imm16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<140:8,F_m_v:16>>;
encode({cpx, {dir, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<156:8,F_m_v:8>>;
encode({cpx, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<172:8,F_m_v:8>>;
encode({cpx, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<188:8,F_m_v:16>>;
encode({lds, {imm16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<142:8,F_m_v:16>>;
encode({lds, {dir, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<158:8,F_m_v:8>>;
encode({lds, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<174:8,F_m_v:8>>;
encode({lds, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<190:8,F_m_v:16>>;
encode({ldx, {imm16, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<206:8,F_m_v:16>>;
encode({ldx, {dir, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<222:8,F_m_v:8>>;
encode({ldx, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<238:8,F_m_v:8>>;
encode({ldx, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<254:8,F_m_v:16>>;
encode({sts, {dir, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<159:8,F_m_v:8>>;
encode({sts, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<175:8,F_m_v:8>>;
encode({sts, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<191:8,F_m_v:16>>;
encode({stx, {dir, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<223:8,F_m_v:8>>;
encode({stx, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<239:8,F_m_v:8>>;
encode({stx, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<255:8,F_m_v:16>>;
encode({inx, []}) ->
    <<8:8>>;
encode({dex, []}) ->
    <<9:8>>;
encode({ins, []}) ->
    <<49:8>>;
encode({des, []}) ->
    <<52:8>>;
encode({tsx, []}) ->
    <<48:8>>;
encode({txs, []}) ->
    <<53:8>>;
encode({tap, []}) ->
    <<6:8>>;
encode({tpa, []}) ->
    <<7:8>>;
encode({clv, []}) ->
    <<10:8>>;
encode({sev, []}) ->
    <<11:8>>;
encode({clc, []}) ->
    <<12:8>>;
encode({sec, []}) ->
    <<13:8>>;
encode({cli, []}) ->
    <<14:8>>;
encode({sei, []}) ->
    <<15:8>>;
encode({bra, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,0:4,F_m_v:8/signed>>;
encode({bhi, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,2:4,F_m_v:8/signed>>;
encode({bls, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,3:4,F_m_v:8/signed>>;
encode({bcc, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,4:4,F_m_v:8/signed>>;
encode({bcs, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,5:4,F_m_v:8/signed>>;
encode({bne, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,6:4,F_m_v:8/signed>>;
encode({beq, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,7:4,F_m_v:8/signed>>;
encode({bvc, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,8:4,F_m_v:8/signed>>;
encode({bvs, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,9:4,F_m_v:8/signed>>;
encode({bpl, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,10:4,F_m_v:8/signed>>;
encode({bmi, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,11:4,F_m_v:8/signed>>;
encode({bge, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,12:4,F_m_v:8/signed>>;
encode({blt, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,13:4,F_m_v:8/signed>>;
encode({bgt, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,14:4,F_m_v:8/signed>>;
encode({ble, {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<2:4,15:4,F_m_v:8/signed>>;
encode({jmp, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<110:8,F_m_v:8>>;
encode({jmp, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<126:8,F_m_v:16>>;
encode({'bsr', {rel8, F_m_v}}) when F_m_v >= -128, F_m_v =< 127 ->
    <<141:8,F_m_v:8/signed>>;
encode({jsr, {idx, F_m_v}}) when F_m_v >= 0, F_m_v =< 255 ->
    <<173:8,F_m_v:8>>;
encode({jsr, {ext, F_m_v}}) when F_m_v >= 0, F_m_v =< 65535 ->
    <<189:8,F_m_v:16>>;
encode({rts, []}) ->
    <<57:8>>;
encode({rti, []}) ->
    <<59:8>>;
encode({swi, []}) ->
    <<63:8>>;
encode({wai, []}) ->
    <<62:8>>;
encode({nop, []}) ->
    <<1:8>>;
encode(Insn) ->
    error({no_such_instruction, Insn}).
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
