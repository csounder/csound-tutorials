<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-shepard-modern.csd: Endless Fall
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, 8, .000064, 332, .000064, 1, .000064, 179, 1, 179, .000064, 1, .000064, 333, .000064)
Tab3@global:i = ftgen(3, 0, 1025, 5, 1, 1025, .0009765625)

// risset's design from computer sound catalog

instr 1
  i1overdur:i = 1 / 100
  amp:i = p4
  phase:i = p6 * 0.1
  k1:k = oscili:k(amp, i1overdur, 2, phase)
  k2:k = oscili:k(p5, i1overdur, 3, phase)
  a1:a = oscil:a(k1, k2, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 20 .305 8000 0
i 1 . .  .    .    1
i 1 . .  .    .    2
i 1 . .  .    .    3
i 1 . .  .    .    4
i 1 . .  .    .    5
i 1 . .  .    .    6
i 1 . .  .    .    7
i 1 . .  .    .    8
i 1 . .  .    .    9
e
</CsScore>
</CsoundSynthesizer>
