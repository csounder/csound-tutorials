<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-wt.csd: Waveshaping, First Step
; Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linen     250, (p3/4), p3, (p3/4)
awtosc    oscil     kamp, cpspch(p4), 1
aout      table     awtosc+256, 2
          outall    aout*.458
          endin
</CsInstruments>
<CsScore>
f 1 0 513 10 1
f 2 0 513 13 1 1 6 4 2 3
i 1 0  1 8.00
i 1 1  3 8.01
i 1 4  2 8.05
i 1 6  4 8.07
i 1 12 8 8.09
i 1 16 4 9.01
e
</CsScore>
</CsoundSynthesizer>
