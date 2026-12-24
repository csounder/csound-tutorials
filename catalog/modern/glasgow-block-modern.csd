<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-block-modern.csd: Block
// Neal Wade. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: neal wade
// instrument: block.orc

grev@global:a init 0

instr 1
  env:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  rat1:k = oscili:k(300, 50, 1)
  rat2:k = oscili:k(5, 2, 1)
  rat3:k = oscili:k(1, 15 + rat2, 1)
  k1:k = oscili:k(300, rat1 * rat3, 1)
  a1:a = oscili:a(p4, p5 + k1, 1)
  outall a1 * env
endin

instr 2
  env:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  rat1:k = oscili:k(300, 50, 1)
  rat2:k = oscili:k(5, 2, 1)
  rat3:k = oscili:k(1, 15 + rat2, 1)
  k1:k = oscili:k(300, rat1 * rat3, 1)
  a1:a = oscili:a(p4, p5 + k1, 1)
  a2:a = a1 * env
  outall a2
  grev = a2
endin

instr 3  // reverb
  a1:a = comb(grev, p4, p5)
  outall a1 / 2
  grev = 0
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: NEAL WADE
// SCORE FOR: BLOCK.ORC
// PFIELDS:
// p4 = AMPLITUDE
// p5 = FREQUENCY
i 1 0   6   .854 1200
i 2 6.5 0.3 .854 1200
// PFIELDS:
// p4 = REVERB TIME
//  p5  = ECHO DENSITY
i 3 6.5 5 4    0.7
e
</CsScore>
</CsoundSynthesizer>
