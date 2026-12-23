<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot02.csd - P-Fields
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 2
a1        oscil     p4, p5, 1                ; p4=amp
          outall    a1                       ; p5=freq
          endin

</CsInstruments>
<CsScore>
f1   0    4096 10   1                        ; sine wave

;ins strt dur  amp(p4)   freq(p5)
i2   0    1    0.0625    880
i2   1.5  1    0.125     440
i2   3    1    0.25      220
i2   4.5  1    0.5       110
i2   6    1    0.98      55

e

</CsScore>
</CsoundSynthesizer>
