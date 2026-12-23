<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd14-modern.csd: Techno Kick 14: Pure Noise Kick
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

seed 0
gax0@global:a init 0

instr 1

  vol:i = table:i(0, 40)     // volume
  bpm:i = table:i(1, 40)     // tempo

  rel:i = table:i(2, 40)     // release time

  strtf1:i = table:i(3, 40)  // start frequency 1
  fdec1:i = table:i(4, 40)   // freq. decay speed 1
  strtf2:i = table:i(5, 40)  // start frequency 2
  fdec2:i = table:i(6, 40)   // freq. decay speed 2

  bwx0:i = table:i(7, 40)    // noise bandwidth offset (Hz)
  bwx1:i = table:i(8, 40)    // noise bandwidth / osc. frequency

  LPf:i = table:i(9, 40)     // LP filter start frq. / osc. freq.
  LPd:i = table:i(10, 40)    // LP filter freq. decay speed

  AM1s:i = table:i(11, 40)   // amp. envelope 1 start value
  AM1d:i = table:i(12, 40)   // amp. envelope 1 decay speed
  AM2s:i = table:i(13, 40)   // amp. envelope 2 start value
  AM2d:i = table:i(14, 40)   // amp. envelope 2 decay speed

  btime:i = 60 / bpm

  p3 = p3 + rel + 0.05

  mkey:i = p4
  mvel:i = p5

  icps:i = cpsmidinn(mkey)
  iamp:i = (0.0039 + mvel * mvel / 16192) * vol
  kamp:k = linseg:k(1, p3 - (rel + 0.05), 1, rel, 0, 0.05, 0)

  k_:k = port(1, btime / fdec1, strtf1) // calculate base frequency
  k__:k = port(1, btime / fdec2, strtf2)
  kcps:k = icps * k_ * k__

  a_:a = unirand:a(2)        // oscillator
  a_ = a_ - 1
  a_ = butterbp(a_, kcps, bwx0 + kcps * bwx1)
  a0:a = a_

  k_ = expseg:k(1, btime / AM1d, 0.5) // amp. envelopes
  k__ = expseg:k(1, btime / AM2d, 0.5)
  k_ = (1 - k_) * (1 - AM1s) + AM1s
  k__ = (1 - k__) * (1 - AM2s) + AM2s
  a0 = a0 * k_ * k__

  a1:a = a0

  k_ = port(0, btime / LPd, LPf) // LP filter
  a0 = butterlp(a0, kcps * k_)

  a_ = butterhp(a1, kcps)
  a_ = butterlp(a_, kcps * 8)
  k_ = expseg:k(1, 0.005, 0.5)
  a0 = a0 + 1.5 * a_ * k_

  gax0 = gax0 + a0 * iamp * kamp

endin

instr 90

  amp:i = table:i(0, 64)     // output gain
  max1:i = table:i(1, 64)    // 1. max. level 1st limiter
  del1:i = table:i(2, 64)    // 1. delay time
  dec1:i = table:i(3, 64)    // 1. decay speed
  att1:i = table:i(4, 64)    // 1. attack speed
  frq1:i = table:i(5, 64)    // 1. lowpass filter freq.
  max2:i = table:i(6, 64)    // 2. max. level 2nd limiter
  del2:i = table:i(7, 64)    // 2. delay time
  dec2:i = table:i(8, 64)    // 2. decay speed
  att2:i = table:i(9, 64)    // 2. attack speed
  frq2:i = table:i(10, 64)   // 2. lowpass filter freq.

  a1:a = gax0                // get input signal
  gax0 = 0

  lv01:k init 0
  lv02:k init 0

  ad1:a = delay(a1, del1)    // 1. limiter

  klx:k = downsamp(abs(a1))
  lv01 = (klx > lv01 ? lv01 + (klx - lv01) * dec1 : lv01 + (klx - lv01) * att1)
  al1:a = upsamp(lv01)
  al1 = butterlp(al1, frq1)
  lv01x:k = downsamp(al1)

  a1 = (lv01x < max1 ? ad1 : ad1 * max1 / lv01x)

  ad1 = delay(a1, del2)      // 2. limiter

  klx = downsamp(abs(a1))
  lv02 = (klx > lv02 ? lv02 + (klx - lv02) * dec2 : lv02 + (klx - lv02) * att2)
  al1 = upsamp(lv02)
  al1 = butterlp(al1, frq2)
  lv02x:k = downsamp(al1)

  ad1 = (lv02x < max2 ? ad1 : ad1 * max2 / lv02x)

  ad1 = butterlp(amp * ad1, sr * 0.48)

  outall ad1

endin
</CsInstruments>
<CsScore>
t 0.00 135.00  // tempo

i 90 0.0000 12.000  // output instrument

i 1 0.0000 0.4000 33 127
i 1 1.0000 0.4000 33 127
i 1 2.0000 0.4000 33 127
i 1 3.0000 0.4000 33 127
i 1 4.0000 0.4000 33 127
i 1 5.0000 0.4000 33 127
i 1 6.0000 0.4000 33 127
i 1 7.0000 0.4000 33 127

f 40 0 32 -2
    1000.0   // volume
    135      // tempo
    0.05     // release time
    5.3333   // start frequency 1
    20       // freq. decay speed 1
    0.5      // start frequency 2
    256      // freq. decay speed 2
    0.0      // noise bandwidth offset (Hz)
    0.25     // noise bandwidth / osc. frequency
    4.0      // LP filter start frq. / osc. freq.
    4.0      // LP filter freq. decay speed
    16.0     // amp. envelope 1 start value
    1024     // amp. envelope 1 decay speed
    1.0      // amp. envelope 2 start value
    4        // amp. envelope 2 decay speed

f 64 0 16 -2
    .75      // output gain
    4.0      // 1. max. level limiter 1
    0.02     // 1. delay time
    0.01     // 1. decay speed (0..1)
    0.0001   // 1. attack speed
    25       // 1. LP filter freq.
    1.0      // 2. max. level limiter 2
    0.0025   // 2. delay time
    0.5      // 2. decay speed (0..1)
    0.0025   // 2. attack speed
    200      // 2. LP filter freq.

e  // end of score
</CsScore>
</CsoundSynthesizer>
