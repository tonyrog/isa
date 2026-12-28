# Makes the files for isa_cpu_tests again. Only needed when a description or
# prog.c is changed, the tests use the files that are here.
#
#   make lists       *.lst, compared with the GNU assembler
#   make processor   *.cpu, x86 compared with the processor in this computer,
#                    on Linux. arm64 and riscv with qemu
#   make programs    *.bin and prog.out from prog.c
#
# Build ../../src first. Tools that are not in the path:
#   make ARM=/opt/arm/bin/arm-none-eabi- lists

ARM=arm-none-eabi-
RISCV=riscv64-linux-gnu-
AARCH64=aarch64-linux-gnu-
# arm64 needs a processor: this, or nothing on a computer that is one. One
# without SVE, that has the vector registers in another place
QEMU=qemu-aarch64 -cpu cortex-a57
# and this for RISC-V
QEMU_RISCV=qemu-
CLANG=clang
LLVM_OBJCOPY=llvm-objcopy-18
TMP=/tmp/isa_test
X86=x86_16 x86_32 x86_64
# instructions of each kind to try, 2 of them (riscv 5) are saved, and where to start
N=40
SEED=1

CFLAGS=-fwrapv -ffreestanding -fno-builtin
X86FLAGS=-mgeneral-regs-only -fno-pic -no-pie -fno-stack-protector \
	-fno-asynchronous-unwind-tables -nostdlib \
	-Wl,--no-warn-rwx-segments,--build-id=none
A64FLAGS=--target=aarch64-none-elf -ffreestanding -fno-builtin -fno-pic \
	-nostdlib -fuse-ld=lld
RVFLAGS=-mno-relax -ffreestanding -fno-builtin -fno-pic
# d after the abi: with floating point registers
RV32=-mcmodel=medany --target=riscv32-none-elf -mabi=ilp32
RV64=-mcmodel=medany --target=riscv64-none-elf -mabi=lp64
PROGRAMS=riscv32-O0.bin riscv32-O2.bin riscv64-O0.bin riscv64-O2.bin \
	riscv32c-O2.bin riscv64c-O2.bin arm32-O0.bin arm32-O2.bin \
	x86_32-O0.bin x86_32-O2.bin x86_64-O0.bin x86_64-O2.bin \
	arm64-O0.bin arm64-O2.bin
FLOATS=float_x86_32-O2.bin float_x86_64-O0.bin float_x86_64-O3.bin \
	float_arm64-O0.bin float_arm64-O3.bin \
	float_riscv32-O0.bin float_riscv32-O2.bin \
	float_riscv64-O0.bin float_riscv64-O2.bin \
	float_riscv32v-O3.bin float_riscv64v-O3.bin

.PHONY: all lists programs processor

all: lists programs processor

lists: $(X86:%=as-%) | $(TMP)
	escript binutils.escript riscv32 $(RISCV) $(TMP) riscv32.lst
	escript binutils.escript riscv64 $(RISCV) $(TMP) riscv64.lst
	escript binutils.escript arm32 $(ARM) $(TMP) arm32.lst
	escript arm64.escript as $(TMP) $(AARCH64) arm64.lst $(SEED)

as-%: | $(TMP)
	escript x86.escript as $* $(TMP) $*.lst $(SEED)

processor: $(X86:%=cpu-%) cpu-arm64 cpu-riscv32 cpu-riscv64

cpu-riscv32 cpu-riscv64: cpu-riscv%: $(TMP)/riscv%_step
	escript riscv.escript riscv$* $(TMP) "$(QEMU_RISCV)riscv$* -cpu rv$*,v=true,vlen=128" riscv$*.cpu $(N) $(SEED)

$(TMP)/riscv32_step $(TMP)/riscv64_step: $(TMP)/riscv%_step: riscv_step.c | $(TMP)
	$(CLANG) $(RV$*) -march=rv$*ima_zifencei $(RVFLAGS) -O2 -c $< -o $@.o
	$(RISCV)ld -m elf$*lriscv -Ttext=0x1000000 $@.o -o $@

cpu-arm64: $(TMP)/arm64_step
	escript arm64.escript cpu $(TMP) "$(QEMU)" arm64.cpu $(N) $(SEED)

$(TMP)/arm64_step: arm64_step.c | $(TMP)
	$(CLANG) $(A64FLAGS) -O2 -Wl,--image-base=0x1000000 $< -o $@

cpu-%: $(TMP)/x86_step
	escript x86.escript cpu $* $(TMP) $*.cpu $(N) $(SEED)

$(TMP)/x86_step: x86_step.c | $(TMP)
	$(CC) -O1 -o $@ $<

programs: $(PROGRAMS) $(FLOATS) prog.out float.out

riscv32-%.bin: prog.c prog.ld | $(TMP)
	$(CLANG) --target=riscv32 -march=rv32ima -mabi=ilp32 -mno-relax -$* $(CFLAGS) -c prog.c -o $(TMP)/riscv32-$*.o
	$(RISCV)ld -m elf32lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/riscv32-$*.o -o $(TMP)/riscv32-$*.elf
	$(RISCV)objcopy -O binary $(TMP)/riscv32-$*.elf $@

riscv64-%.bin: prog.c prog.ld | $(TMP)
	$(CLANG) $(RV64) -march=rv64ima $(RVFLAGS) -$* $(CFLAGS) -c prog.c -o $(TMP)/riscv64-$*.o
	$(RISCV)ld -m elf64lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/riscv64-$*.o -o $(TMP)/riscv64-$*.elf
	$(RISCV)objcopy -O binary $(TMP)/riscv64-$*.elf $@

# with compact instructions, and with vectors
riscv32c-O2.bin riscv64c-O2.bin: riscv%c-O2.bin: prog.c prog.ld | $(TMP)
	$(CLANG) $(RV$*) -march=rv$*imac $(RVFLAGS) -O2 $(CFLAGS) -c prog.c -o $(TMP)/riscv$*c.o
	$(RISCV)ld -m elf$*lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/riscv$*c.o -o $(TMP)/riscv$*c.elf
	$(RISCV)objcopy -O binary $(TMP)/riscv$*c.elf $@

float_riscv32v-O3.bin float_riscv64v-O3.bin: float_riscv%v-O3.bin: float.c prog.ld | $(TMP)
	$(CLANG) $(RV$*)d -march=rv$*imafdcv $(RVFLAGS) -O3 $(FLOATFLAGS) -c float.c -o $(TMP)/float_riscv$*v.o
	$(RISCV)ld -m elf$*lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/float_riscv$*v.o -o $(TMP)/float_riscv$*v.elf
	$(RISCV)objcopy -O binary $(TMP)/float_riscv$*v.elf $@

arm32-%.bin: prog.c prog.ld | $(TMP)
	$(ARM)gcc -march=armv5te -marm -$* $(CFLAGS) -nostdlib -Wl,--no-warn-rwx-segments,-T,prog.ld prog.c -lgcc -o $(TMP)/arm32-$*.elf
	$(ARM)objcopy -O binary $(TMP)/arm32-$*.elf $@

x86_32-%.bin: prog.c prog.ld | $(TMP)
	gcc -m32 -$* $(CFLAGS) $(X86FLAGS),-T,prog.ld prog.c -o $(TMP)/x86_32-$*.elf `gcc -m32 -print-libgcc-file-name`
	objcopy -O binary $(TMP)/x86_32-$*.elf $@

x86_64-%.bin: prog.c prog.ld | $(TMP)
	gcc -m64 -$* $(CFLAGS) $(X86FLAGS),-T,prog.ld prog.c -o $(TMP)/x86_64-$*.elf
	objcopy -O binary $(TMP)/x86_64-$*.elf $@

arm64-%.bin: prog.c prog.ld | $(TMP)
	$(CLANG) $(A64FLAGS) -march=armv8-a+nofp+nosimd -fwrapv -$* -Wl,-T,prog.ld prog.c -o $(TMP)/arm64-$*.elf
	$(LLVM_OBJCOPY) -O binary $(TMP)/arm64-$*.elf $@

# With the usual instructions for floating point. a*b+c must not be one
# instruction, it is not on the PC. The 32-bit x86 returns numbers in the x87,
# that is not in the description, if nothing else is said
FLOATFLAGS=$(CFLAGS) -ffp-contract=off -fno-math-errno
float_x86_32-%.bin: float.c prog.ld | $(TMP)
	gcc -m32 -msse2 -mfpmath=sse -mno-fp-ret-in-387 -$* $(FLOATFLAGS) $(filter-out -mgeneral-regs-only,$(X86FLAGS)),-T,prog.ld float.c -o $(TMP)/float_x86_32-$*.elf `gcc -m32 -print-libgcc-file-name`
	objcopy -O binary $(TMP)/float_x86_32-$*.elf $@

float_x86_64-%.bin: float.c prog.ld | $(TMP)
	gcc -m64 -$* $(FLOATFLAGS) $(filter-out -mgeneral-regs-only,$(X86FLAGS)),-T,prog.ld float.c -o $(TMP)/float_x86_64-$*.elf
	objcopy -O binary $(TMP)/float_x86_64-$*.elf $@

float_arm64-%.bin: float.c prog.ld | $(TMP)
	$(CLANG) $(A64FLAGS) -$* $(FLOATFLAGS) -Wl,-T,prog.ld float.c -o $(TMP)/float_arm64-$*.elf
	$(LLVM_OBJCOPY) -O binary $(TMP)/float_arm64-$*.elf $@

float_riscv32-%.bin: float.c prog.ld | $(TMP)
	$(CLANG) $(RV32)d -march=rv32imafd $(RVFLAGS) -$* $(FLOATFLAGS) -c float.c -o $(TMP)/float_riscv32-$*.o
	$(RISCV)ld -m elf32lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/float_riscv32-$*.o -o $(TMP)/float_riscv32-$*.elf
	$(RISCV)objcopy -O binary $(TMP)/float_riscv32-$*.elf $@

float_riscv64-%.bin: float.c prog.ld | $(TMP)
	$(CLANG) $(RV64)d -march=rv64imafd $(RVFLAGS) -$* $(FLOATFLAGS) -c float.c -o $(TMP)/float_riscv64-$*.o
	$(RISCV)ld -m elf64lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/float_riscv64-$*.o -o $(TMP)/float_riscv64-$*.elf
	$(RISCV)objcopy -O binary $(TMP)/float_riscv64-$*.elf $@

float.out: float.c | $(TMP)
	$(CC) -DNATIVE -O1 $(FLOATFLAGS) float.c -o $(TMP)/float
	$(TMP)/float > $@

# what it prints on a PC
prog.out: prog.c | $(TMP)
	$(CC) -DNATIVE -O1 -fwrapv prog.c -o $(TMP)/prog
	$(TMP)/prog > $@

$(TMP):
	mkdir -p $@
