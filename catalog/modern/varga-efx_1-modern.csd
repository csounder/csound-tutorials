<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-efx_1-modern.csd: Drum Machine Effect
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab256@global:i = ftgen(256, 0, 262144, 10, 1)

seed 0

instr 1

  vol:i = 1.4                     // volume
  bpm:i = 130                     // tempo

  rel:i = 0.05                    // release time

  strtf1:i = 2.0000               // start frequency 1
  fdec1:i = 4                     // freq. decay speed 1
  strtf2:i = 0.5                  // start frequency 2
  fdec2:i = 256                   // freq. decay speed 2

  nsmix:i = 4.0                   // noise mix

  LPf:i = 2.0                     // LP filter start frequency / osc. freq.
  LPd:i = 0.5                     // LP filter freq. decay speed

  AM1s:i = 1.5                    // amp. envelope 1 start value
  AM1d:i = 1024                   // amp. envelope 1 decay speed
  AM2s:i = 0.35                   // amp. envelope 2 start value
  AM2d:i = 4                      // amp. envelope 2 decay speed

  btime:i = 60 / bpm

  p3 = p3 + rel + 0.05

  mkey:i = p4
  mvel:i = p5

  icps:i = (440.0 * exp(log(2.0) * ((mkey) - 69.0) / 12.0))
  iamp:i = (0.0039 + mvel * mvel / 16192) * vol * 16384
  kamp:k = linseg:k(1, p3 - (rel + 0.05), 1, rel, 0, 0.05, 0)

  k_:k = port(1, btime / fdec1, strtf1) // calculate base frequency
  k__:k = port(1, btime / fdec2, strtf2)
  kcps:k = icps * k_ * k__

  k__ = line:k(0, btime * 4, 1)
  k_ = cos(k__ * 3.14159265 * 0.5) * 1.3333 * icps
  kcps = limit:k(k_, 0, 20000)

  numh:k = sr / (2 * kcps)        // oscillator
  a1:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0)
  a2:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0.5)
  a1 = tone(a1 - a2, 10)
  a0:a = a1                       // a0 = osc. signal

  a_:a = unirand:a(2)             // noise generator
  a_ = tone(a_ - 1, kcps)
  a0 = a0 + a_ * nsmix

  k_ = expseg:k(1, btime / AM1d, 0.5) // amp. envelopes
  k__ = expseg:k(1, btime / AM2d, 0.5)
  k_ = (1 - k_) * (1 - AM1s) + AM1s
  k__ = (1 - k__) * (1 - AM2s) + AM2s
  a0 = a0 * k_ * k__

  a1 = a0

  k_ = port(0, btime / LPd, LPf)  // LP filter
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
t 0 130

i 1 0.0000 8.0000 33 127
// i 1 1.0000 0.4500 33 127
// i 1 2.0000 0.4500 33 127
// i 1 3.0000 0.4500 33 127
// i 1 4.0000 0.4500 33 127
// i 1 5.0000 0.4500 33 127
// i 1 6.0000 0.4500 33 127
// i 1 7.0000 0.4500 33 127

e
</CsScore>
</CsoundSynthesizer>
