<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rezhilo-modern.csd: Moog Oscillator and rezzy, High and Low
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 256, 1, 56, 2, 200, 2, 56, 1.5, 200, 1.5, 56, 1, 200, 1)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 1024, 1)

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
  maxd:i = 1 / ifqc * 2
  imode:i = p11

  leak:i = (wave == 2 ? 0.999 : (wave == 3 ? 0.995 : 0.999)) // leaky integration value

  kpw:k = zkr(pwch)                                       // read the ZAK modulation channel
  pwn:k = kpw - 0.5                                       // get a pulse width that goes from -.5 to .5
  kfco:k = expseg:k(100 + 0.1 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.1 * ifco + 100) // Filter envelope
  kpbend:k = oscil:k(1, 1 / dur, ipbend)                  // Pitch bend
  kamp:k = linseg:k(0, 0.01 * dur, iamp, 0.2 * dur, 0.8 * iamp, 0.59 * dur, 0.5 * iamp, 0.2 * dur, 0) // Amp envelope
  kfqc:k = ifqc * kpbend

  sig:a = vco(1, kfqc, wave, kpw, sine, maxd)
  aout:a = rezzy(sig, kfco * kpbend, rez, imode)          // apply the filter

  outs aout * kamp, sig * iamp                            // stereo ouput and amplification
endin
</CsInstruments>
<CsScore>
// LFO NOTE 0<PWM<1
//  STA DUR AMP FQC WAVE OFFSET OUTCH
i 5 0   2   .9  .5  1    .5     1

// Synth wave 1=saw, 2=square/pwm, 3=tri/saw-ramp-mod
//   STA DUR AMP  PITCH FCO  REZ WAVE PULSEWCH PBEND MODE
i 12 0.0 .6  .305 7.00  8000 10  1    1        3     0
i 12 0.5 .   .    6.03  .    .   2    .        .     0
i 12 1.0 .   .    8.05  .    .   2    .        .     0
i 12 1.5 .   .    7.07  .    .   3    .        .     0
</CsScore>
</CsoundSynthesizer>
