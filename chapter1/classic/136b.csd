<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 136b.csd - Plucked Flanger
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     236                  ; PLUCKED FLANGER
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ilfodep   =         p6
ilfofrq   =         p7
ilfofun   =         p8
irat1     =         p9
irat2     =         p10
imsdel    =         p11
kgate     linen     1, .01, idur, .1
klfo      oscil     ilfodep, ilfofrq, ilfofun
krate     line      irat1, idur, irat2
alfo      oscil     imsdel, krate/idur, 19
aplk      pluck     iamp, ifrq+klfo, ifrq, 0, 1
adel4     vdelay    aplk, alfo, imsdel
adel3     vdelay    adel4, alfo, imsdel
adel2     vdelay    adel3, alfo, imsdel
adel1     vdelay    adel2, alfo, imsdel
adel0     vdelay    adel1, alfo, imsdel
amix      =         adel0+adel1+adel2+adel3+adel4
          outall    amix*kgate
;         dispfft   amix, idur, 1024
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f17  0  513   7 0 10 1 246 1 10 0 246 0                                        ; square, for AM
f19  0  1024  -8 .1 512 .9 512 .1                                              ; spline curve for the flanger

; ins  strt  dur  dBFS  frq   lfodep  lfofrq  lfofn  rat1  rat2  msdel
i 236  0     6    -10   4.09  1       20      1      .3    .6    8
i 236  6.5   6    -10   4.11  15      5       1      2     .1    7
i 236  13    20   -10   5.09  20      8       17     .03   1     5
i 236  18    15   -10   6.01  30      5       17     .08   2     6
i 236  23    10   -10   4.04  40      3       17     .3    .09   7

</CsScore>
</CsoundSynthesizer>
