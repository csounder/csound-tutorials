<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-camp-fire-modern.csd: Camp Fire
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Rory Walsh 2017, based something Eric
// Grehan showed me in class. I basically
// swapped his use of the noise opcode
// for the dust2 opcode, which I think
// gives a better crackle.

instr CRACKLE
  a1:a = dust2:a(1, 10)
  outs (a1 * 1) * 0.85, (a1 * 1) * 0.85
endin

instr HISS
  Noise1:a = noise(0.8, 0)
  Flt:a = butterhp(Noise1, 2000)
  outs (Flt * 0.04) * 0.85, (Flt * 0.04) * 0.85
endin

instr FLAMES
  a1:a = noise(1, 0)
  a2:a = tone(a1, 100 + jitter:k(10, 1, 3))
  outs (a2 * 0.1) * 0.85, (a2 * 0.1) * 0.85
endin
</CsInstruments>
<CsScore>
i "CRACKLE" 0 16
i "HISS"    2 14
i "FLAMES"  4 12
e
</CsScore>
</CsoundSynthesizer>
