<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 502.csd: Two Macros, Taking Turns
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     502
kenv      linen     p4, .2, p3, .1
asig1     oscil     kenv, cpspch(p5), 1
asig2     oscil     kenv, cpspch(p5)*p6, 2
asig3     oscil     kenv, cpspch(p5)*p7, 3
amix      =         asig1 + asig2 + asig3
aflt      butterbp  amix, 8000, p8
aflt      balance   aflt, amix
          outall    aflt
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 0 1 0 1 0 1 0 1 0 1 ; odd harmonics, all equal
f2   0  4096  10 1 0 .1 0 .2 0 .3      ; odd harmonics, growing
f3   0  4096  10 1 0 .3 .6 .3 0 1      ; a brighter mixture

#define ARGSA #1.01 1.99 138#
#define ARGSB #2.02 3.99 838#

; ins  strt  dur  amp   pch   rat2 rat3 band
i 502  0     1    0.12  6.01  $ARGSA.
i 502  1     1    0.15  6.02  $ARGSB.
i 502  2     1    0.18  6.03  $ARGSA.
i 502  3     1    0.21  6.04  $ARGSB.
</CsScore>
</CsoundSynthesizer>
