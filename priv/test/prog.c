/* Run by isa_cpu_tests in the simulators for riscv32, arm32 and x86. The words
 * written at 0x80000 are to be what it prints on a PC, prog.out.
 * The Makefile has how it is compiled.
 */
typedef unsigned int u32; typedef unsigned long long u64; typedef long long s64;
typedef unsigned char u8; typedef unsigned short u16; typedef signed char s8; typedef short s16;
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
static u32 seed=12345;
static NI u32 rnd(void){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
static NI u32 crc(const u8*p,int n){u32 c=~0u;while(n--){c^=*p++;for(int i=0;i<8;i++)c=(c>>1)^(c&1?0xEDB88320u:0);}return ~c;}
static NI void qs(int*a,int l,int h){int i=l,j=h,p=a[(l+h)/2];while(i<=j){while(a[i]<p)i++;while(a[j]>p)j--;if(i<=j){int t=a[i];a[i++]=a[j];a[j--]=t;}}if(l<j)qs(a,l,j);if(i<h)qs(a,i,h);}
static NI u64 mul64(u64 a,u64 b){return a*b;}
static NI s64 smul(int a,int b){return (s64)a*b;}
static NI u64 sh(u64 a,int n){return (a<<n)^(a>>(63-n))^(u64)((s64)a>>n);}
static NI u32 cmp(s64 a,s64 b){return (a<b)|(a<=b)<<1|(a==b)<<2|((u64)a<(u64)b)<<3|((int)a<(int)b)<<4|((u32)a<=(u32)b)<<5|((int)a>=(int)b)<<6;}
static NI u32 udiv(u32 n,u32 d,u32*r){u32 q=0,m=0;for(int i=31;i>=0;i--){m=m<<1|(n>>i&1);if(m>=d){m-=d;q|=1u<<i;}}*r=m;return q;}
static NI u32 rot(u32 x,int n){n&=31;return x<<n|x>>((32-n)&31);}
static NI int sw(int x){switch(x){case 0:return 7;case 1:return -9;case 2:return 100;case 3:return 5;case 4:return 1<<20;case 5:return 77;case 6:return -1;default:return x*x;}}
struct S{s8 a;u8 b;s16 c;u16 d;int e;u8 v[7];};
static struct S st[8]; static int arr[40]; static u8 buf[256];
static NI u32 fib(u32 n){return n<2?n:fib(n-1)+fib(n-2);}
int main(void){
  for(int i=0;i<256;i++)buf[i]=rnd()>>(i&15); OUT(crc(buf,256));
  for(int i=0;i<40;i++)arr[i]=(int)rnd(); qs(arr,0,39); for(int i=0;i<40;i+=5)OUT(arr[i]);
  for(int i=0;i<12;i++){u64 a=(u64)rnd()<<32|rnd(),b=(u64)rnd()<<32|rnd();u64 r=mul64(a,b);OUT(r);OUT(r>>32);
    r=smul((int)a,(int)b);OUT(r);OUT(r>>32);r=sh(a,i*5+1);OUT(r);OUT(r>>32);r=a+b;OUT(r>>32);r=a-b;OUT(r>>32);
    OUT(cmp(a,b));OUT(cmp((s64)(int)a,(s64)(int)a));OUT(cmp(a&0xffffffff,b));OUT(rot(a,i*7));OUT(rot(b,(int)a));
    u32 m;OUT(udiv((u32)a,((u32)b>>(i*2))|1,&m));OUT(m);OUT(sw(i-1));}
  for(int i=0;i<8;i++){u32 r=rnd();st[i].a=r;st[i].b=r>>3;st[i].c=r>>7;st[i].d=r>>9;st[i].e=(int)r>>3;for(int k=0;k<7;k++)st[i].v[k]=r>>k*4;}
  struct S x=st[3];st[3]=st[5];st[5]=x;
  for(int i=0;i<8;i++){OUT(st[i].a*st[i].c);OUT(st[i].b-st[i].d);OUT(st[i].e);OUT(st[i].v[i%7]);OUT(st[i].a<st[i].b);OUT(st[i].c>>2);}
  OUT(fib(11)); return 0;}
#ifndef NATIVE
#ifdef __riscv
__asm__(".section .init\n.globl _start\n_start: li sp,0x70000\n call main\n1: j 1b\n");
#elif defined(__x86_64__)
__asm__(".section .init\n.globl _start\n_start: mov $0x70000,%esp\n call main\n1: jmp 1b\n");
#elif defined(__i386__)
__asm__(".section .init\n.globl _start\n_start: mov $0x70000,%esp\n call main\n1: jmp 1b\n");
#else
__asm__(".section .init\n.globl _start\n_start: mov sp,#0x70000\n bl main\n1: b 1b\n");
#endif
#endif
