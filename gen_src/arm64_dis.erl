%%% Generated from the arm64 description by isa_dis_generate. Do not edit
-module(arm64_dis).
-export([decode/1,disassemble/1,format/1,format/2,list/2]).
-compile([nowarn_unused_vars, nowarn_opportunistic]).
decode(Bin = <<W:32/little,Rest/binary>>) ->
    case dec(<<W:32>>, {}) of
        {Name, Args, <<>>} ->
            {term(Name, Args, []), Rest};
        error ->
            alone(Bin)
    end;
decode(Bin) ->
    alone(Bin).
term(Name, [], []) ->
    {Name, []};
term(Name, [A], []) ->
    {Name, A};
term(Name, As, []) ->
    {Name, As};
term(Name, As, P) ->
    {Name, [{prefix, P} | As]}.
alone(Bin) ->
    {error, {unknown_opcode, Bin}}.
dec(<<F_sf:1,0:1,0:1,34:6,0:1,0:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_rd =:= 31
        orelse
        F_rn =:= 31 ->
    {mov, [{gprsp, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}], R1};
dec(<<F_sf:1,0:1,1:1,34:6,0:1,F_imm:12,F_rn:5,31:5,R1/bitstring>>, P = {}) ->
    {cmn, [{gprsp, {F_rn, F_sf}}, {imm, F_imm}], R1};
dec(<<F_sf:1,0:1,1:1,34:6,1:1,F_imm:12,F_rn:5,31:5,R1/bitstring>>, P = {}) ->
    {cmn, [{gprsp, {F_rn, F_sf}}, {imm, F_imm}, 'lsl #12'], R1};
dec(<<F_sf:1,1:1,1:1,34:6,0:1,F_imm:12,F_rn:5,31:5,R1/bitstring>>, P = {}) ->
    {cmp, [{gprsp, {F_rn, F_sf}}, {imm, F_imm}], R1};
dec(<<F_sf:1,1:1,1:1,34:6,1:1,F_imm:12,F_rn:5,31:5,R1/bitstring>>, P = {}) ->
    {cmp, [{gprsp, {F_rn, F_sf}}, {imm, F_imm}, 'lsl #12'], R1};
dec(<<F_sf:1,0:1,0:1,34:6,0:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {add, [{gprsp, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}], R1};
dec(<<F_sf:1,0:1,0:1,34:6,1:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {add,
     [{gprsp, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}, 'lsl #12'],
     R1};
dec(<<F_sf:1,1:1,0:1,34:6,0:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sub, [{gprsp, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}], R1};
dec(<<F_sf:1,1:1,0:1,34:6,1:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sub,
     [{gprsp, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}, 'lsl #12'],
     R1};
dec(<<F_sf:1,0:1,1:1,34:6,0:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {adds, [{gpr, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}], R1};
dec(<<F_sf:1,0:1,1:1,34:6,1:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {adds,
     [{gpr, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}, 'lsl #12'],
     R1};
dec(<<F_sf:1,1:1,1:1,34:6,0:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {subs, [{gpr, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}], R1};
dec(<<F_sf:1,1:1,1:1,34:6,1:1,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {subs,
     [{gpr, {F_rd, F_sf}}, {gprsp, {F_rn, F_sf}}, {imm, F_imm}, 'lsl #12'],
     R1};
dec(<<F_sf:1,
      0:1,
      1:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      F_rn:5,
      31:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {cmn,
             [{gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      1:1,
      1:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      F_rn:5,
      31:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      1:1,
      0:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      31:5,
      F_rd:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {neg,
             [{gpr, {F_rd, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      1:1,
      1:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      31:5,
      F_rd:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {negs,
             [{gpr, {F_rd, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      0:1,
      0:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      F_rn:5,
      F_rd:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      0:1,
      1:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      F_rn:5,
      F_rd:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {adds,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      1:1,
      0:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      F_rn:5,
      F_rd:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<F_sf:1,
      1:1,
      1:1,
      11:5,
      F_m_shift:2,
      0:1,
      F_m_rm:5,
      F_m_amount:6,
      F_rn:5,
      F_rd:5,
      R1/bitstring>>,
    P = {})
    when
        F_m_shift =/= 3
        andalso
        (F_m_shift =:= 0
         andalso
         F_m_amount =:= 0
         orelse
         F_sf =:= 1
         orelse
         F_m_amount < 32) ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {subs,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<1:1,0:1,1:1,89:8,F_rm:5,3:3,0:3,31:5,31:5,R1/bitstring>>, P = {}) ->
    {cmn, [sp, {gpr, {F_rm, 1}}], R1};
dec(<<1:1,0:1,1:1,89:8,F_rm:5,3:3,F_am:3,31:5,31:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {cmn, [sp, {gpr, {F_rm, 1}}, {am, F_am}], R1};
dec(<<0:1,0:1,1:1,89:8,F_rm:5,2:3,0:3,31:5,31:5,R1/bitstring>>, P = {}) ->
    {cmn, [wsp, {gpr, {F_rm, 0}}], R1};
dec(<<0:1,0:1,1:1,89:8,F_rm:5,2:3,F_am:3,31:5,31:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {cmn, [wsp, {gpr, {F_rm, 0}}, {am, F_am}], R1};
dec(<<F_sf:1,
      0:1,
      1:1,
      89:8,
      F_m_rm:5,
      F_m_option:3,
      F_m_amount:3,
      F_rn:5,
      31:5,
      R1/bitstring>>,
    P = {})
    when
        (F_m_amount < 5
         andalso
         (F_sf =:= 1
          orelse
          F_m_option band 3 =/= 3))
        andalso
        (F_m_amount =:= 0
         orelse
         F_m_amount < 5) ->
    case dec_extended(F_m_rm, F_m_option, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {cmn,
             [{gprsp, {F_rn, F_sf}},
              {extended, {F_m_rm, F_m_option, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec(<<1:1,1:1,1:1,89:8,F_rm:5,3:3,0:3,31:5,31:5,R1/bitstring>>, P = {}) ->
    {cmp, [sp, {gpr, {F_rm, 1}}], R1};
dec(<<1:1,1:1,1:1,89:8,F_rm:5,3:3,F_am:3,31:5,31:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {cmp, [sp, {gpr, {F_rm, 1}}, {am, F_am}], R1};
dec(<<0:1,1:1,1:1,89:8,F_rm:5,2:3,0:3,31:5,31:5,R1/bitstring>>, P = {}) ->
    {cmp, [wsp, {gpr, {F_rm, 0}}], R1};
dec(<<0:1,1:1,1:1,89:8,F_rm:5,2:3,F_am:3,31:5,31:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {cmp, [wsp, {gpr, {F_rm, 0}}, {am, F_am}], R1};
dec(R, P) ->
    dec_2(R, P).
dec_2(<<F_sf:1,
        1:1,
        1:1,
        89:8,
        F_m_rm:5,
        F_m_option:3,
        F_m_amount:3,
        F_rn:5,
        31:5,
        R1/bitstring>>,
      P = {})
    when
        (F_m_amount < 5
         andalso
         (F_sf =:= 1
          orelse
          F_m_option band 3 =/= 3))
        andalso
        (F_m_amount =:= 0
         orelse
         F_m_amount < 5) ->
    case dec_extended(F_m_rm, F_m_option, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {cmp,
             [{gprsp, {F_rn, F_sf}},
              {extended, {F_m_rm, F_m_option, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<1:1,0:1,0:1,89:8,F_rm:5,3:3,0:3,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_rn =:= 31
        orelse
        F_rd =:= 31 ->
    {add, [{gprsp, {F_rd, 1}}, {gprsp, {F_rn, 1}}, {gpr, {F_rm, 1}}], R1};
dec_2(<<1:1,0:1,0:1,89:8,F_rm:5,3:3,F_am:3,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_am =/= 0
         andalso
         F_am < 5)
        andalso
        (F_rn =:= 31
         orelse
         F_rd =:= 31) ->
    {add,
     [{gprsp, {F_rd, 1}}, {gprsp, {F_rn, 1}}, {gpr, {F_rm, 1}}, {am, F_am}],
     R1};
dec_2(<<0:1,0:1,0:1,89:8,F_rm:5,2:3,0:3,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_rn =:= 31
        orelse
        F_rd =:= 31 ->
    {add, [{gprsp, {F_rd, 0}}, {gprsp, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_2(<<0:1,0:1,0:1,89:8,F_rm:5,2:3,F_am:3,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_am =/= 0
         andalso
         F_am < 5)
        andalso
        (F_rn =:= 31
         orelse
         F_rd =:= 31) ->
    {add,
     [{gprsp, {F_rd, 0}}, {gprsp, {F_rn, 0}}, {gpr, {F_rm, 0}}, {am, F_am}],
     R1};
dec_2(<<F_sf:1,
        0:1,
        0:1,
        89:8,
        F_m_rm:5,
        F_m_option:3,
        F_m_amount:3,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        (F_m_amount < 5
         andalso
         (F_sf =:= 1
          orelse
          F_m_option band 3 =/= 3))
        andalso
        (F_m_amount =:= 0
         orelse
         F_m_amount < 5) ->
    case dec_extended(F_m_rm, F_m_option, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {add,
             [{gprsp, {F_rd, F_sf}},
              {gprsp, {F_rn, F_sf}},
              {extended, {F_m_rm, F_m_option, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<1:1,0:1,1:1,89:8,F_rm:5,3:3,0:3,31:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {adds, [{gpr, {F_rd, 1}}, sp, {gpr, {F_rm, 1}}], R1};
dec_2(<<1:1,0:1,1:1,89:8,F_rm:5,3:3,F_am:3,31:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {adds, [{gpr, {F_rd, 1}}, sp, {gpr, {F_rm, 1}}, {am, F_am}], R1};
dec_2(<<0:1,0:1,1:1,89:8,F_rm:5,2:3,0:3,31:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {adds, [{gpr, {F_rd, 0}}, wsp, {gpr, {F_rm, 0}}], R1};
dec_2(<<0:1,0:1,1:1,89:8,F_rm:5,2:3,F_am:3,31:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {adds, [{gpr, {F_rd, 0}}, wsp, {gpr, {F_rm, 0}}, {am, F_am}], R1};
dec_2(<<F_sf:1,
        0:1,
        1:1,
        89:8,
        F_m_rm:5,
        F_m_option:3,
        F_m_amount:3,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        (F_m_amount < 5
         andalso
         (F_sf =:= 1
          orelse
          F_m_option band 3 =/= 3))
        andalso
        (F_m_amount =:= 0
         orelse
         F_m_amount < 5) ->
    case dec_extended(F_m_rm, F_m_option, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {adds,
             [{gpr, {F_rd, F_sf}},
              {gprsp, {F_rn, F_sf}},
              {extended, {F_m_rm, F_m_option, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<1:1,1:1,0:1,89:8,F_rm:5,3:3,0:3,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_rn =:= 31
        orelse
        F_rd =:= 31 ->
    {sub, [{gprsp, {F_rd, 1}}, {gprsp, {F_rn, 1}}, {gpr, {F_rm, 1}}], R1};
dec_2(<<1:1,1:1,0:1,89:8,F_rm:5,3:3,F_am:3,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_am =/= 0
         andalso
         F_am < 5)
        andalso
        (F_rn =:= 31
         orelse
         F_rd =:= 31) ->
    {sub,
     [{gprsp, {F_rd, 1}}, {gprsp, {F_rn, 1}}, {gpr, {F_rm, 1}}, {am, F_am}],
     R1};
dec_2(<<0:1,1:1,0:1,89:8,F_rm:5,2:3,0:3,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_rn =:= 31
        orelse
        F_rd =:= 31 ->
    {sub, [{gprsp, {F_rd, 0}}, {gprsp, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_2(<<0:1,1:1,0:1,89:8,F_rm:5,2:3,F_am:3,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_am =/= 0
         andalso
         F_am < 5)
        andalso
        (F_rn =:= 31
         orelse
         F_rd =:= 31) ->
    {sub,
     [{gprsp, {F_rd, 0}}, {gprsp, {F_rn, 0}}, {gpr, {F_rm, 0}}, {am, F_am}],
     R1};
dec_2(<<F_sf:1,
        1:1,
        0:1,
        89:8,
        F_m_rm:5,
        F_m_option:3,
        F_m_amount:3,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        (F_m_amount < 5
         andalso
         (F_sf =:= 1
          orelse
          F_m_option band 3 =/= 3))
        andalso
        (F_m_amount =:= 0
         orelse
         F_m_amount < 5) ->
    case dec_extended(F_m_rm, F_m_option, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {sub,
             [{gprsp, {F_rd, F_sf}},
              {gprsp, {F_rn, F_sf}},
              {extended, {F_m_rm, F_m_option, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<1:1,1:1,1:1,89:8,F_rm:5,3:3,0:3,31:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {subs, [{gpr, {F_rd, 1}}, sp, {gpr, {F_rm, 1}}], R1};
dec_2(<<1:1,1:1,1:1,89:8,F_rm:5,3:3,F_am:3,31:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {subs, [{gpr, {F_rd, 1}}, sp, {gpr, {F_rm, 1}}, {am, F_am}], R1};
dec_2(<<0:1,1:1,1:1,89:8,F_rm:5,2:3,0:3,31:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {subs, [{gpr, {F_rd, 0}}, wsp, {gpr, {F_rm, 0}}], R1};
dec_2(<<0:1,1:1,1:1,89:8,F_rm:5,2:3,F_am:3,31:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_am =/= 0
        andalso
        F_am < 5 ->
    {subs, [{gpr, {F_rd, 0}}, wsp, {gpr, {F_rm, 0}}, {am, F_am}], R1};
dec_2(<<F_sf:1,
        1:1,
        1:1,
        89:8,
        F_m_rm:5,
        F_m_option:3,
        F_m_amount:3,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        (F_m_amount < 5
         andalso
         (F_sf =:= 1
          orelse
          F_m_option band 3 =/= 3))
        andalso
        (F_m_amount =:= 0
         orelse
         F_m_amount < 5) ->
    case dec_extended(F_m_rm, F_m_option, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {subs,
             [{gpr, {F_rd, F_sf}},
              {gprsp, {F_rn, F_sf}},
              {extended, {F_m_rm, F_m_option, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_2(<<F_sf:1,1:1,0:1,208:8,F_rm:5,0:6,31:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ngc, [{gpr, {F_rd, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_2(<<F_sf:1,1:1,1:1,208:8,F_rm:5,0:6,31:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ngcs, [{gpr, {F_rd, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_2(<<F_sf:1,0:1,0:1,208:8,F_rm:5,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {adc, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_2(<<F_sf:1,0:1,1:1,208:8,F_rm:5,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {adcs,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}],
     R1};
dec_2(<<F_sf:1,1:1,0:1,208:8,F_rm:5,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sbc, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_2(<<F_sf:1,1:1,1:1,208:8,F_rm:5,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sbcs,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}],
     R1};
dec_2(<<1:1,3:2,36:6,F_imm:13,F_rn:5,31:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {tst, [{gpr, {F_rn, 1}}, {logical64, F_imm}], R1};
dec_2(<<1:1,0:2,36:6,F_imm:13,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {'and', [{gprsp, {F_rd, 1}}, {gpr, {F_rn, 1}}, {logical64, F_imm}], R1};
dec_2(<<1:1,1:2,36:6,F_imm:13,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {orr, [{gprsp, {F_rd, 1}}, {gpr, {F_rn, 1}}, {logical64, F_imm}], R1};
dec_2(R, P) ->
    dec_3(R, P).
dec_3(<<1:1,2:2,36:6,F_imm:13,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {eor, [{gprsp, {F_rd, 1}}, {gpr, {F_rn, 1}}, {logical64, F_imm}], R1};
dec_3(<<1:1,3:2,36:6,F_imm:13,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {ands, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 1}}, {logical64, F_imm}], R1};
dec_3(<<0:1,3:2,72:7,F_imm:12,F_rn:5,31:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {tst, [{gpr, {F_rn, 0}}, {logical32, F_imm}], R1};
dec_3(<<0:1,0:2,72:7,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {'and', [{gprsp, {F_rd, 0}}, {gpr, {F_rn, 0}}, {logical32, F_imm}], R1};
dec_3(<<0:1,1:2,72:7,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {orr, [{gprsp, {F_rd, 0}}, {gpr, {F_rn, 0}}, {logical32, F_imm}], R1};
dec_3(<<0:1,2:2,72:7,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {eor, [{gprsp, {F_rd, 0}}, {gpr, {F_rn, 0}}, {logical32, F_imm}], R1};
dec_3(<<0:1,3:2,72:7,F_imm:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {ands, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {logical32, F_imm}], R1};
dec_3(<<F_sf:1,1:2,10:5,0:2,0:1,F_m_rm:5,0:6,31:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    case dec_shifted(F_sf, 0, 0, F_m_rm, 0, P, R1) of
        {F_m_ext, R2} ->
            {mov,
             [{gpr, {F_rd, F_sf}}, {shifted, {0, 0, F_m_rm, 0, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        1:2,
        10:5,
        F_m_shift:2,
        1:1,
        F_m_rm:5,
        F_m_amount:6,
        31:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 1, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {mvn,
             [{gpr, {F_rd, F_sf}},
              {shifted, {F_m_shift, 1, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        3:2,
        10:5,
        F_m_shift:2,
        0:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        31:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {tst,
             [{gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        0:2,
        10:5,
        F_m_shift:2,
        0:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {'and',
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        0:2,
        10:5,
        F_m_shift:2,
        1:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 1, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {bic,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 1, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        1:2,
        10:5,
        F_m_shift:2,
        0:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {orr,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        1:2,
        10:5,
        F_m_shift:2,
        1:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 1, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {orn,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 1, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        2:2,
        10:5,
        F_m_shift:2,
        0:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {eor,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        2:2,
        10:5,
        F_m_shift:2,
        1:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 1, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {eon,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 1, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        3:2,
        10:5,
        F_m_shift:2,
        0:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 0, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {ands,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 0, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,
        3:2,
        10:5,
        F_m_shift:2,
        1:1,
        F_m_rm:5,
        F_m_amount:6,
        F_rn:5,
        F_rd:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_shift =:= 0
        andalso
        F_m_amount =:= 0
        orelse
        F_sf =:= 1
        orelse
        F_m_amount < 32 ->
    case dec_shifted(F_sf, F_m_shift, 1, F_m_rm, F_m_amount, P, R1) of
        {F_m_ext, R2} ->
            {bics,
             [{gpr, {F_rd, F_sf}},
              {gpr, {F_rn, F_sf}},
              {shifted, {F_m_shift, 1, F_m_rm, F_m_amount, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_3(<<F_sf:1,2:2,37:6,F_hw:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {})
    when
        (F_sf =:= 1
         orelse
         F_hw < 2)
        andalso
        (F_imm =/= 0
         orelse
         F_hw =:= 0) ->
    {mov, [{gpr, {F_rd, F_sf}}, {value, {F_hw, F_imm}}], R1};
dec_3(<<F_sf:1,0:2,37:6,F_hw:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {})
    when
        ((F_sf =:= 1
          orelse
          F_hw < 2)
         andalso
         (F_imm =/= 0
          orelse
          F_hw =:= 0))
        andalso
        (F_sf =:= 1
         orelse
         F_imm =/= 65535) ->
    {mov, [{gpr, {F_rd, F_sf}}, {inverted, {F_hw, F_imm}}], R1};
dec_3(<<1:1,100:8,F_imm:13,31:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {mov, [{gprsp, {F_rd, 1}}, {logical64, F_imm}], R1};
dec_3(<<0:1,200:9,F_imm:12,31:5,F_rd:5,R1/bitstring>>, P = {})
    when
        F_imm band 63 =/= 63
        andalso
        (F_imm band 4096 =/= 0
         orelse
         ((((F_imm band 63 =/= 62
             andalso
             F_imm band 63 =/= 61)
            andalso
            F_imm band 63 =/= 59)
           andalso
           F_imm band 63 =/= 55)
          andalso
          F_imm band 63 =/= 47)
         andalso
         F_imm band 63 =/= 31) ->
    {mov, [{gprsp, {F_rd, 0}}, {logical32, F_imm}], R1};
dec_3(<<F_sf:1,0:2,37:6,0:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {}) ->
    {movn, [{gpr, {F_rd, F_sf}}, {imm, F_imm}], R1};
dec_3(<<F_sf:1,0:2,37:6,F_hw:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {})
    when
        (F_sf =:= 1
         orelse
         F_hw < 2)
        andalso
        F_hw =/= 0 ->
    {movn, [{gpr, {F_rd, F_sf}}, {imm, F_imm}, {amount, F_hw}], R1};
dec_3(<<F_sf:1,2:2,37:6,0:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {}) ->
    {movz, [{gpr, {F_rd, F_sf}}, {imm, F_imm}], R1};
dec_3(<<F_sf:1,2:2,37:6,F_hw:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {})
    when
        (F_sf =:= 1
         orelse
         F_hw < 2)
        andalso
        F_hw =/= 0 ->
    {movz, [{gpr, {F_rd, F_sf}}, {imm, F_imm}, {amount, F_hw}], R1};
dec_3(<<F_sf:1,3:2,37:6,0:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {}) ->
    {movk, [{gpr, {F_rd, F_sf}}, {imm, F_imm}], R1};
dec_3(<<F_sf:1,3:2,37:6,F_hw:2,F_imm:16,F_rd:5,R1/bitstring>>, P = {})
    when
        (F_sf =:= 1
         orelse
         F_hw < 2)
        andalso
        F_hw =/= 0 ->
    {movk, [{gpr, {F_rd, F_sf}}, {imm, F_imm}, {amount, F_hw}], R1};
dec_3(<<0:1,F_lo:2,16:5,F_hi:19/signed-big,F_rd:5,R1/bitstring>>, P = {}) ->
    {adr, [{gpr, {F_rd, 1}}, {target, {F_hi, F_lo}}], R1};
dec_3(<<1:1,F_lo:2,16:5,F_hi:19/signed-big,F_rd:5,R1/bitstring>>, P = {}) ->
    {adrp, [{gpr, {F_rd, 1}}, {target, {F_hi, F_lo}}], R1};
dec_3(R, P) ->
    dec_4(R, P).
dec_4(<<F_sf:1,2:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms =:= 31 + 32 * F_sf ->
    {lsr,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {immr, F_immr},
      {n, F_n},
      {imms, F_imms}],
     R1};
dec_4(<<F_sf:1,0:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms =:= 31 + 32 * F_sf ->
    {asr,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {immr, F_immr},
      {n, F_n},
      {imms, F_imms}],
     R1};
dec_4(<<0:1,2:2,38:6,0:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_imms =/= 31
         andalso
         F_immr =:= F_imms + 1)
        andalso
        F_imms < 32 ->
    {lsl,
     [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {amount, F_imms}, {immr, F_immr}],
     R1};
dec_4(<<1:1,2:2,38:6,1:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        F_imms =/= 63
        andalso
        F_immr =:= F_imms + 1 ->
    {lsl,
     [{gpr, {F_rd, 1}}, {gpr, {F_rn, 1}}, {amount, F_imms}, {immr, F_immr}],
     R1};
dec_4(<<0:1,2:2,38:6,0:1,0:6,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uxtb, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}], R1};
dec_4(<<0:1,2:2,38:6,0:1,0:6,15:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uxth, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}], R1};
dec_4(<<F_sf:1,0:2,38:6,F_n:1,0:6,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when F_n =:= F_sf ->
    {sxtb, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, 0}}, {n, F_n}], R1};
dec_4(<<F_sf:1,0:2,38:6,F_n:1,0:6,15:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when F_n =:= F_sf ->
    {sxth, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, 0}}, {n, F_n}], R1};
dec_4(<<1:1,0:2,38:6,1:1,0:6,31:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sxtw, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}], R1};
dec_4(<<F_sf:1,2:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms >= F_immr ->
    {ubfx,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {immr, F_immr},
      {w, {F_immr, F_imms}},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,2:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms < F_immr ->
    {ubfiz,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {lsb, {F_immr, F_sf}},
      {w, F_imms},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,0:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms >= F_immr ->
    {sbfx,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {immr, F_immr},
      {w, {F_immr, F_imms}},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,0:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms < F_immr ->
    {sbfiz,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {lsb, {F_immr, F_sf}},
      {w, F_imms},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,1:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms >= F_immr ->
    {bfxil,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {immr, F_immr},
      {w, {F_immr, F_imms}},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,1:2,38:6,F_n:1,F_immr:6,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_immr < 32
          andalso
          F_imms < 32))
        andalso
        F_imms < F_immr ->
    {bfi,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {lsb, {F_immr, F_sf}},
      {w, F_imms},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,39:8,F_n:1,0:1,F_rm:5,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_n =:= F_sf
         andalso
         (F_sf =:= 1
          orelse
          F_imms < 32))
        andalso
        F_rn =:= F_rm ->
    {ror,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {imms, F_imms},
      {n, F_n},
      {rm, F_rm}],
     R1};
dec_4(<<F_sf:1,39:8,F_n:1,0:1,F_rm:5,F_imms:6,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        F_n =:= F_sf
        andalso
        (F_sf =:= 1
         orelse
         F_imms < 32) ->
    {extr,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {imms, F_imms},
      {n, F_n}],
     R1};
dec_4(<<F_sf:1,214:10,F_rm:5,8:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {lsl, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_4(<<F_sf:1,214:10,F_rm:5,9:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {lsr, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_4(<<F_sf:1,214:10,F_rm:5,10:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {asr, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_4(<<F_sf:1,214:10,F_rm:5,11:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ror, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_4(<<F_sf:1,214:10,F_rm:5,2:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {udiv,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}],
     R1};
dec_4(<<F_sf:1,214:10,F_rm:5,3:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sdiv,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}],
     R1};
dec_4(<<0:1,214:10,F_rm:5,16:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32b, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_4(<<0:1,214:10,F_rm:5,20:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32cb, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_4(<<0:1,214:10,F_rm:5,17:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32h, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_4(<<0:1,214:10,F_rm:5,21:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32ch, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_4(<<0:1,214:10,F_rm:5,18:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32w, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_4(<<0:1,214:10,F_rm:5,22:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32cw, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_4(<<1:1,214:10,F_rm:5,19:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32x, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 1}}], R1};
dec_4(R, P) ->
    dec_5(R, P).
dec_5(<<1:1,214:10,F_rm:5,23:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {crc32cx, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 1}}], R1};
dec_5(<<F_sf:1,23232:15,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {rbit, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}], R1};
dec_5(<<F_sf:1,23232:15,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {rev16, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}], R1};
dec_5(<<0:1,23232:15,2:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {rev, [{gpr, {F_rd, 0}}, {gpr, {F_rn, 0}}], R1};
dec_5(<<1:1,23232:15,2:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {rev32, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 1}}], R1};
dec_5(<<1:1,23232:15,3:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {rev, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 1}}], R1};
dec_5(<<F_sf:1,23232:15,4:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {clz, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}], R1};
dec_5(<<F_sf:1,23232:15,5:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {cls, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}], R1};
dec_5(<<F_sf:1,27:7,0:3,F_rm:5,0:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mul, [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}], R1};
dec_5(<<F_sf:1,27:7,0:3,F_rm:5,0:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    {madd,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {gpr, {F_ra, F_sf}}],
     R1};
dec_5(<<F_sf:1,27:7,0:3,F_rm:5,1:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mneg,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {gpr, {F_rm, F_sf}}],
     R1};
dec_5(<<F_sf:1,27:7,0:3,F_rm:5,1:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    {msub,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {gpr, {F_ra, F_sf}}],
     R1};
dec_5(<<1:1,27:7,1:3,F_rm:5,0:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smull, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_5(<<1:1,27:7,1:3,F_rm:5,0:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smaddl,
     [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}, {gpr, {F_ra, 1}}],
     R1};
dec_5(<<1:1,27:7,1:3,F_rm:5,1:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smnegl, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_5(<<1:1,27:7,1:3,F_rm:5,1:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smsubl,
     [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}, {gpr, {F_ra, 1}}],
     R1};
dec_5(<<1:1,27:7,5:3,F_rm:5,0:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umull, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_5(<<1:1,27:7,5:3,F_rm:5,0:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umaddl,
     [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}, {gpr, {F_ra, 1}}],
     R1};
dec_5(<<1:1,27:7,5:3,F_rm:5,1:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umnegl, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}], R1};
dec_5(<<1:1,27:7,5:3,F_rm:5,1:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umsubl,
     [{gpr, {F_rd, 1}}, {gpr, {F_rn, 0}}, {gpr, {F_rm, 0}}, {gpr, {F_ra, 1}}],
     R1};
dec_5(<<1:1,27:7,2:3,F_rm:5,0:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smulh, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 1}}, {gpr, {F_rm, 1}}], R1};
dec_5(<<1:1,27:7,6:3,F_rm:5,0:1,31:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umulh, [{gpr, {F_rd, 1}}, {gpr, {F_rn, 1}}, {gpr, {F_rm, 1}}], R1};
dec_5(<<F_sf:1,0:1,212:9,31:5,F_c:4,0:1,1:1,31:5,F_rd:5,R1/bitstring>>,
      P = {})
    when F_c < 14 ->
    {cset, [{gpr, {F_rd, F_sf}}, {not_cond, F_c}], R1};
dec_5(<<F_sf:1,0:1,212:9,F_rm:5,F_c:4,0:1,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_rn =:= F_rm
         andalso
         F_c < 14)
        andalso
        F_rn =/= 31 ->
    {cinc,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {not_cond, F_c}, {rm, F_rm}],
     R1};
dec_5(<<F_sf:1,0:1,212:9,F_rm:5,F_c:4,0:1,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    {csinc,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {'cond', F_c}],
     R1};
dec_5(<<F_sf:1,1:1,212:9,31:5,F_c:4,0:1,0:1,31:5,F_rd:5,R1/bitstring>>,
      P = {})
    when F_c < 14 ->
    {csetm, [{gpr, {F_rd, F_sf}}, {not_cond, F_c}], R1};
dec_5(<<F_sf:1,1:1,212:9,F_rm:5,F_c:4,0:1,0:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        (F_rn =:= F_rm
         andalso
         F_c < 14)
        andalso
        F_rn =/= 31 ->
    {cinv,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {not_cond, F_c}, {rm, F_rm}],
     R1};
dec_5(<<F_sf:1,1:1,212:9,F_rm:5,F_c:4,0:1,0:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    {csinv,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {'cond', F_c}],
     R1};
dec_5(<<F_sf:1,1:1,212:9,F_rm:5,F_c:4,0:1,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {})
    when
        F_rn =:= F_rm
        andalso
        F_c < 14 ->
    {cneg,
     [{gpr, {F_rd, F_sf}}, {gpr, {F_rn, F_sf}}, {not_cond, F_c}, {rm, F_rm}],
     R1};
dec_5(<<F_sf:1,1:1,212:9,F_rm:5,F_c:4,0:1,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    {csneg,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {'cond', F_c}],
     R1};
dec_5(R, P) ->
    dec_6(R, P).
dec_6(<<F_sf:1,0:1,212:9,F_rm:5,F_c:4,0:1,0:1,F_rn:5,F_rd:5,R1/bitstring>>,
      P = {}) ->
    {csel,
     [{gpr, {F_rd, F_sf}},
      {gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {'cond', F_c}],
     R1};
dec_6(<<F_sf:1,
        0:1,
        466:9,
        F_rm:5,
        F_c:4,
        1:1,
        0:1,
        F_rn:5,
        0:1,
        F_flags:4,
        R1/bitstring>>,
      P = {}) ->
    {ccmn,
     [{gpr, {F_rn, F_sf}}, {rm, F_rm}, {flags, F_flags}, {'cond', F_c}],
     R1};
dec_6(<<F_sf:1,
        0:1,
        466:9,
        F_rm:5,
        F_c:4,
        0:1,
        0:1,
        F_rn:5,
        0:1,
        F_flags:4,
        R1/bitstring>>,
      P = {}) ->
    {ccmn,
     [{gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {flags, F_flags},
      {'cond', F_c}],
     R1};
dec_6(<<F_sf:1,
        1:1,
        466:9,
        F_rm:5,
        F_c:4,
        1:1,
        0:1,
        F_rn:5,
        0:1,
        F_flags:4,
        R1/bitstring>>,
      P = {}) ->
    {ccmp,
     [{gpr, {F_rn, F_sf}}, {rm, F_rm}, {flags, F_flags}, {'cond', F_c}],
     R1};
dec_6(<<F_sf:1,
        1:1,
        466:9,
        F_rm:5,
        F_c:4,
        0:1,
        0:1,
        F_rn:5,
        0:1,
        F_flags:4,
        R1/bitstring>>,
      P = {}) ->
    {ccmp,
     [{gpr, {F_rn, F_sf}},
      {gpr, {F_rm, F_sf}},
      {flags, F_flags},
      {'cond', F_c}],
     R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,0:4,R1/bitstring>>, P = {}) ->
    {'b.eq', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,1:4,R1/bitstring>>, P = {}) ->
    {'b.ne', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,2:4,R1/bitstring>>, P = {}) ->
    {'b.hs', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,3:4,R1/bitstring>>, P = {}) ->
    {'b.lo', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,4:4,R1/bitstring>>, P = {}) ->
    {'b.mi', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,5:4,R1/bitstring>>, P = {}) ->
    {'b.pl', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,6:4,R1/bitstring>>, P = {}) ->
    {'b.vs', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,7:4,R1/bitstring>>, P = {}) ->
    {'b.vc', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,8:4,R1/bitstring>>, P = {}) ->
    {'b.hi', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,9:4,R1/bitstring>>, P = {}) ->
    {'b.ls', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,10:4,R1/bitstring>>, P = {}) ->
    {'b.ge', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,11:4,R1/bitstring>>, P = {}) ->
    {'b.lt', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,12:4,R1/bitstring>>, P = {}) ->
    {'b.gt', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,13:4,R1/bitstring>>, P = {}) ->
    {'b.le', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,14:4,R1/bitstring>>, P = {}) ->
    {'b.al', [{target, F_d}], R1};
dec_6(<<84:8,F_d:19/signed-big,0:1,15:4,R1/bitstring>>, P = {}) ->
    {'b.nv', [{target, F_d}], R1};
dec_6(<<5:6,F_d:26/signed-big,R1/bitstring>>, P = {}) ->
    {b, [{target, F_d}], R1};
dec_6(<<37:6,F_d:26/signed-big,R1/bitstring>>, P = {}) ->
    {bl, [{target, F_d}], R1};
dec_6(<<F_sf:1,26:6,0:1,F_d:19/signed-big,F_rd:5,R1/bitstring>>, P = {}) ->
    {cbz, [{gpr, {F_rd, F_sf}}, {target, F_d}], R1};
dec_6(<<F_sf:1,26:6,1:1,F_d:19/signed-big,F_rd:5,R1/bitstring>>, P = {}) ->
    {cbnz, [{gpr, {F_rd, F_sf}}, {target, F_d}], R1};
dec_6(<<F_sf:1,27:6,0:1,F_b:5,F_d:14/signed-big,F_rd:5,R1/bitstring>>, P = {}) ->
    {tbz, [{gpr, {F_rd, F_sf}}, {bit, {F_b, F_sf}}, {target, F_d}], R1};
dec_6(<<F_sf:1,27:6,1:1,F_b:5,F_d:14/signed-big,F_rd:5,R1/bitstring>>, P = {}) ->
    {tbnz, [{gpr, {F_rd, F_sf}}, {bit, {F_b, F_sf}}, {target, F_d}], R1};
dec_6(<<107:7,0:4,31:5,0:6,F_rn:5,0:5,R1/bitstring>>, P = {}) ->
    {br, [{gpr, {F_rn, 1}}], R1};
dec_6(<<107:7,1:4,31:5,0:6,F_rn:5,0:5,R1/bitstring>>, P = {}) ->
    {blr, [{gpr, {F_rn, 1}}], R1};
dec_6(<<107:7,2:4,31:5,0:6,30:5,0:5,R1/bitstring>>, P = {}) ->
    {ret, [], R1};
dec_6(R, P) ->
    dec_7(R, P).
dec_7(<<107:7,2:4,31:5,0:6,F_rn:5,0:5,R1/bitstring>>, P = {}) ->
    {ret, [{gpr, {F_rn, 1}}], R1};
dec_7(<<0:2,
        14:4,
        F_m_k:2,
        0:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(0, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {strb,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,56:6,0:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {sturb,
             [{gpr, {F_rt, 0}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,
        14:4,
        F_m_k:2,
        1:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(0, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrb,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,56:6,1:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldurb,
             [{gpr, {F_rt, 0}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,
        14:4,
        F_m_k:2,
        2:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(0, F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrsb,
             [{gpr, {F_rt, 1}},
              {address,
               {F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,56:6,2:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(2, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldursb,
             [{gpr, {F_rt, 1}}, {unscaled, {2, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,
        14:4,
        F_m_k:2,
        3:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(0, F_m_k, 3, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrsb,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 3, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,56:6,3:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(3, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldursb,
             [{gpr, {F_rt, 0}}, {unscaled, {3, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,
        14:4,
        F_m_k:2,
        0:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(1, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {strh,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,56:6,0:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {sturh,
             [{gpr, {F_rt, 0}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,
        14:4,
        F_m_k:2,
        1:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(1, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrh,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,56:6,1:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldurh,
             [{gpr, {F_rt, 0}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,
        14:4,
        F_m_k:2,
        2:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(1, F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrsh,
             [{gpr, {F_rt, 1}},
              {address,
               {F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,56:6,2:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(2, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldursh,
             [{gpr, {F_rt, 1}}, {unscaled, {2, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,
        14:4,
        F_m_k:2,
        3:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(1, F_m_k, 3, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrsh,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 3, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<1:2,56:6,3:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(3, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldursh,
             [{gpr, {F_rt, 0}}, {unscaled, {3, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<2:2,
        14:4,
        F_m_k:2,
        0:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(2, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<2:2,56:6,0:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{gpr, {F_rt, 0}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<2:2,
        14:4,
        F_m_k:2,
        1:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(2, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{gpr, {F_rt, 0}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<2:2,56:6,1:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{gpr, {F_rt, 0}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<2:2,
        14:4,
        F_m_k:2,
        2:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(2, F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldrsw,
             [{gpr, {F_rt, 1}},
              {address,
               {F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<2:2,56:6,2:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(2, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldursw,
             [{gpr, {F_rt, 1}}, {unscaled, {2, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<3:2,
        14:4,
        F_m_k:2,
        0:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(3, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{gpr, {F_rt, 1}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<3:2,56:6,0:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{gpr, {F_rt, 1}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<3:2,
        14:4,
        F_m_k:2,
        1:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(3, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{gpr, {F_rt, 1}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<3:2,56:6,1:2,0:1,F_m_imm:9/signed-big,0:2,F_m_rn:5,F_rt:5,R1/bitstring>>,
      P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{gpr, {F_rt, 1}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<3:2,
        14:4,
        F_m_k:2,
        2:2,
        F_m_hi:1,
        F_m_rm:5,
        F_m_option:3,
        F_m_s:1,
        F_m_t:2,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        ((F_rt < 24
          andalso
          F_rt band 7 < 6)
         andalso
         (F_m_k =:= 1
          orelse
          F_m_hi =:= 1))
        andalso
        (((((F_m_k =:= 1
             andalso
             F_m_hi =:= 0)
            andalso
            F_m_rm =:= 0)
           andalso
           F_m_option =:= 0)
          andalso
          F_m_s =:= 0)
         andalso
         F_m_t =:= 0
         orelse
         F_m_k =:= 1
         orelse
         (F_m_k =:= 0
          andalso
          F_m_hi =:= 0)
         andalso
         F_m_t =:= 1
         orelse
         (F_m_k =:= 0
          andalso
          F_m_hi =:= 0)
         andalso
         F_m_t =:= 3
         orelse
         (((F_m_k =:= 0
            andalso
            F_m_hi =:= 1)
           andalso
           F_m_t =:= 2)
          andalso
          F_m_option =:= 3)
         andalso
         F_m_s =:= 0
         orelse
         (((F_m_k =:= 0
            andalso
            F_m_hi =:= 1)
           andalso
           F_m_t =:= 2)
          andalso
          F_m_option =:= 3)
         andalso
         F_m_s =:= 1
         orelse
         (((F_m_k =:= 0
            andalso
            F_m_hi =:= 1)
           andalso
           F_m_t =:= 2)
          andalso
          F_m_option band 2 =:= 2)
         andalso
         F_m_s =:= 0
         orelse
         (((F_m_k =:= 0
            andalso
            F_m_hi =:= 1)
           andalso
           F_m_t =:= 2)
          andalso
          F_m_option band 2 =:= 2)
         andalso
         F_m_s =:= 1) ->
    case
        dec_address(3, F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {prfm,
             [{prefetch, F_rt},
              {address,
               {F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_7(<<0:2,24:6,F_d:19/signed-big,F_rt:5,R1/bitstring>>, P = {}) ->
    {ldr, [{gpr, {F_rt, 0}}, {target, F_d}], R1};
dec_7(<<1:2,24:6,F_d:19/signed-big,F_rt:5,R1/bitstring>>, P = {}) ->
    {ldr, [{gpr, {F_rt, 1}}, {target, F_d}], R1};
dec_7(R, P) ->
    dec_8(R, P).
dec_8(<<2:2,24:6,F_d:19/signed-big,F_rt:5,R1/bitstring>>, P = {}) ->
    {ldrsw, [{gpr, {F_rt, 1}}, {target, F_d}], R1};
dec_8(<<0:2,
        10:4,
        0:1,
        0:2,
        0:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {}) ->
    case dec_address2(2, 0, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stnp,
             [{gpr, {F_rt, 0}},
              {gpr, {F_m_rt2, 0}},
              {address2, {0, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<0:2,
        10:4,
        0:1,
        0:2,
        1:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {}) ->
    case dec_address2(2, 0, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldnp,
             [{gpr, {F_rt, 0}},
              {gpr, {F_m_rt2, 0}},
              {address2, {0, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<0:2,
        10:4,
        0:1,
        F_m_k:2,
        0:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(2, F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stp,
             [{gpr, {F_rt, 0}},
              {gpr, {F_m_rt2, 0}},
              {address2, {F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<0:2,
        10:4,
        0:1,
        F_m_k:2,
        1:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(2, F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldp,
             [{gpr, {F_rt, 0}},
              {gpr, {F_m_rt2, 0}},
              {address2, {F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<2:2,
        10:4,
        0:1,
        0:2,
        0:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {}) ->
    case dec_address2(3, 0, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stnp,
             [{gpr, {F_rt, 1}},
              {gpr, {F_m_rt2, 1}},
              {address2, {0, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<2:2,
        10:4,
        0:1,
        0:2,
        1:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {}) ->
    case dec_address2(3, 0, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldnp,
             [{gpr, {F_rt, 1}},
              {gpr, {F_m_rt2, 1}},
              {address2, {0, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<2:2,
        10:4,
        0:1,
        F_m_k:2,
        0:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(3, F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stp,
             [{gpr, {F_rt, 1}},
              {gpr, {F_m_rt2, 1}},
              {address2, {F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<2:2,
        10:4,
        0:1,
        F_m_k:2,
        1:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(3, F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldp,
             [{gpr, {F_rt, 1}},
              {gpr, {F_m_rt2, 1}},
              {address2, {F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<1:2,
        10:4,
        0:1,
        F_m_k:2,
        1:1,
        F_m_imm:7/signed,
        F_m_rt2:5,
        F_m_rn:5,
        F_rt:5,
        R1/bitstring>>,
      P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(2, F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldpsw,
             [{gpr, {F_rt, 1}},
              {gpr, {F_m_rt2, 1}},
              {address2, {F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_8(<<0:2,8:6,0:1,0:1,0:1,F_rs:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stxrb, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<0:2,8:6,0:1,1:1,0:1,31:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldxrb, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<0:2,8:6,0:1,0:1,0:1,F_rs:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlxrb, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<0:2,8:6,0:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldaxrb, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<0:2,8:6,1:1,0:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlrb, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<0:2,8:6,1:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldarb, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<1:2,8:6,0:1,0:1,0:1,F_rs:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stxrh, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<1:2,8:6,0:1,1:1,0:1,31:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldxrh, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<1:2,8:6,0:1,0:1,0:1,F_rs:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlxrh, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<1:2,8:6,0:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldaxrh, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<1:2,8:6,1:1,0:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlrh, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<1:2,8:6,1:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldarh, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<2:2,8:6,0:1,0:1,0:1,F_rs:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stxr, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<2:2,8:6,0:1,1:1,0:1,31:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldxr, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<2:2,8:6,0:1,0:1,1:1,F_rs:5,0:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stxp,
     [{gpr, {F_rs, 0}},
      {gpr, {F_rt, 0}},
      {gpr, {F_rt2, 0}},
      {gprsp, {F_rn, 1}}],
     R1};
dec_8(<<2:2,8:6,0:1,1:1,1:1,31:5,0:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldxp, [{gpr, {F_rt, 0}}, {gpr, {F_rt2, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<2:2,8:6,0:1,0:1,0:1,F_rs:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlxr, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<2:2,8:6,0:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldaxr, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(<<2:2,8:6,0:1,0:1,1:1,F_rs:5,1:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlxp,
     [{gpr, {F_rs, 0}},
      {gpr, {F_rt, 0}},
      {gpr, {F_rt2, 0}},
      {gprsp, {F_rn, 1}}],
     R1};
dec_8(<<2:2,8:6,0:1,1:1,1:1,31:5,1:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldaxp, [{gpr, {F_rt, 0}}, {gpr, {F_rt2, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_8(R, P) ->
    dec_9(R, P).
dec_9(<<2:2,8:6,1:1,0:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlr, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<2:2,8:6,1:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldar, [{gpr, {F_rt, 0}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,0:1,0:1,0:1,F_rs:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stxr, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,0:1,1:1,0:1,31:5,0:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldxr, [{gpr, {F_rt, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,0:1,0:1,1:1,F_rs:5,0:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stxp,
     [{gpr, {F_rs, 0}},
      {gpr, {F_rt, 1}},
      {gpr, {F_rt2, 1}},
      {gprsp, {F_rn, 1}}],
     R1};
dec_9(<<3:2,8:6,0:1,1:1,1:1,31:5,0:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldxp, [{gpr, {F_rt, 1}}, {gpr, {F_rt2, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,0:1,0:1,0:1,F_rs:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlxr, [{gpr, {F_rs, 0}}, {gpr, {F_rt, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,0:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldaxr, [{gpr, {F_rt, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,0:1,0:1,1:1,F_rs:5,1:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlxp,
     [{gpr, {F_rs, 0}},
      {gpr, {F_rt, 1}},
      {gpr, {F_rt2, 1}},
      {gprsp, {F_rn, 1}}],
     R1};
dec_9(<<3:2,8:6,0:1,1:1,1:1,31:5,1:1,F_rt2:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldaxp, [{gpr, {F_rt, 1}}, {gpr, {F_rt2, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,1:1,0:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {stlr, [{gpr, {F_rt, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<3:2,8:6,1:1,1:1,0:1,31:5,1:1,31:5,F_rn:5,F_rt:5,R1/bitstring>>,
      P = {}) ->
    {ldar, [{gpr, {F_rt, 1}}, {gprsp, {F_rn, 1}}], R1};
dec_9(<<212:8,0:3,F_imm:16,0:3,1:2,R1/bitstring>>, P = {}) ->
    {svc, [{imm, F_imm}], R1};
dec_9(<<212:8,0:3,F_imm:16,0:3,2:2,R1/bitstring>>, P = {}) ->
    {hvc, [{imm, F_imm}], R1};
dec_9(<<212:8,0:3,F_imm:16,0:3,3:2,R1/bitstring>>, P = {}) ->
    {smc, [{imm, F_imm}], R1};
dec_9(<<212:8,1:3,F_imm:16,0:3,0:2,R1/bitstring>>, P = {}) ->
    {brk, [{imm, F_imm}], R1};
dec_9(<<212:8,2:3,F_imm:16,0:3,0:2,R1/bitstring>>, P = {}) ->
    {hlt, [{imm, F_imm}], R1};
dec_9(<<872498:20,0:7,31:5,R1/bitstring>>, P = {}) ->
    {nop, [], R1};
dec_9(<<872498:20,1:7,31:5,R1/bitstring>>, P = {}) ->
    {yield, [], R1};
dec_9(<<872498:20,2:7,31:5,R1/bitstring>>, P = {}) ->
    {wfe, [], R1};
dec_9(<<872498:20,3:7,31:5,R1/bitstring>>, P = {}) ->
    {wfi, [], R1};
dec_9(<<872498:20,4:7,31:5,R1/bitstring>>, P = {}) ->
    {sev, [], R1};
dec_9(<<872498:20,5:7,31:5,R1/bitstring>>, P = {}) ->
    {sevl, [], R1};
dec_9(<<872498:20,F_n:7,31:5,R1/bitstring>>, P = {}) ->
    {hint, [{n, F_n}], R1};
dec_9(<<872499:20,15:4,2:3,31:5,R1/bitstring>>, P = {}) ->
    {clrex, [], R1};
dec_9(<<872499:20,15:4,6:3,31:5,R1/bitstring>>, P = {}) ->
    {isb, [], R1};
dec_9(<<872499:20,F_n:4,4:3,31:5,R1/bitstring>>, P = {}) when F_n band 3 =/= 0 ->
    {dsb, [{barrier, F_n}], R1};
dec_9(<<872499:20,F_n:4,5:3,31:5,R1/bitstring>>, P = {}) when F_n band 3 =/= 0 ->
    {dmb, [{barrier, F_n}], R1};
dec_9(<<852:10,3:2,23056:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {mrs, [{gpr, {F_rt, 1}}, nzcv], R1};
dec_9(<<852:10,1:2,23056:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {msr, [nzcv, {gpr, {F_rt, 1}}], R1};
dec_9(R, P) ->
    dec_10(R, P).
dec_10(<<852:10,3:2,23072:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {mrs, [{gpr, {F_rt, 1}}, fpcr], R1};
dec_10(<<852:10,1:2,23072:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {msr, [fpcr, {gpr, {F_rt, 1}}], R1};
dec_10(<<852:10,3:2,23073:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {mrs, [{gpr, {F_rt, 1}}, fpsr], R1};
dec_10(<<852:10,1:2,23073:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {msr, [fpsr, {gpr, {F_rt, 1}}], R1};
dec_10(<<852:10,3:2,24194:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {mrs, [{gpr, {F_rt, 1}}, tpidr_el0], R1};
dec_10(<<852:10,1:2,24194:15,F_rt:5,R1/bitstring>>, P = {}) ->
    {msr, [tpidr_el0, {gpr, {F_rt, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,0:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,1:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fabs, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,2:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fneg, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,3:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fsqrt, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,8:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frintn, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,9:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frintp, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,10:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frintm, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,11:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frintz, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,12:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frinta, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,14:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frintx, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<60:9,F_sz:1,1:1,15:6,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {frinti, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_10(<<30:8,3:2,1:1,1:4,0:2,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvt, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 1}}], R1};
dec_10(<<30:8,3:2,1:1,1:4,1:2,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvt, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 1}}], R1};
dec_10(<<30:8,0:2,1:1,1:4,3:2,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvt, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}], R1};
dec_10(<<30:8,0:2,1:1,1:4,1:2,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvt, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 2}}], R1};
dec_10(<<30:8,1:2,1:1,1:4,3:2,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvt, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 3}}], R1};
dec_10(<<30:8,1:2,1:1,1:4,0:2,16:5,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvt, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}], R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,0:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmul,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,1:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fdiv,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,2:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fadd,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,3:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fsub,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,4:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmax,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,5:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmin,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(<<60:9,F_sz:1,1:1,F_rm:5,6:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmaxnm,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_10(R, P) ->
    dec_11(R, P).
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,7:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fminnm,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,8:4,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fnmul,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,8:6,F_rn:5,0:1,0:4,R1/bitstring>>, P = {}) ->
    {fcmp, [{fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}], R1};
dec_11(<<60:9,F_sz:1,1:1,0:5,8:6,F_rn:5,0:1,8:4,R1/bitstring>>, P = {}) ->
    {fcmp, [{fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,F_c:4,1:2,F_rn:5,0:1,F_flags:4,R1/bitstring>>,
       P = {}) ->
    {fccmp,
     [{fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {flags, F_flags},
      {'cond', F_c}],
     R1};
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,8:6,F_rn:5,1:1,0:4,R1/bitstring>>, P = {}) ->
    {fcmpe, [{fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}], R1};
dec_11(<<60:9,F_sz:1,1:1,0:5,8:6,F_rn:5,1:1,8:4,R1/bitstring>>, P = {}) ->
    {fcmpe, [{fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,F_c:4,1:2,F_rn:5,1:1,F_flags:4,R1/bitstring>>,
       P = {}) ->
    {fccmpe,
     [{fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {flags, F_flags},
      {'cond', F_c}],
     R1};
dec_11(<<60:9,F_sz:1,1:1,F_rm:5,F_c:4,3:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcsel,
     [{fpr, {F_rd, F_sz, 1}},
      {fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {'cond', F_c}],
     R1};
dec_11(<<60:9,F_sz:1,1:1,F_imm:8,128:8,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{fpr, {F_rd, F_sz, 1}}, {fimm, F_imm}], R1};
dec_11(<<62:9,F_sz:1,0:1,F_rm:5,0:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fmadd,
     [{fpr, {F_rd, F_sz, 1}},
      {fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {fpr, {F_ra, F_sz, 1}}],
     R1};
dec_11(<<62:9,F_sz:1,0:1,F_rm:5,1:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fmsub,
     [{fpr, {F_rd, F_sz, 1}},
      {fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {fpr, {F_ra, F_sz, 1}}],
     R1};
dec_11(<<62:9,F_sz:1,1:1,F_rm:5,0:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fnmadd,
     [{fpr, {F_rd, F_sz, 1}},
      {fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {fpr, {F_ra, F_sz, 1}}],
     R1};
dec_11(<<62:9,F_sz:1,1:1,F_rm:5,1:1,F_ra:5,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fnmsub,
     [{fpr, {F_rd, F_sz, 1}},
      {fpr, {F_rn, F_sz, 1}},
      {fpr, {F_rm, F_sz, 1}},
      {fpr, {F_ra, F_sz, 1}}],
     R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,0:2,0:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtns, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,0:2,1:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtnu, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,1:2,0:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtps, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,1:2,1:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtpu, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,2:2,0:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtms, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,2:2,1:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtmu, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,3:2,0:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzs, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,3:2,1:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzu, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,0:2,4:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtas, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,0:2,2:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {scvtf, [{fpr, {F_rd, F_sz, 1}}, {gpr, {F_rn, F_sf}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,0:1,0:2,2:3,F_scale6:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_sf =:= 1
        orelse
        F_scale6 >= 32 ->
    {scvtf,
     [{fpr, {F_rd, F_sz, 1}}, {gpr, {F_rn, F_sf}}, {fbits, F_scale6}],
     R1};
dec_11(<<F_sf:1,60:8,F_sz:1,0:1,3:2,0:3,F_scale6:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_sf =:= 1
        orelse
        F_scale6 >= 32 ->
    {fcvtzs,
     [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}, {fbits, F_scale6}],
     R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,0:2,5:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtau, [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,1:1,0:2,3:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ucvtf, [{fpr, {F_rd, F_sz, 1}}, {gpr, {F_rn, F_sf}}], R1};
dec_11(<<F_sf:1,60:8,F_sz:1,0:1,0:2,3:3,F_scale6:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_sf =:= 1
        orelse
        F_scale6 >= 32 ->
    {ucvtf,
     [{fpr, {F_rd, F_sz, 1}}, {gpr, {F_rn, F_sf}}, {fbits, F_scale6}],
     R1};
dec_11(<<F_sf:1,60:8,F_sz:1,0:1,3:2,1:3,F_scale6:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_sf =:= 1
        orelse
        F_scale6 >= 32 ->
    {fcvtzu,
     [{gpr, {F_rd, F_sf}}, {fpr, {F_rn, F_sz, 1}}, {fbits, F_scale6}],
     R1};
dec_11(R, P) ->
    dec_12(R, P).
dec_12(<<0:1,30:7,0:2,1:1,0:2,6:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{gpr, {F_rd, 0}}, {fpr, {F_rn, 2}}], R1};
dec_12(<<0:1,30:7,0:2,1:1,0:2,7:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{fpr, {F_rd, 2}}, {gpr, {F_rn, 0}}], R1};
dec_12(<<1:1,30:7,1:2,1:1,0:2,6:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{gpr, {F_rd, 1}}, {fpr, {F_rn, 3}}], R1};
dec_12(<<1:1,30:7,1:2,1:1,0:2,7:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{fpr, {F_rd, 3}}, {gpr, {F_rn, 1}}], R1};
dec_12(<<1:1,30:7,2:2,1:1,1:2,6:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{gpr, {F_rd, 1}}, {ve, {F_rn, 3}}], R1};
dec_12(<<1:1,30:7,2:2,1:1,1:2,7:3,0:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmov, [{ve, {F_rd, 3}}, {gpr, {F_rn, 1}}], R1};
dec_12(<<0:2,
         15:4,
         F_m_k:2,
         0:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(0, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{fpr, {F_rt, 0}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         15:4,
         F_m_k:2,
         1:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(0, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{fpr, {F_rt, 0}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         60:6,
         0:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{fpr, {F_rt, 0}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         60:6,
         1:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{fpr, {F_rt, 0}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<1:2,
         15:4,
         F_m_k:2,
         0:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(1, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{fpr, {F_rt, 1}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<1:2,
         15:4,
         F_m_k:2,
         1:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(1, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{fpr, {F_rt, 1}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<1:2,
         60:6,
         0:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{fpr, {F_rt, 1}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<1:2,
         60:6,
         1:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{fpr, {F_rt, 1}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<2:2,
         15:4,
         F_m_k:2,
         0:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(2, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{fpr, {F_rt, 2}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<2:2,
         15:4,
         F_m_k:2,
         1:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(2, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{fpr, {F_rt, 2}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<2:2,
         60:6,
         0:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{fpr, {F_rt, 2}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<2:2,
         60:6,
         1:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{fpr, {F_rt, 2}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<3:2,
         15:4,
         F_m_k:2,
         0:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(3, F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{fpr, {F_rt, 3}},
              {address,
               {F_m_k, 0, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<3:2,
         15:4,
         F_m_k:2,
         1:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(3, F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{fpr, {F_rt, 3}},
              {address,
               {F_m_k, 1, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<3:2,
         60:6,
         0:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(0, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{fpr, {F_rt, 3}}, {unscaled, {0, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<3:2,
         60:6,
         1:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(1, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{fpr, {F_rt, 3}}, {unscaled, {1, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         15:4,
         F_m_k:2,
         2:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(4, F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {str,
             [{fpr, {F_rt, 4}},
              {address,
               {F_m_k, 2, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         15:4,
         F_m_k:2,
         3:2,
         F_m_hi:1,
         F_m_rm:5,
         F_m_option:3,
         F_m_s:1,
         F_m_t:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        ((((F_m_k =:= 1
            andalso
            F_m_hi =:= 0)
           andalso
           F_m_rm =:= 0)
          andalso
          F_m_option =:= 0)
         andalso
         F_m_s =:= 0)
        andalso
        F_m_t =:= 0
        orelse
        F_m_k =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 1
        orelse
        (F_m_k =:= 0
         andalso
         F_m_hi =:= 0)
        andalso
        F_m_t =:= 3
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option =:= 3)
        andalso
        F_m_s =:= 1
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 0
        orelse
        (((F_m_k =:= 0
           andalso
           F_m_hi =:= 1)
          andalso
          F_m_t =:= 2)
         andalso
         F_m_option band 2 =:= 2)
        andalso
        F_m_s =:= 1 ->
    case
        dec_address(4, F_m_k, 3, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t,
                    F_m_rn, P, R1)
    of
        {F_m_ext, R2} ->
            {ldr,
             [{fpr, {F_rt, 4}},
              {address,
               {F_m_k, 3, F_m_hi, F_m_rm, F_m_option, F_m_s, F_m_t, F_m_rn,
                F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         60:6,
         2:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(2, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stur,
             [{fpr, {F_rt, 4}}, {unscaled, {2, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         60:6,
         3:2,
         0:1,
         F_m_imm:9/signed-big,
         0:2,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_imm =:= 0
        orelse
        F_m_imm =/= 0 ->
    case dec_unscaled(3, F_m_imm, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldur,
             [{fpr, {F_rt, 4}}, {unscaled, {3, F_m_imm, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,28:6,F_d:19/signed-big,F_rt:5,R1/bitstring>>, P = {}) ->
    {ldr, [{fpr, {F_rt, 2}}, {target, F_d}], R1};
dec_12(<<0:2,
         11:4,
         0:1,
         0:2,
         0:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {}) ->
    case dec_address2(2, 0, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stnp,
             [{fpr, {F_rt, 2}},
              {fpr, {F_m_rt2, 2}},
              {address2, {0, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         11:4,
         0:1,
         0:2,
         1:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {}) ->
    case dec_address2(2, 0, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldnp,
             [{fpr, {F_rt, 2}},
              {fpr, {F_m_rt2, 2}},
              {address2, {0, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(<<0:2,
         11:4,
         0:1,
         F_m_k:2,
         0:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(2, F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stp,
             [{fpr, {F_rt, 2}},
              {fpr, {F_m_rt2, 2}},
              {address2, {F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_12(R, P) ->
    dec_13(R, P).
dec_13(<<0:2,
         11:4,
         0:1,
         F_m_k:2,
         1:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(2, F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldp,
             [{fpr, {F_rt, 2}},
              {fpr, {F_m_rt2, 2}},
              {address2, {F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<1:2,28:6,F_d:19/signed-big,F_rt:5,R1/bitstring>>, P = {}) ->
    {ldr, [{fpr, {F_rt, 3}}, {target, F_d}], R1};
dec_13(<<1:2,
         11:4,
         0:1,
         0:2,
         0:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {}) ->
    case dec_address2(3, 0, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stnp,
             [{fpr, {F_rt, 3}},
              {fpr, {F_m_rt2, 3}},
              {address2, {0, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<1:2,
         11:4,
         0:1,
         0:2,
         1:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {}) ->
    case dec_address2(3, 0, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldnp,
             [{fpr, {F_rt, 3}},
              {fpr, {F_m_rt2, 3}},
              {address2, {0, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<1:2,
         11:4,
         0:1,
         F_m_k:2,
         0:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(3, F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stp,
             [{fpr, {F_rt, 3}},
              {fpr, {F_m_rt2, 3}},
              {address2, {F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<1:2,
         11:4,
         0:1,
         F_m_k:2,
         1:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(3, F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldp,
             [{fpr, {F_rt, 3}},
              {fpr, {F_m_rt2, 3}},
              {address2, {F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<2:2,28:6,F_d:19/signed-big,F_rt:5,R1/bitstring>>, P = {}) ->
    {ldr, [{fpr, {F_rt, 4}}, {target, F_d}], R1};
dec_13(<<2:2,
         11:4,
         0:1,
         0:2,
         0:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {}) ->
    case dec_address2(4, 0, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stnp,
             [{fpr, {F_rt, 4}},
              {fpr, {F_m_rt2, 4}},
              {address2, {0, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<2:2,
         11:4,
         0:1,
         0:2,
         1:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {}) ->
    case dec_address2(4, 0, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldnp,
             [{fpr, {F_rt, 4}},
              {fpr, {F_m_rt2, 4}},
              {address2, {0, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<2:2,
         11:4,
         0:1,
         F_m_k:2,
         0:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(4, F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {stp,
             [{fpr, {F_rt, 4}},
              {fpr, {F_m_rt2, 4}},
              {address2, {F_m_k, 0, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<2:2,
         11:4,
         0:1,
         F_m_k:2,
         1:1,
         F_m_imm:7/signed,
         F_m_rt2:5,
         F_m_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_m_k =/= 0
        andalso
        (F_m_k =:= 2
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 2
         orelse
         F_m_k =:= 0
         andalso
         F_m_imm =:= 0
         orelse
         F_m_k =:= 0
         orelse
         F_m_k =:= 1
         orelse
         F_m_k =:= 3) ->
    case dec_address2(4, F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, P, R1) of
        {F_m_ext, R2} ->
            {ldp,
             [{fpr, {F_rt, 4}},
              {fpr, {F_m_rt2, 4}},
              {address2, {F_m_k, 1, F_m_imm, F_m_rt2, F_m_rn, F_m_ext}}],
             R2};
        _ ->
            error
    end;
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         0:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {shadd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         0:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uhadd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         1:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sqadd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<1:2,0:1,30:5,F_size:2,1:1,F_rm:5,1:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqadd,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         1:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {uqadd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<1:2,1:1,30:5,F_size:2,1:1,F_rm:5,1:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqadd,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         2:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {srhadd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         2:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {urhadd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         4:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {shsub,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         4:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uhsub,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         5:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sqsub,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<1:2,0:1,30:5,F_size:2,1:1,F_rm:5,5:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqsub,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         5:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {uqsub,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<1:2,1:1,30:5,F_size:2,1:1,F_rm:5,5:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqsub,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         6:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmgt,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<1:2,0:1,30:5,3:2,1:1,F_rm:5,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cmgt, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_13(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         6:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmhi,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(<<1:2,1:1,30:5,3:2,1:1,F_rm:5,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cmhi, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_13(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         7:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmge,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_13(R, P) ->
    dec_14(R, P).
dec_14(<<1:2,0:1,30:5,3:2,1:1,F_rm:5,7:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cmge, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         7:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmhs,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,1:1,30:5,3:2,1:1,F_rm:5,7:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cmhs, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         12:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smax,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         12:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umax,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         13:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smin,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         13:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umin,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         14:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sabd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         14:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uabd,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         16:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {add,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,0:1,30:5,3:2,1:1,F_rm:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {add, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         16:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sub,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,1:1,30:5,3:2,1:1,F_rm:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sub, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         17:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmtst,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,0:1,30:5,3:2,1:1,F_rm:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cmtst, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         17:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmeq,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,1:1,30:5,3:2,1:1,F_rm:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cmeq, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         19:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {mul,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<0:1,F_q:1,1:1,14:5,0:2,1:1,F_rm:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {pmul,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         22:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmulh,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,0:1,30:5,F_size:2,1:1,F_rm:5,22:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmulh,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         22:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqrdmulh,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,1:1,30:5,F_size:2,1:1,F_rm:5,22:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqrdmulh,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         8:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,0:1,30:5,3:2,1:1,F_rm:5,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         9:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sqshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,0:1,30:5,F_size:2,1:1,F_rm:5,9:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshl,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         10:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {srshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(<<1:2,0:1,30:5,3:2,1:1,F_rm:5,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srshl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_14(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         11:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sqrshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_14(R, P) ->
    dec_15(R, P).
dec_15(<<1:2,0:1,30:5,F_size:2,1:1,F_rm:5,11:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshl,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         8:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {ushl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<1:2,1:1,30:5,3:2,1:1,F_rm:5,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         9:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {uqshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<1:2,1:1,30:5,F_size:2,1:1,F_rm:5,9:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshl,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         10:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {urshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<1:2,1:1,30:5,3:2,1:1,F_rm:5,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {urshl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {fpr, {F_rm, 3}}], R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         11:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {uqrshl,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<1:2,1:1,30:5,F_size:2,1:1,F_rm:5,11:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshl,
     [{fpr, {F_rd, F_size, 0}},
      {fpr, {F_rn, F_size, 0}},
      {fpr, {F_rm, F_size, 0}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         15:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {saba,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         15:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uaba,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         18:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {mla,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         18:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {mls,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         20:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smaxp,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         20:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umaxp,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         21:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sminp,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         21:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uminp,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         23:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {addp,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_15(<<1555566:22,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {addp, [{fpr, {F_rd, 3}}, {vt, {F_rn, 7}}], R1};
dec_15(<<0:1,F_q:1,117:9,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {})
    when F_rm =:= F_rn ->
    {mov, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {rm, F_rm}], R1};
dec_15(<<0:1,F_q:1,0:1,14:5,0:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {'and',
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,0:1,14:5,1:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {bic,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,0:1,14:5,2:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {orr,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,0:1,14:5,3:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {orn,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,1:1,14:5,0:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {eor,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,1:1,14:5,1:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {'bsl',
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,1:1,14:5,2:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {bit,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,F_q:1,1:1,14:5,3:2,1:1,F_rm:5,7:6,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {bif,
     [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {vt, {F_q, F_rm, 0}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         24:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmaxnm,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_15(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         24:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fminnm,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_15(R, P) ->
    dec_16(R, P).
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         26:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fadd,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         26:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fsub,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         26:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fabd,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<1:2,
         1:1,
         30:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         26:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fabd,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         27:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmul,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         28:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmeq,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<1:2,
         0:1,
         30:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         28:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fcmeq,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         28:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmge,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<1:2,
         1:1,
         30:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         28:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fcmge,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         28:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmgt,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<1:2,
         1:1,
         30:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         28:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fcmgt,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         29:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {facge,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<1:2,
         1:1,
         30:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         29:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {facge,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         29:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {facgt,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<1:2,
         1:1,
         30:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         29:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {facgt,
     [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, {fpr, {F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         30:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmax,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         30:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmin,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         31:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fdiv,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         24:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmaxnmp,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<126:8,0:1,F_sz:1,24:5,12:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmaxnmp, [{fpr, {F_rd, F_sz, 1}}, {vt, {F_rn, F_sz, 128}}], R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         24:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fminnmp,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<126:8,1:1,F_sz:1,24:5,12:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fminnmp, [{fpr, {F_rd, F_sz, 1}}, {vt, {F_rn, F_sz, 128}}], R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         26:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {faddp,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<126:8,0:1,F_sz:1,24:5,13:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {faddp, [{fpr, {F_rd, F_sz, 1}}, {vt, {F_rn, F_sz, 128}}], R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         30:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmaxp,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<126:8,0:1,F_sz:1,24:5,15:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmaxp, [{fpr, {F_rd, F_sz, 1}}, {vt, {F_rn, F_sz, 128}}], R1};
dec_16(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         30:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fminp,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<126:8,1:1,F_sz:1,24:5,15:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fminp, [{fpr, {F_rd, F_sz, 1}}, {vt, {F_rn, F_sz, 128}}], R1};
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         1:1,
         F_rm:5,
         25:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmla,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         1:1,
         F_rm:5,
         25:5,
         1:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fmls,
     [{vt, {F_q, F_rd, F_sz, 1}},
      {vt, {F_q, F_rn, F_sz, 1}},
      {vt, {F_q, F_rm, F_sz, 1}}],
     R1};
dec_16(R, P) ->
    dec_17(R, P).
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,0:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size < 3 ->
    {rev64, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,0:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size < 2 ->
    {rev32, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,0:2,16:5,1:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rev16, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,4:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {cls, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,4:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {clz, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,0:2,16:5,5:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {cnt, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,11:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {abs, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<1:2,0:1,30:5,3:2,16:5,11:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {abs, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,11:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {neg, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<1:2,1:1,30:5,3:2,16:5,11:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {neg, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,7:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sqabs, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<1:2,0:1,30:5,F_size:2,16:5,7:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqabs, [{fpr, {F_rd, F_size, 0}}, {fpr, {F_rn, F_size, 0}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,7:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {sqneg, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<1:2,1:1,30:5,F_size:2,16:5,7:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqneg, [{fpr, {F_rd, F_size, 0}}, {fpr, {F_rn, F_size, 0}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,8:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmgt, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}, '#0'], R1};
dec_17(<<1:2,0:1,30:5,3:2,16:5,8:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {cmgt, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, '#0'], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,8:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmge, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}, '#0'], R1};
dec_17(<<1:2,1:1,30:5,3:2,16:5,8:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {cmge, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, '#0'], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,9:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmeq, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}, '#0'], R1};
dec_17(<<1:2,0:1,30:5,3:2,16:5,9:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {cmeq, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, '#0'], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,9:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmle, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}, '#0'], R1};
dec_17(<<1:2,1:1,30:5,3:2,16:5,9:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {cmle, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, '#0'], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,10:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {cmlt, [{vt, {F_q, F_rd, F_size}}, {vt, {F_q, F_rn, F_size}}, '#0'], R1};
dec_17(<<1:2,0:1,30:5,3:2,16:5,10:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {cmlt, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, '#0'], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,0:2,16:5,5:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {mvn, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,1:2,16:5,5:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rbit, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,2:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {saddlp, [{vt, {F_q, F_rd, F_size, 64}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,0:1,14:5,F_size:2,16:5,6:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sadalp, [{vt, {F_q, F_rd, F_size, 64}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,2:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uaddlp, [{vt, {F_q, F_rd, F_size, 64}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(<<0:1,F_q:1,1:1,14:5,F_size:2,16:5,6:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uadalp, [{vt, {F_q, F_rd, F_size, 64}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_17(R, P) ->
    dec_18(R, P).
dec_18(<<0:1,0:1,0:1,14:5,F_size:2,16:5,18:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {xtn, [{vt, {F_rd, F_size, 0}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<0:1,1:1,0:1,14:5,F_size:2,16:5,18:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {xtn2, [{vt, {F_rd, F_size, 32}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<0:1,0:1,1:1,14:5,F_size:2,16:5,18:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sqxtun, [{vt, {F_rd, F_size, 0}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<0:1,1:1,1:1,14:5,F_size:2,16:5,18:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sqxtun2, [{vt, {F_rd, F_size, 32}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<1:2,1:1,30:5,F_size:2,16:5,18:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sqxtun, [{fpr, {F_rd, F_size, 0}}, {fpr, {F_rn, F_size, 32}}], R1};
dec_18(<<0:1,0:1,0:1,14:5,F_size:2,16:5,20:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sqxtn, [{vt, {F_rd, F_size, 0}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<0:1,1:1,0:1,14:5,F_size:2,16:5,20:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sqxtn2, [{vt, {F_rd, F_size, 32}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<1:2,0:1,30:5,F_size:2,16:5,20:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sqxtn, [{fpr, {F_rd, F_size, 0}}, {fpr, {F_rn, F_size, 32}}], R1};
dec_18(<<0:1,0:1,1:1,14:5,F_size:2,16:5,20:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uqxtn, [{vt, {F_rd, F_size, 0}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<0:1,1:1,1:1,14:5,F_size:2,16:5,20:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uqxtn2, [{vt, {F_rd, F_size, 32}}, {vt, {F_rn, F_size, 96}}], R1};
dec_18(<<1:2,1:1,30:5,F_size:2,16:5,20:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uqxtn, [{fpr, {F_rd, F_size, 0}}, {fpr, {F_rn, F_size, 32}}], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         24:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frintn, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         24:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frintp, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         25:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frintm, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         25:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frintz, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         24:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frinta, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         25:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frintx, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         25:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {frinti, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         15:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fabs, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         15:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fneg, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         31:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fsqrt, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         12:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmgt,
     [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}, '#0.0'],
     R1};
dec_18(<<1:2,0:1,30:5,1:1,F_sz:1,16:5,12:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcmgt, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         12:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmge,
     [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}, '#0.0'],
     R1};
dec_18(<<1:2,1:1,30:5,1:1,F_sz:1,16:5,12:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcmge, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         13:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmeq,
     [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}, '#0.0'],
     R1};
dec_18(<<1:2,0:1,30:5,1:1,F_sz:1,16:5,13:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcmeq, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_18(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         13:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmle,
     [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}, '#0.0'],
     R1};
dec_18(<<1:2,1:1,30:5,1:1,F_sz:1,16:5,13:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcmle, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_18(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         14:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcmlt,
     [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}, '#0.0'],
     R1};
dec_18(R, P) ->
    dec_19(R, P).
dec_19(<<1:2,0:1,30:5,1:1,F_sz:1,16:5,14:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcmlt, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}, '#0.0'], R1};
dec_19(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         26:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtns, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,0:1,30:5,0:1,F_sz:1,16:5,26:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtns, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         26:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtps, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,0:1,30:5,1:1,F_sz:1,16:5,26:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtps, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         27:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtms, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,0:1,30:5,0:1,F_sz:1,16:5,27:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtms, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         0:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         27:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtzs, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,0:1,30:5,1:1,F_sz:1,16:5,27:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzs, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         28:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtas, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,0:1,30:5,0:1,F_sz:1,16:5,28:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtas, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         0:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         29:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {scvtf, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,0:1,30:5,0:1,F_sz:1,16:5,29:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {scvtf, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         26:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtnu, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,1:1,30:5,0:1,F_sz:1,16:5,26:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtnu, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         26:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtpu, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,1:1,30:5,1:1,F_sz:1,16:5,26:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtpu, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         27:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtmu, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,1:1,30:5,0:1,F_sz:1,16:5,27:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtmu, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         1:1,
         14:5,
         1:1,
         F_sz:1,
         16:5,
         27:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtzu, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,1:1,30:5,1:1,F_sz:1,16:5,27:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzu, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         28:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {fcvtau, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,1:1,30:5,0:1,F_sz:1,16:5,28:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtau, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,
         F_q:1,
         1:1,
         14:5,
         0:1,
         F_sz:1,
         16:5,
         29:5,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_sz =:= 0
        orelse
        F_q =:= 1 ->
    {ucvtf, [{vt, {F_q, F_rd, F_sz, 1}}, {vt, {F_q, F_rn, F_sz, 1}}], R1};
dec_19(<<1:2,1:1,30:5,0:1,F_sz:1,16:5,29:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ucvtf, [{fpr, {F_rd, F_sz, 1}}, {fpr, {F_rn, F_sz, 1}}], R1};
dec_19(<<0:1,0:1,0:1,14:5,0:1,F_sz:1,16:5,23:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtl, [{vt, {F_rd, F_sz, 160}}, {vt, {F_rn, F_sz, 64}}], R1};
dec_19(<<0:1,0:1,0:1,14:5,0:1,F_sz:1,16:5,22:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtn, [{vt, {F_rd, F_sz, 64}}, {vt, {F_rn, F_sz, 160}}], R1};
dec_19(<<0:1,1:1,0:1,14:5,0:1,F_sz:1,16:5,23:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtl2, [{vt, {F_rd, F_sz, 160}}, {vt, {F_rn, F_sz, 96}}], R1};
dec_19(<<0:1,1:1,0:1,14:5,0:1,F_sz:1,16:5,22:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtn2, [{vt, {F_rd, F_sz, 96}}, {vt, {F_rn, F_sz, 160}}], R1};
dec_19(<<0:1,F_q:1,0:1,14:5,F_size:2,24:5,10:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {smaxv, [{fpr, {F_rd, F_size, 0}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_19(R, P) ->
    dec_20(R, P).
dec_20(<<0:1,F_q:1,1:1,14:5,F_size:2,24:5,10:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {umaxv, [{fpr, {F_rd, F_size, 0}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_20(<<0:1,F_q:1,0:1,14:5,F_size:2,24:5,26:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {sminv, [{fpr, {F_rd, F_size, 0}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_20(<<0:1,F_q:1,1:1,14:5,F_size:2,24:5,26:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {uminv, [{fpr, {F_rd, F_size, 0}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_20(<<0:1,F_q:1,0:1,14:5,F_size:2,24:5,27:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {addv, [{fpr, {F_rd, F_size, 0}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_20(<<0:1,F_q:1,0:1,14:5,F_size:2,24:5,3:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {saddlv, [{fpr, {F_rd, F_size, 32}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_20(<<0:1,F_q:1,1:1,14:5,F_size:2,24:5,3:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_size < 2
        orelse
        F_size =:= 2
        andalso
        F_q =:= 1 ->
    {uaddlv, [{fpr, {F_rd, F_size, 32}}, {vt, {F_q, F_rn, F_size}}], R1};
dec_20(<<110:8,0:1,0:1,24:5,12:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmaxnmv, [{fpr, {F_rd, 2}}, {vt, {F_rn, 5}}], R1};
dec_20(<<110:8,1:1,0:1,24:5,12:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fminnmv, [{fpr, {F_rd, 2}}, {vt, {F_rn, 5}}], R1};
dec_20(<<110:8,0:1,0:1,24:5,15:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fmaxv, [{fpr, {F_rd, 2}}, {vt, {F_rn, 5}}], R1};
dec_20(<<110:8,1:1,0:1,24:5,15:5,2:2,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fminv, [{fpr, {F_rd, 2}}, {vt, {F_rn, 5}}], R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         0:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {saddl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         0:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uaddl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         2:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {ssubl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         2:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {usubl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         5:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sabal,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         5:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uabal,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         7:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sabdl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         7:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uabdl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         8:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smlal,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         8:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umlal,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         10:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smlsl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         10:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umlsl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         12:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smull,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         12:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umull,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         9:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmlal,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         11:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmlsl,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         13:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmull,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 0}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,0:1,0:1,14:5,0:2,1:1,F_rm:5,14:4,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {pmull, [{vt, {F_rd, 3}}, {vt, {F_rn, 0}}, {vt, {F_rm, 0}}], R1};
dec_20(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         1:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {saddw,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         1:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uaddw,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_20(R, P) ->
    dec_21(R, P).
dec_21(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         3:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {ssubw,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_21(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         3:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {usubw,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 0}}],
     R1};
dec_21(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         4:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {addhn,
     [{vt, {F_rd, F_size, 0}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_21(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         4:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {raddhn,
     [{vt, {F_rd, F_size, 0}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_21(<<0:1,
         0:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         6:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {subhn,
     [{vt, {F_rd, F_size, 0}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_21(<<0:1,
         0:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         6:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {rsubhn,
     [{vt, {F_rd, F_size, 0}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         0:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {saddl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         0:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uaddl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         2:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {ssubl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         2:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {usubl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         5:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sabal2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         5:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uabal2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         7:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {sabdl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         7:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uabdl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         8:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smlal2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         8:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umlal2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         10:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smlsl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         10:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umlsl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         12:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {smull2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         12:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {umull2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         9:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmlal2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         11:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmlsl2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         13:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size =:= 1
        orelse
        F_size =:= 2 ->
    {sqdmull2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 32}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,1:1,0:1,14:5,0:2,1:1,F_rm:5,14:4,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {pmull2, [{vt, {F_rd, 3}}, {vt, {F_rn, 1}}, {vt, {F_rm, 1}}], R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         1:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {saddw2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         1:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {uaddw2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         3:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {ssubw2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         3:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {usubw2,
     [{vt, {F_rd, F_size, 96}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 32}}],
     R1};
dec_21(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         4:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {addhn2,
     [{vt, {F_rd, F_size, 32}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_21(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         4:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {raddhn2,
     [{vt, {F_rd, F_size, 32}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_21(R, P) ->
    dec_22(R, P).
dec_22(<<0:1,
         1:1,
         0:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         6:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {subhn2,
     [{vt, {F_rd, F_size, 32}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_22(<<0:1,
         1:1,
         1:1,
         14:5,
         F_size:2,
         1:1,
         F_rm:5,
         6:4,
         0:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_size =/= 3 ->
    {rsubhn2,
     [{vt, {F_rd, F_size, 32}},
      {vt, {F_rn, F_size, 96}},
      {vt, {F_rm, F_size, 96}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         8:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mul,
     [{vt, {F_q, F_rd, 1}},
      {vt, {F_q, F_rn, 1}},
      {ve, {F_rm, 2}},
      {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         0:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mla,
     [{vt, {F_q, F_rd, 1}},
      {vt, {F_q, F_rn, 1}},
      {ve, {F_rm, 2}},
      {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         4:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mls,
     [{vt, {F_q, F_rd, 1}},
      {vt, {F_q, F_rn, 1}},
      {ve, {F_rm, 2}},
      {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         12:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmulh,
     [{vt, {F_q, F_rd, 1}},
      {vt, {F_q, F_rn, 1}},
      {ve, {F_rm, 2}},
      {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         13:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqrdmulh,
     [{vt, {F_q, F_rd, 1}},
      {vt, {F_q, F_rn, 1}},
      {ve, {F_rm, 2}},
      {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlal,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlal,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlsl,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlsl,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smull,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umull,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         3:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlal,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         7:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlsl,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         0:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         11:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmull,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlal2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlal2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlsl2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlsl2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smull2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         1:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umull2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         3:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlal2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         7:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlsl2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         1:1,
         0:1,
         15:5,
         1:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         11:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmull2,
     [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {ve, {F_rm, 2}}, {i, {F_H, F_L, F_M}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         8:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mul,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         0:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mla,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         4:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mls,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         12:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmulh,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_22(<<0:1,
         F_q:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         13:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqrdmulh,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_22(R, P) ->
    dec_23(R, P).
dec_23(<<0:1,
         0:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlal,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlal,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlsl,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlsl,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smull,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umull,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         3:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlal,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         7:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlsl,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         0:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         11:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmull,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlal2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         2:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlal2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smlsl2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         6:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umlsl2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {smull2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         1:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         10:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {umull2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         3:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlal2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         7:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmlsl2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         11:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {sqdmull2,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {ve, {F_M, F_rm, 2}}, {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         F_q:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         1:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmla,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_23(<<1:2,
         0:1,
         31:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         1:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmla,
     [{fpr, {F_rd, 2}},
      {fpr, {F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         F_q:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         5:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmls,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_23(<<1:2,
         0:1,
         31:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         5:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmls,
     [{fpr, {F_rd, 2}},
      {fpr, {F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         F_q:1,
         0:1,
         15:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         9:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmul,
     [{vt, {F_q, F_rd, 2}},
      {vt, {F_q, F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_23(<<1:2,
         0:1,
         31:5,
         2:2,
         F_L:1,
         F_M:1,
         F_rm:4,
         9:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmul,
     [{fpr, {F_rd, 2}},
      {fpr, {F_rn, 2}},
      {ve, {F_M, F_rm, 2}},
      {i, {F_H, F_L}}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         3:2,
         0:1,
         F_M:1,
         F_rm:4,
         1:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmla,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {ve, {F_M, F_rm, 3}}, {i, F_H}],
     R1};
dec_23(<<1:2,
         0:1,
         31:5,
         3:2,
         0:1,
         F_M:1,
         F_rm:4,
         1:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmla,
     [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {ve, {F_M, F_rm, 3}}, {i, F_H}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         3:2,
         0:1,
         F_M:1,
         F_rm:4,
         5:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmls,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {ve, {F_M, F_rm, 3}}, {i, F_H}],
     R1};
dec_23(<<1:2,
         0:1,
         31:5,
         3:2,
         0:1,
         F_M:1,
         F_rm:4,
         5:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmls,
     [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {ve, {F_M, F_rm, 3}}, {i, F_H}],
     R1};
dec_23(<<0:1,
         1:1,
         0:1,
         15:5,
         3:2,
         0:1,
         F_M:1,
         F_rm:4,
         9:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmul,
     [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {ve, {F_M, F_rm, 3}}, {i, F_H}],
     R1};
dec_23(<<1:2,
         0:1,
         31:5,
         3:2,
         0:1,
         F_M:1,
         F_rm:4,
         9:4,
         F_H:1,
         0:1,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {fmul,
     [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {ve, {F_M, F_rm, 3}}, {i, F_H}],
     R1};
dec_23(R, P) ->
    dec_24(R, P).
dec_24(<<0:1,F_q:1,112:9,F_i:4,1:1,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_q, F_rd, 0}}, {ve, {F_rn, 0}}, {i, F_i}], R1};
dec_24(<<0:1,F_q:1,112:9,0:4,1:1,3:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_q, F_rd, 0}}, {gpr, {F_rn, 0}}], R1};
dec_24(<<752:11,F_i:4,1:1,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{fpr, {F_rd, 0}}, {ve, {F_rn, 0}}, {i, F_i}], R1};
dec_24(<<624:11,F_i:4,1:1,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{ve, {F_rd, 0}}, {i, F_i}, {gpr, {F_rn, 0}}], R1};
dec_24(<<880:11,F_i:4,1:1,0:1,F_j:4,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{ve, {F_rd, 0}}, {i, F_i}, {ve, {F_rn, 0}}, {j, F_j}], R1};
dec_24(<<0:1,0:1,112:9,F_i:4,1:1,11:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smov, [{gpr, {F_rd, 0}}, {ve, {F_rn, 0}}, {i, F_i}], R1};
dec_24(<<0:1,0:1,112:9,F_i:4,1:1,15:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umov, [{gpr, {F_rd, 0}}, {ve, {F_rn, 0}}, {i, F_i}], R1};
dec_24(<<0:1,1:1,112:9,F_i:4,1:1,11:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smov, [{gpr, {F_rd, 1}}, {ve, {F_rn, 0}}, {i, F_i}], R1};
dec_24(<<0:1,F_q:1,112:9,F_i:3,2:2,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_q, F_rd, 1}}, {ve, {F_rn, 1}}, {i, F_i}], R1};
dec_24(<<0:1,F_q:1,112:9,0:3,2:2,3:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_q, F_rd, 1}}, {gpr, {F_rn, 0}}], R1};
dec_24(<<752:11,F_i:3,2:2,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{fpr, {F_rd, 1}}, {ve, {F_rn, 1}}, {i, F_i}], R1};
dec_24(<<624:11,F_i:3,2:2,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{ve, {F_rd, 1}}, {i, F_i}, {gpr, {F_rn, 0}}], R1};
dec_24(<<880:11,F_i:3,2:2,0:1,F_j:3,0:1,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {mov, [{ve, {F_rd, 1}}, {i, F_i}, {ve, {F_rn, 1}}, {j, F_j}], R1};
dec_24(<<0:1,0:1,112:9,F_i:3,2:2,11:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smov, [{gpr, {F_rd, 0}}, {ve, {F_rn, 1}}, {i, F_i}], R1};
dec_24(<<0:1,0:1,112:9,F_i:3,2:2,15:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {umov, [{gpr, {F_rd, 0}}, {ve, {F_rn, 1}}, {i, F_i}], R1};
dec_24(<<0:1,1:1,112:9,F_i:3,2:2,11:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smov, [{gpr, {F_rd, 1}}, {ve, {F_rn, 1}}, {i, F_i}], R1};
dec_24(<<0:1,F_q:1,112:9,F_i:2,4:3,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_q, F_rd, 2}}, {ve, {F_rn, 2}}, {i, F_i}], R1};
dec_24(<<0:1,F_q:1,112:9,0:2,4:3,3:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_q, F_rd, 2}}, {gpr, {F_rn, 0}}], R1};
dec_24(<<752:11,F_i:2,4:3,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{fpr, {F_rd, 2}}, {ve, {F_rn, 2}}, {i, F_i}], R1};
dec_24(<<624:11,F_i:2,4:3,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{ve, {F_rd, 2}}, {i, F_i}, {gpr, {F_rn, 0}}], R1};
dec_24(<<880:11,F_i:2,4:3,0:1,F_j:2,0:2,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {mov, [{ve, {F_rd, 2}}, {i, F_i}, {ve, {F_rn, 2}}, {j, F_j}], R1};
dec_24(<<0:1,0:1,112:9,F_i:2,4:3,15:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{gpr, {F_rd, 0}}, {ve, {F_rn, 2}}, {i, F_i}], R1};
dec_24(<<0:1,1:1,112:9,F_i:2,4:3,11:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {smov, [{gpr, {F_rd, 1}}, {ve, {F_rn, 2}}, {i, F_i}], R1};
dec_24(<<0:1,1:1,112:9,F_i:1,8:4,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_rd, 7}}, {ve, {F_rn, 3}}, {i, F_i}], R1};
dec_24(<<0:1,1:1,112:9,0:1,8:4,3:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {dup, [{vt, {F_rd, 7}}, {gpr, {F_rn, 1}}], R1};
dec_24(<<752:11,F_i:1,8:4,1:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{fpr, {F_rd, 3}}, {ve, {F_rn, 3}}, {i, F_i}], R1};
dec_24(<<624:11,F_i:1,8:4,7:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{ve, {F_rd, 3}}, {i, F_i}, {gpr, {F_rn, 1}}], R1};
dec_24(<<880:11,F_i:1,8:4,0:1,F_j:1,0:3,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {mov, [{ve, {F_rd, 3}}, {i, F_i}, {ve, {F_rn, 3}}, {j, F_j}], R1};
dec_24(<<0:1,1:1,112:9,F_i:1,8:4,15:6,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {mov, [{gpr, {F_rd, 1}}, {ve, {F_rn, 3}}, {i, F_i}], R1};
dec_24(<<0:1,
         F_q:1,
         14:6,
         F_size:2,
         0:1,
         F_rm:5,
         0:1,
         1:3,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {uzp1,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_24(R, P) ->
    dec_25(R, P).
dec_25(<<0:1,
         F_q:1,
         14:6,
         F_size:2,
         0:1,
         F_rm:5,
         0:1,
         2:3,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {trn1,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_25(<<0:1,
         F_q:1,
         14:6,
         F_size:2,
         0:1,
         F_rm:5,
         0:1,
         3:3,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {zip1,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_25(<<0:1,
         F_q:1,
         14:6,
         F_size:2,
         0:1,
         F_rm:5,
         0:1,
         5:3,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {uzp2,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_25(<<0:1,
         F_q:1,
         14:6,
         F_size:2,
         0:1,
         F_rm:5,
         0:1,
         6:3,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {trn2,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_25(<<0:1,
         F_q:1,
         14:6,
         F_size:2,
         0:1,
         F_rm:5,
         0:1,
         7:3,
         2:2,
         F_rn:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when
        F_size < 3
        orelse
        F_q =:= 1 ->
    {zip2,
     [{vt, {F_q, F_rd, F_size}},
      {vt, {F_q, F_rn, F_size}},
      {vt, {F_q, F_rm, F_size}}],
     R1};
dec_25(<<0:1,F_q:1,368:9,F_rm:5,0:1,F_i:4,0:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {})
    when
        F_q =:= 1
        orelse
        F_i < 8 ->
    {ext,
     [{vt, {F_q, F_rd, 0}},
      {vt, {F_q, F_rn, 0}},
      {vt, {F_q, F_rm, 0}},
      {i, F_i}],
     R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,0:2,0:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbl, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,1:2,0:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbl, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,2:2,0:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbl, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,3:2,0:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbl, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,0:2,1:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbx, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,1:2,1:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbx, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,2:2,1:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbx, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,F_q:1,112:9,F_rm:5,0:1,3:2,1:1,0:2,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {tbx, [{vt, {F_q, F_rd, 0}}, {vt, {F_rn, 1}}, {vt, {F_q, F_rm, 0}}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         0:1,
         0:2,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {movi, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         0:1,
         F_s:2,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {movi, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         2:2,
         0:1,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {movi, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         2:2,
         F_s:1,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {movi, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_25(<<0:1,F_q:1,0:1,480:10,F_hi:3,6:3,0:1,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {movi, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, 'msl #8'], R1};
dec_25(<<0:1,F_q:1,0:1,480:10,F_hi:3,6:3,1:1,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {movi, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, 'msl #16'], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         0:1,
         0:2,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {orr, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         0:1,
         F_s:2,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {orr, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         2:2,
         0:1,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {orr, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}], R1};
dec_25(<<0:1,
         F_q:1,
         0:1,
         480:10,
         F_hi:3,
         2:2,
         F_s:1,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {orr, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_25(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         0:1,
         0:2,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mvni, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}], R1};
dec_25(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         0:1,
         F_s:2,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {mvni, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_25(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         2:2,
         0:1,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {mvni, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}], R1};
dec_25(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         2:2,
         F_s:1,
         0:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {mvni, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_25(<<0:1,F_q:1,1:1,480:10,F_hi:3,6:3,0:1,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {mvni, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, 'msl #8'], R1};
dec_25(<<0:1,F_q:1,1:1,480:10,F_hi:3,6:3,1:1,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {mvni, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, 'msl #16'], R1};
dec_25(R, P) ->
    dec_26(R, P).
dec_26(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         0:1,
         0:2,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {bic, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}], R1};
dec_26(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         0:1,
         F_s:2,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {bic, [{vt, {F_q, F_rd, 2}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_26(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         2:2,
         0:1,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {}) ->
    {bic, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}], R1};
dec_26(<<0:1,
         F_q:1,
         1:1,
         480:10,
         F_hi:3,
         2:2,
         F_s:1,
         1:1,
         1:2,
         F_lo:5,
         F_rd:5,
         R1/bitstring>>,
       P = {})
    when F_s =/= 0 ->
    {bic, [{vt, {F_q, F_rd, 1}}, {imm, {F_hi, F_lo}}, {amount, F_s}], R1};
dec_26(<<0:1,F_q:1,0:1,480:10,F_hi:3,14:4,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {movi, [{vt, {F_q, F_rd, 0}}, {imm, {F_hi, F_lo}}], R1};
dec_26(<<0:1,0:1,1:1,480:10,F_hi:3,14:4,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {movi, [{fpr, {F_rd, 3}}, {imm64, {F_hi, F_lo}}], R1};
dec_26(<<0:1,1:1,1:1,480:10,F_hi:3,14:4,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {movi, [{vt, {F_rd, 7}}, {imm64, {F_hi, F_lo}}], R1};
dec_26(<<0:1,F_q:1,0:1,480:10,F_hi:3,15:4,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fmov, [{vt, {F_q, F_rd, 2}}, {fimm, {F_hi, F_lo}}], R1};
dec_26(<<0:1,1:1,1:1,480:10,F_hi:3,15:4,1:2,F_lo:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fmov, [{vt, {F_rd, 7}}, {fimm, {F_hi, F_lo}}], R1};
dec_26(<<0:1,F_q:1,0:1,30:6,1:4,F_a:3,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshr, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushr, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,0:1,30:6,1:4,F_a:3,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ssra, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {usra, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,0:1,30:6,1:4,F_a:3,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srshr, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {urshr, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,0:1,30:6,1:4,F_a:3,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srsra, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ursra, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sri, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {c, F_a}], R1};
dec_26(<<0:1,F_q:1,0:1,30:6,1:4,F_a:3,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shl, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {a, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sli, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {a, F_a}], R1};
dec_26(<<0:1,F_q:1,0:1,30:6,1:4,F_a:3,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshl, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {a, F_a}], R1};
dec_26(<<1:2,0:1,62:6,1:4,F_a:3,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshl, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 0}}, {a, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshl, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {a, F_a}], R1};
dec_26(<<1:2,1:1,62:6,1:4,F_a:3,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshl, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 0}}, {a, F_a}], R1};
dec_26(<<0:1,F_q:1,1:1,30:6,1:4,F_a:3,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshlu, [{vt, {F_q, F_rd, 0}}, {vt, {F_q, F_rn, 0}}, {a, F_a}], R1};
dec_26(<<1:2,1:1,62:6,1:4,F_a:3,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshlu, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 0}}, {a, F_a}], R1};
dec_26(<<0:1,0:1,0:1,30:6,1:4,F_a:3,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shrn, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_26(<<0:1,0:1,0:1,30:6,1:4,F_a:3,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rshrn, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_26(<<0:1,0:1,1:1,30:6,1:4,F_a:3,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrun, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_26(<<1:2,1:1,62:6,1:4,F_a:3,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshrun, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 1}}, {c, F_a}], R1};
dec_26(R, P) ->
    dec_27(R, P).
dec_27(<<0:1,0:1,1:1,30:6,1:4,F_a:3,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrun, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<1:2,1:1,62:6,1:4,F_a:3,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqrshrun, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,0:1,0:1,30:6,1:4,F_a:3,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrn, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<1:2,0:1,62:6,1:4,F_a:3,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshrn, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,0:1,1:1,30:6,1:4,F_a:3,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshrn, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<1:2,1:1,62:6,1:4,F_a:3,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshrn, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,0:1,0:1,30:6,1:4,F_a:3,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrn, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<1:2,0:1,62:6,1:4,F_a:3,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqrshrn, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,0:1,1:1,30:6,1:4,F_a:3,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshrn, [{vt, {F_rd, 0}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<1:2,1:1,62:6,1:4,F_a:3,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqrshrn, [{fpr, {F_rd, 0}}, {fpr, {F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,0:1,0:1,30:6,1:4,0:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sxtl, [{vt, {F_rd, 3}}, {vt, {F_rn, 0}}], R1};
dec_27(<<0:1,0:1,0:1,30:6,1:4,F_a:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshll, [{vt, {F_rd, 3}}, {vt, {F_rn, 0}}, {a, F_a}], R1};
dec_27(<<0:1,0:1,1:1,30:6,1:4,0:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uxtl, [{vt, {F_rd, 3}}, {vt, {F_rn, 0}}], R1};
dec_27(<<0:1,0:1,1:1,30:6,1:4,F_a:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushll, [{vt, {F_rd, 3}}, {vt, {F_rn, 0}}, {a, F_a}], R1};
dec_27(<<0:1,1:1,0:1,30:6,1:4,F_a:3,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shrn2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,0:1,30:6,1:4,F_a:3,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rshrn2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,1:1,30:6,1:4,F_a:3,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrun2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,1:1,30:6,1:4,F_a:3,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrun2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,0:1,30:6,1:4,F_a:3,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrn2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,1:1,30:6,1:4,F_a:3,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshrn2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,0:1,30:6,1:4,F_a:3,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrn2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,1:1,30:6,1:4,F_a:3,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshrn2, [{vt, {F_rd, 1}}, {vt, {F_rn, 3}}, {c, F_a}], R1};
dec_27(<<0:1,1:1,0:1,30:6,1:4,0:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sxtl2, [{vt, {F_rd, 3}}, {vt, {F_rn, 1}}], R1};
dec_27(<<0:1,1:1,0:1,30:6,1:4,F_a:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshll2, [{vt, {F_rd, 3}}, {vt, {F_rn, 1}}, {a, F_a}], R1};
dec_27(<<0:1,1:1,1:1,30:6,1:4,0:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uxtl2, [{vt, {F_rd, 3}}, {vt, {F_rn, 1}}], R1};
dec_27(<<0:1,1:1,1:1,30:6,1:4,F_a:3,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushll2, [{vt, {F_rd, 3}}, {vt, {F_rn, 1}}, {a, F_a}], R1};
dec_27(<<0:1,F_q:1,0:1,30:6,1:3,F_a:4,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshr, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushr, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,F_q:1,0:1,30:6,1:3,F_a:4,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ssra, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_27(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {usra, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_27(R, P) ->
    dec_28(R, P).
dec_28(<<0:1,F_q:1,0:1,30:6,1:3,F_a:4,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srshr, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_28(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {urshr, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_28(<<0:1,F_q:1,0:1,30:6,1:3,F_a:4,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srsra, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_28(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ursra, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_28(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sri, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {c, F_a}], R1};
dec_28(<<0:1,F_q:1,0:1,30:6,1:3,F_a:4,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shl, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {a, F_a}], R1};
dec_28(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sli, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {a, F_a}], R1};
dec_28(<<0:1,F_q:1,0:1,30:6,1:3,F_a:4,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshl, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {a, F_a}], R1};
dec_28(<<1:2,0:1,62:6,1:3,F_a:4,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshl, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 1}}, {a, F_a}], R1};
dec_28(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshl, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {a, F_a}], R1};
dec_28(<<1:2,1:1,62:6,1:3,F_a:4,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshl, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 1}}, {a, F_a}], R1};
dec_28(<<0:1,F_q:1,1:1,30:6,1:3,F_a:4,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshlu, [{vt, {F_q, F_rd, 1}}, {vt, {F_q, F_rn, 1}}, {a, F_a}], R1};
dec_28(<<1:2,1:1,62:6,1:3,F_a:4,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshlu, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 1}}, {a, F_a}], R1};
dec_28(<<0:1,0:1,0:1,30:6,1:3,F_a:4,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shrn, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,0:1,30:6,1:3,F_a:4,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rshrn, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,1:1,30:6,1:3,F_a:4,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrun, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<1:2,1:1,62:6,1:3,F_a:4,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshrun, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,1:1,30:6,1:3,F_a:4,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrun, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<1:2,1:1,62:6,1:3,F_a:4,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqrshrun, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,0:1,30:6,1:3,F_a:4,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrn, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<1:2,0:1,62:6,1:3,F_a:4,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshrn, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,1:1,30:6,1:3,F_a:4,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshrn, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<1:2,1:1,62:6,1:3,F_a:4,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshrn, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,0:1,30:6,1:3,F_a:4,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrn, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<1:2,0:1,62:6,1:3,F_a:4,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqrshrn, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,1:1,30:6,1:3,F_a:4,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshrn, [{vt, {F_rd, 2}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_28(<<1:2,1:1,62:6,1:3,F_a:4,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqrshrn, [{fpr, {F_rd, 1}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_28(<<0:1,0:1,0:1,30:6,1:3,0:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sxtl, [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}], R1};
dec_28(<<0:1,0:1,0:1,30:6,1:3,F_a:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshll, [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {a, F_a}], R1};
dec_28(<<0:1,0:1,1:1,30:6,1:3,0:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uxtl, [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}], R1};
dec_28(R, P) ->
    dec_29(R, P).
dec_29(<<0:1,0:1,1:1,30:6,1:3,F_a:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushll, [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, {a, F_a}], R1};
dec_29(<<0:1,1:1,0:1,30:6,1:3,F_a:4,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shrn2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,0:1,30:6,1:3,F_a:4,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rshrn2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,1:1,30:6,1:3,F_a:4,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrun2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,1:1,30:6,1:3,F_a:4,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrun2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,0:1,30:6,1:3,F_a:4,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrn2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,1:1,30:6,1:3,F_a:4,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshrn2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,0:1,30:6,1:3,F_a:4,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrn2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,1:1,30:6,1:3,F_a:4,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshrn2, [{vt, {F_rd, 3}}, {vt, {F_rn, 5}}, {c, F_a}], R1};
dec_29(<<0:1,1:1,0:1,30:6,1:3,0:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sxtl2, [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}], R1};
dec_29(<<0:1,1:1,0:1,30:6,1:3,F_a:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshll2, [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {a, F_a}], R1};
dec_29(<<0:1,1:1,1:1,30:6,1:3,0:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uxtl2, [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}], R1};
dec_29(<<0:1,1:1,1:1,30:6,1:3,F_a:4,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushll2, [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, {a, F_a}], R1};
dec_29(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshr, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushr, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ssra, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {usra, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srshr, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {urshr, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srsra, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ursra, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sri, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_29(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shl, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {a, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sli, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {a, F_a}], R1};
dec_29(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshl, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {a, F_a}], R1};
dec_29(<<1:2,0:1,62:6,1:2,F_a:5,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshl, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {a, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshl, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {a, F_a}], R1};
dec_29(<<1:2,1:1,62:6,1:2,F_a:5,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshl, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {a, F_a}], R1};
dec_29(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshlu, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {a, F_a}], R1};
dec_29(<<1:2,1:1,62:6,1:2,F_a:5,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshlu, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {a, F_a}], R1};
dec_29(R, P) ->
    dec_30(R, P).
dec_30(<<0:1,0:1,0:1,30:6,1:2,F_a:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shrn, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,0:1,30:6,1:2,F_a:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rshrn, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,1:1,30:6,1:2,F_a:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrun, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<1:2,1:1,62:6,1:2,F_a:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshrun, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,1:1,30:6,1:2,F_a:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrun, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<1:2,1:1,62:6,1:2,F_a:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqrshrun, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,0:1,30:6,1:2,F_a:5,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrn, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<1:2,0:1,62:6,1:2,F_a:5,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshrn, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,1:1,30:6,1:2,F_a:5,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshrn, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<1:2,1:1,62:6,1:2,F_a:5,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshrn, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,0:1,30:6,1:2,F_a:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrn, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<1:2,0:1,62:6,1:2,F_a:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqrshrn, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,1:1,30:6,1:2,F_a:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshrn, [{vt, {F_rd, 4}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<1:2,1:1,62:6,1:2,F_a:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqrshrn, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_30(<<0:1,0:1,0:1,30:6,1:2,0:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sxtl, [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}], R1};
dec_30(<<0:1,0:1,0:1,30:6,1:2,F_a:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshll, [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {a, F_a}], R1};
dec_30(<<0:1,0:1,1:1,30:6,1:2,0:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uxtl, [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}], R1};
dec_30(<<0:1,0:1,1:1,30:6,1:2,F_a:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushll, [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, {a, F_a}], R1};
dec_30(<<0:1,1:1,0:1,30:6,1:2,F_a:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shrn2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,0:1,30:6,1:2,F_a:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {rshrn2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,1:1,30:6,1:2,F_a:5,16:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrun2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,1:1,30:6,1:2,F_a:5,17:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrun2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,0:1,30:6,1:2,F_a:5,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshrn2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,1:1,30:6,1:2,F_a:5,18:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshrn2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,0:1,30:6,1:2,F_a:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqrshrn2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,1:1,30:6,1:2,F_a:5,19:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqrshrn2, [{vt, {F_rd, 5}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_30(<<0:1,1:1,0:1,30:6,1:2,0:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sxtl2, [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}], R1};
dec_30(<<0:1,1:1,0:1,30:6,1:2,F_a:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshll2, [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {a, F_a}], R1};
dec_30(<<0:1,1:1,1:1,30:6,1:2,0:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uxtl2, [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}], R1};
dec_30(<<0:1,1:1,1:1,30:6,1:2,F_a:5,20:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushll2, [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, {a, F_a}], R1};
dec_30(R, P) ->
    dec_31(R, P).
dec_31(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {scvtf, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:2,F_a:5,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {scvtf, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_31(<<0:1,F_q:1,0:1,30:6,1:2,F_a:5,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzs, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:2,F_a:5,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvtzs, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_31(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ucvtf, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:2,F_a:5,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ucvtf, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_31(<<0:1,F_q:1,1:1,30:6,1:2,F_a:5,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzu, [{vt, {F_q, F_rd, 2}}, {vt, {F_q, F_rn, 2}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:2,F_a:5,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvtzu, [{fpr, {F_rd, 2}}, {fpr, {F_rn, 2}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,0:1,30:6,1:1,F_a:6,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sshr, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:1,F_a:6,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sshr, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,1:1,30:6,1:1,F_a:6,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ushr, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:1,F_a:6,0:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ushr, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,0:1,30:6,1:1,F_a:6,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ssra, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:1,F_a:6,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ssra, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,1:1,30:6,1:1,F_a:6,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {usra, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:1,F_a:6,2:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {usra, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,0:1,30:6,1:1,F_a:6,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srshr, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:1,F_a:6,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {srshr, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,1:1,30:6,1:1,F_a:6,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {urshr, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:1,F_a:6,4:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {urshr, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,0:1,30:6,1:1,F_a:6,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {srsra, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:1,F_a:6,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {srsra, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,1:1,30:6,1:1,F_a:6,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ursra, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:1,F_a:6,6:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ursra, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,1:1,30:6,1:1,F_a:6,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sri, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:1,F_a:6,8:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sri, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_31(<<0:1,1:1,0:1,30:6,1:1,F_a:6,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {shl, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {a, F_a}], R1};
dec_31(<<1:2,0:1,62:6,1:1,F_a:6,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {a, F_a}], R1};
dec_31(<<0:1,1:1,1:1,30:6,1:1,F_a:6,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sli, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {a, F_a}], R1};
dec_31(<<1:2,1:1,62:6,1:1,F_a:6,10:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sli, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {a, F_a}], R1};
dec_31(R, P) ->
    dec_32(R, P).
dec_32(<<0:1,1:1,0:1,30:6,1:1,F_a:6,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshl, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {a, F_a}], R1};
dec_32(<<1:2,0:1,62:6,1:1,F_a:6,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {a, F_a}], R1};
dec_32(<<0:1,1:1,1:1,30:6,1:1,F_a:6,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {uqshl, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {a, F_a}], R1};
dec_32(<<1:2,1:1,62:6,1:1,F_a:6,14:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {uqshl, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {a, F_a}], R1};
dec_32(<<0:1,1:1,1:1,30:6,1:1,F_a:6,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {sqshlu, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {a, F_a}], R1};
dec_32(<<1:2,1:1,62:6,1:1,F_a:6,12:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {sqshlu, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {a, F_a}], R1};
dec_32(<<0:1,1:1,0:1,30:6,1:1,F_a:6,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {scvtf, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_32(<<1:2,0:1,62:6,1:1,F_a:6,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {scvtf, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_32(<<0:1,1:1,0:1,30:6,1:1,F_a:6,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzs, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_32(<<1:2,0:1,62:6,1:1,F_a:6,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvtzs, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_32(<<0:1,1:1,1:1,30:6,1:1,F_a:6,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {ucvtf, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_32(<<1:2,1:1,62:6,1:1,F_a:6,28:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {ucvtf, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_32(<<0:1,1:1,1:1,30:6,1:1,F_a:6,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>,
       P = {}) ->
    {fcvtzu, [{vt, {F_rd, 7}}, {vt, {F_rn, 7}}, {c, F_a}], R1};
dec_32(<<1:2,1:1,62:6,1:1,F_a:6,31:5,1:1,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {fcvtzu, [{fpr, {F_rd, 3}}, {fpr, {F_rn, 3}}, {c, F_a}], R1};
dec_32(<<0:1,0:1,46:6,0:2,2126:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shll, [{vt, {F_rd, 3}}, {vt, {F_rn, 0}}, '#8'], R1};
dec_32(<<0:1,0:1,46:6,1:2,2126:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shll, [{vt, {F_rd, 5}}, {vt, {F_rn, 2}}, '#16'], R1};
dec_32(<<0:1,0:1,46:6,2:2,2126:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shll, [{vt, {F_rd, 7}}, {vt, {F_rn, 4}}, '#32'], R1};
dec_32(<<0:1,1:1,46:6,0:2,2126:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shll2, [{vt, {F_rd, 3}}, {vt, {F_rn, 1}}, '#8'], R1};
dec_32(<<0:1,1:1,46:6,1:2,2126:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shll2, [{vt, {F_rd, 5}}, {vt, {F_rn, 3}}, '#16'], R1};
dec_32(<<0:1,1:1,46:6,2:2,2126:12,F_rn:5,F_rd:5,R1/bitstring>>, P = {}) ->
    {shll2, [{vt, {F_rd, 7}}, {vt, {F_rn, 5}}, '#32'], R1};
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         7:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 1, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         10:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 2, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         6:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 3, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         2:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 4, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         8:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        (F_size < 3
         orelse
         F_q =:= 1)
        andalso
        (F_p =:= 0
         andalso
         F_rm =:= 0
         orelse
         F_p =:= 1
         andalso
         F_rm =:= 31
         orelse
         F_p =:= 1) ->
    case dec_after(F_p, F_rm, F_rn, 2, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld2,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         4:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        (F_size < 3
         orelse
         F_q =:= 1)
        andalso
        (F_p =:= 0
         andalso
         F_rm =:= 0
         orelse
         F_p =:= 1
         andalso
         F_rm =:= 31
         orelse
         F_p =:= 1) ->
    case dec_after(F_p, F_rm, F_rn, 3, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld3,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         0:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        (F_size < 3
         orelse
         F_q =:= 1)
        andalso
        (F_p =:= 0
         andalso
         F_rm =:= 0
         orelse
         F_p =:= 1
         andalso
         F_rm =:= 31
         orelse
         F_p =:= 1) ->
    case dec_after(F_p, F_rm, F_rn, 4, F_q, P, R1) of
        {F_m_ext, R2} ->
            {ld4,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         0:2,
         0:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         1:2,
         0:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         2:2,
         0:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_32(R, P) ->
    dec_33(R, P).
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         2:2,
         0:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld1,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld1r,
             [{vt, {F_q, F_rt, 0}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         1:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld1r,
             [{vt, {F_q, F_rt, 1}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         2:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld1r,
             [{vt, {F_q, F_rt, 2}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         3:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld1r,
             [{vt, {F_q, F_rt, 3}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         0:2,
         0:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld2,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         1:2,
         0:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld2,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         2:2,
         0:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld2,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         2:2,
         0:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld2,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld2r,
             [{vt, {F_q, F_rt, 0}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         1:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld2r,
             [{vt, {F_q, F_rt, 1}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         2:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld2r,
             [{vt, {F_q, F_rt, 2}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         0:1,
         0:1,
         3:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld2r,
             [{vt, {F_q, F_rt, 3}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         0:2,
         1:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld3,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         1:2,
         1:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld3,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         2:2,
         1:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld3,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         2:2,
         1:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld3,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld3r,
             [{vt, {F_q, F_rt, 0}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         1:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld3r,
             [{vt, {F_q, F_rt, 1}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         2:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld3r,
             [{vt, {F_q, F_rt, 2}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         0:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         3:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld3r,
             [{vt, {F_q, F_rt, 3}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         0:2,
         1:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld4,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         1:2,
         1:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld4,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         2:2,
         1:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld4,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         2:2,
         1:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld4,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 0, P, R1) of
        {F_m_ext, R2} ->
            {ld4r,
             [{vt, {F_q, F_rt, 0}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         1:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 1, P, R1) of
        {F_m_ext, R2} ->
            {ld4r,
             [{vt, {F_q, F_rt, 1}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         2:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 2, P, R1) of
        {F_m_ext, R2} ->
            {ld4r,
             [{vt, {F_q, F_rt, 2}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         1:1,
         1:1,
         F_rm:5,
         3:2,
         1:1,
         0:1,
         3:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 3, P, R1) of
        {F_m_ext, R2} ->
            {ld4r,
             [{vt, {F_q, F_rt, 3}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         7:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 1, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_33(R, P) ->
    dec_34(R, P).
dec_34(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         10:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 2, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         6:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 3, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         2:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after(F_p, F_rm, F_rn, 4, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         8:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        (F_size < 3
         orelse
         F_q =:= 1)
        andalso
        (F_p =:= 0
         andalso
         F_rm =:= 0
         orelse
         F_p =:= 1
         andalso
         F_rm =:= 31
         orelse
         F_p =:= 1) ->
    case dec_after(F_p, F_rm, F_rn, 2, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st2,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         4:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        (F_size < 3
         orelse
         F_q =:= 1)
        andalso
        (F_p =:= 0
         andalso
         F_rm =:= 0
         orelse
         F_p =:= 1
         andalso
         F_rm =:= 31
         orelse
         F_p =:= 1) ->
    case dec_after(F_p, F_rm, F_rn, 3, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st3,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         12:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         0:4,
         F_size:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        (F_size < 3
         orelse
         F_q =:= 1)
        andalso
        (F_p =:= 0
         andalso
         F_rm =:= 0
         orelse
         F_p =:= 1
         andalso
         F_rm =:= 31
         orelse
         F_p =:= 1) ->
    case dec_after(F_p, F_rm, F_rn, 4, F_q, P, R1) of
        {F_m_ext, R2} ->
            {st4,
             [{vt, {F_q, F_rt, F_size}},
              {'after', F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         0:2,
         0:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 0, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         1:2,
         0:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 1, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         2:2,
         0:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 2, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         2:2,
         0:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 1, 3, P, R1) of
        {F_m_ext, R2} ->
            {st1,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         0:2,
         0:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 0, P, R1) of
        {F_m_ext, R2} ->
            {st2,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         1:2,
         0:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 1, P, R1) of
        {F_m_ext, R2} ->
            {st2,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         2:2,
         0:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 2, P, R1) of
        {F_m_ext, R2} ->
            {st2,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         2:2,
         0:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 2, 3, P, R1) of
        {F_m_ext, R2} ->
            {st2,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         0:2,
         1:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 0, P, R1) of
        {F_m_ext, R2} ->
            {st3,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         1:2,
         1:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 1, P, R1) of
        {F_m_ext, R2} ->
            {st3,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         2:2,
         1:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 2, P, R1) of
        {F_m_ext, R2} ->
            {st3,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         0:1,
         F_rm:5,
         2:2,
         1:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 3, 3, P, R1) of
        {F_m_ext, R2} ->
            {st3,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         0:2,
         1:1,
         F_S:1,
         F_z:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 0, P, R1) of
        {F_m_ext, R2} ->
            {st4,
             [{ve, {F_rt, 0}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         1:2,
         1:1,
         F_S:1,
         F_z:1,
         0:1,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 1, P, R1) of
        {F_m_ext, R2} ->
            {st4,
             [{ve, {F_rt, 1}},
              {i, {F_S, F_q, F_z}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         2:2,
         1:1,
         F_S:1,
         0:2,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 2, P, R1) of
        {F_m_ext, R2} ->
            {st4,
             [{ve, {F_rt, 2}},
              {i, {F_S, F_q}},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(<<0:1,
         F_q:1,
         13:6,
         F_p:1,
         0:1,
         1:1,
         F_rm:5,
         2:2,
         1:1,
         1:3,
         F_rn:5,
         F_rt:5,
         R1/bitstring>>,
       P = {})
    when
        F_p =:= 0
        andalso
        F_rm =:= 0
        orelse
        F_p =:= 1
        andalso
        F_rm =:= 31
        orelse
        F_p =:= 1 ->
    case dec_after1(F_p, F_rm, F_rn, 4, 3, P, R1) of
        {F_m_ext, R2} ->
            {st4,
             [{ve, {F_rt, 3}},
              {i, F_q},
              {after1, F_m_ext},
              {p, F_p},
              {rm, F_rm},
              {rn, F_rn}],
             R2};
        _ ->
            error
    end;
dec_34(R, P) ->
    error.
dec_address(F_size, 1, F_opc, 0, 0, 0, 0, 0, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address(F_size, 1, F_opc, F_hi, F_rm, F_option, F_s, F_t, F_rn,
            P = {},
            R1)
    when
        (((F_hi =/= 0
           orelse
           F_rm =/= 0)
          orelse
          F_option =/= 0)
         orelse
         F_s =/= 0)
        orelse
        F_t =/= 0 ->
    {{}, R1};
dec_address(F_size, 0, F_opc, 0, F_rm, F_option, F_s, 1, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address(F_size, 0, F_opc, 0, F_rm, F_option, F_s, 3, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address(F_size, 0, F_opc, 1, F_rm, 3, 0, 2, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address(F_size, 0, F_opc, 1, F_rm, 3, 1, 2, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address(F_size, 0, F_opc, 1, F_rm, F_option, 0, 2, F_rn, P = {}, R1)
    when
        F_option band 2 =:= 2
        andalso
        F_option =/= 3 ->
    {{}, R1};
dec_address(F_size, 0, F_opc, 1, F_rm, F_option, 1, 2, F_rn, P = {}, R1)
    when
        F_option band 2 =:= 2
        andalso
        F_option =/= 3 ->
    {{}, R1};
dec_address(_, _, _, _, _, _, _, _, _, _, _) ->
    error.
dec_address2(F_scale, 2, F_l, 0, F_rt2, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address2(F_scale, 2, F_l, F_imm, F_rt2, F_rn, P = {}, R1) when F_imm =/= 0 ->
    {{}, R1};
dec_address2(F_scale, 0, F_l, 0, F_rt2, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address2(F_scale, 0, F_l, F_imm, F_rt2, F_rn, P = {}, R1) when F_imm =/= 0 ->
    {{}, R1};
dec_address2(F_scale, 1, F_l, F_imm, F_rt2, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address2(F_scale, 3, F_l, F_imm, F_rt2, F_rn, P = {}, R1) ->
    {{}, R1};
dec_address2(_, _, _, _, _, _, _, _) ->
    error.
dec_after(0, 0, F_rn, F_count, F_q, P = {}, R1) ->
    {{}, R1};
dec_after(1, 31, F_rn, F_count, F_q, P = {}, R1) ->
    {{}, R1};
dec_after(1, F_rm, F_rn, F_count, F_q, P = {}, R1) when F_rm =/= 31 ->
    {{}, R1};
dec_after(_, _, _, _, _, _, _) ->
    error.
dec_after1(0, 0, F_rn, F_count, F_esize, P = {}, R1) ->
    {{}, R1};
dec_after1(1, 31, F_rn, F_count, F_esize, P = {}, R1) ->
    {{}, R1};
dec_after1(1, F_rm, F_rn, F_count, F_esize, P = {}, R1) when F_rm =/= 31 ->
    {{}, R1};
dec_after1(_, _, _, _, _, _, _) ->
    error.
dec_extended(F_rm, F_option, 0, P = {}, R1) ->
    {{}, R1};
dec_extended(F_rm, F_option, F_amount, P = {}, R1)
    when
        F_amount < 5
        andalso
        F_amount =/= 0 ->
    {{}, R1};
dec_extended(_, _, _, _, _) ->
    error.
dec_shifted(F_sf, 0, F_n, F_rm, 0, P = {}, R1) ->
    {{}, R1};
dec_shifted(F_sf, F_shift, F_n, F_rm, F_amount, P = {}, R1)
    when
        (F_sf =:= 1
         orelse
         F_amount < 32)
        andalso
        (F_shift =/= 0
         orelse
         F_amount =/= 0) ->
    {{}, R1};
dec_shifted(_, _, _, _, _, _, _) ->
    error.
dec_unscaled(F_opc, 0, F_rn, P = {}, R1) ->
    {{}, R1};
dec_unscaled(F_opc, F_imm, F_rn, P = {}, R1)
    when
        F_imm =/= 0
        andalso
        F_imm =/= 0 ->
    {{}, R1};
dec_unscaled(_, _, _, _, _) ->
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
    isa_flex:format(arm64_asm, Instr, PC).
list(PC, Bin) ->
    isa_flex:list(arm64_dis, arm64_asm, PC, Bin).
