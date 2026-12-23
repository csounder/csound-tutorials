<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-analog1-modern.csd: Moog-Style Oscillator: Saw, Pulse and Triangle
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// A set of analog modeling instruments using resonant low-pass
// filter by Hans Mikelson November 1998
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
instr 10

  dur:i = p3                                              // duration
  amp:i = p4                                              // amplitude
  fqc:i = cpspch(p5)                                      // frequency
  rtfqc:i = sqrt(fqc)                                     // square root of frequency
  ifco:i = p6 * fqc / 500                                 // filter cut off (higher frequencies get a higher cut off)
  rez:k init p7                                           // resonance does not change in this instrument
  wave:i = p8                                             // selected wave form 1=saw, 2=square/pwm, 3=tri/saw-ramp-mod
  pwch:i = p9                                             // pwm srm modulation channel
  leak:i = (wave == 2 ? 0.999 : (wave == 3 ? 0.995 : 0.999)) // leaky integration value

  kpw:k = zkr(pwch)                                       // read the ZAK modulation channel
  pwn:k = kpw - 0.5                                       // get a pulse width that goes from -.5 to .5

  kfco:k = expseg:k(100 + 0.01 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.001 * ifco + 100) // filter envelope

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)                // band-limited impulse train
  pulse2:a = vdelay(pulse1, 1000 / fqc * kpw, 1000 / fqc) // delay the impulse train by lambda/pw.

  saw:a = biquad(pulse1, 1, 0, 0, 1, -leak, 0)            // biquad is used to do a leaky integrator for saw wave
  pdiff:a = pulse1 - pulse2                               // pulse difference is needed for square wave
  sqr1:a = biquad(pdiff, 1, 0, 0, 1, -leak, 0)            // biquad used for leaky integrator of pulse difference
  sqr:a = sqr1 + pwn                                      // adjustment to remove DC component
  tri1:a = biquad(sqr1, 1, 0, 0, 1, -leak, 0)             // triangle wave, many adjustments are necessary to conteract amplitude
  tri:a = (tri1 * rtfqc / (kpw * (1 - kpw)) / 3000 + 5 * pwn / rtfqc) * (1 - pwn * pwn * 20 / rtfqc) / sr * 44100 // and DC variations

  sig:a = (wave == 2 ? sqr : (wave == 3 ? tri : saw))     // select your waveform here

  // aout    rezzy     asig, kfco, krez         ; APPLY THE FILTER

  outs sig * amp, sig * amp                               // stereo ouput and amplification
endin
</CsInstruments>
<CsScore>
// SCORE

// LFO Note 0<PWM<1
//  Sta Dur Amp Fqc Wave Offset OutCh
i 5 0   12  .8  1   1    .5     1

// Synth Wave 1=Saw, 2=Square/PWM, 3=Tri/Saw-Ramp-Mod
//   Sta Dur Amp Pitch Fco  Rez Wave PulseWCh
i 10 0   1   .61 6.00  5000 20  1    1
i 10 +   .   .   7.00  .    .   .    .
i 10 .   .   .   8.00  .    .   .    .
i 10 .   .   .   9.00  .    .   .    .

i 10 . . . 6.00 . . 2 .
i 10 . . . 7.00 . . . .
i 10 . . . 8.00 . . . .
i 10 . . . 9.00 . . . .

i 10 . . . 6.00 . . 3 .
i 10 . . . 7.00 . . . .
i 10 . . . 8.00 . . . .
i 10 . . . 9.00 . . . .
</CsScore>
</CsoundSynthesizer>
