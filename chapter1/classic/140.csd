<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 140.csd - Dual Mono: Pluck and Buzz
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     140                  ; DUAL MONO - PLUCK + BUZZ
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
iatkl     =         p6
irell     =         p7
ihrm1r    =         p8
ihrm2r    =         p9
irvbsnd   =         p10
kenvl     linen     1, .001, idur, .1
kenvr     linen     iamp, iatkl, idur, irell
khrmr     line      ihrm1r, idur, ihrm2r
asigl     pluck     iamp*kenvl, ifrq, ifrq, 2, 1
asigr     buzz      kenvr, ifrq, khrmr+1, 1
          out       asigl, asigr
garvb     =         garvb+((asigl+asigr)*irvbsnd)
          endin

          instr     199                  ; GLOBAL REVERB
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outall    arvb
garvb     =         0
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics

; ins  strt  dur   rvbtim  hfroll
i 199  0     11.1  1.1     .1

; ins  strt  dur  dBFS  frq   atk  rel  harm1  harm2  rvbsnd
i 140  0     1    -10   6.09  .01  .2   20     3      .2
i 140  +     .    -20   6.08  .01  .2   10     1      .1
i 140  .     .    -25   6.07  .01  .2   40     6      .2
i 140  .     .    -30   6.06  .01  .2   15     8      .1
i 140  .     .    -25   6.07  .01  .2   9      3      .2
i 140  .     .    -20   6.08  .01  .2   12     2      .1
i 140  .     .    -15   6.09  .01  .2   16     3      .2
i 140  .     1.5  -10   5.09  .01  .2   50     10     .4

</CsScore>
</CsoundSynthesizer>
