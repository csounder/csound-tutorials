<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1311.csd: Range Calibration: Pairs of Dirt and Gold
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

; DIRT 1, GOLD 1
; ins  strt  dur  x1     x2     x3     x4     x5     x6
i 1    0     1    .554   1.232  .074   .198   .358   .065
i 1    1     1    .130   .096   1.686  .108   1.020  1.198

; DIRT 2, GOLD 2
; ins  strt  dur  x1     x2     x3     x4     x5     x6
i 1    2.5   1    .292   .699   .076   .153   .303   .064
i 1    3.5   1    .886   .366   .570   1.571  2.040  1.357

; DIRT 3, GOLD 3
; ins  strt  dur  x1     x2     x3     x4     x5     x6
i 1    5     1    .462   1.383  .047   1.059  .344   .798
i 1    6     1    1.224  1.481  1.835  .318   .510   1.500
</CsScore>
</CsoundSynthesizer>
