/* Linux only: the C++ library that is linked in was made for a newer glibc. These three functions come from here, so that a Linux from 2022 is enough */
#if defined(__linux__)
#include <stddef.h>
#include <sys/random.h>
unsigned long drb_strtoul(const char*,char**,int);double drb_fmod(double,double);
__asm__(".symver drb_strtoul,strtoul@GLIBC_2.2.5");__asm__(".symver drb_fmod,fmod@GLIBC_2.2.5");
unsigned long __isoc23_strtoul(const char*s,char**e,int b){return drb_strtoul(s,e,b);}
double fmod(double a,double b){return drb_fmod(a,b);}
unsigned int arc4random(void){unsigned int x=0;if(getrandom(&x,sizeof x,0)!=sizeof x)x=(unsigned int)(size_t)&x*2654435761u;return x;}
#endif
