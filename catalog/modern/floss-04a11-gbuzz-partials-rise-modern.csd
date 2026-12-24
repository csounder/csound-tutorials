<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a11-gbuzz-partials-rise-modern.csd: gbuzz: The Lowest Partial Climbs
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// a cosine wave
gcos@global:i = ftgen(0, 0, 2^10, 11, 1)

instr 1
  knh:k = 20
  klh:k = line:k(1, p3, 20)
  mul:k = 1
  sig:a = gbuzz(1, 100, knh, klh, mul, gcos)
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
