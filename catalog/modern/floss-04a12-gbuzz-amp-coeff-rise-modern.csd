<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a12-gbuzz-amp-coeff-rise-modern.csd: gbuzz: From Dark to Bright
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// a cosine wave
gcos@global:i = ftgen(0, 0, 2^10, 11, 1)

instr 1
  knh:k = 20
  klh:k = 1
  mul:k = line:k(0, p3, 2)
  sig:a = gbuzz(1, 100, knh, klh, mul, gcos)
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
