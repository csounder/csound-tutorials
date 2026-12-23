<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1303.csd: Difference
; Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gir       =         100               ; DEPTH OF EACH MODULATION
gis       =         1000              ; SCALING FACTOR OF THE DATA

          instr     1                 ; SIX MEASUREMENTS, SIX FREQUENCIES
kamp      linen     .3, .01, p3, .1
ao0       oscili    gir, gis*p4, 1
ao1       oscili    gir, gis*p5+ao0, 1
ao2       oscili    gir, gis*p6+ao1, 1
ao3       oscili    gir, gis*p7+ao2, 1
ao4       oscili    gir, gis*p8+ao3, 1
aout      oscili    kamp, gis*p9+ao4, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; THREE DIFFERENT SOUNDS IN A LOOP
; ins  strt  dur  x1     x2    x3    x4     x5     x6
i 1    0     1    .333   .692  .176  .138   .354   .058
i 1    1     1    1.028  .576  .070  .077   2.401  .162
i 1    2     1    .217   .885  .259  1.087  .739   1.005
i 1    3     1    .333   .692  .176  .138   .354   .058
i 1    4     1    1.028  .576  .070  .077   2.401  .162
i 1    5     1    .217   .885  .259  1.087  .739   1.005
i 1    6     1    .333   .692  .176  .138   .354   .058
i 1    7     1    1.028  .576  .070  .077   2.401  .162
i 1    8     1    .217   .885  .259  1.087  .739   1.005
</CsScore>
</CsoundSynthesizer>
