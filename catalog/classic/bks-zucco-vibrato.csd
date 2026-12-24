<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-vibrato.csd: Five Kinds of Vibrato
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.8_vibrato

          instr     1

kvibrato  oscili    3, 2, 1
iamp      =         p4
ifreq     =         cpspch(p5)
a1        vco2      iamp, ifreq+kvibrato, 0, .8
          outall    a1

          endin

          instr     2

kvibrato  lfo       4, .7
iamp      =         p4
ifreq     =         cpspch(p5)
a1        vco2      iamp, ifreq+kvibrato, 0, .8
          outall    a1

          endin

          instr     3

kvibrato  jitter    6, .1, 8
iamp      =         p4
ifreq     =         cpspch(p5)
a1        pluck     iamp, ifreq+kvibrato, 220, 0, 1
          outall    a1

          endin

          instr     4

kvibrato  jitter2   6, .5, 4, .1, 22, .3, 12
iamp      =         p4
ifreq     =         cpspch(p5)
a1        pluck     iamp, ifreq+kvibrato, 220, 0, 1
          outall    a1

          endin

          instr     5

kvibrato  jspline   5, 1, 8
iamp      =         p4
ifreq     =         cpspch(p5)
a1        pluck     iamp, ifreq+kvibrato, 220, 0, 1
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 4 .6 8.00
s
i 2 0 4 .6 8.00
s
i 3 0 4 .6 8.00
s
i 4 0 4 .6 8.00
s
i 5 0 4 .6 8.00
s
</CsScore>
</CsoundSynthesizer>
