<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-james-modern.csd: Pluck: Noise or Table
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab7@global:i = ftgen(7, 0, 1024, 7, 0, 1024, 1)

instr 2
  a1:a = pluck(0.856, cpspch(p5), cpspch(p5), p6, p7)
  outall a1*0.468
endin

// p6 = function table initializing pluck decay buffer
// (0 - random, or 7 only possible values)
// p7 = type of pluck (1, 2, 3, or 4)
// note: in order to slur pitches together, each note (includ
// ing the first, but not the last) should extend 25% beyond
// the beginning of the next note
</CsInstruments>
<CsScore>
i 2 0 4 0 6.04 0 1
i 2 + . . .    7 1
i 2 + . . .    0 1
i 2 + . . .    7 1
i 2 + . . .    0 1
i 2 + . . .    7 1
i 2 + . . .    0 1
i 2 + . . .    7 1
s
i 2 0 1 0 6.04 0 1
i 2 + . . >    7 1
i 2 + . . >    0 1
i 2 + . . >    7 1
i 2 + . . >    0 1
i 2 + . . >    7 1
i 2 + . . >    0 1
i 2 + . . 9.04 7 1
e
</CsScore>
</CsoundSynthesizer>
