# ISA Implementation Roadmap

## Phase 1: Parser Foundation

### 1.1 Rename and Restructure
- [x] Rename `tab_scan.xrl` -> `isa_scan.xrl`
- [x] Rename `tab_parse.yrl` -> `isa_parse.yrl`
- [x] Update Makefile for new names
- [ ] Create `isa.hrl` with record definitions for AST

### 1.2 Update Scanner
- [ ] Add `<<` and `>>` as tokens (bit pattern delimiters)
- [ ] Add `when` keyword
- [ ] Add `/signed`, `/unsigned`, `/little`, `/big` type modifiers
- [x] Remove `$` prefix for variables (just identifiers)
- [x] Remove `@` prefix for table references (just identifiers)
- [ ] Add type keywords: `s8`, `s16`, `s32`, `s64`, `u8`, `u16`, `u32`, `u64`
- [ ] Add semantic type keywords: `reg`, `addr`, `mem`
- [ ] Keep `name`, `fmt`, `sem` as keywords

### 1.3 Update Parser
- [ ] New grammar for `<<pattern>>` bit specifications
- [ ] Opcode definitions: `opcode <<pattern>> { ... }` (name inside body)
- [ ] Mode definitions: `mode name <<pattern>> { ... }`
- [ ] `when` clauses with optional bit extensions: `when cond: <<extra bits>>`
- [ ] C-style typed declarations: `<type> <name> = <expr>;`
- [ ] `name` directive: `name identifier;` or `name table[index];`
- [ ] Format strings: `fmt "string with {var} interpolation";`
- [ ] Compositional mode calls: `mode_name;` appends bits

### 1.4 AST Representation
```erlang
%% Machine definition
-record(isa_machine, {
    name     :: atom(),
    endian   :: little | big,
    wordsize :: pos_integer(),
    addrsize :: pos_integer()
}).

%% Table: mapping from integers to symbols
-record(isa_table, {
    name    :: atom(),
    entries :: [{integer(), atom()}]
}).

%% Type specification
-type isa_type() :: s8 | s16 | s32 | s64 
                  | u8 | u16 | u32 | u64
                  | reg | addr | mem.

%% Bit pattern element
-record(bit_elem, {
    value  :: integer() | atom(),      % literal or variable name
    size   :: pos_integer(),
    signed :: boolean(),
    endian :: little | big | default
}).

%% Bit pattern (sequence of elements)
-record(bit_pattern, {
    elements :: [#bit_elem{} | atom()]  % atom = mode reference
}).

%% Typed binding: <type> <name> = <expr>;
-record(binding, {
    type :: isa_type(),
    name :: atom(),                     % standard name: dst, src, target, ea, imm, disp...
    expr :: isa_expr()
}).

%% When clause with optional bit extension
-record(when_clause, {
    condition :: isa_expr(),
    extension :: #bit_pattern{} | undefined,
    body      :: [isa_stmt()]
}).

%% Mode definition
-record(isa_mode, {
    name    :: atom(),
    pattern :: #bit_pattern{},
    body    :: [isa_stmt()]
}).

%% Opcode definition
-record(isa_opcode, {
    pattern :: #bit_pattern{},
    body    :: [isa_stmt()]           % includes name, bindings, fmt, sem
}).

%% Name directive
-record(isa_name, {
    value :: atom() | {table_lookup, atom(), atom()}
}).

%% Format directive
-record(isa_fmt, {
    format :: string()                % with {var} placeholders
}).

%% Semantics block
-record(isa_sem, {
    statements :: [isa_stmt()]
}).
```

## Phase 2: Semantic Analysis

### 2.1 Symbol Resolution
- [ ] Build symbol table from tables, modes, constants
- [ ] Resolve mode references in opcode patterns
- [ ] Validate variable references against pattern-defined names
- [ ] Check table lookup indices exist
- [ ] Verify standard names (dst, src, target, ea, etc.) used correctly

### 2.2 Type Checking
- [ ] Verify bit widths are consistent
- [ ] Check signed/unsigned consistency in expressions
- [ ] Validate type annotations match usage
- [ ] Check table lookup indices match table size
- [ ] Validate condition expressions in `when` clauses
- [ ] Ensure all code paths define required outputs

### 2.3 Pattern Analysis
- [ ] Calculate total bit width for each opcode (fixed + variable)
- [ ] Detect variable vs fixed bits in patterns
- [ ] Build decision tree for disassembly
- [ ] Detect overlapping patterns (ambiguous encodings)
- [ ] Verify mode composition produces valid bit sequences

## Phase 3: Code Generation

### 3.1 Assembler Generator (`isa_gen_asm.erl`)

Input: ISA AST
Output: `<arch>_asm.erl`

```erlang
%% Generated from 6502.isa
-module(m6502_asm).
-export([assemble/1, assemble/2]).

assemble({lda, {imm, V}}) when V >= 0, V =< 255 ->
    <<16#A9, V:8>>;
assemble({lda, {zp, Addr}}) when Addr >= 0, Addr =< 255 ->
    <<16#A5, Addr:8>>;
assemble({lda, {abs, Addr}}) when Addr >= 0, Addr =< 65535 ->
    <<16#AD, Addr:16/little>>;
assemble({beq, {rel, Target}}, PC) ->
    Offset = Target - (PC + 2),
    <<16#F0, Offset:8/signed>>.
```

Tasks:
- [ ] Generate pattern matching clauses from opcodes
- [ ] Handle variable extraction from instruction tuples
- [ ] Generate constraint validation (ranges, alignment)
- [ ] Compose bit patterns with mode calls
- [ ] Handle PC-relative addressing

### 3.2 Disassembler Generator (`isa_gen_dis.erl`)

Input: ISA AST
Output: `<arch>_dis.erl`

```erlang
%% Generated from 6502.isa
-module(m6502_dis).
-export([disassemble/2]).

disassemble(<<16#A9, V:8, Rest/binary>>, Addr) ->
    {{lda, {imm, V}}, 2, Rest};
disassemble(<<16#A5, ZP:8, Rest/binary>>, Addr) ->
    {{lda, {zp, ZP}}, 2, Rest};
disassemble(<<16#F0, Offset:8/signed, Rest/binary>>, Addr) ->
    Target = Addr + 2 + Offset,
    {{beq, {rel, Target}}, 2, Rest}.
```

Tasks:
- [ ] Build prefix tree from opcode patterns
- [ ] Generate binary pattern matching clauses
- [ ] Handle variable-length instructions (mode composition)
- [ ] Resolve mode-dependent bit extensions
- [ ] Calculate instruction size

### 3.3 Formatter Generator (`isa_gen_fmt.erl`)

Input: ISA AST
Output: `<arch>_fmt.erl`

```erlang
%% Generated from 6502.isa
-module(m6502_fmt).
-export([format/1]).

format({lda, {imm, V}}) ->
    io_lib:format("lda #$~2.16.0b", [V]);
format({lda, {zp, Addr}}) ->
    io_lib:format("lda $~2.16.0b", [Addr]);
format({beq, {rel, Target}}) ->
    io_lib:format("beq $~4.16.0b", [Target]).
```

Tasks:
- [ ] Parse format strings with `{var}` placeholders
- [ ] Generate io_lib:format calls
- [ ] Handle table lookups for symbolic names
- [ ] Support different numeric formats (hex, decimal, binary)

### 3.4 Emulator Generator (`isa_gen_emu.erl`)

Input: ISA AST (specifically `sem` blocks)
Output: `<arch>_emu.erl`

```erlang
%% Generated from 6502.isa
-module(m6502_emu).
-export([execute/2]).

-record(state, {a, x, y, sp, pc, flags, mem}).

execute({lda, {imm, V}}, State) ->
    set_nz(State#state{a = V}, V);
execute({lda, {zp, Addr}}, State) ->
    V = read_byte(State, Addr),
    set_nz(State#state{a = V}, V);
execute({beq, {rel, Target}}, #state{flags = #{z := true}} = State) ->
    State#state{pc = Target};
execute({beq, {rel, _Target}}, State) ->
    State.  % branch not taken
```

Tasks:
- [ ] Parse `sem` blocks into executable form
- [ ] Generate state transformation functions
- [ ] Handle memory model abstraction (read/write)
- [ ] Generate flag calculations (set_nz, carry, overflow)
- [ ] Support built-in functions (sext, zext, push, pop)

## Phase 4: Validation Framework

### 4.1 Static Validation (`isa_validate.erl`)

```erlang
-module(isa_validate).
-export([validate/1]).

validate(ISA) ->
    Results = [
        check_no_overlapping_opcodes(ISA),
        check_all_modes_defined(ISA),
        check_all_tables_defined(ISA),
        check_bit_widths_consistent(ISA),
        check_standard_names_typed(ISA),
        check_all_paths_complete(ISA)
    ],
    case lists:filter(fun(ok) -> false; (_) -> true end, Results) of
        [] -> ok;
        Errors -> {error, Errors}
    end.
```

Checks:
- [ ] **Overlap detection**: No two opcodes match the same bit sequence
- [ ] **Completeness**: All referenced modes/tables exist
- [ ] **Consistency**: Bit widths match across definitions
- [ ] **Standard names**: dst, src, target, ea have appropriate types
- [ ] **Coverage**: All table entries used (optional warning)

### 4.2 Overlap Detection Algorithm

```erlang
%% Build a trie of fixed bits
%% At each node, track which opcodes could match
%% Leaf nodes with multiple opcodes = overlap

-record(trie_node, {
    bit0     :: #trie_node{} | leaf,
    bit1     :: #trie_node{} | leaf,
    variable :: #trie_node{} | leaf,  % for variable bits
    opcodes  :: [opcode_ref()]
}).

detect_overlaps(Opcodes) ->
    Trie = lists:foldl(fun insert_opcode/2, #trie_node{}, Opcodes),
    find_ambiguous_paths(Trie, []).

find_ambiguous_paths(#trie_node{opcodes = Ops}, Path) when length(Ops) > 1 ->
    [{overlap, Path, Ops}];
find_ambiguous_paths(#trie_node{bit0 = B0, bit1 = B1, variable = V}, Path) ->
    find_ambiguous_paths(B0, [0|Path]) ++
    find_ambiguous_paths(B1, [1|Path]) ++
    find_ambiguous_paths(V, ['_'|Path]).
```

## Phase 5: Testing Framework

### 5.1 Synthetic Testing (`isa_test_synth.erl`)

Generate all possible instruction encodings and verify round-trip:

```erlang
%% For each opcode, enumerate all valid operand combinations
test_roundtrip(ISA) ->
    Asm = isa:assembler(ISA),
    Dis = isa:disassembler(ISA),
    Fmt = isa:formatter(ISA),
    
    lists:foreach(fun(Op) ->
        Instances = enumerate_instances(Op),
        lists:foreach(fun({Inst, PC}) ->
            %% Assemble
            Bin = Asm:assemble(Inst, PC),
            %% Disassemble
            {Decoded, Size, _} = Dis:disassemble(Bin, PC),
            %% Verify
            ?assertEqual(normalize(Inst), normalize(Decoded)),
            ?assertEqual(byte_size(Bin), Size),
            %% Format round-trip (optional)
            Str = Fmt:format(Decoded),
            ?assertMatch({ok, _}, parse_asm(Str))
        end, Instances)
    end, isa:opcodes(ISA)).

%% Enumeration strategies based on operand space size
enumerate_instances(Opcode) ->
    case estimate_combinations(Opcode) of
        N when N < 10000 -> 
            exhaustive(Opcode);
        N when N < 1000000 -> 
            boundary_plus_random(Opcode, 1000);
        _ -> 
            boundary_plus_random(Opcode, 100)
    end.
```

Test categories:
- [ ] **Exhaustive round-trip** for simple architectures (6502, Chine)
- [ ] **Boundary testing** for complex architectures (x86, ARM)
- [ ] **Random sampling** for very large instruction spaces
- [ ] **Edge cases**: min/max immediates, all registers, wrap-around

### 5.2 GCC Backend Testing (`isa_test_gcc.erl`)

Compare against real assembler/disassembler:

```erlang
test_against_gcc(ISA, Arch, GasCmd, ObjdumpCmd) ->
    Instances = sample_instructions(ISA, 1000),
    
    %% Generate assembly source
    AsmSource = [format_gas(I) ++ "\n" || I <- Instances],
    ok = file:write_file("test.s", [".text\n" | AsmSource]),
    
    %% Assemble with gas
    os:cmd(GasCmd ++ " -o test.o test.s"),
    {ok, RefBin} = extract_text_section("test.o"),
    
    %% Our assembler
    OurBin = iolist_to_binary([Asm:assemble(I) || I <- Instances]),
    
    %% Compare
    case RefBin =:= OurBin of
        true -> ok;
        false -> find_first_mismatch(RefBin, OurBin, Instances)
    end.
```

Supported backends:

| Architecture | Assembler | Disassembler |
|--------------|-----------|--------------|
| x86-32 | `as --32` | `objdump -d -M intel` |
| x86-64 | `as --64` | `objdump -d -M intel` |
| ARM32 | `arm-linux-gnueabi-as` | `arm-linux-gnueabi-objdump -d` |
| ARM64 | `aarch64-linux-gnu-as` | `aarch64-linux-gnu-objdump -d` |
| RISC-V | `riscv64-linux-gnu-as` | `riscv64-linux-gnu-objdump -d` |
| 6502 | `ca65` (cc65) | `da65` |
| Z80 | `z80-coff-as` / `sdasz80` | `z80-coff-objdump` |
| AVR | `avr-as` | `avr-objdump -d` |

### 5.3 Differential Testing

```erlang
%% Generate random byte sequences
%% Disassemble with both our disassembler and reference
%% Compare results

test_differential(Dis, RefCmd, NumTests) ->
    lists:foreach(fun(_) ->
        %% Random bytes
        Bytes = crypto:strong_rand_bytes(16),
        
        %% Our disassembler
        OurResult = try Dis:disassemble(Bytes, 0) of
            {Inst, Size, _} -> {ok, Inst, Size}
        catch _:_ -> error
        end,
        
        %% Reference disassembler
        RefResult = run_ref_disasm(RefCmd, Bytes),
        
        %% Compare
        compare_disasm_results(OurResult, RefResult, Bytes)
    end, lists:seq(1, NumTests)).
```

### 5.4 Coverage Analysis

```erlang
-module(isa_coverage).
-export([analyze/2, report/1]).

analyze(ISA, TestResults) ->
    AllOpcodes = isa:opcodes(ISA),
    TestedOps = [Op || {Op, pass} <- TestResults],
    
    #{
        total => length(AllOpcodes),
        tested => length(lists:usort(TestedOps)),
        untested => AllOpcodes -- lists:usort(TestedOps),
        by_mode => group_by_mode(TestResults),
        by_operand_type => group_by_operand(TestResults)
    }.

report(Coverage) ->
    io:format("Coverage: ~.1f% (~p/~p opcodes)~n", [
        maps:get(tested, Coverage) / maps:get(total, Coverage) * 100,
        maps:get(tested, Coverage),
        maps:get(total, Coverage)
    ]),
    case maps:get(untested, Coverage) of
        [] -> ok;
        Untested -> 
            io:format("Untested: ~p~n", [Untested])
    end.
```

## Phase 6: Architecture Files

### 6.1 Convert Existing TAB Files
- [x] `chine.tab` -> `chine.isa` (in progress)
- [ ] `6502.tab` -> `6502.isa`
- [ ] `z80.tab` -> `z80.isa`
- [ ] `68hc08.tab` -> `68hc08.isa`
- [ ] `riscv.tab` -> `riscv.isa`
- [ ] `arm32.tab` -> `arm32.isa`
- [ ] `x86_16.tab` -> `x86_16.isa`
- [ ] `x86_32.tab` -> `x86_32.isa`

### 6.2 New Architecture Files
- [ ] `x86_64.isa` - Full 64-bit x86 with REX/VEX prefixes
- [ ] `arm64.isa` - AArch64
- [ ] `thumb.isa` - ARM Thumb mode (16-bit encoding)
- [ ] `thumb2.isa` - Thumb-2 (mixed 16/32-bit)
- [ ] `mips32.isa` - MIPS32

## Phase 7: Tooling

### 7.1 Command-Line Tools

```bash
# Parse and validate
$ isa validate 6502.isa
OK: 56 opcodes, 8 modes, 0 overlaps
Standard names: dst, src, target, ea, imm

# Generate Erlang modules  
$ isa gen -o src/ 6502.isa
Generated: src/m6502_asm.erl
Generated: src/m6502_dis.erl
Generated: src/m6502_fmt.erl
Generated: src/m6502_emu.erl

# Run synthetic tests
$ isa test -arch 6502 -mode synthetic -coverage
Testing 6502.isa...
Opcodes tested: 56/56 (100%)
Combinations: 14,832
Round-trip failures: 0

# Run GCC comparison tests
$ isa test -arch riscv32 -mode gcc -samples 10000
Testing against riscv64-linux-gnu-as...
Samples: 10000
Matches: 10000
Mismatches: 0

# Interactive disassembly
$ isa dis -arch 6502 -hex "a9 42 8d 00 20"
0000: a9 42     lda #$42
0002: 8d 00 20  sta $2000
```

### 7.2 Erlang API

```erlang
%% Load ISA definition
1> {ok, ISA} = isa:load("6502.isa").
{ok, #isa{name = mos6502, opcodes = 56, modes = 8}}

%% Compile to modules (in memory)
2> {ok, Mods} = isa:compile(ISA).
{ok, #{asm => m6502_asm, dis => m6502_dis, fmt => m6502_fmt}}

%% Assemble
3> m6502_asm:assemble({lda, {imm, 16#42}}).
<<169, 66>>

%% Disassemble
4> m6502_dis:disassemble(<<169, 66>>, 0).
{{lda, {imm, 66}}, 2, <<>>}

%% Format
5> m6502_fmt:format({lda, {imm, 66}}).
"lda #$42"

%% Emulate
6> State0 = m6502_emu:init().
7> State1 = m6502_emu:execute({lda, {imm, 66}}, State0).
#state{a = 66, flags = #{z => false, n => false}}

%% Validate
8> isa:validate(ISA).
ok
```

### 7.3 Documentation Generator

```bash
$ isa doc -format markdown 6502.isa > 6502_reference.md
$ isa doc -format html 6502.isa > 6502_reference.html
```

Output includes:
- [ ] Opcode reference table
- [ ] Encoding diagrams (bit fields)
- [ ] Addressing mode descriptions
- [ ] Flag effects
- [ ] Cross-references between modes and opcodes

## Implementation Order

```
Week 1-2:  Phase 1 (Parser)
           - Update scanner for new tokens
           - Update parser for <<pattern>> and C-style bindings
           - Test with chine.isa
           
Week 3:    Phase 2 (Semantic Analysis)
           - Symbol table construction
           - Basic type checking
           - Standard name validation
           
Week 4-5:  Phase 3.1-3.2 (Asm/Dis)
           - Assembler generator
           - Disassembler generator
           - Test with 6502
           
Week 6:    Phase 5.1 (Synthetic Tests)
           - Round-trip testing framework
           - 100% coverage for 6502
           
Week 7:    Phase 6.1 (Convert More)
           - Convert z80.isa, 68hc08.isa
           - Fix issues found
           
Week 8:    Phase 5.2 (GCC Tests)
           - Integration with gas/objdump
           - Differential testing
           
Week 9-10: Phase 6.1 (Complex Archs)
           - Convert riscv.isa, arm32.isa
           - Handle mode composition
           
Week 11:   Phase 3.3-3.4 (Emu/Fmt)
           - Emulator generator
           - Formatter generator
           
Week 12:   Phase 7 (Tooling)
           - CLI tools
           - Documentation generator
```

## Success Metrics

1. **Parse all .isa files** without errors
2. **Zero overlapping opcodes** in validation
3. **100% round-trip** for synthetic tests on all architectures
4. **<0.1% mismatch** against GCC backends
5. **Complete standard vocabulary** usage across architectures
6. **Generated code compiles** without warnings

## Notes

### Standard Names Across Architectures

The standard vocabulary should map naturally to each architecture:

| Standard | 6502 | x86 | ARM | RISC-V |
|----------|------|-----|-----|--------|
| `dst` | A, X, Y, mem | reg, r/m | Rd | rd |
| `src` | mem, imm | reg, r/m, imm | Rm, Rn | rs1, rs2 |
| `target` | abs addr | rel/abs | label | label |
| `ea` | zp, abs, indexed | modrm | [Rn, offset] | - |
| `imm` | #value | imm8/16/32 | #imm | imm |
| `disp` | - | disp8/16/32 | offset | offset |

### x86 Complexity

Strategy for handling x86:
1. Start with `x86_16.isa` (real mode, simplest)
2. Add `x86_32.isa` (protected mode, modrm/sib)
3. Add `x86_64.isa` (long mode, REX prefix)
4. Share common modes between all three
5. Use `when wordsize == N` for size-dependent behavior

### Mode Composition Example

```
// x86 modrm with SIB byte
mode modrm <<mod:2, reg:3, rm:3>> {
    when mod == 0b11:
        reg operand = gpr[rm];
    
    when mod != 0b11 && rm == 0b100:
        sib;  // appends <<scale:2, index:3, base:3>>
        // sib defines ea
        mem operand = mem[ea];
    
    when mod == 0b01: <<d:8/signed>>
        s8 disp = d;
        addr ea = gpr[rm] + disp;
        mem operand = mem[ea];
}

mode sib <<scale:2, index:3, base:3>> {
    u8 scale_factor = 1 << scale;
    
    when index != 0b100:
        addr ea = gpr[base] + gpr[index] * scale_factor;
    else:
        addr ea = gpr[base];  // no index
}
```

### Testing Infrastructure

```bash
# Ubuntu/Debian packages for cross-compilation testing
sudo apt install \
    gcc-multilib \
    gcc-arm-linux-gnueabi \
    gcc-aarch64-linux-gnu \
    gcc-riscv64-linux-gnu \
    gcc-avr \
    cc65 \
    sdcc \
    binutils-multiarch

# Verify installations
which arm-linux-gnueabi-as
which riscv64-linux-gnu-objdump
which ca65
```
