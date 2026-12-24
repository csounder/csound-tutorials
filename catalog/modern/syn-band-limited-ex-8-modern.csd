<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-band-limited-ex-8-modern.csd: Band Limits 8: With a Filter
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sawtooth wave
i_:i = ftgen(1, 0, 16384, 7, 1, 16384, -1)

// GEN16
i_ = ftgen(2, 0, 32768, -16, 1, 22050, 0, 22049)

instr 1

  kphs:k = phasor:k(0.043)
  freq:k = table:k(kphs * 22050, 2, 0)

  kbw:k = linseg:k(22050, p3 * 0.04, 1, p3 * 0.96, 1)

  a2:a = oscilikt:a(1000, freq, 1)  // gliss to sr/2

  filt:a = resonx(a2, freq, kbw, 4)

  sig:a = balance(filt, a2)

  outall sig / 4045
endin
</CsInstruments>
<CsScore>
i 1 0 23
e
</CsScore>
</CsoundSynthesizer>
