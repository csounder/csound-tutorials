<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gbuzz-modern.csd: Gbuzz
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)

instr 1

  cps:k = 220
  knh:k = p4                // total no. of harmonics
  klh:k = p5                // lowest harmonic
  mul:k = line:k(0, p3, 1)  // increase amplitude of
  // higer partials
  sig:a = gbuzz(0.6, cps, knh, klh, mul, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// a cosine wave

i 1 0 3 3  1  // 3 harmonics, lowest harmonic=1
i 1 + 3 30 1  // 30 harmonics, lowest harmonic=1
i 1 + 3 3  2  // 3 harmonics, lowest harmonic=3
i 1 + 3 30 2  // 30 harmonics, lowest harmonic=3
e
</CsScore>
</CsoundSynthesizer>
