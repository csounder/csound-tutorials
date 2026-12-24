<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-gamma1.csd: A Tune That Wanders
; Skupinsk. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .473, .1, p3, .1
k2        linen     5000, .5, p3, .2
a1        oscil     k1, cpspch(p5), 1
; a2       oscil     k2,   cpspch(p5 * 1.5), 1
; a2       reverb    a1, .5
; a3       balance   (a2 + a1), a1
kpan      oscil     1, .25, 1
          outs      a1*(1+kpan)/2, a1*(1-((1+kpan)/2))

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

t 0 60
i 1 0 .5 .2 8.07
i 1 + .  .  8.08
i 1 + .  .  8.07
i 1 + .  .  8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 0 3 .2 7.01
i 1 + 1 .  7.03
i 1 + 2 .  7.04
i 1 + 2 .  7.01

i 1 9 3 . 7.01
i 1 + 1 . 7.03
i 1 + 2 . 7.04
i 1 + 2 . 7.01
i 1 + 8 . 7.07
e
</CsScore>
</CsoundSynthesizer>
