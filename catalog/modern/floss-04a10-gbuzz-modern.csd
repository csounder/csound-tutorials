<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a10-gbuzz-modern.csd: gbuzz: More and More Partials
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// a cosine wave
gcos@global:i = ftgen(0, 0, 2^10, 11, 1)

instr 1
  knh:k = line:k(1, p3, 20)  // number of harmonics
  klh:k = 1                  // lowest harmonic
  mul:k = 1                  // amplitude coefficient multiplier
  sig:a = gbuzz(1, 100, knh, klh, mul, gcos)
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
