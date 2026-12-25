<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-noise-collection-modern.csd: Seven Unusual Noises
// Jeanette C. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Beta
  // kAlpha init 1
  kBeta:k = line:k(1, p3, 0.001)
  Alpha:k = 1 - (oscil:k(0.45, 2000, -1) + 0.5)
  aOut:a = betarand:a(1, Alpha, kBeta) - 0.5
  outs aOut * 0.88, aOut * 0.88
endin

instr Dust
  Ctl:k = linseg:k(0, p3 / 3, 0, p3 / 3, 1, p3 / 3, 1)
  Dens:k = linlin:k(Ctl, 50, 20000)
  aOut:a = dust:a(0.5, Dens)
  outs aOut * 0.88, aOut * 0.88
endin

instr Noise
  aOut:a = fractalnoise(1 / 18.3, 2)
  outs aOut * 0.88, aOut * 0.88
endin

instr Randh
  Cps:k = line:k(100, p3, 8000)
  aOut:a = randh:k(0.5, Cps)
  outs aOut * 0.88, aOut * 0.88
endin

instr Spline
  iMin:i = 0
  iMax:i = 0.8
  MinRate:k = line:k(60, p3, 16000)
  MaxRate:k = line:k(200, p3, 20000)
  aOut:a = rspline:a(iMin, iMax, MinRate, MaxRate)
  outs aOut * 0.88, aOut * 0.88
endin

instr Gendy
  Amp:i = 0.5
  AmpDist:k init 6
  DurDist:k init 0
  AmpPar:k = oscil:k(0.45, 1000, -1) + 0.55
  DurPar:k init 0
  MinFreq:k = line:k(1000, p3, 2000)
  MaxFreq:k = 6000  // kMinFreq
  AmpScale:k init 1
  DurScale:k init 1
  aOut:a = gendy:a(Amp, AmpDist, DurDist, AmpPar, DurPar, MinFreq, MaxFreq, AmpScale, DurScale)
  kMin:k = line:k(0, p3, 1)
  Fix:k = bpf:k(kMin, 0, 0.22, 0.1, 0.206, 0.2, 0.175, 0.3, 0.208, 0.4, 0.136, 0.5, 0.139, 0.6, 0.126, 0.7, 0.104, 0.8, 0.087, 0.9, 0.054, 1, 0.0049)
  aOut *= Fix
  outs aOut * 0.88, aOut * 0.88
endin
</CsInstruments>
<CsScore>
i "Spline" 0 8
e
</CsScore>
</CsoundSynthesizer>
