<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week4_1-modern.csd: Lesson 4: Two Envelopes
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  k1:k = expseg:k(0.0001, 0.01, 1, 0.01, 0.5, p3 - 0.02, 0.001) // decaying expseg
  k2:k = linseg:k(1, 0.02, 1, p3 - 0.02, 2.5)             // rising linseg
  k3:k = k1 * k2
  sig:a = oscil:a(k3 * p4, cpspch(p5), 1)                 // amp argument multiplied by max amplitude (p4)

  outall sig

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 .854 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
