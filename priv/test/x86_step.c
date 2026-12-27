/* Runs single instructions on the processor in this computer, for comparison
 * with the simulators for x86_16, x86_32 and x86_64.
 *
 *   x86_step < tests > results
 *
 * A test:   bits | 17 registers and flags: rax rcx rdx rbx rsp rbp rsi rdi
 *           r8..r15 rflags | xmm0..xmm15, two words each, the low first |
 *           length | code bytes                            (64-bit words)
 * A result: signal | the registers | rflags | rip | xmm0..xmm15 |
 *           number of changed bytes | address, value ..
 *
 * The trap flag is set, so there is a signal after each instruction. The next
 * test is started by the return from the signal handler.
 *
 * Code is at CODE. The memory in ARENA is as fill() before each test. In 16 bits
 * the segments are at CODE (cs), and ARENA + 0, 64k, 128k (ds, es, ss).
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <ucontext.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <asm/ldt.h>

#define CODE  0x20000UL
#define ARENA 0x30000UL
#define SIZE  0x30000UL

typedef unsigned long u64;
static const int regno[16] = { REG_RAX, REG_RCX, REG_RDX, REG_RBX, REG_RSP,
    REG_RBP, REG_RSI, REG_RDI, REG_R8, REG_R9, REG_R10, REG_R11, REG_R12,
    REG_R13, REG_R14, REG_R15 };
static unsigned char image[SIZE], altstack[1 << 16];
static int started;
static u64 eflags;

static void segment(int n, u64 base, int code)
{
    struct user_desc d;
    memset(&d, 0, sizeof(d));
    d.entry_number = n;
    d.base_addr = base;
    d.limit = 0xFFFF;
    d.contents = code ? MODIFY_LDT_CONTENTS_CODE : MODIFY_LDT_CONTENTS_DATA;
    d.useable = 1;
    if (syscall(SYS_modify_ldt, 0x11, &d, sizeof(d)) != 0) {
	perror("modify_ldt");
	exit(1);
    }
}
#define SEL(n) (((n) << 3) | 7)

static u64 get(void)
{
    u64 v;
    if (fread(&v, 8, 1, stdin) != 1) {
	fflush(stdout);
	_exit(0);
    }
    return v;
}

static void put(u64 v) { fwrite(&v, 8, 1, stdout); }

static void handler(int sig, siginfo_t *info, void *ctx)
{
    ucontext_t *uc = ctx;
    greg_t *g = uc->uc_mcontext.gregs;
    u64 *xmm = (u64 *) uc->uc_mcontext.fpregs->_xmm;
    static unsigned short ds, es;
    unsigned char *arena = (unsigned char *) ARENA;
    u64 bits, len, i, n = 0;
    unsigned short sel;

    (void) info;
    if (started) {
	put(sig);
	for (i = 0; i < 16; i++) put(g[regno[i]]);
	put(g[REG_EFL]);
	put(g[REG_RIP]);
	for (i = 0; i < 32; i++) put(xmm[i]);
	for (i = 0; i < SIZE; i++) n += arena[i] != image[i];
	put(n);
	for (i = 0; i < SIZE; i++)
	    if (arena[i] != image[i]) {
		put(ARENA + i);
		put(arena[i]);
		arena[i] = image[i];
	    }
    } else {
	eflags = g[REG_EFL] & ~0xCD5UL;
	__asm__("mov %%ds,%0; mov %%es,%1" : "=r"(ds), "=r"(es));
    }
    started = 1;
    bits = get();
    for (i = 0; i < 16; i++) g[regno[i]] = get();
    g[REG_EFL] = eflags | (get() & 0xCD5) | 0x100;
    for (i = 0; i < 32; i++) xmm[i] = get();
    uc->uc_mcontext.fpregs->mxcsr = 0x1F80;
    /* the xmm registers are in use: XSTATE_BV after the first 512 bytes, when
     * the magic number says that it is there */
    if (*(unsigned *) ((char *) uc->uc_mcontext.fpregs + 464) == 0x46505853)
	*(u64 *) ((char *) uc->uc_mcontext.fpregs + 512) |= 3;
    len = get();
    memset((void *) CODE, 0xCC, 32);
    for (i = 0; i < len; i++) ((unsigned char *) CODE)[i] = get();
    g[REG_RIP] = bits == 16 ? 0 : CODE;
    /* cs gs fs ss */
    g[REG_CSGSFS] &= 0x0000FFFFFFFF0000UL;
    g[REG_CSGSFS] |= bits == 16 ? SEL(0) | (u64) SEL(3) << 48 :
	bits == 32 ? 0x23 | 0x2BUL << 48 : 0x33 | 0x2BUL << 48;
    sel = bits == 16 ? SEL(1) : bits == 32 ? 0x2B : 0;
    __asm__("mov %0,%%ds" : : "r"(sel));
    sel = bits == 16 ? SEL(2) : bits == 32 ? 0x2B : 0;
    __asm__("mov %0,%%es" : : "r"(sel));
}

int main(void)
{
    struct sigaction sa;
    stack_t ss = { .ss_sp = altstack, .ss_size = sizeof(altstack) };
    static const int sigs[] = { SIGTRAP, SIGSEGV, SIGBUS, SIGILL, SIGFPE };
    u64 i;

    if (mmap((void *) CODE, ARENA + SIZE - CODE,
	     PROT_READ | PROT_WRITE | PROT_EXEC,
	     MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0) == MAP_FAILED) {
	perror("mmap");
	return 1;
    }
    for (i = 0; i < SIZE; i++)
	image[i] = ((ARENA + i) * 167 + ((ARENA + i) >> 8) * 59) ^ ((ARENA + i) >> 3);
    memcpy((void *) ARENA, image, SIZE);
    segment(0, CODE, 1);
    segment(1, ARENA, 0);
    segment(2, ARENA + 0x10000, 0);
    segment(3, ARENA + 0x20000, 0);
    sigaltstack(&ss, NULL);
    memset(&sa, 0, sizeof(sa));
    sa.sa_sigaction = handler;
    sa.sa_flags = SA_SIGINFO | SA_ONSTACK | SA_NODEFER;
    for (i = 0; i < sizeof(sigs) / sizeof(sigs[0]); i++)
	sigaction(sigs[i], &sa, NULL);
    raise(SIGTRAP);
    return 0;
}
