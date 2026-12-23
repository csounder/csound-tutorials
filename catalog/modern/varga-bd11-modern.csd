<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd11-modern.csd: Techno Kick 11: Hoover Kick
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1

  vol:i = 1.2                     // volume
  bpm:i = 150                     // tempo

  rel:i = 0.05                    // release time

  strtf1:i = 64.0                 // start frequency / note f.
  fdec1:i = 128                   // freq. decay speed

  nsmix:i = 1.0                   // noise mix

  HP1f:i = 0.5                    // HP filter 1 frequency / osc. freq.
  BP1f:i = 1.0                    // BP filter 1 frequency / osc. freq.
  BP1b:i = 1.0                    // BP filter 1 bandwidth / osc. freq.

  HP2f:i = 2.0                    // HP filter 2 frequency / osc. freq.
  HP2m:i = 0.0                    // HP filter 2 mix
  HP3f:i = 8.0                    // HP filter 3 frequency / osc. freq.
  HP3m:i = 0.0                    // HP filter 3 mix

  HPxf:i = 1.0                    // output HP filter frequency / note frequency
  HPxr:i = 0.7                    // output HP filter resonance

  LPf1:i = 4.0                    // output LP filter frequency 1 / osc. freq.
  LPd1:i = 4                      // output LP filter frequency 1 decay speed
  LPf2:i = 4.0                    // output LP filter frequency 2 / osc. freq.
  LPd2:i = 4                      // output LP filter frequency 2 decay speed

  AMxd:i = 8                      // amp. envelope speed

  AM1s:i = 0.25                   // amp. envelope 1 start value
  AM1d:i = 8                      // amp. envelope 1 decay speed
  AM2s:i = 2.0                    // amp. envelope 2 start value
  AM2d:i = 2                      // amp. envelope 2 decay speed

  btime:i = 60 / bpm

  p3 = p3 + rel + 0.05

  mkey:i = p4
  mvel:i = p5

  icps:i = cpsmidinn(mkey)
  iamp:i = (0.0039 + mvel * mvel / 16192) * vol * 0.5
  kamp:k = linseg:k(1, p3 - (rel + 0.05), 1, rel, 0, 0.05, 0)

  k_:k = line:k(0, 1, 1)          // calculate osc. frequency
  kcps:k = icps * (k_ * (fdec1 / btime) + strtf1) / (k_ * (fdec1 / btime) + 1)

  numh:k = sr / (2 * kcps)        // square oscillator

  a__:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0)
  a___:a = buzz(sr / (10 * 3.14159265), kcps, numh, 256, 0.5)
  a0:a = tone(a__ - a___, 10)

  a_:a = unirand:a(2)             // noise generator
  a0 = a0 + (a_ - 1) * nsmix

  a1:a = a0                       // save osc. output

  a0 = butterhp(a0, HP1f * kcps)  // HP filter 1

  a0 = butterbp(a0, BP1f * kcps, BP1b * kcps) // BP filter 1

  a_ = butterhp(a1, HP2f * kcps)  // HP filter 2 and 3
  a__ = butterhp(a1, HP3f * kcps)
  a0 = a0 + a_ * HP2m + a__ * HP3m

  a0 = butterhp(a0, HPxf * icps)  // output HP filter
  a0 = pareq(a0, HPxf * icps, HPxr * 1.4142, HPxr, 0)

  k_ = port(1, btime / AMxd, 0)   // amp. envelope
  k__:k = sin(k_ * 3.14159265 * 2.0)
  a0 = a0 * k__

  k_ = expseg:k(1, btime / AM1d, 0.5) // amp. envelopes
  k__ = expseg:k(1, btime / AM2d, 0.5)
  k_ = (1 - k_) * (1 - AM1s) + AM1s
  k__ = (1 - k__) * (1 - AM2s) + AM2s
  a0 = a0 * k_ * k__

  k_ = port(0, btime / LPd1, LPf1) // output LP filter
  k__ = port(0, btime / LPd2, LPf2)
  a0 = butterlp(a0, kcps * (k_ + k__))

  a0 = butterlp(a0 * iamp * kamp, sr * 0.48)

  outall a0

endin

instr 90
endin
</CsInstruments>
<CsScore>
t 0 150.00  // tempo

i 90 0.0000 18.000  // output instrument

#define Rhytm1(xstrt) #

i 1 [$xstrt+0.0000] 0.4000 21 120
i 1 [$xstrt+0.9900] 0.4000 21 116
i 1 [$xstrt+1.9900] 0.4000 21 120
i 1 [$xstrt+3.0000] 0.4000 21 116
i 1 [$xstrt+4.0000] 0.4000 21 120
i 1 [$xstrt+4.9900] 0.4000 21 116
i 1 [$xstrt+5.9900] 0.4000 21 118
i 1 [$xstrt+7.0000] 0.4000 21 116

#

$Rhytm1(0)
$Rhytm1(8)

f 256 0 262144 10 1

e  // end of score
</CsScore>
</CsoundSynthesizer>
