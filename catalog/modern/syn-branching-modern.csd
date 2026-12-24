<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-branching-modern.csd: One Instrument, Three Envelopes
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  pch:i = cpspch(p4)
  amp:i = ampdb(p5)
  ienv:i = p6

  if (ienv == 0) kgoto envelope0
  if (ienv == 1) kgoto envelope1
  if (ienv == 2) kgoto envelope2

envelope0:
  // ADSR
  kenv:k = adsr:k(0.05, 0.05, 0.95, 0.05)
  kgoto endEnvelope

envelope1:
  // Linear Triangular Envelope
  kenv = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)
  kgoto endEnvelope

envelope2:
  // Ramp Up
  kenv = linseg:k(0, p3 - 0.01, 1, 0.01, 0)
  kgoto endEnvelope

endEnvelope:

  aout:a = vco2(1, pch, 10)
  aout = moogvcf(aout, pch + (kenv * 4 * pch), 0.05)

  aout = aout * amp * kenv

  outc aout / 32768, aout / 32768

endin
</CsInstruments>
<CsScore>
// Triangle Ostinato
i 1 0 1.333 7.03 80 1
i 1 + .     7.04
i 1 + .     7.02
i 1 + .     7.03
i 1 + .     7.04
i 1 + .     7.02
i 1 + .     7.03
i 1 + .     7.04
i 1 + .     7.02
i 1 + .     7.03
i 1 + .     7.04
i 1 + .     7.02

// ADSR Chords
i 1 0 2 8.00 76 0
i 1 . . 8.01
i 1 . . 8.02

i 1 5 2 8.00 74 0
i 1 . . 8.01
i 1 . . 8.02

i 1 10 2 8.00 72 0
i 1 .  . 8.01
i 1 .  . 8.02

// Ramp Lines
i 1 2  4 9.00 70 2
i 1 7  4 9.01 70 2
i 1 12 4 8.11 70 2
</CsScore>
</CsoundSynthesizer>
