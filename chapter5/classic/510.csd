<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 510.csd: Macros and Expressions Together
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     510
kenv      linseg    0, p3*.01, p4, p3*.3, p4*.7, p3*.69, 0
asig1     oscil     kenv, cpspch(p5), 1
asig2     oscil     kenv, cpspch(p5)*p6, 2
asig3     oscil     kenv, cpspch(p5)*p7, 3
amix      =         asig1 + asig2 + asig3
aflt      butterbp  amix, p8*10, p8
aflt      balance   aflt, amix
          outall    aflt
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 5 0 3 0 1            ; harmonics 1, 3 and 5
f2   0  4096  10 6 5 4 2 2 1          ; six falling harmonics
f3   0  4096  10 10 1 2 3 4 5 6 7 8 9 ; ten harmonics

#define C      #0.00+#
#define Csharp #0.01+#
#define Dflat  #0.01+#
#define D      #0.02+#
#define Dsharp #0.03+#
#define Eflat  #0.03+#
#define E      #0.04+#
#define F      #0.05+#
#define oct(N) #6+$N.#

#define ARGSA #1.01 1.99 138#
#define ARGSB #2.02 3.99 838#

; ins  strt  dur  amp   pch                rat2 rat3 band
i 510  0     2    0.15  [$C.$oct(2)]       $ARGSA.
i 510  2     2    0.18  [$Csharp.$oct(2)]  $ARGSB.
i 510  4     2    0.21  [$D.$oct(1)]       $ARGSA.
i 510  6     4    0.24  [$Eflat.$oct(0)]   $ARGSB.
</CsScore>
</CsoundSynthesizer>
