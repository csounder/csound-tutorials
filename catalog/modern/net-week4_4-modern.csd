<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week4_4-modern.csd: Lesson 4: Two Partials
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  fund:i = cpspch(p5)                                     // fundamental

  env1:k = expseg:k(0.0001, 0.01, 1, 0.01, 0.5, p3 - 0.02, 0.0001) // envelope 1
  sig1:a = oscil:a(p4 * env1, fund, 1)                    // oscillator 1

  env2:k = expseg:k(0.0001, 0.01, 0.7, 0.03, 0.4, p3 - 0.04, 0.0001) // envelope 2
  sig2:a = oscil:a(p4 * env2, fund * 2, 1)                // oscillator 2

  outall (sig1 + sig2) / 2                                // output mix

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 1.16 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
