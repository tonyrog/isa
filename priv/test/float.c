/* Floating point and vectors, as prog.c: the words written at 0x80000 are to be
 * what it prints on a PC, float.out. Compiled with the usual options, so the
 * loops become SSE and NEON. There is no math library: sine, exponential and
 * logarithm are here.
 */
typedef unsigned int u32; typedef unsigned long long u64; typedef long long s64;
typedef unsigned char u8; typedef unsigned short u16; typedef short s16;
#ifdef NATIVE
#include <stdio.h>
#define OUT(x) printf("%08x\n",(u32)(x))
#else
static u32 *outp=(u32*)0x80000;
#define OUT(x) (*outp++=(u32)(x))
void *memcpy(void*d,const void*s,unsigned long n){char*a=d;const char*b=s;while(n--)*a++=*b++;return d;}
void *memset(void*d,int c,unsigned long n){char*a=d;while(n--)*a++=c;return d;}
#endif
#define NI __attribute__((noinline))

static void outd(double x) { union { double d; u64 u; } v = { x }; OUT(v.u); OUT(v.u >> 32); }
static void outf(float x) { union { float f; u32 u; } v = { x }; OUT(v.u); }

static u32 seed = 2463534242u;
static NI u32 rnd(void) { seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5; return seed; }
static NI double unit(void) { return rnd() * (1.0 / 4294967296.0); }

/* series and argument reduction */
#define PI 3.14159265358979323846
static NI double sine(double x)
{
    int k = (int) (x * (1 / PI) + (x < 0 ? -0.5 : 0.5));
    double r = x - k * PI, s = r * r, t = r, sum = r;
    for (int i = 1; i < 12; i++) { t *= -s / ((2 * i) * (2 * i + 1)); sum += t; }
    return k & 1 ? -sum : sum;
}
static NI double expo(double x)
{
    double t = 1, sum = 1;
    int n = 0;
    while (x > 0.5 || x < -0.5) { x *= 0.5; n++; }
    for (int i = 1; i < 16; i++) { t *= x / i; sum += t; }
    while (n--) sum *= sum;
    return sum;
}
static NI double loga(double x)   /* Newton */
{
    double y = 0;
    for (int i = 0; i < 12; i++) y += 2 * (x - expo(y)) / (x + expo(y));
    return y;
}

/* 64-bit integers: gcc uses the x87 for them in 32 bits */
#if defined(__i386__) || defined(__riscv) && __riscv_xlen == 32
static NI u64 to_int(double x) { u32 h = x / 4294967296.0; return (u64) h << 32 | (u32) (x - h * 4294967296.0); }
static NI double from_int(s64 a) { return (int) (a >> 32) * 4294967296.0 + (u32) a; }
#else
static NI u64 to_int(double x) { return (s64) x; }
static NI double from_int(s64 a) { return a; }
#endif

#define N 12
static double ma[N][N], mb[N][N], mc[N][N];
static NI void matmul(void)
{
    for (int i = 0; i < N; i++)
	for (int j = 0; j < N; j++) mc[i][j] = 0;
    for (int i = 0; i < N; i++)
	for (int k = 0; k < N; k++)
	    for (int j = 0; j < N; j++) mc[i][j] += ma[i][k] * mb[k][j];
}

/* Gauss with pivoting */
static NI double solve(double *x)
{
    static double a[N][N + 1];
    double det = 1;
    for (int i = 0; i < N; i++) { for (int j = 0; j < N; j++) a[i][j] = ma[i][j]; a[i][N] = i + 1; }
    for (int c = 0; c < N; c++) {
	int p = c;
	for (int i = c + 1; i < N; i++) if (__builtin_fabs(a[i][c]) > __builtin_fabs(a[p][c])) p = i;
	if (p != c) { det = -det; for (int j = 0; j <= N; j++) { double t = a[c][j]; a[c][j] = a[p][j]; a[p][j] = t; } }
	det *= a[c][c];
	for (int i = c + 1; i < N; i++) {
	    double f = a[i][c] / a[c][c];
	    for (int j = c; j <= N; j++) a[i][j] -= f * a[c][j];
	}
    }
    for (int i = N - 1; i >= 0; i--) {
	double s = a[i][N];
	for (int j = i + 1; j < N; j++) s -= a[i][j] * x[j];
	x[i] = s / a[i][i];
    }
    return det;
}

struct body { double x[3], v[3], m; };
static struct body bodies[5];
static NI double energy(void)
{
    double e = 0;
    for (int i = 0; i < 5; i++) {
	struct body *a = &bodies[i];
	e += 0.5 * a->m * (a->v[0] * a->v[0] + a->v[1] * a->v[1] + a->v[2] * a->v[2]);
	for (int j = i + 1; j < 5; j++) {
	    double d = 0;
	    for (int k = 0; k < 3; k++) d += (a->x[k] - bodies[j].x[k]) * (a->x[k] - bodies[j].x[k]);
	    e -= a->m * bodies[j].m / __builtin_sqrt(d);
	}
    }
    return e;
}
static NI void advance(double dt)
{
    for (int i = 0; i < 5; i++)
	for (int j = i + 1; j < 5; j++) {
	    double d[3], s = 0;
	    for (int k = 0; k < 3; k++) { d[k] = bodies[i].x[k] - bodies[j].x[k]; s += d[k] * d[k]; }
	    double m = dt / (s * __builtin_sqrt(s));
	    for (int k = 0; k < 3; k++) { bodies[i].v[k] -= d[k] * bodies[j].m * m; bodies[j].v[k] += d[k] * bodies[i].m * m; }
	}
    for (int i = 0; i < 5; i++) for (int k = 0; k < 3; k++) bodies[i].x[k] += dt * bodies[i].v[k];
}

/* radix 2, in place, single precision */
#define F 64
static float re[F], im[F];
static NI void fft(void)
{
    for (int i = 1, j = 0; i < F; i++) {
	int b = F >> 1;
	for (; j & b; b >>= 1) j ^= b;
	j ^= b;
	if (i < j) { float t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; }
    }
    for (int len = 2; len <= F; len <<= 1)
	for (int k = 0; k < len / 2; k++) {
	    float c = sine(PI / 2 + 2 * PI * k / len), s = -sine(2 * PI * k / len);
	    for (int i = k; i < F; i += len) {
		int j = i + len / 2;
		float x = re[j] * c - im[j] * s, y = re[j] * s + im[j] * c;
		re[j] = re[i] - x; im[j] = im[i] - y; re[i] += x; im[i] += y;
	    }
	}
}

static NI int mandel(float cr, float ci)
{
    float x = 0, y = 0;
    int n = 0;
    while (n < 60 && x * x + y * y < 4) { float t = x * x - y * y + cr; y = 2 * x * y + ci; x = t; n++; }
    return n;
}

static NI void sort(float *a, int n)
{
    for (int i = 1; i < n; i++) { float t = a[i]; int j = i; while (j > 0 && a[j - 1] > t) { a[j] = a[j - 1]; j--; } a[j] = t; }
}

/* sound and pictures: integers in vectors */
static s16 snd[128], filt[128]; static u8 pix[192], gray[64], big[128]; static int hist[16];
static NI void fir(void)
{
    for (int i = 0; i < 120; i++) {
	int s = 0;
	for (int k = 0; k < 8; k++) s += snd[i + k] * (k < 4 ? k + 1 : 8 - k);
	s >>= 4;
	filt[i] = s > 32767 ? 32767 : s < -32768 ? -32768 : s;
    }
}
static NI void to_gray(void) { for (int i = 0; i < 64; i++) gray[i] = (pix[3 * i] * 77 + pix[3 * i + 1] * 150 + pix[3 * i + 2] * 29) >> 8; }
static NI u32 sad(const u8 *a, const u8 *b, int n) { u32 s = 0; for (int i = 0; i < n; i++) s += a[i] > b[i] ? a[i] - b[i] : b[i] - a[i]; return s; }
static NI void blend(u8 *d, const u8 *a, const u8 *b, int n) { for (int i = 0; i < n; i++) d[i] = (a[i] + b[i] + 1) >> 1; }
static NI int highest(const int *a, int n) { int m = a[0]; for (int i = 1; i < n; i++) if (a[i] > m) m = a[i]; return m; }
static int ints[100];

static NI float dot(const float *a, const float *b, int n) { float s = 0; for (int i = 0; i < n; i++) s += a[i] * b[i]; return s; }
static NI void scale(float *a, float k, int n) { for (int i = 0; i < n; i++) a[i] = a[i] * k + 1.5f; }
static NI void widen(double *d, const float *a, int n) { for (int i = 0; i < n; i++) d[i] = (double) a[i] / 3; }
static NI void truncate(int *d, const float *a, int n) { for (int i = 0; i < n; i++) d[i] = (int) a[i]; }
static NI void back(float *d, const int *a, int n) { for (int i = 0; i < n; i++) d[i] = a[i]; }

int main(void)
{
    double x[N], w[32]; float v[64], u[64];
    for (int i = 0; i < 10; i++) { double t = unit() * 20 - 10; outd(sine(t)); outd(expo(t)); outd(loga(t * t + 0.1)); }
    for (int i = 0; i < N; i++) for (int j = 0; j < N; j++) { ma[i][j] = unit() - 0.5; mb[i][j] = unit(); }
    matmul();
    for (int i = 0; i < N; i++) outd(mc[i][(i * 5) % N]);
    outd(solve(x));
    for (int i = 0; i < N; i++) outd(x[i]);
    for (int i = 0; i < 5; i++) { for (int k = 0; k < 3; k++) { bodies[i].x[k] = unit() * 10 - 5; bodies[i].v[k] = unit() - 0.5; } bodies[i].m = i ? unit() : 40; }
    outd(energy());
    for (int i = 0; i < 40; i++) advance(0.01);
    outd(energy());
    for (int k = 0; k < 3; k++) outd(bodies[1].x[k]);
    for (int i = 0; i < F; i++) { re[i] = sine(i * 0.7) + 0.5 * sine(i * 2.1); im[i] = 0; }
    fft();
    for (int i = 0; i < F; i += 5) { outf(re[i]); outf(im[i]); }
    for (int i = 0; i < 12; i++) { u32 row = 0; for (int j = 0; j < 8; j++) row = row * 7 + mandel(j * 0.4f - 2.2f, i * 0.2f - 1.1f); OUT(row); }
    for (int i = 0; i < 64; i++) { v[i] = (float) unit() * 200 - 100; u[i] = (int) (rnd() >> 20) - 2048; }
    outf(dot(v, u, 64)); scale(v, 1.25f, 64); sort(v, 64);
    for (int i = 0; i < 64; i += 7) outf(v[i]);
    widen(w, v, 32); for (int i = 0; i < 32; i += 6) outd(w[i]);
    truncate(ints, v, 64); for (int i = 0; i < 64; i += 9) OUT(ints[i]);
    for (int i = 0; i < 100; i++) ints[i] = rnd();
    OUT(highest(ints, 100)); back(v, ints, 64); for (int i = 0; i < 64; i += 11) outf(v[i]);
    for (int i = 0; i < 128; i++) snd[i] = rnd();
    fir(); for (int i = 0; i < 120; i += 9) OUT(filt[i]);
    for (int i = 0; i < 192; i++) pix[i] = rnd() >> 7;
    to_gray(); for (int i = 0; i < 64; i++) hist[gray[i] >> 4]++;
    for (int i = 0; i < 16; i++) OUT(hist[i]);
    OUT(sad(pix, pix + 50, 100)); blend(big, pix, pix + 60, 128); for (int i = 0; i < 128; i += 13) OUT(big[i]);
    u64 h = 0; for (int i = 0; i < 128; i++) h = h * 31 + big[i]; OUT(h); OUT(h >> 32);
    OUT(to_int(expo(30) * 3)); OUT(to_int(expo(20))); outd(from_int(h >> 3)); outf(from_int(h >> 1));
    return 0;
}
#ifndef NATIVE
#ifdef __riscv
__asm__(".section .init\n.globl _start\n_start: li sp,0x70000\n call main\n1: j 1b\n");
#elif defined(__aarch64__)
__asm__(".section .init\n.globl _start\n_start: mov sp,#0x70000\n bl main\n1: b 1b\n");
#else
__asm__(".section .init\n.globl _start\n_start: mov $0x70000,%esp\n call main\n1: jmp 1b\n");
#endif
#endif
