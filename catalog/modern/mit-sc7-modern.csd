<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-sc7-modern.csd: Stretched Partials in a Stretched Scale
// Sprouse. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2049, 09, 1, 3.7752, 0)  // DEFINE TUNING FOR PARTIALS
Tab2@global:i = ftgen(2, 0, 2049, 09, 1.8876, 2.8314, 0)
Tab3@global:i = ftgen(3, 0, 2049, 09, 2.8314, 1.8876, 0)
Tab4@global:i = ftgen(4, 0, 2049, 09, 3.7752, 1, 0)

instr 1
  k1:k = linen:k(0.211, 0.2, p3, 0.3)
  a1:a = oscil:a(k1, p5, 1)
  a1 = oscil:a(k1, p5, 2)
  a1 = oscil:a(k1, p5, 3)
  a1 = oscil:a(k1, p5, 4)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 .5 0 220  // BEGIN 12 NOTE PSEUDO SCALE
i 1 + .  . 232
i . + .  . 244.6
i . + .  . 257.9
i . + .  . 271.9
i . + .  . 286.7
i . + .  . 302.3
i . + .  . 318.7
i . + .  . 336
i . + .  . 354.3
i . + .  . 373.5
i . + .  . 393.9
i . + .  . 415.3
s  // BEGIN "DIATONIC MAJOR SCALE"
i 1 0 .5 0 220
i . + .  . 244.6
i . + .  . 271.9
i . + .  . 286.7
i . + .  . 318.7
i . + .  . 354.3
i . + .  . 393.9
i . + .  . 415.3

s  // BEGIN CHORDS
i 1 0    1 0 220  // "I"
i . 0    1 0 271.9
i . .    . . 318.7
i . .    . . 415.3
i . 1.25 1 0 244.6  // "V7"
i . .    . . 286.7
i . .    . . 318.7
i . .    . . 393.9
i . 2.5  . . 220  // I
i . .    . . 271.9
i . .    . . 318.7
i . .    . . 415.3
i . 3.75 . . 244.6  // "IIDIM7"
i . .    . . 286.7
i . .    . . 336
i . .    . . 393.9
i . 5    . . 220  // "I"
i . .    . . 271.9
i . .    . . 318.7
i . .    . . 415.3
e
</CsScore>
</CsoundSynthesizer>
