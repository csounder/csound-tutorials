<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-buzz-harmonics-modern.csd: Random Number of Harmonics
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.6.1_Additive synthesis(buzz)

instr 1
  amp:k = p4
  freq:k = p5
  knh:k = randomh:k(1, 20, 5)  // 20 armoniche controllate in modo random
  ifn:i = 1
  a1:a = buzz(amp, freq, knh, ifn)
  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  outall a1 * env
endin
</CsInstruments>
<CsScore>
i 1 0 10 .6 220
</CsScore>
</CsoundSynthesizer>
