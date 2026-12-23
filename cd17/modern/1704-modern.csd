<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1704-modern.csd: An Instrument with Two Sampled Sounds
// Fabio P. Bertolotti. From The Csound Book, CD-ROM chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  dur:i = (p3 > 0.1 ? p3 : 0.1) // duration in seconds, 0.1 minimum
  ifreq:i = cpspch(p4)  // frequency
  amp:i = p5            // amplitude, in range 0 to 1
  rise:i = p6           // start value for the amplitude envelope
  // (nonzero for a legato effect)
  // the cello is an f of 175 HZ, 1.53 seconds long. the violin is a c of 261.6 HZ, 1.21 seconds long
  per:i = (ifreq < 214 ? 1.53 : 1.21)
  // crescendo amplitude envelope
  resc:k = linseg:k(rise, dur / 3, amp, dur / 3, amp, dur / 3, rise * amp)
  // compute ksmod for adsyn such that there is a nice staccato at the beginning of short notes
  ia0:i = per / (4 * dur)
  ia1:i = sqrt(dur / per)
  iaa:i = (ia0 > ia1 ? ia0 : ia1)
  ikk:i = (iaa * per / dur) / (1 - exp(-iaa))
  smod:k = expon:k(ikk, dur, ikk * exp(-iaa))
  // the weights of the base and the supplements depend on the amplitude
  bamp:k = 1 - amp / 3  // base data from 1 to 0.66
  aamp:k = 3 * amp      // supplements from 0 to 3
  samp:k = 2 * amp      // and from 0 to 2
  ramp:k = 2 * amp
  // choose one of the two sampled sounds
  if ifreq < 214 goto sound1
  kfreq:k = ifreq / 261.6
  ab:a = adsyn(bamp, kfreq, smod, "violin_base.het")
  aa:a = adsyn(aamp, kfreq, smod, "violin_sup_a.het")
  as:a = adsyn(samp, kfreq, smod, "violin_sup_s.het")
  ar:a = adsyn(ramp, kfreq, smod, "violin_sup_r.het")
  goto finish
sound1:
  kfreq = ifreq / 175
  ab = adsyn(bamp, kfreq, smod, "cello_base.het")
  aa = adsyn(aamp, kfreq, smod, "cello_sup_a.het")
  as = adsyn(samp, kfreq, smod, "cello_sup_s.het")
  ar = adsyn(ramp, kfreq, smod, "cello_sup_r.het")
finish:
  tot:a = ab + aa + as + ar
  outall tot * resc * p7
endin
</CsInstruments>
<CsScore>
// A RISING LINE WITH A CRESCENDO
//ins  strt  dur   pch   amp  rise  level
i 1    0     1.2   7.00  0.4  0     1.2
i 1    1     0.45  7.07  0.5  0.2   1.2
i 1    1.4   0.45  8.0   0.6  0.2   1.2
i 1    1.8   0.45  8.04  0.7  0.2   1.2
i 1    2.2   1.6   8.07  0.8  0.3   1.2

// SHORT, LOUD NOTES
//ins  strt  dur   pch   amp  rise  level
i 1    3.8   0.2   8.05  0.9  0.8   1.2
i 1    4.05  0.2   8.04  0.9  0.8   1.2
i 1    4.3   0.2   8.02  0.9  0.8   1.2
i 1    4.55  0.2   7.11  0.9  0.8   1.2

// A SOFT CHORD
//ins  strt  dur   pch   amp  rise  level
i 1    4.8   2.4   8.0   0.3  0     1.2
i 1    4.8   2.4   7.04  0.3  0     1.2
i 1    4.8   2.4   6.09  0.4  0     1.2
</CsScore>
</CsoundSynthesizer>
