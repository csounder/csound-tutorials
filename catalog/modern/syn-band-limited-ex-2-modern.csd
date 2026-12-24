<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-band-limited-ex-2-modern.csd: Band Limits 2: A Sawtooth Folds Back
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sawtooth wave
i_:i = ftgen(30000, 0, 16384, 7, 1, 16384, -1)

// GEN16
i_ = ftgen(30500, 0, 32768, -16, 1, 22050, 0, 22049)

instr 1

  // phasor and table reader
  kphs:k = phasor:k(0.043)
  freq:k = table:k(kphs * 22050, 30500, 0)
  // printk2 kfreq, 5

  a2:a = oscilikt:a(1000, freq, 30000)
  outall a2 / 1170
endin
</CsInstruments>
<CsScore>
i 1 0 23

e
</CsScore>
</CsoundSynthesizer>
