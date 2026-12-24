<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-gamma2-modern.csd: Upper Voice, Lower Voice
// Skupinsk. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 256, 1, 0, -1, 256, -1, 0)

instr 1
  k1:k = linen:k(0.565, 0.1, p3, 0.1)
  a1:a = oscil:a(k1, cpspch(p5), 1)
  outs a1 * (1 - ((1 + p6) / 2)), a1 * ((1 + p6) / 2)
endin

instr 2
  k2:k = linen:k(0.282, 0.1, p3, 0.1)
  a1:a = oscil:a(k2, cpspch(p5), 2)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
t 0 140

i 1 0 .5 0 8.07 -1  // LEFT
i 1 + .  . 8.08 -1
i 1 + .  . 8.07 -1
i 1 + .  . 8.04 -1

i 1 + . . 8.07 1  // RIGHT
i 1 + . . 8.08 1
i 1 + . . 8.07 1
i 1 + . . 8.04 1

i 1 + . . 8.07 0  // CENTER
i 1 + . . 8.08 0
i 1 + . . 8.07 0
i 1 + . . 8.04 0

i 1 + . . 8.07 -1  // MOVING FROM LEFT TO RIGHT AND BACK
i 1 + . . 8.08 -.75
i 1 + . . 8.07 -.5
i 1 + . . 8.04 -.25

i 1 + . . 8.07 0
i 1 + . . 8.08 .25
i 1 + . . 8.07 .5
i 1 + . . 8.04 .75

i 1 + . . 8.07 1
i 1 + . . 8.08 .75
i 1 + . . 8.07 .5
i 1 + . . 8.04 .25

i 1 + . . 8.07 0
i 1 + . . 8.08 -.25
i 1 + . . 8.07 -.5
i 1 + . . 8.04 -.75

i 1 + . . 8.07 -1
i 1 + . . 8.08 -1
i 1 + . . 8.07 1
i 1 + . . 8.04 1

i 1 + . . 8.07 -1
i 1 + . . 8.08 1
i 1 + . . 8.07 -1
i 1 + . . 8.04 1

i 1 + . . 8.07 1
i 1 + . . 8.08 1
i 1 + . . 8.07 -1
i 1 + . . 8.04 -1

i 1 + . . 8.07 1
i 1 + . . 8.08 -1
i 1 + . . 8.07 1
i 1 + . . 8.04 -1

i 1 + . . 8.07 0
i 1 + . . 8.08 0
i 1 + . . 8.07 0
i 1 + . . 8.04 0

i 1 + . . 8.07 -1
i 1 + . . 8.08 -1
i 1 + . . 8.07 -1
i 1 + . . 8.04 -1

i 1 + . . 8.07 0
i 1 + . . 8.08 0
i 1 + . . 8.07 0
i 1 + . . 8.04 0

i 1 + . . 8.07 -1
i 1 + . . 8.08 0
i 1 + . . 8.07 1
i 1 + . . 8.04 0

// DRAGNET, LOWER VOICE

i 2 0 3 0 7.01
i 2 + 1 . 7.03
i 2 + 2 . 7.04
i 2 + 2 . 7.01

i 2 16 3 . 7.01
i 2 +  1 . 7.03
i 2 +  2 . 7.04
i 2 +  2 . 7.01

i 2 + .25 . 7.07
i 2 + .25 . 7.08
i 2 + .25 . 7.07
i 2 + .25 . 7.08

i 2 + .25 . 7.07
i 2 + .25 . 7.09
i 2 + .25 . 7.07
i 2 + .25 . 7.10

i 2 + .25 . 7.07
i 2 + .25 . 7.11
i 2 + .25 . 7.07
i 2 + .25 . 7.12

i 2 + .25 . 7.07
i 2 + .25 . 7.08
i 2 + .25 . 7.09
i 2 + .25 . 7.07

i 2 + .25 . 7.07
i 2 + .25 . 7.08
i 2 + .25 . 7.07
i 2 + .25 . 7.08

i 2 + .25 . 7.07
i 2 + .25 . 7.08
i 2 + .25 . 7.07
i 2 + .25 . 7.08
e
</CsScore>
</CsoundSynthesizer>
