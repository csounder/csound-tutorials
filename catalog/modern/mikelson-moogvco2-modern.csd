<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-moogvco2-modern.csd: Moog Oscillator with rezzy, Another Line
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 256, 1, 56, 2, 200, 2, 56, 1.5, 200, 1.5, 56, 1, 200, 1)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 1024, 1)
Tab4@global:i = ftgen(4, 0, 1024, -7, 1, 300, 1, 62, 1.1246, 300, 1.1246, 62, 1.0, 300, 1.0)

// a set of analog modeling instruments using resonant low-pass
// filter by hans mikelson november 1998

zakinit 50, 50

// LFO
instr 5

  dur:i = p3
  amp:i = p4
  fqc:i = p5
  wave:i = p6
  offset:i = p7
  ioutch:i = p8

  sig:k = oscil:k(amp, fqc, wave)
  kout:k = sig * 0.5 + offset
  zkw kout, ioutch

endin

// VCO with rezzy filter
instr 11

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  ifqc:i = cpspch(p5)                                     // frequency
  rtfqc:i = sqrt(ifqc)                                    // square root of frequency
  ifco:i = p6 * ifqc / 500                                // filter cut off (higher frequencies get a higher cut off)
  rez:k init p7                                           // resonance does not change in this instrument
  wave:i = p8                                             // selected wave form 1=saw, 2=square/pwm, 3=tri/saw-ramp-mod
  pwch:i = p9                                             // pwm channel
  ipbend:i = p10                                          // pitch bend table
  sine:i = 1
  maxd:i = 2 * ifqc

  leak:i = (wave == 2 ? 0.999 : (wave == 3 ? 0.995 : 0.999)) // leaky integration value

  kpw:k = zkr(pwch)                                       // read the ZAK modulation channel
  pwn:k = kpw - 0.5                                       // get a pulse width that goes from -.5 to .5
  kfco:k = expseg:k(100 + 0.5 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.8 + 100, 0.1 * dur, 0.5 * ifco + 100) // filter envelope
  kpbend:k = oscil:k(1, 1 / dur, ipbend)                  // pitch bend
  kamp:k = linseg:k(0, 0.01 * dur, iamp, 0.2 * dur, 0.9 * iamp, 0.59 * dur, 0.9 * iamp, 0.2 * dur, 0) // amp envelope
  aamp:a = interp(kamp)
  kfqc:k = ifqc * kpbend

  sig:a = vco(1, kfqc, wave, kpw, sine, maxd)

  aout:a = rezzy(sig, kfco * kpbend, rez)                 // apply the filter

  outs aout * aamp, aout * aamp                           // stereo ouput and amplification
endin

// moog VCO with mikleson filter
instr 12

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  ifqc:i = cpspch(p5)                                     // frequency
  rtfqc:i = sqrt(ifqc)                                    // square root of frequency
  ifco:i = p6 * ifqc / 500                                // filter cut off (higher frequencies get a higher cut off)
  rez:k init p7                                           // resonance does not change in this instrument
  wave:i = p8                                             // selected wave form 1=saw, 2=square/pwm, 3=tri/saw-ramp-mod
  pwch:i = p9                                             // pwm channel
  ipbend:i = p10                                          // pitch bend table
  sine:i = 1
  maxd:i = 2 * ifqc

  leak:i = (wave == 2 ? 0.999 : (wave == 3 ? 0.995 : 0.999)) // leaky integration value

  kpw:k = zkr(pwch)                                       // read the ZAK modulation channel
  pwn:k = kpw - 0.5                                       // get a pulse width that goes from -.5 to .5
  kfco:k = expseg:k(100 + 0.1 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.2 + 100, 0.1 * dur, 0.4 * ifco + 100) // filter envelope
  kpbend:k = oscil:k(1, 1 / dur, ipbend)                  // pitch bend
  kamp:k = linseg:k(0, 0.01 * dur, iamp, 0.2 * dur, 0.8 * iamp, 0.59 * dur, 0.5 * iamp, 0.2 * dur, 0) // amp envelope
  aamp:a = interp(kamp)
  kfqc:k = ifqc * kpbend

  sig:a = vco(1, kfqc, wave, kpw, sine, maxd)

  aout:a = rezzy(sig, kfco * kpbend, rez)                 // apply the filter

  outs aout * aamp, aout * aamp                           // stereo ouput and amplification
endin

// moog VCO with mikleson filter
instr 13

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  ifqc:i = cpspch(p5)                                     // frequency
  rtfqc:i = sqrt(ifqc)                                    // square root of frequency
  ifco:i = p6 * ifqc / 500                                // filter cut off (higher frequencies get a higher cut off)
  rez:k init p7                                           // resonance does not change in this instrument
  wave:i = p8                                             // selected wave form 1=saw, 2=square/pwm, 3=tri/saw-ramp-mod
  sine:i = 1
  maxd:i = 2 / ifqc

  kpw:k init 0.5                                          // read the ZAK modulation channel
  kfco:k = expseg:k(100 + 0.1 * ifco, 0.2 * dur, ifco, 0.6 * dur, ifco, 0.2 * dur, 0.4 * ifco + 100) // filter envelope
  kamp:k = linseg:k(0, 0.2 * dur, iamp, 0.6 * dur, iamp, 0.2 * dur, 0) // amp envelope
  aamp:a = interp(kamp)
  kvibr:k = oscil:k(0.002, 6, 1)
  kfqc:k = ifqc * (1 + kvibr)
  fclf1:k = oscil:k(0.5, 0.5, 1)
  fclf2:k = oscil:k(0.5, 0.6, 1)

  sig1:a = vco(1, kfqc * 0.998, wave, kpw, sine, maxd)
  sig2:a = vco(1, kfqc * 0.999, wave, kpw, sine, maxd)
  sig3:a = vco(1, kfqc * 1.001, wave, kpw, sine, maxd)
  sig4:a = vco(1, kfqc * 1.002, wave, kpw, sine, maxd)

  outl1:a = rezzy(sig1 + sig3, kfco * 0.99 * (1 + fclf1), rez) // apply the filter
  outr1:a = rezzy(sig2 + sig4, kfco * 1.01 * (1 + fclf2), rez) // apply the filter
  outl2:a = rezzy(sig1 + sig3, kfco * 1.51 * (1 + fclf1), rez) // apply the filter
  outr2:a = rezzy(sig2 + sig4, kfco * 1.49 * (1 + fclf2), rez) // apply the filter

  outs (outl1 + outl2) * aamp, (outr1 + outr2) * aamp     // stereo ouput and amplification
endin
</CsInstruments>
<CsScore>
t 0 120

// LFO NOTE 0<PWM<1
//  STA DUR AMP FQC WAVE OFFSET OUTCH
i 5 0   32  .5  .1  1    .5     1

// Synth wave 1=saw, 2=square/pwm, 3=tri/saw-ramp-mod
//   STA DUR AMP  PITCH FCO   REZ WAVE PULSEWCH PBEND
i 12 0   .63 .61  5.04  20000 10  2    1        3
i 12 +   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
i 12 .   .63 .61  5.04  .     .   .    .        .
i 12 .   .37 .458 5.04  .     .   .    .        .
</CsScore>
</CsoundSynthesizer>
