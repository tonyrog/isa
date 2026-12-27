/* Runs single arm64 instructions, on a processor or in qemu-aarch64, for
 * comparison with the simulator. Linux, but without a C library.
 *
 *   qemu-aarch64 -cpu cortex-a57 arm64_step < tests > results
 *
 * A test:   x0..x30 sp nzcv | v0..v31, two words each, the low first | the
 *           instruction                                     (64-bit words)
 * A result: signal | x0..x30 sp nzcv | v0..v31 | pc | fpsr |
 *           number of changed bytes | address, value ..
 *
 * The instruction is at START and all other words around it are brk, so there
 * is a signal after it, also when it is a branch. The next test is started by
 * the return from the signal handler. The memory in ARENA is as fill() before
 * each test.
 */
typedef unsigned long u64; typedef unsigned int u32; typedef unsigned char u8;

#define CODE  0x20000UL
#define START 0x28000UL
#define ARENA 0x30000UL
#define SIZE  0x30000UL
#define BRK   0xD4200000u

/* offsets in the ucontext from Linux */
#define UC_X   (176+8)
#define UC_SP  (176+256)
#define UC_PC  (176+264)
#define UC_PS  (176+272)
#define UC_FP  (176+288)     /* magic, size, fpsr, fpcr, v0.. */

static u8 image[SIZE] __attribute__((aligned(8))), altstack[1 << 16];
static u64 in[1 << 16], out[1 << 17];
static u64 have, next, used;
static int started;

static long sys(long n, long a, long b, long c, long d, long e, long f)
{
    register long x8 __asm__("x8") = n, x0 __asm__("x0") = a,
	x1 __asm__("x1") = b, x2 __asm__("x2") = c, x3 __asm__("x3") = d,
	x4 __asm__("x4") = e, x5 __asm__("x5") = f;
    __asm__ volatile("svc 0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2), "r"(x3),
		     "r"(x4), "r"(x5) : "memory");
    return x0;
}

static void flush(void)
{
    u8 *p = (u8*)out;
    u64 n = used*8;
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
	u64 n = 0;
	long k;
	while (n < sizeof(in) &&
	       (k = sys(63, 0, (long)in + n, sizeof(in) - n, 0, 0, 0)) > 0)
	    n += k;
	have = n/8; next = 0;
	if (have == 0) { flush(); sys(94, 0, 0, 0, 0, 0, 0); }
    }
    return in[next++];
}

static u8 fill(u64 a) { return (a*167 + (a >> 8)*59) ^ (a >> 3); }

static void handler(int sig, void *info, u8 *uc)
{
    u8 *mem = (u8*)ARENA;
    u64 *x = (u64*)(uc + UC_X), *v = (u64*)(uc + UC_FP + 16);
    u32 word;
    if (started) {
	u64 n = 0;
	put(sig);
	for (int i = 0; i < 31; i++) put(x[i]);
	put(*(u64*)(uc + UC_SP));
	put(*(u64*)(uc + UC_PS) & 0xF0000000);
	for (int i = 0; i < 64; i++) put(v[i]);
	put(*(u64*)(uc + UC_PC));
	put(*(u32*)(uc + UC_FP + 8));
	/* compared 8 bytes at a time */
	u64 *m = (u64*)mem, *im = (u64*)image, first = SIZE/8, last = 0;
	for (u64 i = 0; i < SIZE/8; i++)
	    if (m[i] != im[i]) { if (first == SIZE/8) first = i; last = i + 1; }
	for (u64 i = first*8; i < last*8; i++) n += mem[i] != image[i];
	put(n);
	for (u64 i = first*8; i < last*8; i++)
	    if (mem[i] != image[i]) {
		put(ARENA + i); put(mem[i]);
		mem[i] = image[i];
	    }
    }
    started = 1;
    for (int i = 0; i < 31; i++) x[i] = get();
    *(u64*)(uc + UC_SP) = get();
    *(u64*)(uc + UC_PS) = get();
    for (int i = 0; i < 64; i++) v[i] = get();
    *(u32*)(uc + UC_FP + 8) = 0;
    *(u32*)(uc + UC_FP + 12) = 0;
    word = get();
    *(volatile u32*)START = word;
    __asm__ volatile("dc cvau,%0\n dsb ish\n ic ivau,%0\n dsb ish\n isb"
		     : : "r"(START));
    *(u64*)(uc + UC_PC) = START;
}

void restorer(void);
__asm__("restorer: mov x8,#139\n svc 0\n");

void start(void)
{
    struct { void *handler; u64 flags; void *restorer; u64 mask; } sa =
	{ handler, 0x0C000004, restorer, 0 };      /* siginfo, altstack */
    struct { void *sp; int flags; u64 size; } ss = { altstack, 0, sizeof(altstack) };
    static const u8 sigs[] = { 4, 5, 7, 8, 11 };

    if (sys(222, CODE, ARENA + SIZE - CODE, 7, 0x32, -1, 0) != (long)CODE)
	sys(94, 2, 0, 0, 0, 0, 0);
    sys(226, ARENA, SIZE, 3, 0, 0, 0);         /* no code there */
    for (u32 *p = (u32*)CODE; p < (u32*)ARENA; p++) *p = BRK;
    for (u64 i = 0; i < SIZE; i++)
	image[i] = ((u8*)ARENA)[i] = fill(ARENA + i);
    sys(132, (long)&ss, 0, 0, 0, 0, 0);
    for (int i = 0; i < 5; i++)
	sys(134, sigs[i], (long)&sa, 0, 8, 0, 0);
    __asm__ volatile("brk 0");
}
__asm__(".globl _start\n_start: bl start\n");
