<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 511.csd: Verse and Chorus
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     511
k1        linen     p4, p3*.01, p3, p3*.1
a1        oscil     k1, cpspch(p5), 2
          outall    a1
          endin

          instr     512
k1        linen     p4, p3*.01, p3, p3*.1
k2        expon     13, p3, 1
a1        foscil    k1, cpspch(p5), 1, 1, k2, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1          ; sine
f2   0  4096  10 10 0 5 0 1 ; harmonics 1, 3 and 5

;1st    Verse
; ins  strt  dur  amp   pch
i 511  0     .3   0.45  8.00
i 511  +     .    0.27  8.02
i 511  +     .    0.36  8.04
i 511  +     .    0.27  8.00
s
m Chorus
i 512  0     .3   0.6   8.07
i 512  +     .    0.36  8.09
i 512  +     .    0.54  8.07
i 512  +     .    0.33  8.05
s
;2nd    Verse
i 511  0     .3   0.45  8.04
i 511  +     .    0.27  8.00
i 511  +     .    0.36  8.02
i 511  +     .    0.27  8.00
s
n Chorus
s
;3rd    Verse
i 511  0     .3   0.45  8.04
i 511  +     .    0.27  8.00
i 511  +     .    0.36  8.04
i 511  +     .    0.27  8.05
s
n Chorus
s
;4th    Verse
i 511  0     .3   0.45  8.04
i 511  +     .    0.27  8.04
i 511  +     .    0.36  8.02
i 511  +     .    0.27  8.02
s
i 511  0     4    0.45  8.00
i 512  .05   4    0.3   7.001
</CsScore>
</CsoundSynthesizer>
