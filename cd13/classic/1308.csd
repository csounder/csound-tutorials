<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1308.csd: Range
; Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; 40, 60 AND 80 DECIBELS
kamp      linen     ampdb(20+p4*20-90)*1.2, .01, p3, .01
krand     rand      1600
aout      oscili    kamp, 400+krand, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; LIGHT, MEDIUM AND HEAVY RAIN
; ins  strt  dur  rain
i 1    0     1    1
i 1    1     1    2
i 1    2     1    3
i 1    3     1    1
i 1    4     1    2
i 1    5     1    3
i 1    6     1    1
i 1    7     1    2
i 1    8     1    3
</CsScore>
</CsoundSynthesizer>
