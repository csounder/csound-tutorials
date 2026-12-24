<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-fmdemo-modern.csd: foscil with a Moving Index
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// cheesy FM

// f1  0   4096 10 1
// i1  0   dur freq amp

instr 1                                          // accent
  car:i = 1.
  cps:i = p4
  imod:i = 1.0 * car
  igain:i = p5 * 0.763
  sust:i = p3 - 0.2
  env:k = linseg:k(0, 0.1, igain, sust, igain, 0.1, 0)
  index:k = line:k(1, p3, 2.)
  kmod:k = line:k(car, p3, car * 2)
  afm:a = foscil(env, cps, car, kmod, index, 1)  // sine
  outall afm
endin
</CsInstruments>
<CsScore>
i 1 0 10 450 1
</CsScore>
</CsoundSynthesizer>
