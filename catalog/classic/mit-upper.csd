<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-upper.csd: Every Note Rises
; Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linen     .305, .1, p3, .2
kfreq     line      p4, p3, (p4+1)
a1        oscil     kamp, cpspch(kfreq), 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0  1 8.00
i 1 1  3 8.01
i 1 4  2 8.05
i 1 6  4 8.07
i 1 12 8 8.09
i 1 16 4 9.01
e
</CsScore>
</CsoundSynthesizer>
