<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-varga-kick4-modern.csd: Kick No. 4 with a Whole Drum Loop
// Istvan Varga. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab256@global:i = ftgen(256, 0, 262144, 10, 1)

seed 0

instr 1

  vol:i = 2.0
  bpm:i = 63

  rel:i = 0.05

  strtf1:i = 5.3333
  fdec1:i = 20
  strtf2:i = 0.5
  fdec2:i = 256

  nsmix:i = 4.0

  LPf:i = 2.0
  LPd:i = 4.0

  AM1s:i = 3.0
  AM1d:i = 1024
  AM2s:i = 0.25
  AM2d:i = 4

  btime:i = 60 / bpm

  p3 = p3 + rel + 0.05

  mkey:i = p4
  mvel:i = p5

  icps:i = (440.0 * exp(log(2.0) * ((mkey) - 69.0) / 12.0))
  iamp:i = (0.0039 + mvel * mvel / 16192) * vol * 16384
  kamp:k = linseg:k(1, p3 - (rel + 0.05), 1, rel, 0, 0.05, 0)

  k_:k = port(1, btime / fdec1, strtf1)
  k__:k = port(1, btime / fdec2, strtf2)
  kcps:k = icps * k_ * k__

  numh:k = sr / (2 * kcps)
  a1:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0)
  a2:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0.5)
  a1 = tone(a1 - a2, 10)
  a0:a = a1

  a_:a = unirand:a(2)
  a_ = tone(a_ - 1, kcps)
  a0 = a0 + a_ * nsmix

  k_ = expseg:k(1, btime / AM1d, 0.5)
  k__ = expseg:k(1, btime / AM2d, 0.5)
  k_ = (1 - k_) * (1 - AM1s) + AM1s
  k__ = (1 - k__) * (1 - AM2s) + AM2s
  a0 = a0 * k_ * k__

  a1 = a0

  k_ = port(0, btime / LPd, LPf)
  a0 = butterlp(a0, kcps * k_)

  a_ = butterhp(a1, kcps * 1)
  a_ = butterlp(a_, kcps * 8)
  k_ = expseg:k(1, 0.005, 0.5)
  a0 = a0 + 1.5 * a_ * k_

  a0 = butterlp(a0 * iamp * kamp, sr * 0.48)
  a0 = limit:a(a0, -30000, 30000)

  outall a0 / 32768

endin
</CsInstruments>
<CsScore>
t 0 33

// t 0 145.00
// i 90 0.0000 200.000

i 1 0  0.4500 33 127
i 1 1  0.4500 33 127
i 1 2  0.4500 33 127
i 1 3  0.4500 33 127
i 1 4  0.4500 33 127
i 1 5  0.4500 33 127
i 1 6  0.4500 33 127
i 1 7  0.4500 33 127
i 1 8  0.4500 33 127
i 1 9  0.4500 33 127
i 1 10 0.4500 33 127
i 1 11 0.4500 33 127
i 1 12 0.4500 33 127
i 1 13 0.4500 33 127
i 1 14 0.4500 33 127
i 1 15 0.4500 33 127
i 1 16 0.4500 33 127
i 1 17 0.4500 33 127
i 1 18 0.4500 33 127
i 1 19 0.4500 33 127
i 1 20 0.4500 33 127
i 1 21 0.4500 33 127
i 1 22 0.4500 33 127
i 1 23 0.4500 33 127
i 1 24 0.4500 33 127
i 1 25 0.4500 33 127
i 1 26 0.4500 33 127
i 1 27 0.4500 33 127
i 1 28 0.4500 33 127
i 1 29 0.4500 33 127
i 1 30 0.4500 33 127
i 1 31 0.4500 33 127
i 1 32 0.4500 33 127
e
</CsScore>
</CsoundSynthesizer>
