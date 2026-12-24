<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-res-modern.csd: Restless Resonance
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  iamp:i = p6
  dur:i = p3
  cps:i = cpspch(p5)
  nyq:i = sr / 2
  iport:i = 0.1
  iseed:i = p2 * 1234 + p2 * 432

  kamp:k = expon:k(iamp, 60, 0.004)
  kamp = linen:k(kamp, 0.1, dur, 0.1)
  vib:k = oscil:k(cps / 60, 1 / (2 * dur), 1)
  krnd:k = randi:k(1, 1)
  krnd = 1.8 + krnd
  k3:k = randh:k(400, krnd, iseed)
  kcf:k = port(600 + k3, iport)
  k4:k = randh:k(50, krnd, iseed)
  kbw:k = port(100 + k4, iport)
  // a1            buzz      kamp,icps+kvib,int(inyq/icps),1
  ndx:k = line:k(25, dur, 0)
  a1:a = foscil(kamp, cps, 1, 1.414, ndx, 1)
  sig:a = reson(a1, kcf, kbw)
  sig = balance(sig, a1)
  outall sig / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 5 0 8.00 10000
e
</CsScore>
</CsoundSynthesizer>
