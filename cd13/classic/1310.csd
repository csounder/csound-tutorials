<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1310.csd: A Tune Restored by a Schema
; Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; TONE
kamp      linen     .15, .05, p3, .01
aout      oscili    kamp, cpspch(p4), 1
          outall    aout
          endin

          instr     2                 ; NOISE
kamp      linen     .3, .01, p3, .01
icps      =         cpspch(p4)
krand     rand      icps
aout      oscili    kamp, krand+icps, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; A TUNE WITH MISSING NOTES...
; ins  strt   dur   pch
i 1    0      0.3   8.04
i 1    0.6    0.6   8.00
i 1    1.2    0.3   8.04
i 1    1.8    0.6   8.00
i 1    2.7    0.15  8.05
i 1    2.85   0.15  8.05
i 1    3.6    0.3   8.07
i 1    4.05   0.15  8.05
i 1    4.2    0.6   8.04

; ...AND NOISES IN THEIR PLACES
; ins  strt  dur   pch
i 2    0.3   0.3   8.00
i 2    1.05  0.3   8.00
i 2    1.5   0.3   8.00
i 2    2.4   0.3   8.00
i 2    2.7   0.15  8.00
i 2    3     0.6   8.00
i 2    3.9   0.15  8.00

; THE SAME TUNE WITHOUT THE NOISES
; ins  strt   dur   pch
i 1    6      0.3   8.04
i 1    6.6    0.6   8.00
i 1    7.2    0.3   8.04
i 1    7.8    0.6   8.00
i 1    8.7    0.15  8.05
i 1    8.85   0.15  8.05
i 1    9.6    0.3   8.07
i 1    10.05  0.15  8.05
i 1    10.2   0.6   8.04
</CsScore>
</CsoundSynthesizer>
