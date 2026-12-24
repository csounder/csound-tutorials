<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-loopxseg-modern.csd: A Loop of Exponential Lines
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  freq:k = rspline:k(0.01, 20, 0.2, 1)            // freq. of loop repetition created by random spline
  trig:k init 0                                   // loop restart trigger (not used)
  phase:i = 0                                     // initial phase
  // loop of filter cutoff values (oct format). Rescaled further down.
  cfoct:k = loopxseg(freq, trig, phase, 1, 1, 0, 0)
  env:k = linseg:k(0, 0.01, 1, p3 - 5.01, 1, 5, 0)
  sig:a = vco2(0.2 * env, cpsmidinn(48), 0)
  dep:k = rspline:k(5, 8, 0.2, 1)                 // filter depth created by a random spline
  kcf:k = port(cpsoct((cfoct * dep) + 4), 0.001)  // smooth filter changes
  sig = moogladder(sig, kcf, rnd(0.6))
  aL:a, aR:a pan2 sig, rnd(1)
  outs aL * 6, aR * 6
endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
