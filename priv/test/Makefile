# Makes the files for isa_cpu_tests again. Only needed when a description or
# prog.c is changed, the tests use the files that are here.
#
#   make lists       *.lst, compared with the GNU assembler
#   make processor   *.cpu, x86 compared with the processor in this computer,
#                    on Linux
#   make programs    *.bin and prog.out from prog.c
#
# Build ../../src first. Tools that are not in the path:
#   make ARM=/opt/arm/bin/arm-none-eabi- lists

ARM=arm-none-eabi-
RISCV=riscv64-linux-gnu-
CLANG=clang
TMP=/tmp/isa_test
X86=x86_16 x86_32 x86_64
# instructions of each kind to try, 2 of them are saved, and where to start
N=40
SEED=1

CFLAGS=-fwrapv -ffreestanding -fno-builtin
X86FLAGS=-mgeneral-regs-only -fno-pic -no-pie -fno-stack-protector \
	-fno-asynchronous-unwind-tables -nostdlib \
	-Wl,--no-warn-rwx-segments,--build-id=none
PROGRAMS=riscv32-O0.bin riscv32-O2.bin arm32-O0.bin arm32-O2.bin \
	x86_32-O0.bin x86_32-O2.bin x86_64-O0.bin x86_64-O2.bin

.PHONY: all lists programs processor

all: lists programs processor

lists: $(X86:%=as-%) | $(TMP)
	escript binutils.escript riscv32 $(RISCV) $(TMP) riscv32.lst
	escript binutils.escript arm32 $(ARM) $(TMP) arm32.lst

as-%: | $(TMP)
	escript x86.escript as $* $(TMP) $*.lst $(SEED)

processor: $(X86:%=cpu-%)

cpu-%: $(TMP)/x86_step
	escript x86.escript cpu $* $(TMP) $*.cpu $(N) $(SEED)

$(TMP)/x86_step: x86_step.c | $(TMP)
	$(CC) -O1 -o $@ $<

programs: $(PROGRAMS) prog.out

riscv32-%.bin: prog.c prog.ld | $(TMP)
	$(CLANG) --target=riscv32 -march=rv32ima -mabi=ilp32 -mno-relax -$* $(CFLAGS) -c prog.c -o $(TMP)/riscv32-$*.o
	$(RISCV)ld -m elf32lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/riscv32-$*.o -o $(TMP)/riscv32-$*.elf
	$(RISCV)objcopy -O binary $(TMP)/riscv32-$*.elf $@

arm32-%.bin: prog.c prog.ld | $(TMP)
	$(ARM)gcc -march=armv5te -marm -$* $(CFLAGS) -nostdlib -Wl,--no-warn-rwx-segments,-T,prog.ld prog.c -lgcc -o $(TMP)/arm32-$*.elf
	$(ARM)objcopy -O binary $(TMP)/arm32-$*.elf $@

x86_32-%.bin: prog.c prog.ld | $(TMP)
	gcc -m32 -$* $(CFLAGS) $(X86FLAGS),-T,prog.ld prog.c -o $(TMP)/x86_32-$*.elf `gcc -m32 -print-libgcc-file-name`
	objcopy -O binary $(TMP)/x86_32-$*.elf $@

x86_64-%.bin: prog.c prog.ld | $(TMP)
	gcc -m64 -$* $(CFLAGS) $(X86FLAGS),-T,prog.ld prog.c -o $(TMP)/x86_64-$*.elf
	objcopy -O binary $(TMP)/x86_64-$*.elf $@

# what it prints on a PC
prog.out: prog.c | $(TMP)
	$(CC) -DNATIVE -O1 -fwrapv prog.c -o $(TMP)/prog
	$(TMP)/prog > $@

$(TMP):
	mkdir -p $@
