%%% Generated from the riscv64 description by isa_asm_generate. Do not edit
-module(riscv64_asm).
-export([encode/1,string/1,file/1,syntax/0,info/0]).
string(Text) ->
    isa_asm:string(riscv64_asm, Text).
file(File) ->
    isa_asm:file(riscv64_asm, File).
info() ->
    #{addrsize => 64,
      endian => little,
      hex => "0x",
      names =>
          #{"aqrl" => [{0, []}, {1, ".rl"}, {2, ".aq"}, {3, ".aqrl"}],
            "csr" =>
                [{1, "fflags"},
                 {2, "frm"},
                 {3, "fcsr"},
                 {8, "vstart"},
                 {9, "vxsat"},
                 {10, "vxrm"},
                 {15, "vcsr"},
                 {256, "sstatus"},
                 {260, "sie"},
                 {261, "stvec"},
                 {320, "sscratch"},
                 {321, "sepc"},
                 {322, "scause"},
                 {323, "stval"},
                 {324, "sip"},
                 {384, "satp"},
                 {768, "mstatus"},
                 {772, "mie"},
                 {773, "mtvec"},
                 {832, "mscratch"},
                 {833, "mepc"},
                 {834, "mcause"},
                 {835, "mtval"},
                 {836, "mip"},
                 {3072, "cycle"},
                 {3073, "time"},
                 {3074, "instret"},
                 {3104, "vl"},
                 {3105, "vtype"},
                 {3106, "vlenb"}],
            "fence_set" =>
                [{1, "w"},
                 {2, "r"},
                 {3, "rw"},
                 {4, "o"},
                 {5, "ow"},
                 {6, "or"},
                 {7, "orw"},
                 {8, "i"},
                 {9, "iw"},
                 {10, "ir"},
                 {11, "irw"},
                 {12, "io"},
                 {13, "iow"},
                 {14, "ior"},
                 {15, "iorw"}],
            "freg" =>
                [{0, "f0"},
                 {0, "ft0"},
                 {1, "f1"},
                 {1, "ft1"},
                 {2, "f2"},
                 {2, "ft2"},
                 {3, "f3"},
                 {3, "ft3"},
                 {4, "f4"},
                 {4, "ft4"},
                 {5, "f5"},
                 {5, "ft5"},
                 {6, "f6"},
                 {6, "ft6"},
                 {7, "f7"},
                 {7, "ft7"},
                 {8, "f8"},
                 {8, "fs0"},
                 {9, "f9"},
                 {9, "fs1"},
                 {10, "f10"},
                 {10, "fa0"},
                 {11, "f11"},
                 {11, "fa1"},
                 {12, "f12"},
                 {12, "fa2"},
                 {13, "f13"},
                 {13, "fa3"},
                 {14, "f14"},
                 {14, "fa4"},
                 {15, "f15"},
                 {15, "fa5"},
                 {16, "f16"},
                 {16, "fa6"},
                 {17, "f17"},
                 {17, "fa7"},
                 {18, "f18"},
                 {18, "fs2"},
                 {19, "f19"},
                 {19, "fs3"},
                 {20, "f20"},
                 {20, "fs4"},
                 {21, "f21"},
                 {21, "fs5"},
                 {22, "f22"},
                 {22, "fs6"},
                 {23, "f23"},
                 {23, "fs7"},
                 {24, "f24"},
                 {24, "fs8"},
                 {25, "f25"},
                 {25, "fs9"},
                 {26, "f26"},
                 {26, "fs10"},
                 {27, "f27"},
                 {27, "fs11"},
                 {28, "f28"},
                 {28, "ft8"},
                 {29, "f29"},
                 {29, "ft9"},
                 {30, "f30"},
                 {30, "ft10"},
                 {31, "f31"},
                 {31, "ft11"}],
            "fregc" =>
                [{0, "f8"},
                 {0, "fs0"},
                 {1, "f9"},
                 {1, "fs1"},
                 {2, "f10"},
                 {2, "fa0"},
                 {3, "f11"},
                 {3, "fa1"},
                 {4, "f12"},
                 {4, "fa2"},
                 {5, "f13"},
                 {5, "fa3"},
                 {6, "f14"},
                 {6, "fa4"},
                 {7, "f15"},
                 {7, "fa5"}],
            "gpr" =>
                [{0, "x0"},
                 {0, "zero"},
                 {1, "x1"},
                 {1, "ra"},
                 {2, "x2"},
                 {2, "sp"},
                 {3, "x3"},
                 {3, "gp"},
                 {4, "x4"},
                 {4, "tp"},
                 {5, "x5"},
                 {5, "t0"},
                 {6, "x6"},
                 {6, "t1"},
                 {7, "x7"},
                 {7, "t2"},
                 {8, "x8"},
                 {8, "s0"},
                 {8, "fp"},
                 {9, "x9"},
                 {9, "s1"},
                 {10, "x10"},
                 {10, "a0"},
                 {11, "x11"},
                 {11, "a1"},
                 {12, "x12"},
                 {12, "a2"},
                 {13, "x13"},
                 {13, "a3"},
                 {14, "x14"},
                 {14, "a4"},
                 {15, "x15"},
                 {15, "a5"},
                 {16, "x16"},
                 {16, "a6"},
                 {17, "x17"},
                 {17, "a7"},
                 {18, "x18"},
                 {18, "s2"},
                 {19, "x19"},
                 {19, "s3"},
                 {20, "x20"},
                 {20, "s4"},
                 {21, "x21"},
                 {21, "s5"},
                 {22, "x22"},
                 {22, "s6"},
                 {23, "x23"},
                 {23, "s7"},
                 {24, "x24"},
                 {24, "s8"},
                 {25, "x25"},
                 {25, "s9"},
                 {26, "x26"},
                 {26, "s10"},
                 {27, "x27"},
                 {27, "s11"},
                 {28, "x28"},
                 {28, "t3"},
                 {29, "x29"},
                 {29, "t4"},
                 {30, "x30"},
                 {30, "t5"},
                 {31, "x31"},
                 {31, "t6"}],
            "gprc" =>
                [{0, "x8"},
                 {0, "s0"},
                 {0, "fp"},
                 {1, "x9"},
                 {1, "s1"},
                 {2, "x10"},
                 {2, "a0"},
                 {3, "x11"},
                 {3, "a1"},
                 {4, "x12"},
                 {4, "a2"},
                 {5, "x13"},
                 {5, "a3"},
                 {6, "x14"},
                 {6, "a4"},
                 {7, "x15"},
                 {7, "a5"}],
            "rounding" =>
                [{0, "rne"}, {1, "rtz"}, {2, "rdn"}, {3, "rup"}, {4, "rmm"}],
            "vmask" => [{0, ",v0.t"}, {1, []}],
            "vreg" =>
                [{0, "v0"},
                 {1, "v1"},
                 {2, "v2"},
                 {3, "v3"},
                 {4, "v4"},
                 {5, "v5"},
                 {6, "v6"},
                 {7, "v7"},
                 {8, "v8"},
                 {9, "v9"},
                 {10, "v10"},
                 {11, "v11"},
                 {12, "v12"},
                 {13, "v13"},
                 {14, "v14"},
                 {15, "v15"},
                 {16, "v16"},
                 {17, "v17"},
                 {18, "v18"},
                 {19, "v19"},
                 {20, "v20"},
                 {21, "v21"},
                 {22, "v22"},
                 {23, "v23"},
                 {24, "v24"},
                 {25, "v25"},
                 {26, "v26"},
                 {27, "v27"},
                 {28, "v28"},
                 {29, "v29"},
                 {30, "v30"},
                 {31, "v31"}],
            "vtypes" =>
                [{0, "e8,m1,tu,mu"},
                 {1, "e8,m2,tu,mu"},
                 {2, "e8,m4,tu,mu"},
                 {3, "e8,m8,tu,mu"},
                 {5, "e8,mf8,tu,mu"},
                 {6, "e8,mf4,tu,mu"},
                 {7, "e8,mf2,tu,mu"},
                 {8, "e16,m1,tu,mu"},
                 {9, "e16,m2,tu,mu"},
                 {10, "e16,m4,tu,mu"},
                 {11, "e16,m8,tu,mu"},
                 {14, "e16,mf4,tu,mu"},
                 {15, "e16,mf2,tu,mu"},
                 {16, "e32,m1,tu,mu"},
                 {17, "e32,m2,tu,mu"},
                 {18, "e32,m4,tu,mu"},
                 {19, "e32,m8,tu,mu"},
                 {23, "e32,mf2,tu,mu"},
                 {24, "e64,m1,tu,mu"},
                 {25, "e64,m2,tu,mu"},
                 {26, "e64,m4,tu,mu"},
                 {27, "e64,m8,tu,mu"},
                 {64, "e8,m1,ta,mu"},
                 {65, "e8,m2,ta,mu"},
                 {66, "e8,m4,ta,mu"},
                 {67, "e8,m8,ta,mu"},
                 {69, "e8,mf8,ta,mu"},
                 {70, "e8,mf4,ta,mu"},
                 {71, "e8,mf2,ta,mu"},
                 {72, "e16,m1,ta,mu"},
                 {73, "e16,m2,ta,mu"},
                 {74, "e16,m4,ta,mu"},
                 {75, "e16,m8,ta,mu"},
                 {78, "e16,mf4,ta,mu"},
                 {79, "e16,mf2,ta,mu"},
                 {80, "e32,m1,ta,mu"},
                 {81, "e32,m2,ta,mu"},
                 {82, "e32,m4,ta,mu"},
                 {83, "e32,m8,ta,mu"},
                 {87, "e32,mf2,ta,mu"},
                 {88, "e64,m1,ta,mu"},
                 {89, "e64,m2,ta,mu"},
                 {90, "e64,m4,ta,mu"},
                 {91, "e64,m8,ta,mu"},
                 {128, "e8,m1,tu,ma"},
                 {129, "e8,m2,tu,ma"},
                 {130, "e8,m4,tu,ma"},
                 {131, "e8,m8,tu,ma"},
                 {133, "e8,mf8,tu,ma"},
                 {134, "e8,mf4,tu,ma"},
                 {135, "e8,mf2,tu,ma"},
                 {136, "e16,m1,tu,ma"},
                 {137, "e16,m2,tu,ma"},
                 {138, "e16,m4,tu,ma"},
                 {139, "e16,m8,tu,ma"},
                 {142, "e16,mf4,tu,ma"},
                 {143, "e16,mf2,tu,ma"},
                 {144, "e32,m1,tu,ma"},
                 {145, "e32,m2,tu,ma"},
                 {146, "e32,m4,tu,ma"},
                 {147, "e32,m8,tu,ma"},
                 {151, "e32,mf2,tu,ma"},
                 {152, "e64,m1,tu,ma"},
                 {153, "e64,m2,tu,ma"},
                 {154, "e64,m4,tu,ma"},
                 {155, "e64,m8,tu,ma"},
                 {192, "e8,m1,ta,ma"},
                 {193, "e8,m2,ta,ma"},
                 {194, "e8,m4,ta,ma"},
                 {195, "e8,m8,ta,ma"},
                 {197, "e8,mf8,ta,ma"},
                 {198, "e8,mf4,ta,ma"},
                 {199, "e8,mf2,ta,ma"},
                 {200, "e16,m1,ta,ma"},
                 {201, "e16,m2,ta,ma"},
                 {202, "e16,m4,ta,ma"},
                 {203, "e16,m8,ta,ma"},
                 {206, "e16,mf4,ta,ma"},
                 {207, "e16,mf2,ta,ma"},
                 {208, "e32,m1,ta,ma"},
                 {209, "e32,m2,ta,ma"},
                 {210, "e32,m4,ta,ma"},
                 {211, "e32,m8,ta,ma"},
                 {215, "e32,mf2,ta,ma"},
                 {216, "e64,m1,ta,ma"},
                 {217, "e64,m2,ta,ma"},
                 {218, "e64,m4,ta,ma"},
                 {219, "e64,m8,ta,ma"}]},
      pseudos =>
          [{"j", ["offset"], [], [{"jal", [{id, "x0"}, {id, "offset"}]}]},
           {"jal", ["offset"], [], [{"jal", [{id, "ra"}, {id, "offset"}]}]},
           {"jr",
            ["rs1"],
            [],
            [{"jalr",
              [{id, "x0"}, {call, 447, {num, 0, 10, "0"}, [{id, "rs1"}]}]}]},
           {"ret",
            [], [],
            [{"jalr",
              [{id, "x0"}, {call, 452, {num, 0, 10, "0"}, [{id, "ra"}]}]}]},
           {"beqz",
            ["rs1", "offset"],
            [],
            [{"beq", [{id, "rs1"}, {id, "x0"}, {id, "offset"}]}]},
           {"bnez",
            ["rs1", "offset"],
            [],
            [{"bne", [{id, "rs1"}, {id, "x0"}, {id, "offset"}]}]},
           {"blez",
            ["rs1", "offset"],
            [],
            [{"bge", [{id, "x0"}, {id, "rs1"}, {id, "offset"}]}]},
           {"bgez",
            ["rs1", "offset"],
            [],
            [{"bge", [{id, "rs1"}, {id, "x0"}, {id, "offset"}]}]},
           {"bltz",
            ["rs1", "offset"],
            [],
            [{"blt", [{id, "rs1"}, {id, "x0"}, {id, "offset"}]}]},
           {"bgtz",
            ["rs1", "offset"],
            [],
            [{"blt", [{id, "x0"}, {id, "rs1"}, {id, "offset"}]}]},
           {"bgt",
            ["rs1", "rs2", "offset"],
            [],
            [{"blt", [{id, "rs2"}, {id, "rs1"}, {id, "offset"}]}]},
           {"ble",
            ["rs1", "rs2", "offset"],
            [],
            [{"bge", [{id, "rs2"}, {id, "rs1"}, {id, "offset"}]}]},
           {"bgtu",
            ["rs1", "rs2", "offset"],
            [],
            [{"bltu", [{id, "rs2"}, {id, "rs1"}, {id, "offset"}]}]},
           {"bleu",
            ["rs1", "rs2", "offset"],
            [],
            [{"bgeu", [{id, "rs2"}, {id, "rs1"}, {id, "offset"}]}]},
           {"mv",
            ["rd", "rs1"],
            [],
            [{"addi", [{id, "rd"}, {id, "rs1"}, {num, 0, 10, "0"}]}]},
           {"li",
            ["rd", "imm"],
            {op, 689, '&&',
             [{op, 689, '>=',
               [{id, "imm"}, {op, 689, '-', [{num, 2048, 10, "2048"}]}]},
              {op, 689, '<', [{id, "imm"}, {num, 2048, 10, "2048"}]}]},
            [{"addi", [{id, "rd"}, {id, "x0"}, {id, "imm"}]}]},
           {"nop",
            [], [],
            [{"addi", [{id, "x0"}, {id, "x0"}, {num, 0, 10, "0"}]}]},
           {"seqz",
            ["rd", "rs1"],
            [],
            [{"sltiu", [{id, "rd"}, {id, "rs1"}, {num, 1, 10, "1"}]}]},
           {"snez",
            ["rd", "rs1"],
            [],
            [{"sltu", [{id, "rd"}, {id, "x0"}, {id, "rs1"}]}]},
           {"not",
            ["rd", "rs1"],
            [],
            [{"xori",
              [{id, "rd"}, {id, "rs1"}, {op, 744, '-', [{num, 1, 10, "1"}]}]}]},
           {"neg",
            ["rd", "rs1"],
            [],
            [{"sub", [{id, "rd"}, {id, "x0"}, {id, "rs1"}]}]},
           {"sltz",
            ["rd", "rs1"],
            [],
            [{"slt", [{id, "rd"}, {id, "rs1"}, {id, "x0"}]}]},
           {"sgtz",
            ["rd", "rs1"],
            [],
            [{"slt", [{id, "rd"}, {id, "x0"}, {id, "rs1"}]}]},
           {"csrr",
            ["rd", "csr"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "csr"}, {id, "x0"}]}]},
           {"csrw",
            ["csr", "rs1"],
            [],
            [{"csrrw", [{id, "x0"}, {id, "csr"}, {id, "rs1"}]}]},
           {"csrs",
            ["csr", "rs1"],
            [],
            [{"csrrs", [{id, "x0"}, {id, "csr"}, {id, "rs1"}]}]},
           {"csrc",
            ["csr", "rs1"],
            [],
            [{"csrrc", [{id, "x0"}, {id, "csr"}, {id, "rs1"}]}]},
           {"csrwi",
            ["csr", "uimm"],
            [],
            [{"csrrwi", [{id, "x0"}, {id, "csr"}, {id, "uimm"}]}]},
           {"csrsi",
            ["csr", "uimm"],
            [],
            [{"csrrsi", [{id, "x0"}, {id, "csr"}, {id, "uimm"}]}]},
           {"csrci",
            ["csr", "uimm"],
            [],
            [{"csrrci", [{id, "x0"}, {id, "csr"}, {id, "uimm"}]}]},
           {"rdcycle",
            ["rd"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "cycle"}, {id, "x0"}]}]},
           {"rdtime",
            ["rd"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "time"}, {id, "x0"}]}]},
           {"rdinstret",
            ["rd"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "instret"}, {id, "x0"}]}]},
           {"fmv.s",
            ["rd", "rs"],
            [],
            [{"fsgnj.s", [{id, "rd"}, {id, "rs"}, {id, "rs"}]}]},
           {"fneg.s",
            ["rd", "rs"],
            [],
            [{"fsgnjn.s", [{id, "rd"}, {id, "rs"}, {id, "rs"}]}]},
           {"fabs.s",
            ["rd", "rs"],
            [],
            [{"fsgnjx.s", [{id, "rd"}, {id, "rs"}, {id, "rs"}]}]},
           {"fgt.s",
            ["rd", "rs1", "rs2"],
            [],
            [{"flt.s", [{id, "rd"}, {id, "rs2"}, {id, "rs1"}]}]},
           {"fge.s",
            ["rd", "rs1", "rs2"],
            [],
            [{"fle.s", [{id, "rd"}, {id, "rs2"}, {id, "rs1"}]}]},
           {"fmv.d",
            ["rd", "rs"],
            [],
            [{"fsgnj.d", [{id, "rd"}, {id, "rs"}, {id, "rs"}]}]},
           {"fneg.d",
            ["rd", "rs"],
            [],
            [{"fsgnjn.d", [{id, "rd"}, {id, "rs"}, {id, "rs"}]}]},
           {"fabs.d",
            ["rd", "rs"],
            [],
            [{"fsgnjx.d", [{id, "rd"}, {id, "rs"}, {id, "rs"}]}]},
           {"fgt.d",
            ["rd", "rs1", "rs2"],
            [],
            [{"flt.d", [{id, "rd"}, {id, "rs2"}, {id, "rs1"}]}]},
           {"fge.d",
            ["rd", "rs1", "rs2"],
            [],
            [{"fle.d", [{id, "rd"}, {id, "rs2"}, {id, "rs1"}]}]},
           {"frcsr",
            ["rd"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "fcsr"}, {id, "x0"}]}]},
           {"frrm",
            ["rd"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "frm"}, {id, "x0"}]}]},
           {"frflags",
            ["rd"],
            [],
            [{"csrrs", [{id, "rd"}, {id, "fflags"}, {id, "x0"}]}]},
           {"fscsr",
            ["rs"],
            [],
            [{"csrrw", [{id, "x0"}, {id, "fcsr"}, {id, "rs"}]}]},
           {"fsrm",
            ["rs"],
            [],
            [{"csrrw", [{id, "x0"}, {id, "frm"}, {id, "rs"}]}]},
           {"fsflags",
            ["rs"],
            [],
            [{"csrrw", [{id, "x0"}, {id, "fflags"}, {id, "rs"}]}]},
           {"la",
            ["rd", "symbol"],
            [],
            [{"auipc",
              [{id, "rd"},
               {op, 2196, '&',
                [{op, 2196, '>>',
                  [{op, 2196, '+',
                    [{op, 2196, '-', [{id, "symbol"}, {id, "pc"}]},
                     {num, 2048, 16, "800"}]},
                   {num, 12, 10, "12"}]},
                 {num, 1048575, 16, "FFFFF"}]}]},
             {"addi",
              [{id, "rd"},
               {id, "rd"},
               {call, 2197,
                {id, "sext"},
                [{op, 2197, '+',
                  [{op, 2197, '-', [{id, "symbol"}, {id, "pc"}]},
                   {num, 4, 10, "4"}]},
                 {num, 12, 10, "12"}]}]}]},
           {"call",
            ["symbol"],
            [],
            [{"auipc",
              [{id, "ra"},
               {op, 2204, '&',
                [{op, 2204, '>>',
                  [{op, 2204, '+',
                    [{op, 2204, '-', [{id, "symbol"}, {id, "pc"}]},
                     {num, 2048, 16, "800"}]},
                   {num, 12, 10, "12"}]},
                 {num, 1048575, 16, "FFFFF"}]}]},
             {"jalr",
              [{id, "ra"},
               {call, 2205,
                {call, 2205,
                 {id, "sext"},
                 [{op, 2205, '+',
                   [{op, 2205, '-', [{id, "symbol"}, {id, "pc"}]},
                    {num, 4, 10, "4"}]},
                  {num, 12, 10, "12"}]},
                [{id, "ra"}]}]}]},
           {"tail",
            ["symbol"],
            [],
            [{"auipc",
              [{id, "t1"},
               {op, 2212, '&',
                [{op, 2212, '>>',
                  [{op, 2212, '+',
                    [{op, 2212, '-', [{id, "symbol"}, {id, "pc"}]},
                     {num, 2048, 16, "800"}]},
                   {num, 12, 10, "12"}]},
                 {num, 1048575, 16, "FFFFF"}]}]},
             {"jalr",
              [{id, "x0"},
               {call, 2213,
                {call, 2213,
                 {id, "sext"},
                 [{op, 2213, '+',
                   [{op, 2213, '-', [{id, "symbol"}, {id, "pc"}]},
                    {num, 4, 10, "4"}]},
                  {num, 12, 10, "12"}]},
                [{id, "t1"}]}]}]},
           {"vneg.v",
            ["vd", "vs"],
            [],
            [{"vrsub.vx", [{id, "vd"}, {id, "vs"}, {id, "x0"}]}]},
           {"vneg.v",
            ["vd", "vs", "m"],
            [],
            [{"vrsub.vx", [{id, "vd"}, {id, "vs"}, {id, "x0"}, {id, "m"}]}]},
           {"vnot.v",
            ["vd", "vs"],
            [],
            [{"vxor.vi",
              [{id, "vd"}, {id, "vs"}, {op, 7875, '-', [{num, 1, 10, "1"}]}]}]},
           {"vnot.v",
            ["vd", "vs", "m"],
            [],
            [{"vxor.vi",
              [{id, "vd"},
               {id, "vs"},
               {op, 7879, '-', [{num, 1, 10, "1"}]},
               {id, "m"}]}]},
           {"vfneg.v",
            ["vd", "vs"],
            [],
            [{"vfsgnjn.vv", [{id, "vd"}, {id, "vs"}, {id, "vs"}]}]},
           {"vfneg.v",
            ["vd", "vs", "m"],
            [],
            [{"vfsgnjn.vv", [{id, "vd"}, {id, "vs"}, {id, "vs"}, {id, "m"}]}]},
           {"vfabs.v",
            ["vd", "vs"],
            [],
            [{"vfsgnjx.vv", [{id, "vd"}, {id, "vs"}, {id, "vs"}]}]},
           {"vfabs.v",
            ["vd", "vs", "m"],
            [],
            [{"vfsgnjx.vv", [{id, "vd"}, {id, "vs"}, {id, "vs"}, {id, "m"}]}]},
           {"vwcvt.x.x.v",
            ["vd", "vs"],
            [],
            [{"vwadd.vx", [{id, "vd"}, {id, "vs"}, {id, "x0"}]}]},
           {"vwcvt.x.x.v",
            ["vd", "vs", "m"],
            [],
            [{"vwadd.vx", [{id, "vd"}, {id, "vs"}, {id, "x0"}, {id, "m"}]}]},
           {"vwcvtu.x.x.v",
            ["vd", "vs"],
            [],
            [{"vwaddu.vx", [{id, "vd"}, {id, "vs"}, {id, "x0"}]}]},
           {"vwcvtu.x.x.v",
            ["vd", "vs", "m"],
            [],
            [{"vwaddu.vx", [{id, "vd"}, {id, "vs"}, {id, "x0"}, {id, "m"}]}]},
           {"vncvt.x.x.w",
            ["vd", "vs"],
            [],
            [{"vnsrl.wx", [{id, "vd"}, {id, "vs"}, {id, "x0"}]}]},
           {"vncvt.x.x.w",
            ["vd", "vs", "m"],
            [],
            [{"vnsrl.wx", [{id, "vd"}, {id, "vs"}, {id, "x0"}, {id, "m"}]}]},
           {"vmsgt.vv",
            ["vd", "va", "vb"],
            [],
            [{"vmslt.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}]}]},
           {"vmsgt.vv",
            ["vd", "va", "vb", "m"],
            [],
            [{"vmslt.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}, {id, "m"}]}]},
           {"vmsgtu.vv",
            ["vd", "va", "vb"],
            [],
            [{"vmsltu.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}]}]},
           {"vmsgtu.vv",
            ["vd", "va", "vb", "m"],
            [],
            [{"vmsltu.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}, {id, "m"}]}]},
           {"vmsge.vv",
            ["vd", "va", "vb"],
            [],
            [{"vmsle.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}]}]},
           {"vmsge.vv",
            ["vd", "va", "vb", "m"],
            [],
            [{"vmsle.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}, {id, "m"}]}]},
           {"vmsgeu.vv",
            ["vd", "va", "vb"],
            [],
            [{"vmsleu.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}]}]},
           {"vmsgeu.vv",
            ["vd", "va", "vb", "m"],
            [],
            [{"vmsleu.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}, {id, "m"}]}]},
           {"vmfgt.vv",
            ["vd", "va", "vb"],
            [],
            [{"vmflt.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}]}]},
           {"vmfgt.vv",
            ["vd", "va", "vb", "m"],
            [],
            [{"vmflt.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}, {id, "m"}]}]},
           {"vmfge.vv",
            ["vd", "va", "vb"],
            [],
            [{"vmfle.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}]}]},
           {"vmfge.vv",
            ["vd", "va", "vb", "m"],
            [],
            [{"vmfle.vv", [{id, "vd"}, {id, "vb"}, {id, "va"}, {id, "m"}]}]},
           {"vmmv.m",
            ["vd", "vs"],
            [],
            [{"vmand.mm", [{id, "vd"}, {id, "vs"}, {id, "vs"}]}]},
           {"vmnot.m",
            ["vd", "vs"],
            [],
            [{"vmnand.mm", [{id, "vd"}, {id, "vs"}, {id, "vs"}]}]},
           {"vmclr.m",
            ["vd"],
            [],
            [{"vmxor.mm", [{id, "vd"}, {id, "vd"}, {id, "vd"}]}]},
           {"vmset.m",
            ["vd"],
            [],
            [{"vmxnor.mm", [{id, "vd"}, {id, "vd"}, {id, "vd"}]}]},
           {"sext.w",
            ["rd", "rs"],
            [],
            [{"addiw", [{id, "rd"}, {id, "rs"}, {num, 0, 10, "0"}]}]},
           {"negw",
            ["rd", "rs"],
            [],
            [{"subw", [{id, "rd"}, {id, "x0"}, {id, "rs"}]}]},
           {"li",
            ["rd", "imm"],
            {op, 518, '&&',
             [{op, 518, '>=',
               [{id, "imm"},
                {op, 518, '-', [{num, 2147483648, 16, "80000000"}]}]},
              {op, 518, '<', [{id, "imm"}, {num, 2147483648, 16, "80000000"}]}]},
            [{"lui",
              [{id, "rd"},
               {op, 520, '&',
                [{op, 520, '>>',
                  [{op, 520, '+', [{id, "imm"}, {num, 2048, 16, "800"}]},
                   {num, 12, 10, "12"}]},
                 {num, 1048575, 16, "FFFFF"}]}]},
             {"addiw",
              [{id, "rd"},
               {id, "rd"},
               {call, 521, {id, "sext"}, [{id, "imm"}, {num, 12, 10, "12"}]}]}]},
           {"li",
            ["rd", "imm"],
            [],
            [{"lui",
              [{id, "rd"},
               {op, 528, '&',
                [{op, 528, '>>',
                  [{op, 528, '+',
                    [{op, 528, '>>',
                      [{op, 528, '-',
                        [{op, 528, '>>',
                          [{op, 528, '-',
                            [{op, 528, '>>',
                              [{op, 528, '-',
                                [{id, "imm"},
                                 {call, 528,
                                  {id, "sext"},
                                  [{id, "imm"}, {num, 8, 10, "8"}]}]},
                               {num, 8, 10, "8"}]},
                             {call, 528,
                              {id, "sext"},
                              [{op, 528, '>>',
                                [{op, 528, '-',
                                  [{id, "imm"},
                                   {call, 528,
                                    {id, "sext"},
                                    [{id, "imm"}, {num, 8, 10, "8"}]}]},
                                 {num, 8, 10, "8"}]},
                               {num, 12, 10, "12"}]}]},
                           {num, 12, 10, "12"}]},
                         {call, 528,
                          {id, "sext"},
                          [{op, 528, '>>',
                            [{op, 528, '-',
                              [{op, 528, '>>',
                                [{op, 528, '-',
                                  [{id, "imm"},
                                   {call, 528,
                                    {id, "sext"},
                                    [{id, "imm"}, {num, 8, 10, "8"}]}]},
                                 {num, 8, 10, "8"}]},
                               {call, 528,
                                {id, "sext"},
                                [{op, 528, '>>',
                                  [{op, 528, '-',
                                    [{id, "imm"},
                                     {call, 528,
                                      {id, "sext"},
                                      [{id, "imm"}, {num, 8, 10, "8"}]}]},
                                   {num, 8, 10, "8"}]},
                                 {num, 12, 10, "12"}]}]},
                             {num, 12, 10, "12"}]},
                           {num, 12, 10, "12"}]}]},
                       {num, 12, 10, "12"}]},
                     {num, 2048, 16, "800"}]},
                   {num, 12, 10, "12"}]},
                 {num, 1048575, 16, "FFFFF"}]}]},
             {"addiw",
              [{id, "rd"},
               {id, "rd"},
               {call, 529,
                {id, "sext"},
                [{op, 529, '>>',
                  [{op, 529, '-',
                    [{op, 529, '>>',
                      [{op, 529, '-',
                        [{op, 529, '>>',
                          [{op, 529, '-',
                            [{id, "imm"},
                             {call, 529,
                              {id, "sext"},
                              [{id, "imm"}, {num, 8, 10, "8"}]}]},
                           {num, 8, 10, "8"}]},
                         {call, 529,
                          {id, "sext"},
                          [{op, 529, '>>',
                            [{op, 529, '-',
                              [{id, "imm"},
                               {call, 529,
                                {id, "sext"},
                                [{id, "imm"}, {num, 8, 10, "8"}]}]},
                             {num, 8, 10, "8"}]},
                           {num, 12, 10, "12"}]}]},
                       {num, 12, 10, "12"}]},
                     {call, 529,
                      {id, "sext"},
                      [{op, 529, '>>',
                        [{op, 529, '-',
                          [{op, 529, '>>',
                            [{op, 529, '-',
                              [{id, "imm"},
                               {call, 529,
                                {id, "sext"},
                                [{id, "imm"}, {num, 8, 10, "8"}]}]},
                             {num, 8, 10, "8"}]},
                           {call, 529,
                            {id, "sext"},
                            [{op, 529, '>>',
                              [{op, 529, '-',
                                [{id, "imm"},
                                 {call, 529,
                                  {id, "sext"},
                                  [{id, "imm"}, {num, 8, 10, "8"}]}]},
                               {num, 8, 10, "8"}]},
                             {num, 12, 10, "12"}]}]},
                         {num, 12, 10, "12"}]},
                       {num, 12, 10, "12"}]}]},
                   {num, 12, 10, "12"}]},
                 {num, 12, 10, "12"}]}]},
             {"slli", [{id, "rd"}, {id, "rd"}, {num, 12, 10, "12"}]},
             {"addi",
              [{id, "rd"},
               {id, "rd"},
               {call, 531,
                {id, "sext"},
                [{op, 531, '>>',
                  [{op, 531, '-',
                    [{op, 531, '>>',
                      [{op, 531, '-',
                        [{id, "imm"},
                         {call, 531,
                          {id, "sext"},
                          [{id, "imm"}, {num, 8, 10, "8"}]}]},
                       {num, 8, 10, "8"}]},
                     {call, 531,
                      {id, "sext"},
                      [{op, 531, '>>',
                        [{op, 531, '-',
                          [{id, "imm"},
                           {call, 531,
                            {id, "sext"},
                            [{id, "imm"}, {num, 8, 10, "8"}]}]},
                         {num, 8, 10, "8"}]},
                       {num, 12, 10, "12"}]}]},
                   {num, 12, 10, "12"}]},
                 {num, 12, 10, "12"}]}]},
             {"slli", [{id, "rd"}, {id, "rd"}, {num, 12, 10, "12"}]},
             {"addi",
              [{id, "rd"},
               {id, "rd"},
               {call, 533,
                {id, "sext"},
                [{op, 533, '>>',
                  [{op, 533, '-',
                    [{id, "imm"},
                     {call, 533,
                      {id, "sext"},
                      [{id, "imm"}, {num, 8, 10, "8"}]}]},
                   {num, 8, 10, "8"}]},
                 {num, 12, 10, "12"}]}]},
             {"slli", [{id, "rd"}, {id, "rd"}, {num, 8, 10, "8"}]},
             {"addi",
              [{id, "rd"},
               {id, "rd"},
               {call, 535, {id, "sext"}, [{id, "imm"}, {num, 8, 10, "8"}]}]}]}],
      word => 32}.
encode({lui, [{gpr, F_rd}, {imm_31_12, F_imm_31_12}]})
    when F_imm_31_12 >= 0, F_imm_31_12 =< 1048575, F_rd >= 0, F_rd =< 31 ->
    swap(<<F_imm_31_12:20,F_rd:5,55:7>>);
encode({auipc, [{gpr, F_rd}, {imm_31_12, F_imm_31_12}]})
    when F_imm_31_12 >= 0, F_imm_31_12 =< 1048575, F_rd >= 0, F_rd =< 31 ->
    swap(<<F_imm_31_12:20,F_rd:5,23:7>>);
encode({jal,
        [{gpr, F_rd}, {target, {F_imm_10_1, F_imm_11, F_imm_19_12, F_imm_20}}]})
    when
        F_imm_20 >= 0,
        F_imm_20 =< 1,
        F_imm_10_1 >= 0,
        F_imm_10_1 =< 1023,
        F_imm_11 >= 0,
        F_imm_11 =< 1,
        F_imm_19_12 >= 0,
        F_imm_19_12 =< 255,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_20:1,F_imm_10_1:10,F_imm_11:1,F_imm_19_12:8,F_rd:5,111:7>>);
encode({jalr, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,103:7>>);
encode({beq,
        [{gpr, F_rs1},
         {gpr, F_rs2},
         {target, {F_imm_10_5, F_imm_11, F_imm_12, F_imm_4_1}}]})
    when
        F_imm_12 >= 0,
        F_imm_12 =< 1,
        F_imm_10_5 >= 0,
        F_imm_10_5 =< 63,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_1 >= 0,
        F_imm_4_1 =< 15,
        F_imm_11 >= 0,
        F_imm_11 =< 1 ->
    swap(<<F_imm_12:1,
           F_imm_10_5:6,
           F_rs2:5,
           F_rs1:5,
           0:3,
           F_imm_4_1:4,
           F_imm_11:1,
           99:7>>);
encode({bne,
        [{gpr, F_rs1},
         {gpr, F_rs2},
         {target, {F_imm_10_5, F_imm_11, F_imm_12, F_imm_4_1}}]})
    when
        F_imm_12 >= 0,
        F_imm_12 =< 1,
        F_imm_10_5 >= 0,
        F_imm_10_5 =< 63,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_1 >= 0,
        F_imm_4_1 =< 15,
        F_imm_11 >= 0,
        F_imm_11 =< 1 ->
    swap(<<F_imm_12:1,
           F_imm_10_5:6,
           F_rs2:5,
           F_rs1:5,
           1:3,
           F_imm_4_1:4,
           F_imm_11:1,
           99:7>>);
encode({blt,
        [{gpr, F_rs1},
         {gpr, F_rs2},
         {target, {F_imm_10_5, F_imm_11, F_imm_12, F_imm_4_1}}]})
    when
        F_imm_12 >= 0,
        F_imm_12 =< 1,
        F_imm_10_5 >= 0,
        F_imm_10_5 =< 63,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_1 >= 0,
        F_imm_4_1 =< 15,
        F_imm_11 >= 0,
        F_imm_11 =< 1 ->
    swap(<<F_imm_12:1,
           F_imm_10_5:6,
           F_rs2:5,
           F_rs1:5,
           4:3,
           F_imm_4_1:4,
           F_imm_11:1,
           99:7>>);
encode({bge,
        [{gpr, F_rs1},
         {gpr, F_rs2},
         {target, {F_imm_10_5, F_imm_11, F_imm_12, F_imm_4_1}}]})
    when
        F_imm_12 >= 0,
        F_imm_12 =< 1,
        F_imm_10_5 >= 0,
        F_imm_10_5 =< 63,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_1 >= 0,
        F_imm_4_1 =< 15,
        F_imm_11 >= 0,
        F_imm_11 =< 1 ->
    swap(<<F_imm_12:1,
           F_imm_10_5:6,
           F_rs2:5,
           F_rs1:5,
           5:3,
           F_imm_4_1:4,
           F_imm_11:1,
           99:7>>);
encode({bltu,
        [{gpr, F_rs1},
         {gpr, F_rs2},
         {target, {F_imm_10_5, F_imm_11, F_imm_12, F_imm_4_1}}]})
    when
        F_imm_12 >= 0,
        F_imm_12 =< 1,
        F_imm_10_5 >= 0,
        F_imm_10_5 =< 63,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_1 >= 0,
        F_imm_4_1 =< 15,
        F_imm_11 >= 0,
        F_imm_11 =< 1 ->
    swap(<<F_imm_12:1,
           F_imm_10_5:6,
           F_rs2:5,
           F_rs1:5,
           6:3,
           F_imm_4_1:4,
           F_imm_11:1,
           99:7>>);
encode({bgeu,
        [{gpr, F_rs1},
         {gpr, F_rs2},
         {target, {F_imm_10_5, F_imm_11, F_imm_12, F_imm_4_1}}]})
    when
        F_imm_12 >= 0,
        F_imm_12 =< 1,
        F_imm_10_5 >= 0,
        F_imm_10_5 =< 63,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_1 >= 0,
        F_imm_4_1 =< 15,
        F_imm_11 >= 0,
        F_imm_11 =< 1 ->
    swap(<<F_imm_12:1,
           F_imm_10_5:6,
           F_rs2:5,
           F_rs1:5,
           7:3,
           F_imm_4_1:4,
           F_imm_11:1,
           99:7>>);
encode({lb, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,3:7>>);
encode({lh, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,1:3,F_rd:5,3:7>>);
encode({lw, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,2:3,F_rd:5,3:7>>);
encode({lbu, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,4:3,F_rd:5,3:7>>);
encode({lhu, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,5:3,F_rd:5,3:7>>);
encode({sb, [{gpr, F_rs2}, {offset, {F_imm_11_5, F_imm_4_0}}, {gpr, F_rs1}]})
    when
        F_imm_11_5 >= 0,
        F_imm_11_5 =< 127,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_0 >= 0,
        F_imm_4_0 =< 31 ->
    swap(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,0:3,F_imm_4_0:5,35:7>>);
encode({sh, [{gpr, F_rs2}, {offset, {F_imm_11_5, F_imm_4_0}}, {gpr, F_rs1}]})
    when
        F_imm_11_5 >= 0,
        F_imm_11_5 =< 127,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_0 >= 0,
        F_imm_4_0 =< 31 ->
    swap(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,1:3,F_imm_4_0:5,35:7>>);
encode({sw, [{gpr, F_rs2}, {offset, {F_imm_11_5, F_imm_4_0}}, {gpr, F_rs1}]})
    when
        F_imm_11_5 >= 0,
        F_imm_11_5 =< 127,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_0 >= 0,
        F_imm_4_0 =< 31 ->
    swap(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,2:3,F_imm_4_0:5,35:7>>);
encode({addi, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,19:7>>);
encode({slti, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,2:3,F_rd:5,19:7>>);
encode({sltiu, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,3:3,F_rd:5,19:7>>);
encode({xori, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,4:3,F_rd:5,19:7>>);
encode({ori, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,6:3,F_rd:5,19:7>>);
encode({andi, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,7:3,F_rd:5,19:7>>);
encode({add, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7>>);
encode({sub, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<32:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7>>);
encode({sll, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,51:7>>);
encode({slt, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,51:7>>);
encode({sltu, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,3:3,F_rd:5,51:7>>);
encode({'xor', [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,51:7>>);
encode({srl, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7>>);
encode({sra, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<32:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7>>);
encode({'or', [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,51:7>>);
encode({'and', [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,51:7>>);
encode({fence, [{fence_set, F_pred}, {fence_set, F_succ}]})
    when F_pred >= 0, F_pred =< 15, F_succ >= 0, F_succ =< 15 ->
    swap(<<0:4,F_pred:4,F_succ:4,0:5,0:3,0:5,15:7>>);
encode({'fence.i', []}) ->
    swap(<<0:12,0:5,1:3,0:5,15:7>>);
encode({ecall, []}) ->
    swap(<<0:12,0:5,0:3,0:5,115:7>>);
encode({ebreak, []}) ->
    swap(<<1:12,0:5,0:3,0:5,115:7>>);
encode({csrrw, [{gpr, F_rd}, {csr, F_csr}, {gpr, F_rs1}]})
    when
        F_csr >= 0,
        F_csr =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_csr:12,F_rs1:5,1:3,F_rd:5,115:7>>);
encode({csrrs, [{gpr, F_rd}, {csr, F_csr}, {gpr, F_rs1}]})
    when
        F_csr >= 0,
        F_csr =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_csr:12,F_rs1:5,2:3,F_rd:5,115:7>>);
encode({csrrc, [{gpr, F_rd}, {csr, F_csr}, {gpr, F_rs1}]})
    when
        F_csr >= 0,
        F_csr =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_csr:12,F_rs1:5,3:3,F_rd:5,115:7>>);
encode({csrrwi, [{gpr, F_rd}, {csr, F_csr}, {uimm, F_uimm}]})
    when
        F_csr >= 0,
        F_csr =< 4095,
        F_uimm >= 0,
        F_uimm =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_csr:12,F_uimm:5,5:3,F_rd:5,115:7>>);
encode({csrrsi, [{gpr, F_rd}, {csr, F_csr}, {uimm, F_uimm}]})
    when
        F_csr >= 0,
        F_csr =< 4095,
        F_uimm >= 0,
        F_uimm =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_csr:12,F_uimm:5,6:3,F_rd:5,115:7>>);
encode({csrrci, [{gpr, F_rd}, {csr, F_csr}, {uimm, F_uimm}]})
    when
        F_csr >= 0,
        F_csr =< 4095,
        F_uimm >= 0,
        F_uimm =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_csr:12,F_uimm:5,7:3,F_rd:5,115:7>>);
encode({mul, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,51:7>>);
encode({mulh, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,51:7>>);
encode({mulhsu, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,51:7>>);
encode({mulhu, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,3:3,F_rd:5,51:7>>);
encode({'div', [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,51:7>>);
encode({divu, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,51:7>>);
encode({'rem', [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,51:7>>);
encode({remu, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,51:7>>);
encode({'lr.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<2:5,F_aqrl:2,0:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'sc.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<3:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amoswap.w',
        [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amoadd.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amoxor.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<4:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amoand.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<12:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amoor.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<8:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amomin.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<16:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amomax.w', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<20:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amominu.w',
        [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<24:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({'amomaxu.w',
        [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<28:5,F_aqrl:2,F_rs2:5,F_rs1:5,2:3,F_rd:5,47:7>>);
encode({flw, [{freg, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,2:3,F_rd:5,7:7>>);
encode({fsw, [{freg, F_rs2}, {offset, {F_imm_11_5, F_imm_4_0}}, {gpr, F_rs1}]})
    when
        F_imm_11_5 >= 0,
        F_imm_11_5 =< 127,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_0 >= 0,
        F_imm_4_0 =< 31 ->
    swap(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,2:3,F_imm_4_0:5,39:7>>);
encode({fld, [{freg, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,3:3,F_rd:5,7:7>>);
encode({fsd, [{freg, F_rs2}, {offset, {F_imm_11_5, F_imm_4_0}}, {gpr, F_rs1}]})
    when
        F_imm_11_5 >= 0,
        F_imm_11_5 =< 127,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_0 >= 0,
        F_imm_4_0 =< 31 ->
    swap(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,3:3,F_imm_4_0:5,39:7>>);
encode({'fmadd.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,67:7>>);
encode({'fmadd.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,67:7>>);
encode({'fmsub.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,71:7>>);
encode({'fmsub.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,71:7>>);
encode({'fnmsub.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,75:7>>);
encode({'fnmsub.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,75:7>>);
encode({'fnmadd.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,79:7>>);
encode({'fnmadd.s',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,0:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,79:7>>);
encode({'fadd.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fadd.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<0:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fsub.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<4:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fsub.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<4:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fmul.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<8:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fmul.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<8:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fdiv.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<12:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fdiv.s',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<12:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fsqrt.s', [{freg, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<44:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fsqrt.s', [{freg, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<44:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fsgnj.s', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<16:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fsgnjn.s', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<16:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'fsgnjx.s', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<16:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7>>);
encode({'fmin.s', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<20:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fmax.s', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<20:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'feq.s', [{gpr, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<80:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7>>);
encode({'flt.s', [{gpr, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<80:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'fle.s', [{gpr, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<80:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fclass.s', [{gpr, F_rd}, {freg, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<112:7,0:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'fcvt.w.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<96:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.w.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<96:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.s.w', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<104:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.s.w', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<104:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.wu.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<96:7,1:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.wu.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<96:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.s.wu', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<104:7,1:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.s.wu', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<104:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fmadd.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,67:7>>);
encode({'fmadd.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,67:7>>);
encode({'fmsub.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,71:7>>);
encode({'fmsub.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,71:7>>);
encode({'fnmsub.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,75:7>>);
encode({'fnmsub.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,75:7>>);
encode({'fnmadd.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, 7}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,7:3,F_rd:5,79:7>>);
encode({'fnmadd.d',
        [{freg, F_rd},
         {freg, F_rs1},
         {freg, F_rs2},
         {freg, F_rs3},
         {round_dyn, F_round_rm}]})
    when
        F_rs3 >= 0,
        F_rs3 =< 31,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<F_rs3:5,1:2,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,79:7>>);
encode({'fadd.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fadd.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<1:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fsub.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<5:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fsub.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<5:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fmul.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<9:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fmul.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<9:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fdiv.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, 7}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<13:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fdiv.d',
        [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}, {round_dyn, F_round_rm}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<13:7,F_rs2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fsqrt.d', [{freg, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<45:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fsqrt.d', [{freg, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<45:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fsgnj.d', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<17:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fsgnjn.d', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<17:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'fsgnjx.d', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<17:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7>>);
encode({'fmin.d', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<21:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fmax.d', [{freg, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<21:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'feq.d', [{gpr, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<81:7,F_rs2:5,F_rs1:5,2:3,F_rd:5,83:7>>);
encode({'flt.d', [{gpr, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<81:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'fle.d', [{gpr, F_rd}, {freg, F_rs1}, {freg, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<81:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fclass.d', [{gpr, F_rd}, {freg, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<113:7,0:5,F_rs1:5,1:3,F_rd:5,83:7>>);
encode({'fcvt.w.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<97:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.w.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<97:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.d.w', [{freg, F_rd}, {gpr, F_rs1}, {round_exact, 0}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<105:7,0:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fcvt.d.w', [{freg, F_rd}, {gpr, F_rs1}, {round_exact, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<105:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.d.w', [{freg, F_rd}, {gpr, F_rs1}, {round_exact, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm > 0
        andalso
        F_round_rm < 5,
        not (F_round_rm =:= 7),
        not (F_round_rm =:= 0) ->
    swap(<<105:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.wu.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<97:7,1:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.wu.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<97:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.d.wu', [{freg, F_rd}, {gpr, F_rs1}, {round_exact, 0}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<105:7,1:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fcvt.d.wu', [{freg, F_rd}, {gpr, F_rs1}, {round_exact, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<105:7,1:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.d.wu', [{freg, F_rd}, {gpr, F_rs1}, {round_exact, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm > 0
        andalso
        F_round_rm < 5,
        not (F_round_rm =:= 7),
        not (F_round_rm =:= 0) ->
    swap(<<105:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fmv.x.w', [{gpr, F_rd}, {freg, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<112:7,0:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fmv.w.x', [{freg, F_rd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<120:7,0:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fcvt.s.d', [{freg, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<32:7,1:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.s.d', [{freg, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<32:7,1:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.d.s', [{freg, F_rd}, {freg, F_rs1}, {round_exact, 0}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<33:7,0:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fcvt.d.s', [{freg, F_rd}, {freg, F_rs1}, {round_exact, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<33:7,0:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.d.s', [{freg, F_rd}, {freg, F_rs1}, {round_exact, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm > 0
        andalso
        F_round_rm < 5,
        not (F_round_rm =:= 7),
        not (F_round_rm =:= 0) ->
    swap(<<33:7,0:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({mret, []}) ->
    swap(<<24:7,2:5,0:5,0:3,0:5,115:7>>);
encode({sret, []}) ->
    swap(<<8:7,2:5,0:5,0:3,0:5,115:7>>);
encode({wfi, []}) ->
    swap(<<8:7,5:5,0:5,0:3,0:5,115:7>>);
encode({'sfence.vma', [{gpr, F_rs1}, {gpr, F_rs2}]})
    when F_rs2 >= 0, F_rs2 =< 31, F_rs1 >= 0, F_rs1 =< 31 ->
    swap(<<9:7,F_rs2:5,F_rs1:5,0:3,0:5,115:7>>);
encode({'c.fld', [{fregc, F_rd}, {offset, {F_i5_3, F_i7_6}}, {gprc, F_rs1}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_rd >= 0,
        F_rd =< 7 ->
    swap(<<1:3,F_i5_3:3,F_rs1:3,F_i7_6:2,F_rd:3,0:2>>);
encode({'c.lw', [{gprc, F_rd}, {offset, {F_i2, F_i5_3, F_i6}}, {gprc, F_rs1}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i2 >= 0,
        F_i2 =< 1,
        F_i6 >= 0,
        F_i6 =< 1,
        F_rd >= 0,
        F_rd =< 7 ->
    swap(<<2:3,F_i5_3:3,F_rs1:3,F_i2:1,F_i6:1,F_rd:3,0:2>>);
encode({'c.ld', [{gprc, F_rd}, {offset, {F_i5_3, F_i7_6}}, {gprc, F_rs1}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_rd >= 0,
        F_rd =< 7 ->
    swap(<<3:3,F_i5_3:3,F_rs1:3,F_i7_6:2,F_rd:3,0:2>>);
encode({'c.fsd', [{fregc, F_rs2}, {offset, {F_i5_3, F_i7_6}}, {gprc, F_rs1}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_rs2 >= 0,
        F_rs2 =< 7 ->
    swap(<<5:3,F_i5_3:3,F_rs1:3,F_i7_6:2,F_rs2:3,0:2>>);
encode({'c.sw',
        [{gprc, F_rs2}, {offset, {F_i2, F_i5_3, F_i6}}, {gprc, F_rs1}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i2 >= 0,
        F_i2 =< 1,
        F_i6 >= 0,
        F_i6 =< 1,
        F_rs2 >= 0,
        F_rs2 =< 7 ->
    swap(<<6:3,F_i5_3:3,F_rs1:3,F_i2:1,F_i6:1,F_rs2:3,0:2>>);
encode({'c.sd', [{gprc, F_rs2}, {offset, {F_i5_3, F_i7_6}}, {gprc, F_rs1}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_rs2 >= 0,
        F_rs2 =< 7 ->
    swap(<<7:3,F_i5_3:3,F_rs1:3,F_i7_6:2,F_rs2:3,0:2>>);
encode({'c.fldsp', [{freg, F_rd}, {offset, {F_i4_3, F_i5, F_i8_6}}, {gpr, 2}]})
    when
        F_i5 >= 0,
        F_i5 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i4_3 >= 0,
        F_i4_3 =< 3,
        F_i8_6 >= 0,
        F_i8_6 =< 7 ->
    swap(<<1:3,F_i5:1,F_rd:5,F_i4_3:2,F_i8_6:3,2:2>>);
encode({'c.lwsp', [{gpr, F_rd}, {offset, {F_i4_2, F_i5, F_i7_6}}, {gpr, 2}]})
    when
        F_i5 >= 0,
        F_i5 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i4_2 >= 0,
        F_i4_2 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_rd =/= 0 ->
    swap(<<2:3,F_i5:1,F_rd:5,F_i4_2:3,F_i7_6:2,2:2>>);
encode({'c.ldsp', [{gpr, F_rd}, {offset, {F_i4_3, F_i5, F_i8_6}}, {gpr, 2}]})
    when
        F_i5 >= 0,
        F_i5 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i4_3 >= 0,
        F_i4_3 =< 3,
        F_i8_6 >= 0,
        F_i8_6 =< 7,
        F_rd =/= 0 ->
    swap(<<3:3,F_i5:1,F_rd:5,F_i4_3:2,F_i8_6:3,2:2>>);
encode({'c.fsdsp', [{freg, F_rs2}, {offset, {F_i5_3, F_i8_6}}, {gpr, 2}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_i8_6 >= 0,
        F_i8_6 =< 7,
        F_rs2 >= 0,
        F_rs2 =< 31 ->
    swap(<<5:3,F_i5_3:3,F_i8_6:3,F_rs2:5,2:2>>);
encode({'c.swsp', [{gpr, F_rs2}, {offset, {F_i5_2, F_i7_6}}, {gpr, 2}]})
    when
        F_i5_2 >= 0,
        F_i5_2 =< 15,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31 ->
    swap(<<6:3,F_i5_2:4,F_i7_6:2,F_rs2:5,2:2>>);
encode({'c.sdsp', [{gpr, F_rs2}, {offset, {F_i5_3, F_i8_6}}, {gpr, 2}]})
    when
        F_i5_3 >= 0,
        F_i5_3 =< 7,
        F_i8_6 >= 0,
        F_i8_6 =< 7,
        F_rs2 >= 0,
        F_rs2 =< 31 ->
    swap(<<7:3,F_i5_3:3,F_i8_6:3,F_rs2:5,2:2>>);
encode({'c.nop', []}) ->
    swap(<<1:16>>);
encode({'c.addi', [{gpr, F_rd}, {imm, {F_i4_0, F_i5}}]})
    when
        F_i5 >= 0,
        F_i5 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i4_0 >= 0,
        F_i4_0 =< 31,
        F_rd =/= 0 ->
    swap(<<0:3,F_i5:1,F_rd:5,F_i4_0:5,1:2>>);
encode({'c.addiw', [{gpr, F_rd}, {imm, {F_i4_0, F_i5}}]})
    when
        F_i5 >= 0,
        F_i5 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i4_0 >= 0,
        F_i4_0 =< 31,
        F_rd =/= 0 ->
    swap(<<1:3,F_i5:1,F_rd:5,F_i4_0:5,1:2>>);
encode({'c.li', [{gpr, F_rd}, {imm, {F_i4_0, F_i5}}]})
    when
        F_i5 >= 0, F_i5 =< 1, F_rd >= 0, F_rd =< 31, F_i4_0 >= 0, F_i4_0 =< 31 ->
    swap(<<2:3,F_i5:1,F_rd:5,F_i4_0:5,1:2>>);
encode({'c.addi16sp', [{gpr, 2}, {imm, {F_i4, F_i5, F_i6, F_i8_7, F_i9}}]})
    when
        F_i9 >= 0,
        F_i9 =< 1,
        F_i4 >= 0,
        F_i4 =< 1,
        F_i6 >= 0,
        F_i6 =< 1,
        F_i8_7 >= 0,
        F_i8_7 =< 3,
        F_i5 >= 0,
        F_i5 =< 1,
        (((F_i9 =/= 0
           orelse
           F_i4 =/= 0)
          orelse
          F_i6 =/= 0)
         orelse
         F_i8_7 =/= 0)
        orelse
        F_i5 =/= 0 ->
    swap(<<3:3,F_i9:1,2:5,F_i4:1,F_i6:1,F_i8_7:2,F_i5:1,1:2>>);
encode({'c.lui', [{gpr, F_rd}, {imm, {F_i16_12, F_i17}}]})
    when
        F_i17 >= 0,
        F_i17 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i16_12 >= 0,
        F_i16_12 =< 31,
        F_rd =/= 2
        andalso
        (F_i17 =/= 0
         orelse
         F_i16_12 =/= 0) ->
    swap(<<3:3,F_i17:1,F_rd:5,F_i16_12:5,1:2>>);
encode({'c.addi4spn',
        [{gprc, F_rd}, {gpr, 2}, {imm, {F_i2, F_i3, F_i5_4, F_i9_6}}]})
    when
        F_i5_4 >= 0,
        F_i5_4 =< 3,
        F_i9_6 >= 0,
        F_i9_6 =< 15,
        F_i2 >= 0,
        F_i2 =< 1,
        F_i3 >= 0,
        F_i3 =< 1,
        F_rd >= 0,
        F_rd =< 7,
        ((F_i5_4 =/= 0
          orelse
          F_i9_6 =/= 0)
         orelse
         F_i2 =/= 0)
        orelse
        F_i3 =/= 0 ->
    swap(<<0:3,F_i5_4:2,F_i9_6:4,F_i2:1,F_i3:1,F_rd:3,0:2>>);
encode({'c.slli', [{gpr, F_rd}, {shamt, {F_i4_0, F_i5}}]})
    when
        F_i5 >= 0,
        F_i5 =< 1,
        F_rd >= 0,
        F_rd =< 31,
        F_i4_0 >= 0,
        F_i4_0 =< 31,
        F_rd =/= 0 ->
    swap(<<0:3,F_i5:1,F_rd:5,F_i4_0:5,2:2>>);
encode({'c.srli', [{gprc, F_rd}, {shamt, {F_i4_0, F_i5}}]})
    when F_i5 >= 0, F_i5 =< 1, F_rd >= 0, F_rd =< 7, F_i4_0 >= 0, F_i4_0 =< 31 ->
    swap(<<4:3,F_i5:1,0:2,F_rd:3,F_i4_0:5,1:2>>);
encode({'c.srai', [{gprc, F_rd}, {shamt, {F_i4_0, F_i5}}]})
    when F_i5 >= 0, F_i5 =< 1, F_rd >= 0, F_rd =< 7, F_i4_0 >= 0, F_i4_0 =< 31 ->
    swap(<<4:3,F_i5:1,1:2,F_rd:3,F_i4_0:5,1:2>>);
encode({'c.andi', [{gprc, F_rd}, {imm, {F_i4_0, F_i5}}]})
    when F_i5 >= 0, F_i5 =< 1, F_rd >= 0, F_rd =< 7, F_i4_0 >= 0, F_i4_0 =< 31 ->
    swap(<<4:3,F_i5:1,2:2,F_rd:3,F_i4_0:5,1:2>>);
encode({'c.sub', [{gprc, F_rd}, {gprc, F_rs2}]})
    when F_rd >= 0, F_rd =< 7, F_rs2 >= 0, F_rs2 =< 7 ->
    swap(<<4:3,0:1,3:2,F_rd:3,0:2,F_rs2:3,1:2>>);
encode({'c.xor', [{gprc, F_rd}, {gprc, F_rs2}]})
    when F_rd >= 0, F_rd =< 7, F_rs2 >= 0, F_rs2 =< 7 ->
    swap(<<4:3,0:1,3:2,F_rd:3,1:2,F_rs2:3,1:2>>);
encode({'c.or', [{gprc, F_rd}, {gprc, F_rs2}]})
    when F_rd >= 0, F_rd =< 7, F_rs2 >= 0, F_rs2 =< 7 ->
    swap(<<4:3,0:1,3:2,F_rd:3,2:2,F_rs2:3,1:2>>);
encode({'c.and', [{gprc, F_rd}, {gprc, F_rs2}]})
    when F_rd >= 0, F_rd =< 7, F_rs2 >= 0, F_rs2 =< 7 ->
    swap(<<4:3,0:1,3:2,F_rd:3,3:2,F_rs2:3,1:2>>);
encode({'c.subw', [{gprc, F_rd}, {gprc, F_rs2}]})
    when F_rd >= 0, F_rd =< 7, F_rs2 >= 0, F_rs2 =< 7 ->
    swap(<<4:3,1:1,3:2,F_rd:3,0:2,F_rs2:3,1:2>>);
encode({'c.addw', [{gprc, F_rd}, {gprc, F_rs2}]})
    when F_rd >= 0, F_rd =< 7, F_rs2 >= 0, F_rs2 =< 7 ->
    swap(<<4:3,1:1,3:2,F_rd:3,1:2,F_rs2:3,1:2>>);
encode({'c.mv', [{gpr, F_rd}, {gpr, F_rs2}]})
    when F_rd >= 0, F_rd =< 31, F_rs2 >= 0, F_rs2 =< 31, F_rs2 =/= 0 ->
    swap(<<8:4,F_rd:5,F_rs2:5,2:2>>);
encode({'c.add', [{gpr, F_rd}, {gpr, F_rs2}]})
    when F_rd >= 0, F_rd =< 31, F_rs2 >= 0, F_rs2 =< 31, F_rs2 =/= 0 ->
    swap(<<9:4,F_rd:5,F_rs2:5,2:2>>);
encode({'c.j',
        {target, {F_i10, F_i11, F_i3_1, F_i4, F_i5, F_i6, F_i7, F_i9_8}}})
    when
        F_i11 >= 0,
        F_i11 =< 1,
        F_i4 >= 0,
        F_i4 =< 1,
        F_i9_8 >= 0,
        F_i9_8 =< 3,
        F_i10 >= 0,
        F_i10 =< 1,
        F_i6 >= 0,
        F_i6 =< 1,
        F_i7 >= 0,
        F_i7 =< 1,
        F_i3_1 >= 0,
        F_i3_1 =< 7,
        F_i5 >= 0,
        F_i5 =< 1 ->
    swap(<<5:3,
           F_i11:1,
           F_i4:1,
           F_i9_8:2,
           F_i10:1,
           F_i6:1,
           F_i7:1,
           F_i3_1:3,
           F_i5:1,
           1:2>>);
encode({'c.beqz',
        [{gprc, F_rs1}, {target, {F_i2_1, F_i4_3, F_i5, F_i7_6, F_i8}}]})
    when
        F_i8 >= 0,
        F_i8 =< 1,
        F_i4_3 >= 0,
        F_i4_3 =< 3,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_i2_1 >= 0,
        F_i2_1 =< 3,
        F_i5 >= 0,
        F_i5 =< 1 ->
    swap(<<6:3,F_i8:1,F_i4_3:2,F_rs1:3,F_i7_6:2,F_i2_1:2,F_i5:1,1:2>>);
encode({'c.bnez',
        [{gprc, F_rs1}, {target, {F_i2_1, F_i4_3, F_i5, F_i7_6, F_i8}}]})
    when
        F_i8 >= 0,
        F_i8 =< 1,
        F_i4_3 >= 0,
        F_i4_3 =< 3,
        F_rs1 >= 0,
        F_rs1 =< 7,
        F_i7_6 >= 0,
        F_i7_6 =< 3,
        F_i2_1 >= 0,
        F_i2_1 =< 3,
        F_i5 >= 0,
        F_i5 =< 1 ->
    swap(<<7:3,F_i8:1,F_i4_3:2,F_rs1:3,F_i7_6:2,F_i2_1:2,F_i5:1,1:2>>);
encode({'c.jr', {gpr, F_rs1}}) when F_rs1 >= 0, F_rs1 =< 31, F_rs1 =/= 0 ->
    swap(<<8:4,F_rs1:5,0:5,2:2>>);
encode({'c.jalr', {gpr, F_rs1}}) when F_rs1 >= 0, F_rs1 =< 31, F_rs1 =/= 0 ->
    swap(<<9:4,F_rs1:5,0:5,2:2>>);
encode({'c.ebreak', []}) ->
    swap(<<36866:16>>);
encode({vsetvli, [{gpr, F_rd}, {gpr, F_rs1}, {vtypes, F_type}]})
    when
        F_type >= 0,
        F_type =< 2047,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:1,F_type:11,F_rs1:5,7:3,F_rd:5,87:7>>);
encode({vsetivli, [{gpr, F_rd}, {avl, F_avl}, {vtypes, F_type}]})
    when
        F_type >= 0,
        F_type =< 1023,
        F_avl >= 0,
        F_avl =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<3:2,F_type:10,F_avl:5,7:3,F_rd:5,87:7>>);
encode({vsetvl, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<64:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,87:7>>);
encode({'vadd.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vadd.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vadd.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vsub.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsub.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vrsub.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vrsub.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vminu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vminu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmin.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmin.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmaxu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmaxu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmax.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmax.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vand.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vand.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vand.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vor.vv', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vor.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vor.vi', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vxor.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<11:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vxor.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<11:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vxor.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<11:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vsll.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<37:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsll.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<37:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vsll.vi', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<37:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vsrl.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<40:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsrl.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<40:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vsrl.vi', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<40:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vsra.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsra.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vsra.vi', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vssrl.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<42:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vssrl.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<42:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vssrl.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<42:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vssra.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vssra.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vssra.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vsaddu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsaddu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vsaddu.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vsadd.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<33:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsadd.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<33:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vsadd.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<33:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vssubu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<34:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vssubu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<34:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vssub.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<35:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vssub.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<35:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vsmul.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<39:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsmul.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<39:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vaaddu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<8:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vaaddu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<8:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vaadd.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vaadd.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vasubu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vasubu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vasub.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<11:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vasub.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<11:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vdivu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vdivu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vdiv.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<33:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vdiv.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<33:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vremu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<34:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vremu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<34:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vrem.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<35:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vrem.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<35:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vmulhu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<36:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmulhu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<36:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vmul.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<37:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmul.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<37:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vmulhsu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<38:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmulhsu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<38:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vmulh.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<39:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmulh.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<39:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vmadd.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmadd.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vnmsub.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vnmsub.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vmacc.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmacc.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vnmsac.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vnmsac.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vadc.vvm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<16:6,0:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vadc.vxm', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<16:6,0:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vadc.vim', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<16:6,0:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vsbc.vvm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<18:6,0:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vsbc.vxm', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<18:6,0:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmerge.vvm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<23:6,0:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmerge.vxm', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<23:6,0:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmerge.vim', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<23:6,0:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmadc.vvm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<17:6,0:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmadc.vxm', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<17:6,0:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmadc.vim', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<17:6,0:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmadc.vv', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<17:6,1:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmadc.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<17:6,1:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmadc.vi', [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<17:6,1:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmsbc.vvm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<19:6,0:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmsbc.vxm', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<19:6,0:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsbc.vv', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<19:6,1:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmsbc.vx', [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<19:6,1:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmv.v.v', [{vreg, F_vd}, {vreg, F_vs1}]})
    when F_vs1 >= 0, F_vs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<23:6,1:1,0:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmv.v.x', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<23:6,1:1,0:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmv.v.i', [{vreg, F_vd}, {imm, F_imm5}]})
    when F_imm5 >= 0, F_imm5 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<23:6,1:1,0:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmseq.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<24:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmseq.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<24:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmseq.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<24:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmsne.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<25:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmsne.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<25:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsne.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<25:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmsltu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<26:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmsltu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<26:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmslt.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<27:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmslt.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<27:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsleu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<28:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmsleu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<28:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsleu.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<28:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmsle.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<29:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vmsle.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<29:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsle.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<29:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmsgtu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<30:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsgtu.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<30:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vmsgt.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<31:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vmsgt.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm5}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm5 >= 0,
        F_imm5 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<31:6,F_vm:1,F_vs2:5,F_imm5:5,3:3,F_vd:5,87:7>>);
encode({'vwaddu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<48:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwaddu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<48:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwadd.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<49:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwadd.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<49:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwsubu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<50:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwsubu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<50:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwsub.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<51:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwsub.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<51:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwaddu.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<52:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwaddu.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<52:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwadd.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<53:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwadd.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<53:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwsubu.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<54:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwsubu.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<54:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwsub.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<55:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwsub.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<55:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmulu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<56:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwmulu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<56:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmulsu.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<58:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwmulsu.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<58:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmul.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<59:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwmul.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<59:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmaccu.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<60:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwmaccu.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<60:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmacc.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<61:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwmacc.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<61:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmaccus.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<62:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vwmaccsu.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<63:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwmaccsu.vx',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<63:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vnsrl.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<44:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vnsrl.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<44:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vnsrl.wi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<44:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vnsra.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vnsra.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vnsra.wi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vnclipu.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<46:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vnclipu.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<46:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vnclipu.wi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<46:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vnclip.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vnclip.wx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vnclip.wi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vzext.vf8', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,2:5,2:3,F_vd:5,87:7>>);
encode({'vsext.vf8', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,3:5,2:3,F_vd:5,87:7>>);
encode({'vzext.vf4', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,4:5,2:3,F_vd:5,87:7>>);
encode({'vsext.vf4', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,5:5,2:3,F_vd:5,87:7>>);
encode({'vzext.vf2', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,6:5,2:3,F_vd:5,87:7>>);
encode({'vsext.vf2', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,7:5,2:3,F_vd:5,87:7>>);
encode({'vredsum.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredand.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredor.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredxor.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredminu.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredmin.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredmaxu.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vredmax.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:6,F_vm:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vwredsumu.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<48:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vwredsum.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<49:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vfadd.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfadd.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfsub.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfsub.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfrsub.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<39:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmul.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<36:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmul.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<36:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfdiv.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfdiv.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<32:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfrdiv.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<33:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmin.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmin.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmax.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmax.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfsgnj.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<8:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfsgnj.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<8:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfsgnjn.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfsgnjn.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<9:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfsgnjx.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfsgnjx.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<10:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmadd.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<40:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmadd.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<40:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfnmadd.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfnmadd.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<41:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmsub.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<42:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmsub.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<42:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfnmsub.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfnmsub.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<43:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmacc.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<44:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmacc.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<44:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfnmacc.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfnmacc.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<45:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmsac.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<46:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfmsac.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<46:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfnmsac.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfnmsac.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<47:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwadd.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<48:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwadd.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<48:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwsub.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<50:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwsub.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<50:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwadd.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<52:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwadd.wf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<52:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwsub.wv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<54:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwsub.wf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<54:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwmul.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<56:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwmul.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<56:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwmacc.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<60:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwmacc.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<60:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwnmacc.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<61:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwnmacc.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<61:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwmsac.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<62:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwmsac.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<62:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfwnmsac.vv',
        [{vreg, F_vd}, {vreg, F_vs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<63:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwnmsac.vf',
        [{vreg, F_vd}, {freg, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<63:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfredusum.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfredosum.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfredmin.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfredmax.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwredusum.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<49:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vfwredosum.vs',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<51:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vmfeq.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<24:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vmfeq.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<24:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmfle.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<25:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vmfle.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<25:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmflt.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<27:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vmflt.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<27:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmfne.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<28:6,F_vm:1,F_vs2:5,F_vs1:5,1:3,F_vd:5,87:7>>);
encode({'vmfne.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<28:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmfgt.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<29:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmfge.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<31:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfsqrt.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<19:6,F_vm:1,F_vs2:5,0:5,1:3,F_vd:5,87:7>>);
encode({'vfrsqrt7.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<19:6,F_vm:1,F_vs2:5,4:5,1:3,F_vd:5,87:7>>);
encode({'vfrec7.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<19:6,F_vm:1,F_vs2:5,5:5,1:3,F_vd:5,87:7>>);
encode({'vfclass.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<19:6,F_vm:1,F_vs2:5,16:5,1:3,F_vd:5,87:7>>);
encode({'vfcvt.xu.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,0:5,1:3,F_vd:5,87:7>>);
encode({'vfcvt.x.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,1:5,1:3,F_vd:5,87:7>>);
encode({'vfcvt.f.xu.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,2:5,1:3,F_vd:5,87:7>>);
encode({'vfcvt.f.x.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,3:5,1:3,F_vd:5,87:7>>);
encode({'vfcvt.rtz.xu.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,6:5,1:3,F_vd:5,87:7>>);
encode({'vfcvt.rtz.x.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,7:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.xu.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,8:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.x.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,9:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.f.xu.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,10:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.f.x.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,11:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.rtz.xu.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,14:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.rtz.x.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,15:5,1:3,F_vd:5,87:7>>);
encode({'vfwcvt.f.f.v', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,12:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.xu.f.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,16:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.x.f.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,17:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.f.xu.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,18:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.f.x.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,19:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.rtz.xu.f.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,22:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.rtz.x.f.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,23:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.f.f.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,20:5,1:3,F_vd:5,87:7>>);
encode({'vfncvt.rod.f.f.w', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<18:6,F_vm:1,F_vs2:5,21:5,1:3,F_vd:5,87:7>>);
encode({'vfmerge.vfm', [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, v0]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<23:6,0:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vfmv.v.f', [{vreg, F_vd}, {freg, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<23:6,1:1,0:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmandn.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<24:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmand.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<25:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmor.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<26:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmxor.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<27:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmorn.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<28:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmnand.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<29:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmnor.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<30:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmxnor.mm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<31:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vcpop.m', [{gpr, F_rd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<16:6,F_vm:1,F_vs2:5,16:5,2:3,F_rd:5,87:7>>);
encode({'vfirst.m', [{gpr, F_rd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<16:6,F_vm:1,F_vs2:5,17:5,2:3,F_rd:5,87:7>>);
encode({'vmsbf.m', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<20:6,F_vm:1,F_vs2:5,1:5,2:3,F_vd:5,87:7>>);
encode({'vmsof.m', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<20:6,F_vm:1,F_vs2:5,2:5,2:3,F_vd:5,87:7>>);
encode({'vmsif.m', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<20:6,F_vm:1,F_vs2:5,3:5,2:3,F_vd:5,87:7>>);
encode({'viota.m', [{vreg, F_vd}, {vreg, F_vs2}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<20:6,F_vm:1,F_vs2:5,16:5,2:3,F_vd:5,87:7>>);
encode({'vid.v', [{vreg, F_vd}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_vd >= 0, F_vd =< 31 ->
    swap(<<20:6,F_vm:1,0:5,17:5,2:3,F_vd:5,87:7>>);
encode({'vslideup.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<14:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vslidedown.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<15:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vrgather.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<12:6,F_vm:1,F_vs2:5,F_rs1:5,4:3,F_vd:5,87:7>>);
encode({'vslideup.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<14:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vslidedown.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<15:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vrgather.vi',
        [{vreg, F_vd}, {vreg, F_vs2}, {imm, F_imm}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_imm >= 0,
        F_imm =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<12:6,F_vm:1,F_vs2:5,F_imm:5,3:3,F_vd:5,87:7>>);
encode({'vrgather.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<12:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vrgatherei16.vv',
        [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<14:6,F_vm:1,F_vs2:5,F_vs1:5,0:3,F_vd:5,87:7>>);
encode({'vslide1up.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<14:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vfslide1up.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<14:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vslide1down.vx',
        [{vreg, F_vd}, {vreg, F_vs2}, {gpr, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<15:6,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vfslide1down.vf',
        [{vreg, F_vd}, {vreg, F_vs2}, {freg, F_rs1}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<15:6,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vcompress.vm', [{vreg, F_vd}, {vreg, F_vs2}, {vreg, F_vs1}]})
    when
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_vs1 >= 0,
        F_vs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<23:6,1:1,F_vs2:5,F_vs1:5,2:3,F_vd:5,87:7>>);
encode({'vmv.x.s', [{gpr, F_rd}, {vreg, F_vs2}]})
    when F_vs2 >= 0, F_vs2 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<16:6,1:1,F_vs2:5,0:5,2:3,F_rd:5,87:7>>);
encode({'vmv.s.x', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<16:6,1:1,0:5,F_rs1:5,6:3,F_vd:5,87:7>>);
encode({'vfmv.f.s', [{freg, F_rd}, {vreg, F_vs2}]})
    when F_vs2 >= 0, F_vs2 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<16:6,1:1,F_vs2:5,0:5,1:3,F_rd:5,87:7>>);
encode({'vfmv.s.f', [{vreg, F_vd}, {freg, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<16:6,1:1,0:5,F_rs1:5,5:3,F_vd:5,87:7>>);
encode({'vmv1r.v', [{vreg, F_vd}, {vreg, F_vs2}]})
    when F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<39:6,1:1,F_vs2:5,0:5,3:3,F_vd:5,87:7>>);
encode({'vmv2r.v', [{vreg, F_vd}, {vreg, F_vs2}]})
    when F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<39:6,1:1,F_vs2:5,1:5,3:3,F_vd:5,87:7>>);
encode({'vmv4r.v', [{vreg, F_vd}, {vreg, F_vs2}]})
    when F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<39:6,1:1,F_vs2:5,3:5,3:3,F_vd:5,87:7>>);
encode({'vmv8r.v', [{vreg, F_vd}, {vreg, F_vs2}]})
    when F_vs2 >= 0, F_vs2 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<39:6,1:1,F_vs2:5,7:5,3:3,F_vd:5,87:7>>);
encode({'vle8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg2e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg3e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg4e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg5e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg6e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg7e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg8e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vle8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg2e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg3e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg4e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg5e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg6e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg7e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlseg8e8ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlse8.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg2e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg3e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg4e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg5e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg6e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg7e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vlsseg8e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg2ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg3ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg4ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg5ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg6ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg7ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vluxseg8ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg2ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg3ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg4ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg5ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg6ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg7ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vloxseg8ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vse8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg2e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg3e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg4e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg5e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg6e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg7e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsseg8e8.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsse8.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg2e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg3e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg4e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg5e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg6e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg7e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vssseg8e8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg2ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg3ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg4ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg5ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg6ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg7ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsuxseg8ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg2ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg3ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg4ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg5ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg6ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg7ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vsoxseg8ei8.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vle16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg2e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg3e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg4e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg5e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg6e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg7e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg8e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vle16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg2e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg3e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg4e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg5e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg6e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg7e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlseg8e16ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlse16.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg2e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg3e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg4e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg5e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg6e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg7e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vlsseg8e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg2ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg3ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg4ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg5ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg6ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg7ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vluxseg8ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg2ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg3ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg4ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg5ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg6ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg7ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vloxseg8ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vse16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg2e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg3e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg4e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg5e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg6e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg7e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsseg8e16.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsse16.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg2e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg3e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg4e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg5e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg6e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg7e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vssseg8e16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg2ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg3ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg4ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg5ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg6ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg7ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsuxseg8ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg2ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg3ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg4ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg5ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg6ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg7ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vsoxseg8ei16.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,5:3,F_vd:5,39:7>>);
encode({'vle32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg2e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg3e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg4e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg5e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg6e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg7e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg8e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vle32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg2e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg3e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg4e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg5e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg6e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg7e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlseg8e32ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlse32.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg2e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg3e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg4e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg5e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg6e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg7e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vlsseg8e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg2ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg3ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg4ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg5ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg6ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg7ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vluxseg8ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg2ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg3ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg4ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg5ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg6ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg7ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vloxseg8ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vse32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg2e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg3e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg4e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg5e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg6e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg7e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsseg8e32.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsse32.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg2e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg3e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg4e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg5e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg6e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg7e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vssseg8e32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg2ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg3ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg4ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg5ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg6ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg7ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsuxseg8ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg2ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg3ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg4ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg5ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg6ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg7ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vsoxseg8ei32.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,6:3,F_vd:5,39:7>>);
encode({'vle64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg2e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg3e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg4e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg5e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg6e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg7e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg8e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vle64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg2e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg3e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg4e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg5e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg6e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg7e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlseg8e64ff.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,16:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlse64.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg2e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg3e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg4e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg5e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg6e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg7e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vlsseg8e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg2ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg3ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg4ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg5ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg6ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg7ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vluxseg8ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg2ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg3ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg4ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg5ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg6ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg7ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vloxseg8ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vse64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg2e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg3e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<2:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg4e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg5e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<4:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg6e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<5:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg7e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<6:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsseg8e64.v', [{vreg, F_vd}, {gpr, F_rs1}, {vmask, F_vm}]})
    when F_vm >= 0, F_vm =< 1, F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:1,0:2,F_vm:1,0:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsse64.v', [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg2e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg3e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg4e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg5e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg6e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg7e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vssseg8e64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {gpr, F_rs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,2:2,F_vm:1,F_rs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg2ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg3ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg4ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg5ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg6ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg7ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsuxseg8ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,1:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<0:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg2ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<1:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg3ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<2:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg4ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<3:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg5ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<4:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg6ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<5:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg7ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<6:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vsoxseg8ei64.v',
        [{vreg, F_vd}, {gpr, F_rs1}, {vreg, F_vs2}, {vmask, F_vm}]})
    when
        F_vm >= 0,
        F_vm =< 1,
        F_vs2 >= 0,
        F_vs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_vd >= 0,
        F_vd =< 31 ->
    swap(<<7:3,0:1,3:2,F_vm:1,F_vs2:5,F_rs1:5,7:3,F_vd:5,39:7>>);
encode({'vlm.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:6,1:1,11:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vsm.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:6,1:1,11:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vl1re8.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vl1re16.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:3,1:1,8:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vl1re32.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:3,1:1,8:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vl1re64.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:3,1:1,8:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vs1r.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<0:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vl2re8.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vl2re16.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:3,1:1,8:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vl2re32.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:3,1:1,8:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vl2re64.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:3,1:1,8:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vs2r.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<1:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vl4re8.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vl4re16.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:3,1:1,8:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vl4re32.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:3,1:1,8:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vl4re64.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:3,1:1,8:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vs4r.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<3:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({'vl8re8.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,7:7>>);
encode({'vl8re16.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:3,1:1,8:5,F_rs1:5,5:3,F_vd:5,7:7>>);
encode({'vl8re32.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:3,1:1,8:5,F_rs1:5,6:3,F_vd:5,7:7>>);
encode({'vl8re64.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:3,1:1,8:5,F_rs1:5,7:3,F_vd:5,7:7>>);
encode({'vs8r.v', [{vreg, F_vd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_vd >= 0, F_vd =< 31 ->
    swap(<<7:3,0:3,1:1,8:5,F_rs1:5,0:3,F_vd:5,39:7>>);
encode({ld, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,3:3,F_rd:5,3:7>>);
encode({lwu, [{gpr, F_rd}, {offset, F_imm_11_0}, {gpr, F_rs1}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,6:3,F_rd:5,3:7>>);
encode({sd, [{gpr, F_rs2}, {offset, {F_imm_11_5, F_imm_4_0}}, {gpr, F_rs1}]})
    when
        F_imm_11_5 >= 0,
        F_imm_11_5 =< 127,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_imm_4_0 >= 0,
        F_imm_4_0 =< 31 ->
    swap(<<F_imm_11_5:7,F_rs2:5,F_rs1:5,3:3,F_imm_4_0:5,35:7>>);
encode({slli, [{gpr, F_rd}, {gpr, F_rs1}, {shamt, F_shamt}]})
    when
        F_shamt >= 0,
        F_shamt =< 63,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:6,F_shamt:6,F_rs1:5,1:3,F_rd:5,19:7>>);
encode({srli, [{gpr, F_rd}, {gpr, F_rs1}, {shamt, F_shamt}]})
    when
        F_shamt >= 0,
        F_shamt =< 63,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:6,F_shamt:6,F_rs1:5,5:3,F_rd:5,19:7>>);
encode({srai, [{gpr, F_rd}, {gpr, F_rs1}, {shamt, F_shamt}]})
    when
        F_shamt >= 0,
        F_shamt =< 63,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<16:6,F_shamt:6,F_rs1:5,5:3,F_rd:5,19:7>>);
encode({addiw, [{gpr, F_rd}, {gpr, F_rs1}, {imm, F_imm_11_0}]})
    when
        F_imm_11_0 >= 0,
        F_imm_11_0 =< 4095,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<F_imm_11_0:12,F_rs1:5,0:3,F_rd:5,27:7>>);
encode({slliw, [{gpr, F_rd}, {gpr, F_rs1}, {shamt, F_shamt}]})
    when
        F_shamt >= 0,
        F_shamt =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_shamt:5,F_rs1:5,1:3,F_rd:5,27:7>>);
encode({srliw, [{gpr, F_rd}, {gpr, F_rs1}, {shamt, F_shamt}]})
    when
        F_shamt >= 0,
        F_shamt =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_shamt:5,F_rs1:5,5:3,F_rd:5,27:7>>);
encode({sraiw, [{gpr, F_rd}, {gpr, F_rs1}, {shamt, F_shamt}]})
    when
        F_shamt >= 0,
        F_shamt =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<32:7,F_shamt:5,F_rs1:5,5:3,F_rd:5,27:7>>);
encode({addw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,59:7>>);
encode({subw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<32:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,59:7>>);
encode({sllw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,1:3,F_rd:5,59:7>>);
encode({srlw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,59:7>>);
encode({sraw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<32:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,59:7>>);
encode({mulw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,0:3,F_rd:5,59:7>>);
encode({divw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,4:3,F_rd:5,59:7>>);
encode({divuw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,5:3,F_rd:5,59:7>>);
encode({remw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,6:3,F_rd:5,59:7>>);
encode({remuw, [{gpr, F_rd}, {gpr, F_rs1}, {gpr, F_rs2}]})
    when
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:7,F_rs2:5,F_rs1:5,7:3,F_rd:5,59:7>>);
encode({'lr.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<2:5,F_aqrl:2,0:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'sc.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<3:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amoswap.d',
        [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<1:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amoadd.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<0:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amoxor.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<4:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amoand.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<12:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amoor.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<8:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amomin.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<16:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amomax.d', [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<20:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amominu.d',
        [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<24:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'amomaxu.d',
        [{aqrl, F_aqrl}, {gpr, F_rd}, {gpr, F_rs2}, {gpr, F_rs1}]})
    when
        F_aqrl >= 0,
        F_aqrl =< 3,
        F_rs2 >= 0,
        F_rs2 =< 31,
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_rd >= 0,
        F_rd =< 31 ->
    swap(<<28:5,F_aqrl:2,F_rs2:5,F_rs1:5,3:3,F_rd:5,47:7>>);
encode({'fcvt.l.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<96:7,2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.l.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<96:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.s.l', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<104:7,2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.s.l', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<104:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.lu.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<96:7,3:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.lu.s', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<96:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.s.lu', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<104:7,3:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.s.lu', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<104:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.l.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<97:7,2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.l.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<97:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.d.l', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<105:7,2:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.d.l', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<105:7,2:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.lu.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<97:7,3:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.lu.d', [{gpr, F_rd}, {freg, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<97:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fcvt.d.lu', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, 7}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<105:7,3:5,F_rs1:5,7:3,F_rd:5,83:7>>);
encode({'fcvt.d.lu', [{freg, F_rd}, {gpr, F_rs1}, {round_dyn, F_round_rm}]})
    when
        F_rs1 >= 0,
        F_rs1 =< 31,
        F_round_rm >= 0,
        F_round_rm =< 7,
        F_rd >= 0,
        F_rd =< 31,
        F_round_rm < 5,
        not (F_round_rm =:= 7) ->
    swap(<<105:7,3:5,F_rs1:5,F_round_rm:3,F_rd:5,83:7>>);
encode({'fmv.x.d', [{gpr, F_rd}, {freg, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<113:7,0:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode({'fmv.d.x', [{freg, F_rd}, {gpr, F_rs1}]})
    when F_rs1 >= 0, F_rs1 =< 31, F_rd >= 0, F_rd =< 31 ->
    swap(<<121:7,0:5,F_rs1:5,0:3,F_rd:5,83:7>>);
encode(Insn) ->
    error({no_such_instruction, Insn}).
swap(<<W:32,R/binary>>) ->
    <<W:32/little,(swap(R))/binary>>;
swap(<<W:16>>) ->
    <<W:16/little>>;
swap(R) ->
    R.
syntax() ->
    [{lui, 4, [],
      [{gpr, [1]}, {imm_31_12, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {field, 2, 20, unsigned}}]},
     {auipc, 4, [],
      [{gpr, [1]}, {imm_31_12, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {field, 2, 20, unsigned}}]},
     {jal, 4, [],
      [{gpr, [1]}, {target, [2, 3, 4, 5]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{2, 0, 10, 2},
            {3, 0, 1, 2048},
            {4, 0, 8, 4096},
            {5, 0, 1, -1048576}]}],
         []}}]},
     {jalr, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {beq, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {target, [3, 4, 5, 6]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{6, 0, 4, 2}, {3, 0, 6, 32}, {4, 0, 1, 2048}, {5, 0, 1, -4096}]}],
         []}}]},
     {bne, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {target, [3, 4, 5, 6]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{6, 0, 4, 2}, {3, 0, 6, 32}, {4, 0, 1, 2048}, {5, 0, 1, -4096}]}],
         []}}]},
     {blt, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {target, [3, 4, 5, 6]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{6, 0, 4, 2}, {3, 0, 6, 32}, {4, 0, 1, 2048}, {5, 0, 1, -4096}]}],
         []}}]},
     {bge, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {target, [3, 4, 5, 6]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{6, 0, 4, 2}, {3, 0, 6, 32}, {4, 0, 1, 2048}, {5, 0, 1, -4096}]}],
         []}}]},
     {bltu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {target, [3, 4, 5, 6]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{6, 0, 4, 2}, {3, 0, 6, 32}, {4, 0, 1, 2048}, {5, 0, 1, -4096}]}],
         []}}]},
     {bgeu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {target, [3, 4, 5, 6]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{6, 0, 4, 2}, {3, 0, 6, 32}, {4, 0, 1, 2048}, {5, 0, 1, -4096}]}],
         []}}]},
     {lb, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {lh, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {lw, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {lbu, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {lhu, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {sb, 4, [],
      [{gpr, [1]}, {offset, [2, 3]}, {gpr, [4]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 5, 1}, {2, 0, 6, 32}, {2, 6, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 4, "gpr"}},
       41]},
     {sh, 4, [],
      [{gpr, [1]}, {offset, [2, 3]}, {gpr, [4]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 5, 1}, {2, 0, 6, 32}, {2, 6, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 4, "gpr"}},
       41]},
     {sw, 4, [],
      [{gpr, [1]}, {offset, [2, 3]}, {gpr, [4]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 5, 1}, {2, 0, 6, 32}, {2, 6, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 4, "gpr"}},
       41]},
     {addi, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {slti, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {sltiu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {xori, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {ori, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {andi, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {add, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {sub, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {sll, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {slt, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {sltu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'xor', 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {srl, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {sra, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'or', 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'and', 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {fence, 4, [],
      [{fence_set, [1]}, {fence_set, [2]}],
      [{arg, {open, 1, "fence_set", 4}}, 44, {arg, {open, 2, "fence_set", 4}}]},
     {'fence.i', 4, [], [], []},
     {ecall, 4, [], [], []},
     {ebreak, 4, [], [], []},
     {csrrw, 4, [],
      [{gpr, [1]}, {csr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {open, 2, "csr", 12}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {csrrs, 4, [],
      [{gpr, [1]}, {csr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {open, 2, "csr", 12}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {csrrc, 4, [],
      [{gpr, [1]}, {csr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {open, 2, "csr", 12}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {csrrwi, 4, [],
      [{gpr, [1]}, {csr, [2]}, {uimm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {open, 2, "csr", 12}},
       44,
       {arg, {field, 3, 5, unsigned}}]},
     {csrrsi, 4, [],
      [{gpr, [1]}, {csr, [2]}, {uimm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {open, 2, "csr", 12}},
       44,
       {arg, {field, 3, 5, unsigned}}]},
     {csrrci, 4, [],
      [{gpr, [1]}, {csr, [2]}, {uimm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {open, 2, "csr", 12}},
       44,
       {arg, {field, 3, 5, unsigned}}]},
     {mul, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {mulh, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {mulhsu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {mulhu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'div', 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {divu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'rem', 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {remu, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'lr.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 2, "gpr"}}, 44, 40, {arg, {name, 3, "gpr"}}, 41]},
     {'sc.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoswap.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoadd.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoxor.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoand.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoor.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amomin.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amomax.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amominu.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amomaxu.w', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {flw, 4, [],
      [{freg, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {fsw, 4, [],
      [{freg, [1]}, {offset, [2, 3]}, {gpr, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 5, 1}, {2, 0, 6, 32}, {2, 6, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 4, "gpr"}},
       41]},
     {fld, 4, [],
      [{freg, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {fsd, 4, [],
      [{freg, [1]}, {offset, [2, 3]}, {gpr, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 5, 1}, {2, 0, 6, 32}, {2, 6, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'fmadd.s', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fmadd.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fmsub.s', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fmsub.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fnmsub.s', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fnmsub.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fnmadd.s', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fnmadd.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fadd.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fadd.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fsub.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fsub.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fmul.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fmul.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fdiv.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fdiv.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fsqrt.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fsqrt.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fsgnj.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fsgnjn.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fsgnjx.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fmin.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fmax.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'feq.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'flt.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fle.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fclass.s', 4, [],
      [{gpr, [1]}, {freg, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.w.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.w.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.s.w', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.s.w', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.wu.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.wu.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.s.wu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.s.wu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fmadd.d', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fmadd.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fmsub.d', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fmsub.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fnmsub.d', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fnmsub.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fnmadd.d', 4, [],
      [{freg, [1]},
       {freg, [2]},
       {freg, [3]},
       {freg, [4]},
       {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}}]},
     {'fnmadd.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {freg, [4]}, {round_dyn, [5]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "freg"}},
       44,
       {arg, {name, 5, "rounding"}}]},
     {'fadd.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fadd.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fsub.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fsub.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fmul.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fmul.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fdiv.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fdiv.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}, {round_dyn, [4]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {arg, {name, 4, "rounding"}}]},
     {'fsqrt.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fsqrt.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fsgnj.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fsgnjn.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fsgnjx.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fmin.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fmax.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'feq.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'flt.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fle.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {freg, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "freg"}}]},
     {'fclass.d', 4, [],
      [{gpr, [1]}, {freg, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.w.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.w.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.d.w', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_exact, [{const, 0}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.d.w', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_exact, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}, 44, {id, "dyn"}]},
     {'fcvt.d.w', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_exact, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.wu.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.wu.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.d.wu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_exact, [{const, 0}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.d.wu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_exact, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}, 44, {id, "dyn"}]},
     {'fcvt.d.wu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_exact, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fmv.x.w', 4, [],
      [{gpr, [1]}, {freg, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fmv.w.x', 4, [],
      [{freg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.s.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.s.d', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.d.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_exact, [{const, 0}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.d.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_exact, [{const, 7}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {id, "dyn"}]},
     {'fcvt.d.s', 4, [],
      [{freg, [1]}, {freg, [2]}, {round_exact, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {mret, 4, [], [], []},
     {sret, 4, [], [], []},
     {wfi, 4, [], [], []},
     {'sfence.vma', 4, [],
      [{gpr, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'c.fld', 2, [],
      [{fregc, [1]}, {offset, [2, 3]}, {gprc, [4]}],
      [{arg, {name, 1, "fregc"}},
       44,
       {arg, {calc, 8, [{[], 0, 0, 1, [{2, 0, 3, 8}, {3, 0, 2, 64}]}], []}},
       40,
       {arg, {name, 4, "gprc"}},
       41]},
     {'c.lw', 2, [],
      [{gprc, [1]}, {offset, [2, 3, 4]}, {gprc, [5]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg,
        {calc, 7,
         [{[], 0, 0, 1, [{2, 0, 1, 4}, {3, 0, 3, 8}, {4, 0, 1, 64}]}],
         []}},
       40,
       {arg, {name, 5, "gprc"}},
       41]},
     {'c.ld', 2, [],
      [{gprc, [1]}, {offset, [2, 3]}, {gprc, [4]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg, {calc, 8, [{[], 0, 0, 1, [{2, 0, 3, 8}, {3, 0, 2, 64}]}], []}},
       40,
       {arg, {name, 4, "gprc"}},
       41]},
     {'c.fsd', 2, [],
      [{fregc, [1]}, {offset, [2, 3]}, {gprc, [4]}],
      [{arg, {name, 1, "fregc"}},
       44,
       {arg, {calc, 8, [{[], 0, 0, 1, [{2, 0, 3, 8}, {3, 0, 2, 64}]}], []}},
       40,
       {arg, {name, 4, "gprc"}},
       41]},
     {'c.sw', 2, [],
      [{gprc, [1]}, {offset, [2, 3, 4]}, {gprc, [5]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg,
        {calc, 7,
         [{[], 0, 0, 1, [{2, 0, 1, 4}, {3, 0, 3, 8}, {4, 0, 1, 64}]}],
         []}},
       40,
       {arg, {name, 5, "gprc"}},
       41]},
     {'c.sd', 2, [],
      [{gprc, [1]}, {offset, [2, 3]}, {gprc, [4]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg, {calc, 8, [{[], 0, 0, 1, [{2, 0, 3, 8}, {3, 0, 2, 64}]}], []}},
       40,
       {arg, {name, 4, "gprc"}},
       41]},
     {'c.fldsp', 2, [],
      [{freg, [1]}, {offset, [2, 3, 4]}, {gpr, [{const, 2}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg,
        {calc, 9,
         [{[], 0, 0, 1, [{2, 0, 2, 8}, {3, 0, 1, 32}, {4, 0, 3, 64}]}],
         []}},
       40,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       41]},
     {'c.lwsp', 2, [],
      [{gpr, [1]}, {offset, [2, 3, 4]}, {gpr, [{const, 2}]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, 8,
         [{[], 0, 0, 1, [{2, 0, 3, 4}, {3, 0, 1, 32}, {4, 0, 2, 64}]}],
         []}},
       40,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       41]},
     {'c.ldsp', 2, [],
      [{gpr, [1]}, {offset, [2, 3, 4]}, {gpr, [{const, 2}]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, 9,
         [{[], 0, 0, 1, [{2, 0, 2, 8}, {3, 0, 1, 32}, {4, 0, 3, 64}]}],
         []}},
       40,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       41]},
     {'c.fsdsp', 2, [],
      [{freg, [1]}, {offset, [2, 3]}, {gpr, [{const, 2}]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {calc, 9, [{[], 0, 0, 1, [{2, 0, 3, 8}, {3, 0, 3, 64}]}], []}},
       40,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       41]},
     {'c.swsp', 2, [],
      [{gpr, [1]}, {offset, [2, 3]}, {gpr, [{const, 2}]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {calc, 8, [{[], 0, 0, 1, [{2, 0, 4, 4}, {3, 0, 2, 64}]}], []}},
       40,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       41]},
     {'c.sdsp', 2, [],
      [{gpr, [1]}, {offset, [2, 3]}, {gpr, [{const, 2}]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {calc, 9, [{[], 0, 0, 1, [{2, 0, 3, 8}, {3, 0, 3, 64}]}], []}},
       40,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       41]},
     {'c.nop', 2, [], [], []},
     {'c.addi', 2, [],
      [{gpr, [1]}, {imm, [2, 3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, -32}]}], []}}]},
     {'c.addiw', 2, [],
      [{gpr, [1]}, {imm, [2, 3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, -32}]}], []}}]},
     {'c.li', 2, [],
      [{gpr, [1]}, {imm, [2, 3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, -32}]}], []}}]},
     {'c.addi16sp', 2, [],
      [{gpr, [{const, 2}]}, {imm, [1, 2, 3, 4, 5]}],
      [{names, [[{id, "x2"}], [{id, "sp"}]]},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1,
           [{1, 0, 1, 16},
            {2, 0, 1, 32},
            {3, 0, 1, 64},
            {4, 0, 2, 128},
            {5, 0, 1, -512}]}],
         []}}]},
     {'c.lui', 2, [],
      [{gpr, [1]}, {imm, [2, 3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, 25,
         [{[{3, 0}], 0, 0, 1, [{2, 0, 5, 1}]},
          {[{3, 1}], 0, 1048544, 1, [{2, 0, 5, 1}]}],
         []}}]},
     {'c.addi4spn', 2, [],
      [{gprc, [1]}, {gpr, [{const, 2}]}, {imm, [2, 3, 4, 5]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {names, [[{id, "x2"}], [{id, "sp"}]]},
       44,
       {arg,
        {calc, 10,
         [{[], 0, 0, 1,
           [{2, 0, 1, 4}, {3, 0, 1, 8}, {4, 0, 2, 16}, {5, 0, 4, 64}]}],
         []}}]},
     {'c.slli', 2, [],
      [{gpr, [1]}, {shamt, [2, 3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {calc, 6, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, 32}]}], []}}]},
     {'c.srli', 2, [],
      [{gprc, [1]}, {shamt, [2, 3]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg, {calc, 6, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, 32}]}], []}}]},
     {'c.srai', 2, [],
      [{gprc, [1]}, {shamt, [2, 3]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg, {calc, 6, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, 32}]}], []}}]},
     {'c.andi', 2, [],
      [{gprc, [1]}, {imm, [2, 3]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{2, 0, 5, 1}, {3, 0, 1, -32}]}], []}}]},
     {'c.sub', 2, [],
      [{gprc, [1]}, {gprc, [2]}],
      [{arg, {name, 1, "gprc"}}, 44, {arg, {name, 2, "gprc"}}]},
     {'c.xor', 2, [],
      [{gprc, [1]}, {gprc, [2]}],
      [{arg, {name, 1, "gprc"}}, 44, {arg, {name, 2, "gprc"}}]},
     {'c.or', 2, [],
      [{gprc, [1]}, {gprc, [2]}],
      [{arg, {name, 1, "gprc"}}, 44, {arg, {name, 2, "gprc"}}]},
     {'c.and', 2, [],
      [{gprc, [1]}, {gprc, [2]}],
      [{arg, {name, 1, "gprc"}}, 44, {arg, {name, 2, "gprc"}}]},
     {'c.subw', 2, [],
      [{gprc, [1]}, {gprc, [2]}],
      [{arg, {name, 1, "gprc"}}, 44, {arg, {name, 2, "gprc"}}]},
     {'c.addw', 2, [],
      [{gprc, [1]}, {gprc, [2]}],
      [{arg, {name, 1, "gprc"}}, 44, {arg, {name, 2, "gprc"}}]},
     {'c.mv', 2, [],
      [{gpr, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'c.add', 2, [],
      [{gpr, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'c.j', 2, [],
      [{target, [1, 2, 3, 4, 5, 6, 7, 8]}],
      [{arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{3, 0, 3, 2},
            {4, 0, 1, 16},
            {5, 0, 1, 32},
            {6, 0, 1, 64},
            {7, 0, 1, 128},
            {8, 0, 2, 256},
            {1, 0, 1, 1024},
            {2, 0, 1, -2048}]}],
         []}}]},
     {'c.beqz', 2, [],
      [{gprc, [1]}, {target, [2, 3, 4, 5, 6]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{2, 0, 2, 2},
            {3, 0, 2, 8},
            {4, 0, 1, 32},
            {5, 0, 2, 64},
            {6, 0, 1, -256}]}],
         []}}]},
     {'c.bnez', 2, [],
      [{gprc, [1]}, {target, [2, 3, 4, 5, 6]}],
      [{arg, {name, 1, "gprc"}},
       44,
       {arg,
        {calc,
         {address, 64},
         [{[], 1, 0, 1,
           [{2, 0, 2, 2},
            {3, 0, 2, 8},
            {4, 0, 1, 32},
            {5, 0, 2, 64},
            {6, 0, 1, -256}]}],
         []}}]},
     {'c.jr', 2, [], [{gpr, [1]}], [{arg, {name, 1, "gpr"}}]},
     {'c.jalr', 2, [], [{gpr, [1]}], [{arg, {name, 1, "gpr"}}]},
     {'c.ebreak', 2, [], [], []},
     {vsetvli, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {vtypes, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {open, 3, "vtypes", 11}}]},
     {vsetivli, 4, [],
      [{gpr, [1]}, {avl, [2]}, {vtypes, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {field, 2, 5, unsigned}},
       44,
       {arg, {open, 3, "vtypes", 10}}]},
     {vsetvl, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'vadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vadd.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vadd.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsub.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vrsub.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vrsub.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vminu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vminu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmin.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmin.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmaxu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmaxu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmax.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmax.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vand.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vand.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vand.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vor.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vor.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vor.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vxor.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vxor.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vxor.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vsll.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsll.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsll.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vsrl.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsrl.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsrl.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vsra.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsra.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsra.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vssrl.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssrl.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssrl.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vssra.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssra.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssra.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vsaddu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsaddu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsaddu.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vsadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsadd.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsadd.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vssubu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssubu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssub.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsmul.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsmul.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vaaddu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vaaddu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vaadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vaadd.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vasubu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vasubu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vasub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vasub.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vdivu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vdivu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vdiv.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vdiv.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vremu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vremu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vrem.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vrem.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmulhu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmulhu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmul.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmul.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmulhsu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmulhsu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmulh.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmulh.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmadd.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnmsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnmsub.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmacc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmacc.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnmsac.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnmsac.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vadc.vvm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       44,
       {id, "v0"}]},
     {'vadc.vxm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       44,
       {id, "v0"}]},
     {'vadc.vim', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       44,
       {id, "v0"}]},
     {'vsbc.vvm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       44,
       {id, "v0"}]},
     {'vsbc.vxm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       44,
       {id, "v0"}]},
     {'vmerge.vvm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       44,
       {id, "v0"}]},
     {'vmerge.vxm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       44,
       {id, "v0"}]},
     {'vmerge.vim', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       44,
       {id, "v0"}]},
     {'vmadc.vvm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       44,
       {id, "v0"}]},
     {'vmadc.vxm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       44,
       {id, "v0"}]},
     {'vmadc.vim', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       44,
       {id, "v0"}]},
     {'vmadc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmadc.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'vmadc.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}}]},
     {'vmsbc.vvm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       44,
       {id, "v0"}]},
     {'vmsbc.vxm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       44,
       {id, "v0"}]},
     {'vmsbc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmsbc.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'vmv.v.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vmv.v.x', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'vmv.v.i', 4, [],
      [{vreg, [1]}, {imm, [2]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{2, 0, 4, 1}, {2, 4, 1, -16}]}], []}}]},
     {'vmseq.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmseq.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmseq.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsne.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsne.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsne.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsltu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsltu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmslt.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmslt.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsleu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsleu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsleu.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsle.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsle.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsle.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsgtu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsgtu.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsgt.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmsgt.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg,
        {calc, signed, [{[], 0, 0, 1, [{3, 0, 4, 1}, {3, 4, 1, -16}]}], []}},
       {arg, {name, 4, "vmask"}}]},
     {'vwaddu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwaddu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwadd.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsubu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsubu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsub.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwaddu.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwaddu.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwadd.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwadd.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsubu.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsubu.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsub.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwsub.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmulu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmulu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmulsu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmulsu.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmul.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmul.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmaccu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmaccu.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmacc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmacc.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmaccus.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmaccsu.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwmaccsu.vx', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnsrl.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnsrl.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnsrl.wi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vnsra.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnsra.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnsra.wi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vnclipu.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnclipu.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnclipu.wi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vnclip.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnclip.wx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vnclip.wi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vzext.vf8', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vsext.vf8', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vzext.vf4', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vsext.vf4', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vzext.vf2', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vsext.vf2', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vredsum.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredand.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredor.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredxor.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredminu.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredmin.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredmaxu.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vredmax.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwredsumu.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vwredsum.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfadd.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsub.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfrsub.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmul.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmul.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfdiv.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfdiv.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfrdiv.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmin.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmin.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmax.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmax.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsgnj.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsgnj.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsgnjn.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsgnjn.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsgnjx.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsgnjx.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmadd.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmadd.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmsub.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmsub.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmacc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmacc.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmacc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmacc.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmsac.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfmsac.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmsac.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfnmsac.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwadd.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwadd.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwsub.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwsub.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwadd.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwadd.wf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwsub.wv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwsub.wf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwmul.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwmul.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwmacc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwmacc.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwnmacc.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwnmacc.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwmsac.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwmsac.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwnmsac.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwnmsac.vf', 4, [],
      [{vreg, [1]}, {freg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfredusum.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfredosum.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfredmin.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfredmax.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwredusum.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfwredosum.vs', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfeq.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfeq.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfle.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfle.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmflt.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmflt.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfne.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfne.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfgt.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vmfge.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfsqrt.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfrsqrt7.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfrec7.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfclass.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfcvt.xu.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfcvt.x.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfcvt.f.xu.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfcvt.f.x.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfcvt.rtz.xu.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfcvt.rtz.x.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.xu.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.x.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.f.xu.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.f.x.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.rtz.xu.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.rtz.x.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfwcvt.f.f.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.xu.f.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.x.f.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.f.xu.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.f.x.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.rtz.xu.f.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.rtz.x.f.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.f.f.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfncvt.rod.f.f.w', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfmerge.vfm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, v0],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       44,
       {id, "v0"}]},
     {'vfmv.v.f', 4, [],
      [{vreg, [1]}, {freg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "freg"}}]},
     {'vmandn.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmand.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmor.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmxor.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmorn.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmnand.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmnor.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmxnor.mm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vcpop.m', 4, [],
      [{gpr, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vfirst.m', 4, [],
      [{gpr, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vmsbf.m', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vmsof.m', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vmsif.m', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'viota.m', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       {arg, {name, 3, "vmask"}}]},
     {'vid.v', 4, [],
      [{vreg, [1]}, {vmask, [2]}],
      [{arg, {name, 1, "vreg"}}, {arg, {name, 2, "vmask"}}]},
     {'vslideup.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vslidedown.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vrgather.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vslideup.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vslidedown.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vrgather.vi', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {imm, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {field, 3, 5, unsigned}},
       {arg, {name, 4, "vmask"}}]},
     {'vrgather.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vrgatherei16.vv', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vslide1up.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfslide1up.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vslide1down.vx', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vfslide1down.vf', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {freg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "freg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vcompress.vm', 4, [],
      [{vreg, [1]}, {vreg, [2]}, {vreg, [3]}],
      [{arg, {name, 1, "vreg"}},
       44,
       {arg, {name, 2, "vreg"}},
       44,
       {arg, {name, 3, "vreg"}}]},
     {'vmv.x.s', 4, [],
      [{gpr, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vmv.s.x', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'vfmv.f.s', 4, [],
      [{freg, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vfmv.s.f', 4, [],
      [{vreg, [1]}, {freg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "freg"}}]},
     {'vmv1r.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vmv2r.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vmv4r.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vmv8r.v', 4, [],
      [{vreg, [1]}, {vreg, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, {arg, {name, 2, "vreg"}}]},
     {'vle8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vle8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e8ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlse8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg2e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg3e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg4e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg5e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg6e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg7e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg8e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg2ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg3ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg4ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg5ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg6ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg7ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg8ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg2ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg3ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg4ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg5ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg6ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg7ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg8ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vse8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg2e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg3e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg4e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg5e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg6e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg7e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg8e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsse8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg2e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg3e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg4e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg5e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg6e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg7e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg8e8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg2ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg3ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg4ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg5ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg6ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg7ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg8ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg2ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg3ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg4ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg5ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg6ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg7ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg8ei8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vle16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vle16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e16ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlse16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg2e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg3e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg4e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg5e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg6e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg7e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg8e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg2ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg3ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg4ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg5ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg6ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg7ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg8ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg2ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg3ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg4ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg5ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg6ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg7ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg8ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vse16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg2e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg3e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg4e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg5e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg6e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg7e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg8e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsse16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg2e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg3e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg4e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg5e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg6e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg7e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg8e16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg2ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg3ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg4ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg5ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg6ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg7ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg8ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg2ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg3ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg4ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg5ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg6ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg7ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg8ei16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vle32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vle32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e32ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlse32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg2e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg3e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg4e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg5e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg6e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg7e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg8e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg2ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg3ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg4ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg5ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg6ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg7ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg8ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg2ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg3ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg4ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg5ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg6ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg7ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg8ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vse32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg2e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg3e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg4e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg5e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg6e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg7e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg8e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsse32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg2e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg3e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg4e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg5e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg6e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg7e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg8e32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg2ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg3ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg4ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg5ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg6ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg7ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg8ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg2ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg3ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg4ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg5ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg6ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg7ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg8ei32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vle64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vle64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg2e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg3e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg4e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg5e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg6e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg7e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlseg8e64ff.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vlse64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg2e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg3e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg4e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg5e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg6e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg7e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlsseg8e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg2ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg3ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg4ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg5ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg6ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg7ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vluxseg8ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg2ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg3ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg4ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg5ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg6ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg7ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vloxseg8ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vse64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg2e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg3e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg4e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg5e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg6e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg7e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsseg8e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vmask, [3]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41,
       {arg, {name, 3, "vmask"}}]},
     {'vsse64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg2e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg3e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg4e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg5e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg6e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg7e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vssseg8e64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {gpr, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "gpr"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg2ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg3ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg4ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg5ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg6ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg7ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsuxseg8ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg2ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg3ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg4ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg5ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg6ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg7ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vsoxseg8ei64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}, {vreg, [3]}, {vmask, [4]}],
      [{arg, {name, 1, "vreg"}},
       44, 40,
       {arg, {name, 2, "gpr"}},
       41, 44,
       {arg, {name, 3, "vreg"}},
       {arg, {name, 4, "vmask"}}]},
     {'vlm.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vsm.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl1re8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl1re16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl1re32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl1re64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vs1r.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl2re8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl2re16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl2re32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl2re64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vs2r.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl4re8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl4re16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl4re32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl4re64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vs4r.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl8re8.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl8re16.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl8re32.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vl8re64.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {'vs8r.v', 4, [],
      [{vreg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "vreg"}}, 44, 40, {arg, {name, 2, "gpr"}}, 41]},
     {ld, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {lwu, 4, [],
      [{gpr, [1]}, {offset, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{2, 0, 11, 1}, {2, 11, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 3, "gpr"}},
       41]},
     {sd, 4, [],
      [{gpr, [1]}, {offset, [2, 3]}, {gpr, [4]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 5, 1}, {2, 0, 6, 32}, {2, 6, 1, -2048}]}],
         []}},
       40,
       {arg, {name, 4, "gpr"}},
       41]},
     {slli, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {shamt, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {field, 3, 6, unsigned}}]},
     {srli, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {shamt, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {field, 3, 6, unsigned}}]},
     {srai, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {shamt, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {field, 3, 6, unsigned}}]},
     {addiw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {imm, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg,
        {calc, signed,
         [{[], 0, 0, 1, [{3, 0, 11, 1}, {3, 11, 1, -2048}]}],
         []}}]},
     {slliw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {shamt, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {field, 3, 5, unsigned}}]},
     {srliw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {shamt, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {field, 3, 5, unsigned}}]},
     {sraiw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {shamt, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {field, 3, 5, unsigned}}]},
     {addw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {subw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {sllw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {srlw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {sraw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {mulw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {divw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {divuw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {remw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {remuw, 4, [],
      [{gpr, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}}]},
     {'lr.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}],
      [{arg, {name, 2, "gpr"}}, 44, 40, {arg, {name, 3, "gpr"}}, 41]},
     {'sc.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoswap.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoadd.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoxor.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoand.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amoor.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amomin.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amomax.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amominu.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'amomaxu.d', 4,
      [{1, {table, "aqrl"}}],
      [{aqrl, [1]}, {gpr, [2]}, {gpr, [3]}, {gpr, [4]}],
      [{arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "gpr"}},
       44, 40,
       {arg, {name, 4, "gpr"}},
       41]},
     {'fcvt.l.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.l.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.s.l', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.s.l', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.lu.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.lu.s', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.s.lu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.s.lu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.l.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.l.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.d.l', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.d.l', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.lu.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fcvt.lu.d', 4, [],
      [{gpr, [1]}, {freg, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "gpr"}},
       44,
       {arg, {name, 2, "freg"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fcvt.d.lu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [{const, 7}]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]},
     {'fcvt.d.lu', 4, [],
      [{freg, [1]}, {gpr, [2]}, {round_dyn, [3]}],
      [{arg, {name, 1, "freg"}},
       44,
       {arg, {name, 2, "gpr"}},
       44,
       {arg, {name, 3, "rounding"}}]},
     {'fmv.x.d', 4, [],
      [{gpr, [1]}, {freg, [2]}],
      [{arg, {name, 1, "gpr"}}, 44, {arg, {name, 2, "freg"}}]},
     {'fmv.d.x', 4, [],
      [{freg, [1]}, {gpr, [2]}],
      [{arg, {name, 1, "freg"}}, 44, {arg, {name, 2, "gpr"}}]}].
