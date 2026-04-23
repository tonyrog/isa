# ISA - Instruction Set Architecture Description Language

A declarative language for describing CPU instruction sets, enabling automatic generation of assemblers, disassemblers, and emulators.

## Design Goals

1. **Bit Pattern Matching** - Encoding specified as binary patterns, mapping directly to Erlang binary syntax
2. **Compositional** - Modes contribute their bits to the encoding through composition
3. **Readable** - Syntax should be clear enough to serve as documentation
4. **Complete** - Capture encoding and semantics in one place
5. **Testable** - Enable round-trip verification (assemble -> binary -> disassemble)
6. **Portable Vocabulary** - Standard names (dst, src, ea) work across all architectures
7. **Separation of Concerns** - Modes define HOW to access, opcodes define WHAT role (src/dst)

## File Structure

```
// isa file format declaration

version = <number>

This is the version format of the current file. 0 was the TAB format and
later versions should have parse/scanner/formatter that can read and format
next version. The isa and tab files are stored under v0/*.tab, v1/*.isa, v2/*.isa ...
so do not expect formatting to remain exactly between versions.

revision = <string>

The revsion number is the revision of the doucment is self,
the proposed format is "YYYY-MM-DD" but multiple revisions per
day could probably be "YYYY-MM-DD,a", "YYYY-MM-DD,b" or somthing similar.
I would recommend to keep reversion strings in ascii sorting order in order
to be able to find the latest version in a simple way.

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

Modes define reusable addressing patterns that contribute bits to the encoding.
Modes export generic names like `operand`, `ea`, `r` - the opcode decides if it's src or dst.

```
// x86 ModR/M byte - exports: operand, ea, r
mode modrm16 <<mod:2, r:3, rm:3>> {
    when mod == 0b11:
        reg operand = rm;
    
    when mod == 0b00 && rm == 0b110: <<d:16>>
        u16 addr ea = d;
        mem operand = mem16[ea];
    
    when mod == 0b00:
        addr ea = modrm_mem[rm];
        mem operand = mem16[ea];
    
    when mod == 0b01: <<d:8/signed>>
        s8 disp = d;
        addr ea = modrm_mem[rm] + disp;
        mem operand = mem16[ea];
    
    when mod == 0b10: <<d:16>>
        u16 disp = d;
        addr ea = modrm_mem[rm] + disp;
        mem operand = mem16[ea];
}

// 6502 addressing modes - simpler, exports: operand, ea
mode abs16 <<v:16/little>> {
    u16 addr ea = v;
    mem operand = mem8[ea];
}

mode abs16_x <<v:16/little>> {
    u16 addr ea = v + x;
    mem operand = mem8[ea];
}

// TMS9900 general addressing - exports: operand, ea, r
mode general <<t:2, r:4>> {
    when t == 0b00:
        reg operand = wreg[r];
    
    when t == 0b01:
        addr ea = mem16[wp + r * 2];
        mem operand = mem16[ea];
    
    when t == 0b10: <<addr:16>>
        when r == 0b0000:
            addr ea = addr;
            mem operand = mem16[ea];
        when r != 0b0000:
            addr ea = addr + mem16[wp + r * 2];
            mem operand = mem16[ea];
    
    when t == 0b11:
        addr ea = mem16[wp + r * 2];
        mem operand = mem16[ea];
        mem16[wp + r * 2] = ea + 2;  // auto-increment
}
```

Key concepts:
- Mode pattern `<<...>>` defines bits this mode contributes
- `when` clauses add conditional bit extensions (extra `<<...>>` after condition)
- Modes export `operand`, `ea`, `r`, etc. - NOT src/dst
- Variables defined in pattern are available in body
- All bindings use typed C-style syntax: `<type> <name> = <expr>;`

### Opcode Definitions

Opcodes use named mode instances to access mode exports. The opcode binds
these to `src`, `dst`, `src1`, `src2` to define operand roles.

```
// Named mode instance 'm' - access exports via m:operand, m:r, m:ea
opcode <<0x89:8, modrm16 m>> {
    name mov;
    dst m:operand;           // r/m field is destination
    src reg16[m:r];          // reg field is source
    sem {
        dst = src;
    }
}

// Same mode, different direction
opcode <<0x8B:8, modrm16 m>> {
    name mov;
    dst reg16[m:r];          // reg field is destination
    src m:operand;           // r/m field is source
    sem {
        dst = src;
    }
}

// where clause can reference mode fields
opcode <<0x8D:8, modrm16 m>> {
    where m:mod != 0b11;     // LEA requires memory operand
    name lea;
    dst reg16[m:r];
    src m:ea;                // effective address, not memory content
    sem {
        dst = src;
    }
}

// 6502 - simpler, one mode instance
opcode <<0xAD:8, abs16 m>> {
    name lda;
    src m:operand;
    sem {
        a = src;
        set_nz(a);
    }
}

opcode <<0x8D:8, abs16 m>> {
    name sta;
    dst m:operand;
    sem {
        dst = a;
    }
}

// TMS9900 - two mode instances for two-operand instructions
opcode <<0b1100:4, general d, general s>> {
    name mov;
    dst d:operand;
    src s:operand;
    sem {
        set_lae(src);
        dst = src;
    }
}

// XCHG - both operands are read and written
opcode <<0x87:8, modrm16 m>> {
    name xchg;
    src1 m:operand;
    src2 reg16[m:r];
    sem {
        tmp = src1;
        src1 = src2;
        src2 = tmp;
    }
}

// Dynamic name from table lookup
opcode <<0b0111:4, cc:4, disp:8/signed>> {
    name jcc[cc];             // jo, jno, jb, jae, je, jne, ...
    src disp;
    sem {
        if (check_cc(cc)) {
            ip = ip + disp + 2;
        }
    }
}

// Immediate in pattern, bound to src
opcode <<0b10111:5, r:3, imm:16>> {
    name mov;
    dst reg16[r];
    src imm;
    sem {
        dst = src;
    }
}
```

Key concepts:
- Mode instance naming: `modrm16 m` gives name `m` to this mode use
- Access mode exports: `m:operand`, `m:ea`, `m:r`, `m:mod`
- Operand binding: `src`, `dst`, `src1`, `src2` define operand roles
- `where` clause can reference mode fields: `where m:mod != 0b11`
- Multiple modes: `general d, general s` for two-operand instructions

### Assembly Format (Future)

Assembly syntax formatting is intentionally deferred. Different assemblers use
different syntax (Intel vs AT&T, various 6502 assemblers, etc.). The primary
output format is Erlang terms which can be formatted by separate tools.

Future syntax might look like:
```
format intel {
    mov {dst}, {src};
}

format att {
    mov {src}, {dst};
}
```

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

// CPU state
cpu m6502 {
    u8 reg a;
    u8 reg x;
    u8 reg y;
    u8 reg sp;
    u16 reg pc;
    u8 reg p;
    flag C, Z, I, D, B, V, N;
}

// Addressing modes - export operand and ea
mode immediate <<v:8>> {
    u8 imm operand = v;
}

mode abs8 <<a:8>> {
    u8 addr ea = a;
    mem operand = mem8[ea];
}

mode abs8_x <<a:8>> {
    u8 addr ea = a + x & 0xFF;
    mem operand = mem8[ea];
}

mode abs16 <<a:16/little>> {
    u16 addr ea = a;
    mem operand = mem8[ea];
}

mode abs16_x <<a:16/little>> {
    u16 addr ea = a + x;
    mem operand = mem8[ea];
}

mode abs16_y <<a:16/little>> {
    u16 addr ea = a + y;
    mem operand = mem8[ea];
}

mode ind_x <<a:8>> {
    u16 addr ea = mem16[a + x & 0xFF];
    mem operand = mem8[ea];
}

mode ind_y <<a:8>> {
    u16 addr ea = mem16[a] + y;
    mem operand = mem8[ea];
}

mode rel8 <<off:8/signed>> {
    s8 rel operand = off;
    u16 addr ea = pc + off + 2;
}

// LDA - Load Accumulator (src from mode)
opcode <<0xA9:8, immediate m>> {
    name lda;
    src m:operand;
    sem { a = src; set_nz(a); }
}

opcode <<0xA5:8, abs8 m>> {
    name lda;
    src m:operand;
    sem { a = src; set_nz(a); }
}

opcode <<0xAD:8, abs16 m>> {
    name lda;
    src m:operand;
    sem { a = src; set_nz(a); }
}

opcode <<0xBD:8, abs16_x m>> {
    name lda;
    src m:operand;
    sem { a = src; set_nz(a); }
}

opcode <<0xB9:8, abs16_y m>> {
    name lda;
    src m:operand;
    sem { a = src; set_nz(a); }
}

// STA - Store Accumulator (dst to mode)
opcode <<0x85:8, abs8 m>> {
    name sta;
    dst m:operand;
    sem { dst = a; }
}

opcode <<0x8D:8, abs16 m>> {
    name sta;
    dst m:operand;
    sem { dst = a; }
}

// ADC - Add with Carry
opcode <<0x69:8, immediate m>> {
    name adc;
    src m:operand;
    sem { adc_op(src); }
}

// Branches - src is target address
opcode <<0xF0:8, rel8 m>> {
    name beq;
    src m:ea;
    sem { if (Z == 1) { pc = src; } }
}

opcode <<0xD0:8, rel8 m>> {
    name bne;
    src m:ea;
    sem { if (Z == 0) { pc = src; } }
}

// Implied addressing - no mode
opcode <<0xEA:8>> {
    name nop;
    sem { }
}

opcode <<0xE8:8>> {
    name inx;
    sem { x = x + 1 & 0xFF; set_nz(x); }
}

opcode <<0xCA:8>> {
    name dex;
    sem { x = x - 1 & 0xFF; set_nz(x); }
}

// Stack operations
opcode <<0x48:8>> {
    name pha;
    sem { push8(a); }
}

opcode <<0x68:8>> {
    name pla;
    sem { a = pull8(); set_nz(a); }
}

// Jumps
opcode <<0x4C:8, abs16 m>> {
    name jmp;
    src m:ea;
    sem { pc = src; }
}

opcode <<0x20:8, abs16 m>> {
    name jsr;
    src m:ea;
    sem { push16(pc - 1); pc = src; }
}

opcode <<0x60:8>> {
    name rts;
    sem { pc = pull16() + 1; }
}
```
## Register Overlays

x86 registers have sub-register aliases (ax/ah/al within eax, etc.). These are defined using bit-range notation:

```
reg ax : u16 {
    ax : 15..0;
    ah : 15..8;
    al :  7..0;
}
```

Each overlay maps a name to a bit range within the physical register. The first entry covering the full width (15..0) is the canonical name.

### Extending Registers Across Architectures

When defining x86_32 in terms of x86_16, or x86_64 in terms of x86_32, use `extend reg` to widen a register definition:

```
// x86_16.isa
reg ax : u16 {
    ax : 15..0;
    ah : 15..8;
    al :  7..0;
}

// x86_32.isa
include "x86_16.isa";

extend reg ax : u32 as eax {
    eax : 31..0;
    // ax, ah, al inherited from x86_16
}

// x86_64.isa
include "x86_32.isa";

extend reg eax : u64 as rax {
    rax : 63..0;
    eax : 31..0 [zero_extend];  // write to eax clears bits 63..32
    // ax, ah, al inherited
}
```

The `as <name>` clause specifies the new canonical name for the widened register.

### Modifiers

Overlays can have modifiers that describe special behavior:

| Modifier | Description |
|----------|-------------|
| `[zero_extend]` | Writing to this overlay zeros the upper bits |
| `[sign_extend]` | Writing to this overlay sign-extends to full width |
| `[read_only]` | Overlay is read-only (alias, not writable) |

In x86_64, writing to a 32-bit register (eax) zeros bits 63..32. This is expressed with `[zero_extend]`.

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
