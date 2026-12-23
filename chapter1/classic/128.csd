<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 128.csd - Bandpass-Filtered Noise
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     128                  ; BANDPASS-FILTERED NOISE
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icf1      =         p8
icf2      =         p9
ibw1      =         p10
ibw2      =         p11
kenv      expseg    .001, iatk, iamp, idur/6, iamp*.4, idur-(iatk+irel+idur/6), iamp*.6, irel,.01
anoise    rand      inoise
kcf       expon     icf1, idur, icf2
kbw       line      ibw1, idur, ibw2
afilt     reson     anoise, kcf, kbw, 2
          outall    afilt*kenv
          display   kenv, idur
          endin

</CsInstruments>
<CsScore>
; ins  strt  dur  amp  noise  atk  rel  cf1   cf2    bw1   bw2
i 128  0     5    .5   0.6    .5   2    8000  200    800   30
i 128  4     5    .5   0.6    .25  1    200   12000  10    200
i 128  8     3    .5   0.6    .15  .1   800   300    300   40
i 128  10    11   .5   0.6    1    1    40    90     10    40
i 128  13    7    .4   0.6    .05  2    8000  150    100   50
i 128  15    5    .3   0.6    2    1    800   2000   200   500
i 128  16    4    .2   0.6    .03  .1   5000  200    1000  70
i 128  17    3    .1   0.6    1    .1   30    6000   10    400

</CsScore>
</CsoundSynthesizer>
