<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-tabla-modes-modern.csd: A Drum Loop Plays the Tabla
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.10.5_Dahina tabla.csd

instr 1
  // input con file audio
  ecc:a, ecc2:a diskin2 "drums_loop.aif", 1, 0, 1

  // risonatore
  // Dahina tabla modal ratios [1, 2.89, 4.95, 6.99, 8.01, 9.02]
  // p5 = pitch base
  // p6 = damping
  mode1:a = mode(ecc, cpspch(p5) * 1, p6)
  mode2:a = mode(ecc, cpspch(p5) * 2.89, p6)
  mode3:a = mode(ecc, cpspch(p5) * 4.95, p6)
  mode4:a = mode(ecc, cpspch(p5) * 6.99, p6)
  mode5:a = mode(ecc, cpspch(p5) * 8.01, p6)
  mode6:a = mode(ecc, cpspch(p5) * 9.02, p6)

  resonator:a = sum:a(mode1, mode2, mode3, mode4, mode5, mode6)

  aout:a = balance(resonator, ecc)

  outs (aout * p4) * 0.76, (aout * p4) * 0.76

endin
</CsInstruments>
<CsScore>
i 1 0 2 1 8.01 100
s
i 1 0 2 1 8.04 100
s
i 1 0 4 1 9.04 100
s
</CsScore>
</CsoundSynthesizer>
