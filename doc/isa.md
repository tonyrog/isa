# ISA - Instruction Set Architecture Description Language

A declarative language for describing CPU instruction sets, enabling automatic generation of assemblers, disassemblers, and emulators.

## Design Goals

1. **Bit Pattern Matching** - Encoding specified as binary patterns, mapping directly to Erlang binary syntax
2. **Compositional** - Modes contribute their bits to the encoding through composition
3. **Readable** - Syntax should be clear enough to serve as documentation
4. **Complete** - Capture encoding, syntax, and semantics in one place
5. **Testable** - Enable round-trip verification (assemble -> binary -> disassemble)
6. **Portable Vocabulary** - Standard names (dst, src, target, ea) work across all architectures

## File Structure

```
// isa file format declaration

version = <number>

This is the version format of the current file. 0 was the TAB format and
later versions should have parse/scanner/formatter that can read and format
next version. The isa and tab files are stored under v0/*.tab, v1/*.isa, v2/*.isa ...
so do not expect formatting to remain exactly between versions.

// Machine declaration
machine = <name>;
wordsize = <bits>;
addrsize = <bits>;
endian = little | big;

// Register tables
table <name> { ... }

// Addressing mode definitions  
mode <name> <<pattern>> { ... }

// Instruction definitions
opcode <<pattern>> { ... }
```

## Type System

### Primitive Types

| Type | Description |
|------|-------------|
| `s8`, `s16`, `s32`, `s64` | signed int |
| `u8`, `u16`, `u32`, `u64` | unsigned int |

### Semantic Types

| Type | Description |
|------|-------------|
| `reg` | Register reference |
| `addr` | Memory address |
| `mem` | Memory operand (value at address) |

## Standard Vocabulary

These names are reserved and have consistent meaning across all ISA descriptions:

| Name | Type | Description |
|------|------|-------------|
| `dst` | varies | Destination operand |
| `src`, `src1`, `src2` | varies | Source operand(s) |
| `target` | addr | Branch/jump target address |
| `ea` | addr | Effective address |
| `imm` | s/u | Immediate value |
| `disp` | s | Displacement |
| `offset` | s | Relative offset |
| `cond` | u | Condition code |
| `base` | reg | Base register |
| `index` | reg | Index register |
| `scale` | u | Scale factor |
| `pc` | addr | Program counter |
| `sp` | reg | Stack pointer |

Using standard names enables generic tools that work across architectures:
```erlang
get_branch_target(Instr) -> maps:get(target, Instr).
get_memory_access(Instr) -> maps:get(ea, Instr).
```

## Syntax Reference

### Machine Declaration

```
version = 1;
machine = x86_32;
wordsize = 32;
addrsize = 32;
endian = little;
```

### Tables

Tables define mappings from bit values to symbolic names:

```
table gpr8 {
    0 al, 1 cl, 2 dl, 3 bl,
    4 ah, 5 ch, 6 dh, 7 bh
}

table gpr32 {
    0 eax, 1 ecx, 2 edx, 3 ebx,
    4 esp, 5 ebp, 6 esi, 7 edi
}

table cc {
    0x0 o,   0x1 no,  0x2 b,   0x3 ae,
    0x4 e,   0x5 ne,  0x6 be,  0x7 a,
    0x8 s,   0x9 ns,  0xa p,   0xb np,
    0xc l,   0xd ge,  0xe le,  0xf g
}
```

### Bit Patterns

Bit patterns use Erlang-inspired binary syntax:

```
<<value:size, ...>>
```

Elements:
- `0x01:8` - Literal value, 8 bits
- `0b11:2` - Binary literal, 2 bits
- `123:16` - decimal literal, 16 bits
- `reg:3` - Variable `reg`, 3 bits
- `_:5` - Don't care, 5 bits (zero in sassembly)
- `imm:8/signed` - Signed value
- `imm:8/unsigned` - Unsigned value (default)
- `disp:32/little` - Explicit little-endian
- `disp:32/big` - Explicit big-endian

### Mode Definitions

Modes define reusable addressing patterns that contribute bits to the encoding:

```
mode modrm <<mod:2, reg:3, rm:3>> {
    when mod == 0b11:
        reg operand = gpr32[rm];
    
    when mod != 0b11 && rm == 0b100:
        sib;  // Call sib mode, appends its bits
    
    when mod == 0b01: <<d:8/signed>>
        s8 disp = d;
        addr ea = base + disp;
        mem operand = mem[ea];
    
    when mod == 0b10: <<d:32/signed>>
        s32 disp = d;
        addr ea = base + disp;
        mem operand = mem[ea];
    
    when mod == 0b00 && rm == 0b101: <<d:32>>
        u32 disp = d;
        mem operand = mem[disp];
    
    when mod == 0b00:
        mem operand = mem[gpr32[rm]];
}

mode sib <<scale:2, index:3, base:3>> {
    u8 scale_factor = 1 << scale;
    
    when base == 0b101 && mod == 0b00: <<d:32>>
        addr ea = gpr32[index] * scale_factor + d;
    
    else:
        addr ea = gpr32[base] + gpr32[index] * scale_factor;
}
```

Key concepts:
- Mode pattern `<<...>>` defines bits this mode contributes
- `when` clauses add conditional bit extensions (extra `<<...>>` after condition)
- Calling another mode (e.g., `sib;`) appends that mode's bits
- Variables defined in pattern are available in body
- All bindings use typed C-style syntax: `<type> <name> = <expr>;`

### Opcode Definitions

```
opcode <<0x01:8, modrm>> {
    name add;
    reg dst = gpr32[reg];     // reg from modrm pattern
    mem src = operand;        // operand from modrm
    
    fmt "add {dst}, {src}";
    
    sem {
        dst = dst + src;
        flags.cf = carry(dst);
        flags.zf = dst == 0;
        flags.sf = dst < 0;
        flags.of = overflow(dst);
    }
}

// Multiple encodings for same mnemonic
opcode <<0x83:8, modrm, v:8/signed>> {
    when reg == 0:  // reg field encodes sub-opcode
        name add;
        mem dst = operand;
        s8 imm = v;
        fmt "add {dst}, {imm}";
        sem { dst = dst + sext(imm, 32); }
}

// Dynamic name from table lookup
opcode <<0x70:8, c:4, off:8/signed>> {
    name jcc[c];              // jo, jno, jb, jae, je, jne, ...
    s8 offset = off;
    addr target = pc + 2 + offset;
    fmt "j{cc[c]} {target}";
    sem { if (check_cc(c)) pc = target; }
}

// Instruction with prefix
opcode <<0x66:8, 0x01:8, modrm>> {
    name add;
    reg dst = gpr16[reg];
    mem src = operand16;
    fmt "add {dst}, {src}";
}

// Compressed double-op (two instructions in one byte)
opcode <<0b11:2, op1:3, op2:3>> {
    name op3a[op1];           // First instruction
    name op3b[op2];           // Second instruction
}
```

### Format Strings

Format strings define assembly syntax:

```
fmt "add {dst}, {src}";
fmt "mov {dst}, [{base} + {index}*{scale} + {disp}]";
fmt "j{cc[c]} {target}";      // table lookup for condition name
fmt "rep movsb";              // literal text
```

Special elements:
- `{var}` - Variable substitution
- `{table[idx]}` - Table lookup for display
- Literal text passed through

### Semantics Block

The `sem` block defines instruction behavior for emulation:

```
sem {
    // Assignment
    dst = src;
    
    // Arithmetic
    result = a + b;
    result = a - b;
    result = a * b;
    result = a / b;
    result = a % b;
    
    // Bitwise
    result = a & b;
    result = a | b;
    result = a ^ b;
    result = ~a;
    result = a << n;
    result = a >> n;      // logical shift
    result = a >>> n;     // arithmetic shift
    
    // Memory access
    value = mem[ea];
    mem[ea] = value;
    
    // Control flow
    pc = target;
    if (cond) { pc = target; }
    
    // Flags
    flags.zf = result == 0;
    flags.cf = carry(result);
    flags.of = overflow(result);
    flags.sf = sign(result);
    
    // Built-in functions
    push(value);
    value = pop();
    result = sext(value, bits);   // sign extend
    result = zext(value, bits);   // zero extend
}
```

### Constants

```
const REX_W = 0x48;
const LOCK_PREFIX = 0xF0;
```

## Complete Example: Subset of 6502

```
version = 1;
machine = m6502;
wordsize = 8;
addrsize = 16;
endian = little;

// Addressing modes
mode imm <<v:8>> {
    u8 imm = v;
    fmt_part "#{imm}";
}

mode zp <<a:8>> {
    u8 addr = a;
    mem operand = mem[addr];
    fmt_part "${addr:02x}";
}

mode zp_x <<a:8>> {
    u8 addr = a;
    addr ea = (addr + x) & 0xFF;
    mem operand = mem[ea];
    fmt_part "${addr:02x},x";
}

mode abs <<a:16/little>> {
    u16 addr = a;
    mem operand = mem[addr];
    fmt_part "${addr:04x}";
}

mode abs_x <<a:16/little>> {
    u16 addr = a;
    addr ea = addr + x;
    mem operand = mem[ea];
    fmt_part "${addr:04x},x";
}

mode abs_y <<a:16/little>> {
    u16 addr = a;
    addr ea = addr + y;
    mem operand = mem[ea];
    fmt_part "${addr:04x},y";
}

mode ind_x <<a:8>> {
    u8 addr = a;
    addr ptr = mem16[(addr + x) & 0xFF];
    mem operand = mem[ptr];
    fmt_part "(${addr:02x},x)";
}

mode ind_y <<a:8>> {
    u8 addr = a;
    addr ptr = mem16[addr];
    addr ea = ptr + y;
    mem operand = mem[ea];
    fmt_part "(${addr:02x}),y";
}

mode rel <<off:8/signed>> {
    s8 offset = off;
    addr target = pc + 2 + offset;
    fmt_part "{target:04x}";
}

// LDA - Load Accumulator
opcode <<0xA9:8, imm>> {
    name lda;
    fmt "lda {imm.fmt_part}";
    sem { a = imm; set_nz(a); }
}

opcode <<0xA5:8, zp>> {
    name lda;
    fmt "lda {zp.fmt_part}";
    sem { a = zp.operand; set_nz(a); }
}

opcode <<0xB5:8, zp_x>> {
    name lda;
    fmt "lda {zp_x.fmt_part}";
    sem { a = zp_x.operand; set_nz(a); }
}

opcode <<0xAD:8, abs>> {
    name lda;
    fmt "lda {abs.fmt_part}";
    sem { a = abs.operand; set_nz(a); }
}

opcode <<0xBD:8, abs_x>> {
    name lda;
    fmt "lda {abs_x.fmt_part}";
    sem { a = abs_x.operand; set_nz(a); }
}

opcode <<0xB9:8, abs_y>> {
    name lda;
    fmt "lda {abs_y.fmt_part}";
    sem { a = abs_y.operand; set_nz(a); }
}

opcode <<0xA1:8, ind_x>> {
    name lda;
    fmt "lda {ind_x.fmt_part}";
    sem { a = ind_x.operand; set_nz(a); }
}

opcode <<0xB1:8, ind_y>> {
    name lda;
    fmt "lda {ind_y.fmt_part}";
    sem { a = ind_y.operand; set_nz(a); }
}

// STA - Store Accumulator
opcode <<0x85:8, zp>> {
    name sta;
    fmt "sta {zp.fmt_part}";
    sem { zp.operand = a; }
}

// ADC - Add with Carry
opcode <<0x69:8, imm>> {
    name adc;
    fmt "adc {imm.fmt_part}";
    sem {
        result = a + imm + flags.c;
        flags.c = result > 0xFF;
        flags.v = overflow(a, imm, result);
        a = result & 0xFF;
        set_nz(a);
    }
}

// Branches
opcode <<0xF0:8, rel>> {
    name beq;
    fmt "beq {rel.fmt_part}";
    sem { if (flags.z) pc = rel.target; }
}

opcode <<0xD0:8, rel>> {
    name bne;
    fmt "bne {rel.fmt_part}";
    sem { if (!flags.z) pc = rel.target; }
}

opcode <<0x10:8, rel>> {
    name bpl;
    fmt "bpl {rel.fmt_part}";
    sem { if (!flags.n) pc = rel.target; }
}

opcode <<0x30:8, rel>> {
    name bmi;
    fmt "bmi {rel.fmt_part}";
    sem { if (flags.n) pc = rel.target; }
}

// Implied addressing
opcode <<0xEA:8>> {
    name nop;
    fmt "nop";
    sem { }
}

opcode <<0xE8:8>> {
    name inx;
    fmt "inx";
    sem { x = (x + 1) & 0xFF; set_nz(x); }
}

opcode <<0xC8:8>> {
    name iny;
    fmt "iny";
    sem { y = (y + 1) & 0xFF; set_nz(y); }
}

opcode <<0xCA:8>> {
    name dex;
    fmt "dex";
    sem { x = (x - 1) & 0xFF; set_nz(x); }
}

opcode <<0x88:8>> {
    name dey;
    fmt "dey";
    sem { y = (y - 1) & 0xFF; set_nz(y); }
}

// Stack operations
opcode <<0x48:8>> {
    name pha;
    fmt "pha";
    sem { push(a); }
}

opcode <<0x68:8>> {
    name pla;
    fmt "pla";
    sem { a = pop(); set_nz(a); }
}

// Jumps
opcode <<0x4C:8, abs>> {
    name jmp;
    addr target = abs.addr;
    fmt "jmp {abs.fmt_part}";
    sem { pc = target; }
}

opcode <<0x20:8, abs>> {
    name jsr;
    addr target = abs.addr;
    fmt "jsr {abs.fmt_part}";
    sem { push16(pc + 2); pc = target; }
}

opcode <<0x60:8>> {
    name rts;
    fmt "rts";
    sem { pc = pop16() + 1; }
}
```

## Complete Example: Chine (Stack Machine)

```
machine = chine;
wordsize = 8;
endian = big;

table op03 {
    0  dup,        // ( a -- a a )
    1  rot,        // ( a b c -- b c a )
    2  over,       // ( a b -- a b a )
    3  drop,       // ( a -- )
    4  swap,       // ( a b -- b a )
    5  sub,        // ( a b -- [a-b] )
    6  add,        // ( a b -- [a+b] )
    7  mul,        // ( a b -- [a*b] )
}

table op3a {
    0 dup, 1 rot, 2 over, 3 drop,
    4 swap, 5 sub, 6 add, 7 mul
}

table op3b {
    0 dup, 1 rot, 2 over, 3 drop,
    4 swap, 5 sub, 6 add, 7 mul
}

table op12 {
    0 jmpz, 1 jmpnz, 2 jnext, 3 jlz,
    4 jmp, 5 call, 6 literal, 7 array
}

// Simple 6-bit opcode
opcode <<0b00:2, op:6>> {
    name op03[op];
}

// 8-bit immediate
opcode <<0b0100:4, op:4, a:8/signed>> {
    name op12[op];
    s8 imm = a;
}

// 16-bit immediate
opcode <<0b0101:4, op:4, a:16/signed>> {
    name op12[op];
    s16 imm = a;
}

// 32-bit immediate
opcode <<0b0110:4, op:4, a:32/signed>> {
    name op12[op];
    s32 imm = a;
}

// Short immediate (3-bit signed)
opcode <<0b10:2, op:3, a:3/signed>> {
    name op12[op];
    s8 imm = a;
}

// Compressed double-op: two stack ops in one byte
opcode <<0b11:2, op1:3, op2:3>> {
    name op3a[op1];
    name op3b[op2];
}
```

## Code Generation

From an ISA description, generate:

### Assembler (isa_asm.erl)

```erlang
%% Generated from 6502.isa
assemble({lda, {imm, V}}) when V >= 0, V =< 255 ->
    <<16#A9, V:8>>;
assemble({lda, {zp, Addr}}) when Addr >= 0, Addr =< 255 ->
    <<16#A5, Addr:8>>;
assemble({lda, {abs, Addr}}) when Addr >= 0, Addr =< 65535 ->
    <<16#AD, Addr:16/little>>;
%% ...
```

### Disassembler (isa_dis.erl)

```erlang
%% Generated from 6502.isa
disassemble(<<16#A9, V:8, Rest/binary>>, Addr) ->
    {{lda, {imm, V}}, 2, Rest};
disassemble(<<16#A5, ZP:8, Rest/binary>>, Addr) ->
    {{lda, {zp, ZP}}, 2, Rest};
disassemble(<<16#AD, Abs:16/little, Rest/binary>>, Addr) ->
    {{lda, {abs, Abs}}, 3, Rest};
%% ...
```

### Emulator (isa_emu.erl)

```erlang
%% Generated from 6502.isa
execute({lda, {imm, V}}, State) ->
    A = V,
    set_nz(State#{a => A}, A);
execute({lda, {zp, Addr}}, State) ->
    A = read_byte(State, Addr),
    set_nz(State#{a => A}, A);
%% ...
```

## Roadmap

See [isa_roadmap.md](isa_roadmap.md) for implementation plan.
