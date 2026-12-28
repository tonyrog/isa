/* Runs single RISC-V instructions, on a processor or in qemu-riscv64 and
 * qemu-riscv32, for comparison with the simulator. Linux, but without a C
 * library. As arm64_step.c:
 *
 *   qemu-riscv64 riscv64_step < tests > results
 *
 * A test:   x1..x31 | fcsr | f0..f31 | the instruction     (64-bit words)
 * A result: signal | x1..x31 | fcsr | f0..f31 | pc |
 *           number of changed bytes | address, value ..
 *
 * The instruction is at START and all other words around it are ebreak, so
 * there is a signal after it, also when it is a branch.
 */
typedef unsigned long word; typedef unsigned long long u64;
typedef unsigned int u32; typedef unsigned char u8;

#define CODE   0x20000UL
#define START  0x28000UL
#define ARENA  0x30000UL
#define SIZE   0x30000UL
#define EBREAK 0x00100073u

/* offsets in the ucontext from Linux: pc and x1.., then f0.. and fcsr */
#if __riscv_xlen == 64
#define UC_X  176
#else
#define UC_X  160
#endif
#define UC_F    (UC_X + 32*sizeof(word))
#define UC_FCSR (UC_F + 32*8)

static u8 image[SIZE] __attribute__((aligned(8)));
static u8 altstack[1 << 16] __attribute__((aligned(16)));
static u64 in[1 << 16], out[1 << 17];
static word have, next, used;
static int started;

static long sys(long n, long a, long b, long c, long d, long e, long f)
{
    register long a7 __asm__("a7") = n, a0 __asm__("a0") = a,
	a1 __asm__("a1") = b, a2 __asm__("a2") = c, a3 __asm__("a3") = d,
	a4 __asm__("a4") = e, a5 __asm__("a5") = f;
    __asm__ volatile("ecall" : "+r"(a0) : "r"(a7), "r"(a1), "r"(a2), "r"(a3),
		     "r"(a4), "r"(a5) : "memory");
    return a0;
}

static void flush(void)
{
    u8 *p = (u8*)out;
    word n = used*8;
    while (n > 0) {
	long k = sys(64, 1, (long)p, n, 0, 0, 0);
	if (k <= 0) sys(94, 1, 0, 0, 0, 0, 0);
	p += k; n -= k;
    }
    used = 0;
}

static void put(u64 v)
{
    if (used == sizeof(out)/8) flush();
    out[used++] = v;
}

static u64 get(void)
{
    if (next == have) {
	word n = 0;
	long k;
	while (n < sizeof(in) &&
	       (k = sys(63, 0, (long)in + n, sizeof(in) - n, 0, 0, 0)) > 0)
	    n += k;
	have = n/8; next = 0;
	if (have == 0) { flush(); sys(94, 0, 0, 0, 0, 0, 0); }
    }
    return in[next++];
}

static u8 fill(word a) { return (a*167 + (a >> 8)*59) ^ (a >> 3); }

static void handler(int sig, void *info, u8 *uc)
{
    u8 *mem = (u8*)ARENA;
    word *x = (word*)(uc + UC_X);              /* x[0] is pc */
    u64 *f = (u64*)(uc + UC_F);
    if (started) {
	word n = 0;
	put(sig);
	for (int i = 1; i < 32; i++) put(x[i]);
	put(*(u32*)(uc + UC_FCSR));
	for (int i = 0; i < 32; i++) put(f[i]);
	put(x[0]);
	/* compared a word at a time */
	word *m = (word*)mem, *im = (word*)image, W = sizeof(word),
	    first = SIZE/W, last = 0;
	for (word i = 0; i < SIZE/W; i++)
	    if (m[i] != im[i]) { if (first == SIZE/W) first = i; last = i + 1; }
	for (word i = first*W; i < last*W; i++) n += mem[i] != image[i];
	put(n);
	for (word i = first*W; i < last*W; i++)
	    if (mem[i] != image[i]) {
		put(ARENA + i); put(mem[i]);
		mem[i] = image[i];
	    }
    }
    started = 1;
    for (int i = 1; i < 32; i++) x[i] = get();
    *(u32*)(uc + UC_FCSR) = get();
    for (int i = 0; i < 32; i++) f[i] = get();
    *(volatile u32*)START = get();
    __asm__ volatile("fence.i");
    x[0] = START;
}

void start(void)
{
    struct { void *handler; word flags; u64 mask; } sa =
	{ handler, 0x08000004, 0 };                /* siginfo, altstack */
    struct { void *sp; int flags; word size; } ss = { altstack, 0, sizeof(altstack) };
    static const u8 sigs[] = { 4, 5, 7, 8, 11 };

    if (sys(222, CODE, ARENA + SIZE - CODE, 7, 0x32, -1, 0) != (long)CODE)
	sys(94, 2, 0, 0, 0, 0, 0);
    sys(226, ARENA, SIZE, 3, 0, 0, 0);         /* no code there */
    for (u32 *p = (u32*)CODE; p < (u32*)ARENA; p++) *p = EBREAK;
    for (word i = 0; i < SIZE; i++)
	image[i] = ((u8*)ARENA)[i] = fill(ARENA + i);
    sys(132, (long)&ss, 0, 0, 0, 0, 0);
    for (int i = 0; i < 5; i++)
	sys(134, sigs[i], (long)&sa, 0, 8, 0, 0);
    __asm__ volatile("ebreak");
}
__asm__(".globl _start\n_start: call start\n");
