<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-noise-band-modern.csd: Noise Gets Narrower
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  cps:i = p4

  // envelopes
  aenv:a = linseg:a(0, 0.1, 4, p3 - 0.3, 4, 0.1, 0)
  kenv:k = expseg:k(0.0001, 5, 0.01, 5, 0.75, 5, 0.75, 10, 0.01, 5, 0.0001)

  // noise
  noiz:a = pinker()

  // filters
  band:k = cps * kenv
  rips:i = 20
  pols:i = 24
  hp01:a = clfilt(noiz, cps - band, 1, pols, 1, rips, -rips)
  lp01:a = clfilt(hp01, cps + band, 0, pols, 1, rips, -rips)
  blank:a init 0.0001
  comp:a = compress(lp01, lp01, 0, 48, 60, 2000, 0, 0.05, 0)
  outall (comp * aenv) * 14

endin
</CsInstruments>
<CsScore>
i 1 0 30 500
</CsScore>
</CsoundSynthesizer>
