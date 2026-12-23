<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 503.csd: Note Names Instead of Numbers
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     503
kenv      linen     p4, .3, p3, .3
asig      oscil     kenv, cpspch(p5), 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 0 1 ; harmonics 1 and 3

#define C      #8.00#
#define Csharp #8.01#
#define Dflat  #8.01#
#define D      #8.02#
#define Dsharp #8.03#
#define Eflat  #8.03#
#define E      #8.04#
#define F      #8.05#
#define Fsharp #8.06#
#define Gflat  #8.06#
#define G      #8.07#
#define Gsharp #8.08#
#define Aflat  #8.08#
#define A      #8.09#
#define Asharp #8.10#
#define Bflat  #8.10#
#define B      #8.11#

; ins  strt  dur  amp   pch
i 503  0     1    0.42  $C.
i 503  1     1    0.45  $D.
i 503  2     1    0.48  $E.
i 503  3     1    0.51  $F.
</CsScore>
</CsoundSynthesizer>
