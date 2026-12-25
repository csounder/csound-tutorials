<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-gauss-fly-modern.csd: A Gaussian Fly
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  seed 0

  Randifreq1:k = linseg:k(15, 7, 15, 10, 0.2)
  Randifreq2:k = linseg:k(4.5, 7, 2.9, 10, 0.2)
  shift:k = linseg:k(300, 7, 300, 10, 300, 2, 1)
  env:a = linseg:a(0, 0.1, 1, 19.2, 1, 0.05, 0)

  freq:k = gaussi:k(0.2, 1, Randifreq1)
  freq = ((freq + 0.2) * 300) + shift

  res:a = gausstrig:a(0.2, freq, 0.03)

  range:i = 0.5
  kpan:k = gaussi:k(range, 1, Randifreq2)
  kpan = ((kpan + range) + (range / 3.83)) * 0.5

  range2:i = 0.5
  again:a = gaussi:a(range2, 0.5, Randifreq2)
  again = (again + range2) + (range2 / 3.83)
  out1:a, out2:a pan2 res * again * env, kpan, 1

  outs out1 * 6.5, out2 * 6.5

endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
