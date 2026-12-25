<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-schillinger-modern.csd: Schillinger's Interference of Two Meters
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

instr 1

  ka:k = p4         // major generator (a)

  kb:k = p5         // minor generator (b)

  axkb:k = ka * kb  // a x b

  aphasetime:k = ka / axkb

  bphasetime:k = kb / axkb

  time:k = p3

  ktempo:k = 60 / p6

  schedkwhen 1, ktempo * aphasetime, kb, 2, 0, aphasetime / 2

  schedkwhen 1, ktempo * bphasetime, ka, 2, 0, bphasetime / 2

endin

instr 2

  a1:a = oscil:a(0.427, 440, 1)

  outall a1

endin

instr 3

  a1:a = oscil:a(0.427, 880, 1)

  outall a1

endin
</CsInstruments>
<CsScore>
//instr strt dur magen mingen tempo
i 1     0    40  7     3      40

e
</CsScore>
</CsoundSynthesizer>
