/* so that the plugin also runs on a Linux from 2022 (glibc 2.35): the older versions of a few functions of the C library */
#if defined(__linux__) && defined(__x86_64__) && !defined(DRB_COMPAT)
__asm__(".symver hypot,hypot@GLIBC_2.2.5");__asm__(".symver fmod,fmod@GLIBC_2.2.5");
__asm__(".symver __isoc23_strtol,strtol@GLIBC_2.2.5");__asm__(".symver __isoc23_strtoul,strtoul@GLIBC_2.2.5");
__asm__(".symver __isoc23_strtoll,strtoll@GLIBC_2.2.5");__asm__(".symver __isoc23_strtoull,strtoull@GLIBC_2.2.5");
__asm__(".symver __isoc23_strtoimax,strtoimax@GLIBC_2.2.5");__asm__(".symver __isoc23_sscanf,__isoc99_sscanf@GLIBC_2.7");
__asm__(".symver __isoc23_fscanf,__isoc99_fscanf@GLIBC_2.7");__asm__(".symver __isoc23_vsscanf,__isoc99_vsscanf@GLIBC_2.7");
#endif
