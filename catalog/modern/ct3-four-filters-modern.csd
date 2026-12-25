<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-four-filters-modern.csd: Compare the Slopes
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  a1:a = rand:a(0.531)
  a2:a = butterlp(a1, 500)
  outall a2
endin

instr 2
  a1:a = rand:a(0.531)
  a2:a = tone(a1, 500)
  outall a2
endin

instr 3
  a1:a = rand:a(0.531)
  a2:a = butterhp(a1, 1000)
  outall a2
endin

instr 4
  a1:a = rand:a(0.531)
  a2:a = atone(a1, 1000)
  outall a2
endin

instr 5
  a1:a = rand:a(0.531)
  a2:a = butterbp(a1, 1000, 100)
  outall a2
endin

instr 6
  a1:a = rand:a(0.531)
  a2:a = reson(a1, 1000, 100)
  a3:a = balance(a2, a1)
  outall a3 / 2
endin

instr 7
  a1:a = rand:a(0.531)
  a2:a = butterbr(a1, 1000, 100)
  outall a2
endin

instr 8
  a1:a = rand:a(0.531)
  a2:a = areson(a1, 1000, 100)
  a3:a = balance(a2, a1)
  outall a3 / 2

endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2

s
i 1 0 2
i 2 2 2

s
i 3 0 2
i 4 2 2

s
i 3 0 2
i 4 2 2

s
i 5 0 2
i 6 2 2

s
i 7 0 2
i 8 2 2

s
i 7 0 2
i 8 2 2

s
</CsScore>
</CsoundSynthesizer>
