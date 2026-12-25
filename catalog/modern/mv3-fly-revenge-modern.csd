<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-fly-revenge-modern.csd: Revenge of the Fly
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode GaussTrig(adev:a, afreq:a, aamp:a):a
  setksmps 1
  kdev:k = downsamp(adev)
  kfreq:k = downsamp(afreq)
  kamp:k = downsamp(aamp)
  range:k = kfreq * kdev
  kgauss:k = gauss:k(range)
  kgauss = (kfreq + kgauss)
  kgauss = limit:k(kgauss, 0.0001, sr / 2)
  intrvl:k = 1 / kgauss
  res:a = mpulse(kamp, intrvl)
  xout res
endop

instr 1

  seed 0

  Randifreq1:k = linseg:k(15, 20, 10, 5, 0.2)
  Randifreq2:k = linseg:k(4.5, 20, 2.9, 5, 0.2)
  shift:k = linseg:k(200, 20, 600, 2, 1000)
  env:a = linseg:a(0, 0.1, 1, 21, 1, 2, 0)
  deviation:k = linseg:k(0.02, 19, 0, 7, 0.2)

  freq:k = gaussi:k(0.2, 1, Randifreq1)
  freq = ((freq + 0.2) * 300) + shift

  res:a = gausstrig:a(0.2, freq, deviation)

  range:i = 0.5
  kpan:k = gaussi:k(range, 1, Randifreq2)
  kpan = ((kpan + range) + (range / 3.83)) * 0.5

  range2:i = 0.5
  again:a = gaussi:a(range2, 0.5, Randifreq2)
  again = (again + range2) + (range2 / 3.83)
  out1:a, out2:a pan2 res * again * env, kpan, 1

  outs out1 * 0.87, out2 * 0.87

endin

instr 2
  env:a = expseg:a(1, p3, 0.001)  // used for both deviation and amplitude
  freq:a = expseg:a(p4, p3, p5)   // controling the input frequency
  resL:a = GaussTrig(env, freq, env * p6)
  resR:a = GaussTrig(env, freq, env * p6)
  outs resL * 0.87, resR * 0.87
endin
</CsInstruments>
<CsScore>
i 1 0 25
i 1 0 25
i 1 0 25
i 1 0 25
i 1 0 25
i 1 0 25

{100 nn
//  start       duration                                      freqStart                                      freqEnd gain
i 2 [$nn/40+19] [( (.01) +  ((1)-(.01))*(($nn))/((100)-1)  )] [( (20) +  ((2000)-(20))*(($nn))/((100)-1)  )]
    100     .4
}
</CsScore>
</CsoundSynthesizer>
