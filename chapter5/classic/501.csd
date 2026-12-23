<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 501.csd: A Macro for Three P-Fields
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     501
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

#define ARGS #1.01 1.99 138#

; ins  strt  dur  amp   pch   rat2 rat3 band
i 501  0     1    0.09  7.00  $ARGS.
i 501  1     1    0.14  7.02  $ARGS.
i 501  2     1    0.16  7.04  $ARGS.
i 501  3     1    0.22  7.05  $ARGS.
</CsScore>
</CsoundSynthesizer>
