<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-gauss-impulses-modern.csd: Gaussian Impulses that Multiply
// Peiman Khosravi. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gInput@global:a init 0

instr 1
  cps:k = 2000
  dev:k = 0.2

  aenv:a = expon:a(1, p3, 0.0000001)
  kenv:k = downsamp(aenv)
  res:a = gausstrig:a(0.5, cps * kenv, dev)
  gInput = res * aenv

endin

instr 2
  dur:k = gaussi:k(0.5, 1, 5)
  dur = (dur + 0.2) * 2

  trig:k = metro(15000)
  schedkwhen trig, 0.001, 100, 1, 0, dur

  freq:k = randomi:k(100, 20000, 8)
  res:k = randomi:k(0.1, 0.9, 0.1)
  sig:a = moogladder(gInput, freq, res)
  outall sig * 2.6
endin
</CsInstruments>
<CsScore>
i 2 0 36
</CsScore>
</CsoundSynthesizer>
