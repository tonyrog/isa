# gen_src: the generated back ends

Everything here is generated from the descriptions in `priv/v1`, three modules
for each machine, and is checked in. A normal build only compiles it.

| Description  | Modules                      |
|--------------|------------------------------|
| `6502.isa`   | `m6502_asm`, `_dis`, `_sim`   |
| `6800.isa`   | `m6800_asm`, `_dis`, `_sim`   |
| `z80.isa`    | `z80_asm`, `_dis`, `_sim`     |
| `riscv.isa`  | `riscv32_asm`, `_dis`, `_sim` |
| `riscv64.isa` | `riscv64_asm`, `_dis`, `_sim` |
| `arm32.isa`  | `arm32_asm`, `_dis`, `_sim`   |
| `arm64.isa`  | `arm64_asm`, `_dis`, `_sim`   |
| `x86_16.isa` | `x86_16_asm`, `_dis`, `_sim`  |
| `x86_32.isa` | `x86_32_asm`, `_dis`, `_sim`  |
| `x86_64.isa` | `x86_64_asm`, `_dis`, `_sim`  |

`x86_32.isa` includes `x86_16.isa`, and `x86_64.isa` includes `x86_32.isa`:
generate all three after a change in the first. `riscv64.isa` includes
`riscv.isa` in the same way, and that has the compact instructions in
`riscv_c.isa` and the vectors in `riscv_v.isa`. `simd.isa` is included by
`x86_32.isa` and `arm64.isa`, and has no modules of its own.

Do not edit the files. After a change in a description, or in the generators
(`src/isa_*generate.erl`, `src/isa_sem.erl`, `src/isa.erl`):

    make -C gen_src gen          all of them
    make -C gen_src gen-z80      only one
    make

and check in the description and the result together. `isa_gen_tests` fails when
they do not agree.

A new machine is added in `ISA` in the Makefile.
