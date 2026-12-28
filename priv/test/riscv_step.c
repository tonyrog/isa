/* Runs single RISC-V instructions, on a processor or in qemu-riscv64 and
 * qemu-riscv32, for comparison with the simulator. Linux, but without a C
 * library. As arm64_step.c:
 *
 *   qemu-riscv64 riscv64_step < tests > results
 *
 * A test:   x1..x31 | fcsr | f0..f31 | v0..v31 | vl | vtype | vstart | vcsr |
 *           the instruction                               (64-bit words)
 * A result: signal | x1..x31 | fcsr | f0..f31 | v0..v31 | vl | vtype |
 *           vstart | vcsr | pc |
 *           number of changed bytes | address, value ..
 *
 * The instruction is at START and all other code around it is c.ebreak, so
 * there is a signal after it, also when it is a branch.
 */
typedef unsigned long word; typedef unsigned long long u64;
typedef unsigned int u32; typedef unsigned char u8;

#define CODE   0x20000UL
#define START  0x28000UL
#define ARENA  0x30000UL
#define SIZE   0x30000UL
#define EBREAK 0x90029002u               /* c.ebreak, twice */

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
/* The vector registers, with 128 bits each. They are after the f registers in
 * the ucontext, or not there at all in an old qemu. Then they are what they
 * were in the instruction, and stay as they are here after the signal */
#define UC_EXT  (UC_F + 520)               /* magic, size, state */
struct vstate { word vstart, vl, vtype, vcsr, vlenb; u64 *data; };
static struct vstate vs;
static u64 vdata[64] __attribute__((aligned(16)));

#define V ".option push\n .option arch,+v\n"
static struct vstate *vectors(u8 *uc)
{
    if (*(u32*)(uc + UC_EXT) == 0x53465457)
	return (struct vstate*)(((word)uc + UC_EXT + 8 + 15) & ~15UL);
    __asm__ volatile(V "csrr %0,vstart\n csrr %1,vl\n csrr %2,vtype\n"
		     " csrr %3,vcsr\n csrw vstart,x0\n .option pop"
		     : "=&r"(vs.vstart), "=&r"(vs.vl), "=&r"(vs.vtype),
		       "=&r"(vs.vcsr));
    __asm__ volatile(V "vs8r.v v0,(%0)\n vs8r.v v8,(%1)\n vs8r.v v16,(%2)\n"
		     " vs8r.v v24,(%3)\n .option pop" : :
		     "r"(vdata), "r"(vdata+16), "r"(vdata+32), "r"(vdata+48) : "memory");
    vs.data = vdata;
    return &vs;
}

static void set_vectors(struct vstate *v)
{
    if (v != &vs) return;
    __asm__ volatile(V "vl8re8.v v0,(%0)\n vl8re8.v v8,(%1)\n vl8re8.v v16,(%2)\n"
		     " vl8re8.v v24,(%3)\n .option pop" : :
		     "r"(vdata), "r"(vdata+16), "r"(vdata+32), "r"(vdata+48) : "memory");
    __asm__ volatile(V "vsetvl x0,%0,%1\n csrw vcsr,%2\n csrw vstart,%3\n .option pop"
		     : : "r"(vs.vl), "r"(vs.vtype), "r"(vs.vcsr), "r"(vs.vstart));
}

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
    struct vstate *v = vectors(uc);
    if (started) {
	word n = 0;
	put(sig);
	for (int i = 1; i < 32; i++) put(x[i]);
	put(*(u32*)(uc + UC_FCSR));
	for (int i = 0; i < 32; i++) put(f[i]);
	for (int i = 0; i < 64; i++) put(v->data[i]);
	put(v->vl); put(v->vtype); put(v->vstart); put(v->vcsr);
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
    for (int i = 0; i < 64; i++) v->data[i] = get();
    v->vl = get(); v->vtype = get(); v->vstart = get(); v->vcsr = get();
    /* qemu does not take vstart from the ucontext: csrwi vstart,n before it */
    *(volatile u32*)(START-4) = v->vstart ? 0x00805073u | v->vstart << 15 : EBREAK;
    *(volatile u32*)START = get();
    __asm__ volatile("fence.i");
    x[0] = v->vstart ? START-4 : START;
    v->vstart = 0;
    set_vectors(v);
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
