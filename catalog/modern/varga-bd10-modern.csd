<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd10-modern.csd: Techno Kick 10: Noise, Filters and Compressor
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

seed 0

gax0@global:a init 0

instr 1

  vol:i = table:i(0, 64)          // volume
  bpm:i = table:i(1, 64)          // tempo

  rel:i = table:i(2, 64)          // release time

  strtf1:i = table:i(3, 64)       // start frequency 1
  fdec1:i = table:i(4, 64)        // freq. decay speed 1
  strtf2:i = table:i(5, 64)       // start frequency 2
  fdec2:i = table:i(6, 64)        // freq. decay speed 2

  nsmix:i = table:i(7, 64)        // noise mix

  HP1f:i = table:i(8, 64)         // HP filter 1 frequency / osc. freq.
  BP1f:i = table:i(9, 64)         // BP filter 1 frequency / osc. freq.
  BP1b:i = table:i(10, 64)        // BP filter 1 bandwidth / osc. freq.

  HP2f:i = table:i(11, 64)        // HP filter 2 frequency / osc. freq.
  HP2m:i = table:i(12, 64)        // HP filter 2 mix
  HP3f:i = table:i(13, 64)        // HP filter 3 frequency / osc. freq.
  HP3m:i = table:i(14, 64)        // HP filter 3 mix

  HPxf:i = table:i(15, 64)        // output HP filter frequency / note frequency
  HPxr:i = table:i(16, 64)        // output HP filter resonance

  LPf1:i = table:i(17, 64)        // output LP filter frequency 1 / osc. freq.
  LPd1:i = table:i(18, 64)        // output LP filter frequency 1 decay speed
  LPf2:i = table:i(19, 64)        // output LP filter frequency 2 / osc. freq.
  LPd2:i = table:i(20, 64)        // output LP filter frequency 2 decay speed

  AM1s:i = table:i(21, 64)        // amp. envelope 1 start value
  AM1d:i = table:i(22, 64)        // amp. envelope 1 decay speed
  AM2s:i = table:i(23, 64)        // amp. envelope 2 start value
  AM2d:i = table:i(24, 64)        // amp. envelope 2 decay speed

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

  numh:k = sr / (2 * kcps)        // oscillator
  a1:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0)
  a2:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0.5)
  a1 = tone(a1 - a2, 10)
  a0:a = a1                       // a0 = osc. signal

  a_:a = unirand:a(2)             // noise generator
  a_ = tone(a_ - 1, kcps)
  a0 = a0 + a_ * nsmix

  a1 = a0                         // save osc. output

  a0 = butterhp(a0, HP1f * kcps)  // HP filter 1

  a0 = butterbp(a0, BP1f * kcps, BP1b * kcps) // BP filter 1

  a_ = butterhp(a1, HP2f * kcps)  // HP filter 2 and 3
  a__:a = butterhp(a1, HP3f * kcps)
  a0 = a0 + a_ * HP2m + a__ * HP3m

  a0 = butterhp(a0, HPxf * icps)  // output HP filter
  a0 = pareq(a0, HPxf * icps, HPxr * 1.4142, HPxr, 0)

  k_ = port(0, btime / LPd1, LPf1) // output LP filter
  k__ = port(0, btime / LPd2, LPf2)
  a0 = butterlp(a0, kcps * (k_ + k__))

  k_ = expseg:k(1, btime / AM1d, 0.5) // amp. envelopes
  k__ = expseg:k(1, btime / AM2d, 0.5)
  k_ = (1 - k_) * (1 - AM1s) + AM1s
  k__ = (1 - k__) * (1 - AM2s) + AM2s
  a0 = a0 * k_ * k__

  gax0 = gax0 + (a0 * iamp * kamp)

endin

instr 90

  // compressor parameters

  amp:i = table:i(25, 64)         // output volume
  clpl:i = table:i(26, 64)        // ouput clip level
  mxlvl:i = table:i(27, 64)       // threshold level
  comp1:i = table:i(28, 64)       // compression ratio below thr. level
  comp2:i = table:i(29, 64)       // compression ratio above thr. level
  del1:i = table:i(30, 64)        // delay time in sec.
  att:i = table:i(31, 64)         // envelope attack speed
  dec:i = table:i(32, 64)         // envelope decay speed
  frq1:i = table:i(33, 64)        // lowpass filter freq.

  comp1 = comp1 - 1
  comp2 = comp2 - 1
  lvl:k init 0

  a1:a = gax0
  ad1:a = delay(a1, del1)
  gax0 = 0

  atmp:a = abs(a1)                // klvl = signal level
  ktmp:k = downsamp(atmp)
  atmp = tone(atmp, (ktmp > lvl ? att : dec))
  atmp = butterlp(atmp, frq1)
  lvl = downsamp(atmp)

  ktmp = lvl / mxlvl
  ktmp = (ktmp < 1 ? exp(log(ktmp) * comp1) : exp(log(ktmp) * comp2))

  a0:a = (ad1 * ktmp * amp)
  a0 = limit:a(a0, -clpl, clpl)
  a0 = butterlp(a0, (sr * 0.48))

  outall a0

endin
</CsInstruments>
<CsScore>
t 0 140.00  // tempo

i 90 0.0000 34.000  // output instrument

#define Rhytm1(xstrt) #

i 1 [$xstrt+0.0000] 0.4500 31 120
i 1 [$xstrt+0.9900] 0.4500 31 116
i 1 [$xstrt+1.9900] 0.4500 31 127
i 1 [$xstrt+3.0000] 0.4500 31 116
i 1 [$xstrt+4.0000] 0.4500 31 120
i 1 [$xstrt+4.9900] 0.4500 31 116
i 1 [$xstrt+5.9900] 0.4500 31 118
i 1 [$xstrt+7.0000] 0.4500 31 116

#

$Rhytm1(0)
$Rhytm1(8)
$Rhytm1(16)
$Rhytm1(24)

f 64 0 64 -2
    0.7      // volume
    140      // tempo
    0.05     // release time
    5.3333   // start frequency 1
    16       // freq. decay speed 1
    0.5      // start frequency 2
    128      // freq. decay speed 2
    4.0      // noise mix
    0.25     // HP filter 1 frequency / osc. freq.
    1.0      // BP filter 1 frequency / osc. freq.
    1.0      // BP filter 1 bandwidth / osc. freq.
    2.0      // HP filter 2 frequency / osc. freq.
    0.7      // HP filter 2 mix
    8.0      // HP filter 3 frequency / osc. freq.
    -2.0     // HP filter 3 mix
    1.333    // output HP filter freq. / note freq.
    2.0      // output HP filter resonance
    12.0     // output LP filter frq. 1 / osc. freq.
    8        // output LP filter frq. 1 decay speed
    4.0      // output LP filter frq. 2 / osc. freq.
    8        // output LP filter frq. 2 decay speed
    16.0     // amp. envelope 1 start value
    256      // amp. envelope 1 decay speed
    0.25     // amp. envelope 2 start value
    4        // amp. envelope 2 decay speed

// compressor parameters

.916  // output volume
.916  // output clip level
1.0  // threshold level
1.0  // compression ratio below thr. level
0.0  // compression ratio above thr. level
0.0002  // delay time
5000  // envelope LP filter 1 freq. (attack)
500  // envelope LP filter 1 freq. (decay)
2000  // envelope LP filter 2 frequency (Hz)

f 256 0 262144 10 1

e  // end of score
</CsScore>
</CsoundSynthesizer>
