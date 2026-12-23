<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1304.csd: Order
; Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kvib      oscili    50, p4*10, 1
aout      pluck     .3, 220+kvib, 220, 0, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; WHICH SOUND IS THE MIDDLE ONE?
; ins  strt  dur  rate
i 1    0     1    0.67
i 1    1     1    0.1
i 1    2     1    0.23
i 1    3     1    0.67
i 1    4     1    0.1
i 1    5     1    0.23
i 1    6     1    0.67
i 1    7     1    0.1
i 1    8     1    0.23
</CsScore>
</CsoundSynthesizer>
