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
    reg p : u8 { N : 7; V : 6; D : 3; I : 2; Z : 1; C : 0; }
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
    sem { push16(pc + 2); pc = src; }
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

## Semantics in detail

This is what `isa_sem` does with a `sem` block, for all architectures:

- Variables are integers without limit. Registers and memory keep the bits
  they have room for. `tmp = a - v` is negative when there is a borrow.
- `pc` is the address of the instruction, in modes and in `sem`. An assignment
  to `pc` is seen after the instruction. When there is none the next
  instruction is executed.
- `cycles` is a counter. The property `cycles = 4;` is added before `sem`, and
  may be an expression: `cycles = 4 + crossed(m:ea - x, m:ea);`. For a range,
  `cycles = 2..4;`, the lowest is added and `sem` adds the rest.
- Macros are expanded and arguments are by value. A macro sees its arguments
  and variables, the operands (`src`, `dst`, `target`) and the registers.
- `gpr[r]` is a register from a table. An entry that is not a register (`zero`)
  reads as 0 and is not written.
- `switch` has no fall through: a `case` ends where the next begins. `for`,
  `while` and `do` can not have a `return` inside.
- Built in: `mem8/16/32[a]`, `sext(v, bits)`, `zext(v, bits)`, `in8(port)`,
  `out8(port, v)`. A macro `fetch()` without parameters is done first in every
  instruction (the refresh counter in z80).
- Not handled yet: segments (`ds::ea`).

Flags are names for bits in a register:

```
cpu m6502 {
    u8 reg a;
    reg p : u8 {
        N : 7;
        C : 0;
    }
}
```

`fmt` in a mode is the assembler syntax. `$name` is a field, or an address
that is calculated from a field and `pc`; the assembler solves for the field:

```
mode ind_y <<v:8>> {
    fmt = "($v),y";
    ...
}
mode rel8 <<v:8/signed>> {
    fmt = "$ea";
    u16 addr ea = pc + v + 2;
}
```

### Variants of a mode: when

Each `when` is a variant with its own `fmt`, operands and extra bits, and the
first condition that is true is used. They are not nested, write `&&`:

```
mode from <<m:2, r:2>> {
    when m == 0:
        fmt = "$gpr[r]";
        u16 operand = gpr[r];
    when m == 1 && r == 0: <<v:16>>
        fmt = "#$v";
        u16 operand = v;
}
```

### Text of an instruction

`fmt` may also be in an opcode. Then `$m` is what the mode `m` looks like, and

| In `fmt`      | Is                                                      |
|---------------|---------------------------------------------------------|
| `$x`          | a field, or a value from `u32 x = expr;` in the opcode   |
| `$gpr[r]`     | the name for `r` in the table                            |
| `$csr[n?]`    | the name, or the number when there is none               |
| `$gpr{list}`  | a list of names, one for each bit: `r0,r4-r7`            |

A calculated value may be made from many fields, like a branch target or an
ARM immediate; the assembler finds the fields.

`suffix cond[c];` adds a name from a table to the instruction (`addeq`), and
`suffix.s s;` adds `s` when the field is 1. `alias '' al;` makes `al` an empty
text. `alias sl r10;` is one more name for the assembler.

`pseudo` instructions are expanded by the assembler. With many of the same name
the first with a `where` that is true is used.

### Prefixes

A prefix gives values to fields, that are 0 without it. The fields can be used
everywhere: in constants, conditions, text and `sem`.

```
prefix <<0x66:8>> { name data16; opsize = 1; }
prefix <<0b0100:4, rex_w:1, rex_r:1, rex_x:1, rex_b:1>> {
    name rex;
    rex = 1;
    last = 1;       // no other prefix after it
}
prefix <<0xF0:8>> { name lock; lock = 1; any = 1; }

const v = rex_w ? 3 : (opsize ? 1 : 2);   // operand size

opcode <<0x98:8>> { where v == 3; name cdqe; sem { rax = sext(eax, 32); } }
```

- The assembler writes them in the order they are defined.
- Those that are used are in the term: `{movsb,[{prefix,[{rep,2}]}]}`. In the text
  they are only there when the operands do not show them: `rep movsb`, but
  `add ax,bx`.
- A prefix that the instruction does not use is an instruction of its own.
  With `any = 1` it is a part of all instructions (`lock add ..`).
- With prefixes the back ends are made by `isa_flex_generate`. There a mode
  is a function, not one instruction for each variant. `shared_modes = 1;` in
  the header gives the same without prefixes (arm64).

### Modes with parameters

A mode can use fields from where it is used, and other modes:

```
mode memory(mod, rm) {
    when mod == 1 && rm == 4: <<sib s, d:8/signed>>
        fmt = "[$s+$d]";
        u64 addr ea = s:ea + d;
    ..
}
mode rmb <<mod:2, r:3, rm:3>> {
    when mod == 3: ..
    when mod != 3: <<memory a>>
        fmt = "byte ptr $a";
        mem operand = mem8[a:ea];
}
```

The first variant with a condition that is true is used. A parameter can also
be a local in the opcode with a constant value: `u8 size = 4;`.

### One description from another

`include "x86_16.isa";` takes everything from the other file. What comes later
with the same name replaces a `const`, `mode`, `macro` or the prefix with the
same bytes, also for the opcodes that are included. `extend table`, `extend reg`
and `extend cpu` add to what is there. An opcode with a `where` that can not
be true, `where BITS < 64`, is dropped.

A type can have a `const` as size, `unsigned:XLEN reg pc;`. It gets the last
value, so a description that is included can be made wider: `riscv64.isa` is
`riscv.isa` with `const XLEN = 64;` and what is only there in 64 bits.

### In sem, for machines like x86

- `next` is the address of the next instruction.
- `trap(n)` stops: `step/1` returns `{error,{trap,N,PC}}` and nothing is changed.
- `macro code_address(pc)` is where the code is, when that is not `pc`.

### Floating point

Numbers are the bits in an integer, and the first argument is the size: 32, 64,
and 16 for `fconvert`. `isa_float` calculates exactly and rounds to nearest,
without the floating point of the computer.

| Built in | Result |
|----------|--------|
| `fadd fsub fmul fdiv(n, a, b)`, `fsqrt(n, a)` | |
| `fma(n, a, b, c)` | `a * b + c`, rounded once |
| `fmin fmax fminnm fmaxnm(n, a, b)` | the rules of arm |
| `fcompare(n, a, b)` | 0 equal, 1 less, 2 greater, 3 unordered |
| `fconvert(from, to, a)` | another size |
| `fround(n, a, mode)` | to an integral number |
| `from_int(n, i, fraction)` | `i / 2^fraction` |
| `to_int(n, a, fraction, mode, bits, signed)` | `a * 2^fraction` as an integer |

`mode` is 0 to nearest or even, 1 up, 2 down, 3 to zero, 4 to nearest or away
from zero. `float = "x86";`, `"arm"` or `"riscv"` in the header is needed: they
differ in which NaN the result is, and in `to_int` out of range.

With one more argument, the mode, the calculations are rounded that way and the
result has the flags above the number, `flags << n | bits`: 1 inexact,
2 underflow, 4 overflow, 8 division by zero, 16 invalid. This is
`fadd fsub fmul fdiv(n, a, b, mode)`, `fsqrt(n, a, mode)`, `fma(n, a, b, c, mode)`,
`fconvert(from, to, a, mode)`, `from_int(n, i, fraction, mode)`,
`fminnm fmaxnm(n, a, b, mode)` (nothing to round), `fcompare(n, a, b, any)` where
every NaN is invalid when `any` is 1, and
`to_int_flags(n, a, fraction, mode, bits, signed)`. Only riscv uses them, and only
its flags are compared with a processor.

Not handled: flush to zero.

### Vectors

A vector register is one integer, `u128 reg v0;`, and `mem128[a]` is one in
memory. `simd.isa` has macros for the lanes, for all machines:
`xmm[gx] = int_lanes(OP_ADD, 8, 128, xmm[gx], m:operand);`. A macro with a loop
that only uses its arguments becomes one function in the simulator, otherwise
it is expanded where it is used.

### Calculated tables

`table logical32[i : 12] = is_bitmask(i) ? bitmask(i, 32) : -1;` has 4096
entries. The assembler finds the index from the value, -1 is for an index that
is not allowed.

### Options in the header

- `insnsize = 32;` instructions are read as 32-bit units, in the byte order of
  `endian`. Patterns are written with the highest bit first.
- `compact = 16;` some instructions have this size instead of `insnsize`, as in
  RISC-V with C. They are written as the others, with 16 bits in the pattern,
  and are tried first.
- `hex = "0x";` how the disassembler writes hexadecimal, `$` if not given.

Write a space around `:` in `a ? b : c`; `m:operand` without is a mode operand.

A number in `fmt`, `$gpr[2]`, is always that register. All its names are
accepted by the assembler, `x2` and `sp`.

### Macros and functions

A `macro` is expanded where it is used, and is made for the arguments that are
constant there. With a loop it becomes a function in the simulator, one for each
set of constants. `function` instead of `macro` is always one function. Use it
for what is large and used by many instructions. Both can read and write
registers and memory. `riscv_v.isa` has examples of both.

## Tools

### With a file

```erlang
isa:dis("prog.elf").               %% [{Address,Instruction}]
isa:dis("prog.bin", riscv64).      %% the machine is not in the file
isa:dis("prog.elf", undefined, "main").     %% from a symbol, or an address
isa:list("prog.elf").              %% as text on the screen, with labels
isa:asm("prog.s", z80).            %% {ok,#{code,symbols}}
{ok,Sim,S0} = isa:sim("prog.elf"),
{ok,S1} = Sim:run(100, S0).
```

`dis`, `list` and `sim` have the same arguments: `File[, Machine[, Start]]`. The
machine is taken from the file when it is there, as in ELF and Mach-O. ihex, S19
and binary files do not have it, and a binary file is at address 0. A file `.s`
or `.asm` is assembled first. In an object file the executable sections are
disassembled, or the segments when there are no sections. What is not an
instruction is `{data,Binary}`. An error is `{error,Reason}`.

Object files are read by `obj`, an application of its own that has to be in the
code path. Files with assembler source do not need it.

### With the modules

```erlang
isa:write("priv/v1/6502.isa", "src").      %% m6502_dis, m6502_asm, m6502_sim
isa:compile("priv/v1/6502.isa").           %% the same without files
isa_check:report(["priv/v1/6502.isa"]).    %% what is missing

m6502_asm:file("prog.s").                  %% {ok,#{code := [{Addr,Bin}], symbols := ..}}
m6502_dis:list(16#200, Bin).
S0 = m6502_sim:new(#{ load => Code, regs => #{ pc => 16#200 } }),
{ok,S1} = m6502_sim:run(100, S0).
```

An instruction is `{Name,Operand}`, where the operand is `{Mode,Field}`:
`{lda,{abs8_x,16#10}}`, `{asl,a}`, `{nop,[]}`.

### Tests

```erlang
eunit:test(isa_lang_tests).    %% the language, with a small machine
eunit:test(isa_m6502_tests).
eunit:test(isa_float_tests).   %% against the floating point in Erlang
eunit:test(isa_cpu_tests).     %% the other machines
eunit:test(isa_file_tests).    %% isa:dis and the others, more with obj
```

`priv/test` has instructions with the bytes from the GNU assembler, and two C
programs with the output they have on a PC: `prog.c`, and `float.c` with floating
point for x86_32, x86_64, arm64, riscv32 and riscv64, with vectors in the first
three.

### Verification of x86 against a processor

`priv/test/x86.escript` makes random instructions, runs each of them on the
processor in the computer with the trap flag (`x86_step.c`, Linux, in 16, 32 and
64-bit mode) and compares registers, defined flags, memory and the address of
the next instruction with the simulator. Two of each kind are saved in
`priv/test/*.cpu` for `isa_cpu_tests`, that needs no x86 processor.
`riscv.escript` and `arm64.escript` do the same with qemu.

    make -C priv/test processor N=100 SEED=7
    make -C priv/test lists                   # text and bytes, with GNU as

The same for arm64, with qemu instead of a processor, is in `arm64.escript`:

    make -C priv/test cpu-arm64 N=60 SEED=7

Not in arm64: SVE, pointer authentication, cryptography, calculations with half
precision, system registers other than a few, and the estimates `frecpe` and
`frsqrte`.

Not in the x86 simulators, or not compared: x87, MMX and SSE3 or later;
`rcpps` and `rsqrtps`, that depend on the processor; system instructions
(only assembler and disassembler); segment limits, protection, alignment and
canonical addresses; interrupts, except in real mode; the prefix 66 on near
jumps and calls. 32 and 64 bits have flat memory.

### Verification against transistors

With trasim in the code path (`ERL_LIBS`) the simulator and the chip run side
by side, and registers, flags, cycles and memory are compared after each
instruction (`isa_trasim`):

```erlang
isa_trasim:random("6502", #{ runs => 160, steps => 300, seed => 1 }).
isa_trasim:random("6800", #{ runs => 40, steps => 500 }).
isa_trasim:random("z80", #{ runs => 40, steps => 200 }).
isa_trasim:source("6502", "prog.s", 1000).
isa_trasim:basic("PRINT 6*7\r", 60000).
```

`isa_varp` makes a formula from a `sem` block, that `trasim_varp` proves for
all values of the registers and the operand (not decimal mode):

```erlang
{ok,I} = isa:load("priv/v1/6502.isa"),
isa_varp:prove(adc, I, #{ dir => "/tmp" }).   %% {proved,_}
```

## Code Generation

The first ideas, see Tools for how it became. From an ISA description, generate:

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
