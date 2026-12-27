# Makes the files for isa_cpu_tests again. Only needed when a description or
# prog.c is changed, the tests use the files that are here.
#
#   make lists       riscv32.lst arm32.lst, compared with the GNU assembler
#   make programs    *.bin and prog.out from prog.c
#
# Build ../../src first. Tools that are not in the path:
#   make ARM=/opt/arm/bin/arm-none-eabi- lists

ARM=arm-none-eabi-
RISCV=riscv64-linux-gnu-
CLANG=clang
TMP=/tmp/isa_test

CFLAGS=-fwrapv -ffreestanding -fno-builtin
PROGRAMS=riscv32-O0.bin riscv32-O2.bin arm32-O0.bin arm32-O2.bin

.PHONY: all lists programs

all: lists programs

lists:
	escript binutils.escript riscv32 $(RISCV) $(TMP) riscv32.lst
	escript binutils.escript arm32 $(ARM) $(TMP) arm32.lst

programs: $(PROGRAMS) prog.out

riscv32-%.bin: prog.c prog.ld | $(TMP)
	$(CLANG) --target=riscv32 -march=rv32ima -mabi=ilp32 -mno-relax -$* $(CFLAGS) -c prog.c -o $(TMP)/riscv32-$*.o
	$(RISCV)ld -m elf32lriscv --no-warn-rwx-segments -T prog.ld $(TMP)/riscv32-$*.o -o $(TMP)/riscv32-$*.elf
	$(RISCV)objcopy -O binary $(TMP)/riscv32-$*.elf $@

arm32-%.bin: prog.c prog.ld | $(TMP)
	$(ARM)gcc -march=armv5te -marm -$* $(CFLAGS) -nostdlib -Wl,--no-warn-rwx-segments,-T,prog.ld prog.c -lgcc -o $(TMP)/arm32-$*.elf
	$(ARM)objcopy -O binary $(TMP)/arm32-$*.elf $@

# what it prints on a PC
prog.out: prog.c | $(TMP)
	$(CC) -DNATIVE -O1 -fwrapv prog.c -o $(TMP)/prog
	$(TMP)/prog > $@

$(TMP):
	mkdir -p $@
