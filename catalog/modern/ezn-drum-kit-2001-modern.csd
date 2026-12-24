<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-drum-kit-2001-modern.csd: A Drum Kit in Zak Space
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 1024, -8, 1, 256, 1, 256, .7, 256, .1, 256, .01)

// Drum Kit
// Coded by Hans Mikelson January 2001
zakinit 50, 50                                      // Initialize the zak system

// Pinkish noise
instr 1

  iseed:i = p4                                      // Random generator seed
  iout:i = p5                                       // Zak output channel

  sig:a = pinkish(2, 0, 20, iseed)                  // Use multi-rate pink noise

  zaw sig, iout                                     // Write to the audio zak channel

endin

// Sampled noise
instr 2

  amp1:i = p4                                       // Amplitude for channel 1
  amp2:i = p5                                       // Amplitude for channel 2
  wave:i = p6                                       // Sample waveform file
  offs:i = p7                                       // Offset
  out1:i = p8                                       // Zak output channel for left signal
  out2:i = p9                                       // Zak output channel for right signal

  sigl:a, sigr:a diskin wave, 1, offs, 1            // Read in the wave
  sigl = sigl * 32768
  sigr = sigr * 32768

  zaw sigl / 32767 * amp1, out1                     // Write to zak audio
  zaw sigr / 32767 * amp2, out2                     // channels 1 and 2

endin

// Kick Drum 1
instr 10

  dur:i = p3                                        // Duration
  amp:i = p4                                        // Amplitude
  lowf:i = p5                                       // Low frequency
  hif:i = p6                                        // High freqency
  panl:i = sqrt(p7)                                 // Pan left & right use sqrt
  panr:i = sqrt(1 - p7)                             // for smoother panning
  acc:i = p8                                        // Accent
  rez:i = p9                                        // Resonance
  iod:i = p10                                       // Overdrive
  mix:i = p11                                       // OvrToneMix

  // Freq Envelope
  fenv:k = linseg:k(hif, dur * 0.1 / acc, hif * 0.7, dur * 0.2 / acc, lowf * 1.5, dur - dur * 0.3 / acc, lowf)

  // Freq Envelope
  fenv2:k = linseg:k(hif * 2, dur * 0.1 / acc, hif, dur * 0.2 / acc, lowf * 2, dur - dur * 0.3 / acc, lowf * 1.2)

  // Amp Envelope generate a pulse of noise
  aenv:k = linseg:k(0, 0.001, 1, 0.02, 1, 0.04, 0.1, dur - 0.061, 0)
  dclck:k = linseg:k(1, dur - 0.05, 1, 0.05, 0)     // Declick

  sigl:a = zar(1)                                   // Read the noise from the zak audio channels
  sigr:a = zar(2)                                   // Note that the noise must be on channels 1 and 2

  // Set up left channel
  fltl:a = moogvcf(sigl * aenv, fenv, rez)          // Moog filter
  fltl2:a = moogvcf(sigl * aenv, fenv2, rez)        // Moog filter
  out1l:a = (fltl + 0.5 * mix * fltl2) * aenv * iod / acc // Pulse & mix the noise
  rmsl:k = rms(out1l, 1000)                         // Limiter, get rms
  liml:k = table3:k(rmsl * 0.5, 5, 1)               // Get limiting value
  outl:a = out1l * liml * amp * dclck * acc         // Scale again and ouput

  // Set up right channel
  fltr:a = moogvcf(sigr * aenv, fenv, rez)          // Moog filter
  fltr2:a = moogvcf(sigr * aenv, fenv2, rez)        // Moog filter
  out1r:a = (fltr + 0.5 * mix * fltr2) * aenv * iod / acc // Pulse & mix the noise
  rmsr:k = rms(out1r, 1000)                         // Limiter, get rms
  limr:k = table3:k(rmsr * 0.5, 5, 1)               // Get limiting value
  outr:a = out1r * limr * amp * dclck * acc         // Scale again and ouput

  outs (outl * panl * 3) / 46152, (outr * panr * 3) / 46152 // Output the sound

endin

// Kick Drum 2
instr 11

  dur:i = p3                                        // Duration
  iamp:i = p4                                       // Amplitude
  hif:i = p5                                        // Low frequency
  lof:i = p6                                        // High freqency
  panl:i = sqrt(p7)                                 // Pan left & right use sqrt
  panr:i = sqrt(1 - p7)                             // for smoother panning
  dec:i = p8                                        // Decay
  tens:i = p9                                       // Tension
  hit:i = p10                                       // Accent
  iq:i = p11                                        // Pitch Bend Q (oscilation)
  iod:i = p12                                       // Amplitude of overtones
  ioc:i = p13                                       // Control of overtone amplitudes
  iof:i = p14                                       // Control of overtone frequencies
  sus:i = p15                                       // Sustain
  iqf:i = p16                                       // FM resonance frequency
  lpf:i = p17                                       // Amp low pass frequency

  // Freq Envelope
  fqc:a = linseg:a(hif, dec, lof, dur * -dec, lof)  // Hi-Lo fqc sweep
  fqc2:a = rezzy(fqc, iqf, iq)                      // Add some ripples
  fqc3:a = fqc - fqc2 * tens                        // Mix fqc sweep with ripples

  aamp:a = expseg:a(1, dur, sus)                    // Exp amp envelope
  amp2:a = butlp(aamp, lpf)                         // Low pass version
  amp3:a = (aamp * hit + amp2 * (1 - hit))          // Mix the two envelopes for different attacks
  dclk:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope

  sig:a = oscil:a(1, fqc3, 1)                       // Simple sine oscillator

  oc1:i = 1 + ioc                                   // Overtone control for base fqc*2
  oc2:i = 1 + ioc * 2                               // ditto fqc*3
  oc3:i = 1 + ioc * 3                               // ditto fqc*5

  sig2a:a = oscil:a(1, fqc3 * 2, 1, 0.25)           // Sine oscillator 2
  sigo:a = sig2a + 0.95                             // Scale for the tanh
  sig2b:a = -tanh((sig2a + 0.9) * oc1) + 1          // Create a squarish envelope for the overtones
  sig2c:a = (sig2a * sig2b) * amp3^oc1              // This makes pulses of sine waves

  sig3a:a = oscil:a(1, fqc3 * (1 + iof * 2), 1, 0.25) // Sine oscillator 3
  sig3b:a = -tanh(sigo * oc2) + 1                   // Squarish envelope pulses
  sig3c:a = (sig3a * sig3b) * amp3^oc2              // Adjust the magnitude with ioc2

  sig5a:a = oscil:a(1, fqc3 * (1 + iof * 4), 1, 0.25) // Sine oscillator 5
  sig5b:a = -tanh(sigo * oc2) + 1                   // Squarish envelope pulses
  sig5c:a = (sig5a * sig5b) * amp3^oc3              // Adjust the magnitude

  // Prepare for output
  aout:a = (sig * amp3 + (sig2c + sig3c + sig5c) * iod) * dclk * iamp
  outl:a = aout
  outr:a = aout

  outs (outl * panl) / 46152, (outr * panr) / 46152 // Output the sound

endin

// Stereo Cymbal 2
instr 24

  dur:i = p3                                        // Duration
  iamp:i = p4                                       // Amplitude
  fqc:i = cpspch(p5)                                // Pitch
  panl:i = sqrt(p6)                                 // Pan left
  panr:i = sqrt(1 - p6)                             // Pan right
  fco:i = p7                                        // Fco
  iq:i = p8                                         // Q
  otv:i = p9                                        // Overtone volume
  otf:i = fco * p10                                 // Fco*OTFqc
  otq:i = iq * p11                                  // q*otq
  inchl:i = 1                                       // Noise input for left channel
  inchr:i = 2                                       // Noise input for right channel
  mix:i = p12

  dclk:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope
  kamp:k = expseg:k(1, dur, 0.01)
  amp2:k = linseg:k(0, dur * 0.2, 1, dur * 0.4, 0.3, dur * 0.4, 0)
  amp2 = amp2 * mix
  amp3:k = linseg:k(0, 0.002, 1, 0.004, 0.5, 0.004, 0, dur - 0.01, 0)
  flp:k = linseg:k(8000, 0.01, 5000, dur - 0.01, 1000)

  rndl:a = zar(inchl)
  rndr:a = zar(inchr)

  // asig0 vco 1, ifqc*.5,  2, .5, 1, 1 ; Generate impulse
  sig1:a = vco(1, fqc, 2, 0.5, 1, 1)                // Generate impulse
  sig2:a = vco(1, fqc * 1.5, 2, 0.5, 1, 1)          // Generate impulse

  sigl:a = (sig1 * sig2 * (1 + rndl)) * kamp + rndl * amp2
  sigr:a = (sig1 * sig2 * (1 + rndr)) * kamp + rndr * amp2

  outl1:a = rezzy(sigl, fco, iq, 1)                 // Apply amp envelope and declick
  outr1:a = rezzy(sigr, fco, iq, 1)                 // Apply amp envelope and declick

  outl2:a = rezzy(sigl, otf, otq, 1)                // Apply amp envelope and declick
  outr2:a = rezzy(sigr, otf, otq, 1)                // Apply amp envelope and declick

  outl:a = outl1 + outl2 * otv                      // Mix the signal with the overtone
  outr:a = outr1 + outr2 * otv

  lpl:a = butlp(outl, 15000)                        // Low pass filter the very high
  lpr:a = butlp(outr, 15000)                        // frequencies to get rid of some noise

  outs (lpl * panl * iamp * dclk) / 46152, (lpr * panr * iamp * dclk) / 46152

endin

// Snare 4
instr 34

  dur:i = p3                                        // Duration
  iamp:i = p4                                       // Amplitude
  fqc:i = cpspch(p5)                                // Pitch to frequency
  panl:i = sqrt(p6)                                 // Pan left
  panr:i = sqrt(1 - p6)                             // Pan right
  rez:i = p7                                        // Tone
  spdec:i = p8                                      // Spring decay
  spton:i = p9                                      // Spring tone
  spmix:i = p10                                     // Spring mix
  spq:i = p11                                       // Spring Q
  pbnd:i = p12                                      // Pitch bend
  pbtm:i = p13                                      // Pitch bend time

  rndr1:a init 0
  rndr2:a init 0

  dclk:k = linseg:k(1, dur - 0.002, 1, 0.002, 0)    // Declick envelope
  aamp:a = linseg:a(1, 0.2 / fqc, 1, 0.2 / fqc, 0, dur - 0.002, 0) // An amplitude pulse
  ptch:k = linseg:k(1, pbtm, pbnd, pbtm, 1, 0.1, 1)

  osc1:a = vco(1, fqc, 2, 1, 1, 1)                  // Use a pulse of the vco to stimulate the filters
  osc:a = -osc1 * aamp                              // Multiply by the envelope pulse
  osc2:a = butterlp(osc, 12000)                     // Lowpass at 12K to take the edge off

  sig1:a = moogvcf(osc, fqc * ptch, 0.9 * rez)      // Moof filter with high resonance for basic drum tone
  sig2:a = moogvcf(osc * 0.5, fqc * 2.1 * ptch, 0.75 * rez) // Sweeten with an overtone

  ampr:a = expseg:a(0.1, 0.002, 1, 0.2, 0.005)

  rnd1:a = zar(1)
  rnd2:a = zar(2)

  rnd1 = rnd1 * 2 * sig1
  rndr1 = delay(rnd1 - rndr2 * 0.6, 0.01)

  rnd2 = rnd2 * 2 * sig1
  rndr2 = delay(rnd2 - rndr1 * 0.6, 0.01)

  hp1l:a = rezzy(rnd1 + rndr1, 2700 * spton * ptch, 5 * spq, 1) // High pass rezzy based at 2700
  hp2l:a = butterbp(rnd1, 2000 * spton * ptch, 500 / spq) // Generate an undertone
  hp3l:a = butterbp(rnd1, 5400 * spton * ptch, 500 / spq) // Generate an overtone
  hpl:a = pareq(hp1l + hp2l * 0.7 + hp3l * 0.3, 15000, 0.1, 0.707, 2) // Attenuate the highs a bit

  hp1r:a = rezzy(rnd2 + rndr2, 2700 * spton * ptch, 5 * spq, 1) // High pass rezzy based at 2700
  hp2r:a = butterbp(rnd2, 2000 * spton * ptch, 500 / spq) // Generate an undertone
  hp3r:a = butterbp(rnd2, 5400 * spton * ptch, 500 / spq) // Generate an overtone
  hpr:a = pareq(hp1r + hp2r * 0.7 + hp3r * 0.3, 15000, 0.1, 0.707, 2) // Attenuate the highs a bit

  // Mix drum tones, pulse and noise signal & declick
  outl:a = (sig1 + sig2 + osc2 * 0.1 + hpl * spmix * 4) * iamp * dclk
  outr:a = (sig1 + sig2 + osc2 * 0.1 + hpr * spmix * 4) * iamp * dclk
  outs (outl * panl) / 46152, (outr * panr) / 46152 // Output the sound

endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1
// a0 0 10.8
//   Sta  Dur Amp   HiF  LoF Pan Dec Tens Hit PBendQ OD  OC  OF   Sustain RezFmF LPAmpF
i 11 0.0  .25 30000 200  80  .5  .05 .2   .5  4      .02 .1  1    .01     20     8
i 11 0.5  .   .     .    90  .   .   .1   .8  .      .05 .   .    .       .      .
i 11 1.0  .   .     .    95  .   .   .2   1   .      .1  .   .    .       .      .
i 11 1.5  .   .     .    100 .   .   .1   1   .      .   .5  .1   .       .      .
i 11 2.0  .   .     .    70  .   .   .4   .9  .      .   -.2 1    .       .      .
i 11 2.5  .   .     .    40  .   .1  .4   .9  20     .   .1  .    .       .      .
i 11 3.0  .   .     .    .   .   .   1    .9  10     .   .   .    .       .      .
i 11 3.5  .5  .     80   200 .   .2  1    .9  8      .2  .   .    .       .      2
i 11 4.0  .2  .     400  120 .   .   1    .9  8      .   .   .    .       .      6
i 11 4.5  .2  .     .    .   .   .02 1    .9  8      .   .   .    .       .      .
i 11 5.0  .5  .     .    .   .   .   2    .9  80     .   .   .    .       .      .
i 11 5.5  .3  .     .    .   .   .1  .5   .8  8      .5  .   .    .       .      .
i 11 6.0  .   .     1000 300 .   .   .2   .7  30     .5  .   .    .       .      .
i 11 6.5  .   .     .    20  .   .   .3   .3  .      .2  .3  .    .05     .      .
i 11 7.0  .2  .     800  90  .   .   .3   .3  .      .1  .   .    .1      .      .
i 11 7.5  .1  .     2000 140 .   .   .3   .3  .      .01 .   .    .4      .      .
i 11 8.0  .3  .     140  80  .   .04 .1   .9  8      .2  -.3 -.2  .01     .      .
i 11 8.5  .3  .     140  80  .   .   .    .   .      .   .5  .04  .       .      .
i 11 9.0  .3  .     240  70  .   .   .    .7  .      .2  .5  .1   .02     .      .
i 11 9.5  .3  .     180  70  .   .   .    .   .      .4  .3  .    .       .      .
i 11 10.0 .3  .     .    60  .   .   .    .5  30     .5  .1  -.06 .1      60     .
i 11 10.5 .3  .     300  110 .   .1  .5   .   40     -.3 -.1 .2   .       .      .

s
// a0 0 3
// Pink Noise
//  Sta Dur Seed Out
i 1 0   3   .5   1
i 1 0   3   .1   2

//   Sta Dur  Amp   Pitch Pan Fc   Q  OTAmp OTFqc OTQ Mix
i 24 0.0 .25  30000 8.00  .5  5333 40 0.5   1.5   0.2 .2
i 24 0.5 .    .     8.03  .5  6000 10 .     .     2   .5
i 24 1.0 .125 .     7.07  .5  5000 20 .     2     .2  2
i 24 1.5 .125 .     8.00  .5  7000 60 .     2     .2  1
i 24 2.0 .25  .     8.00  .5  7000 20 .     2     .2  1

s

// Pink Noise
//  Sta Dur Seed Out
i 1 0   4   .5   1
i 1 0   4   .1   2

//   Sta Dur Amp   Fqc  Pan Q   SprDec SprTone SprMix SprQ PBend PBTime
i 34 0.0 .5  30000 7.00 .5  .7  1      1       1      1    1.5   .1
i 34 0.5 .5  .     6.07 .   .   .      .       .      .    .     .
i 34 1.0 .5  .     6.00 .   .   .      .5      .      .    .     .
i 34 1.5 .5  .     6.07 .   .   .      1.5     2      2    2.0   .2
i 34 2.0 .5  .     6.07 .   .   .      1       .2     .5   1.5   .1
i 34 2.5 .5  .     8.00 .   .2  .      .5      .5     1    1.5   .
i 34 3.0 .5  .     6.00 .   .9  .      1.5     1      .9   0.25  .
i 34 3.5 .5  .     7.00 .   1.2 .      2       1      1.2  0.5   .

s

f 1 0 65536 10 1

t0 80

// Pink Noise
//  Sta Dur Seed Out
i 1 0   16  .5   1
i 1 0   16  .1   2

// Cymbal
//   Sta Dur  Amp   Pitch Pan Fc   Q    OTAmp OTFqc OTQ Mix
i 24 0.0 0.25 30000 8.00  0.7 5333 40.0 0.5   1.5   0.2 .2
i 24 +   .    .     .     .   .    <    .     .     .
i 24 .   .    .     .     .   .    <    .     .     .
i 24 .   .    .     .     .   .    <    .     .     .

i 24 . . 30000 . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .

i 24 . . 30000 . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . 20 . . .

i 24 . . 30000 . . . 20 . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .

i 24 . . 30000 . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .

i 24 . . 30000 . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . 40 . . .

i 24 . . 30000 . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .

i 24 . . 30000 . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . 30 . . .

i 24 . . 30000 . . 5333 40.0 . . .
i 24 . . .     . . .    <    . . .
i 24 . . .     . . .    <    . . .
i 24 . . .     . . .    <    . . .

i 24 . . 30000 . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .
i 24 . . .     . . . < . . .

i 24 . . 30000 . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . 20 . . .

i 24 . . 30000 . . . 20 . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . <  . . .
i 24 . . .     . . . 30 . . .

// Bass Kick Drum 2
//   Sta  Dur Amp   HiF LoF Pan Dec Tens Hit PBendQ OD  OC OF Sustain RezFmF LPAmpF
i 11 0.0  .25 30000 200 90  .5  .03 .2   .5  4      .02 .1 1  .01     20     8
i 11 1.0  .25 .     .   .   .   .   .    .   .      .   .  .  <       .      <
i 11 1.75 .25 .     .   .   .   .   .    .   .      .   .  .  <       .      <
i 11 2.0  .25 .     .   .   .   .   .    .   .      .   .  .  <       .      <
i 11 3.0  .25 .     .   .   .   .   .    .   .      .   .  .  <       .      <

i 11 4.0  .25 . . . . . . . . . . . <   . <
i 11 5.0  .25 . . . . . . . . . . . <   . <
i 11 6.0  .25 . . . . . . . . . . . <   . <
i 11 6.25 .25 . . . . . . . . . . . <   . <
i 11 7.0  .25 . . . . . . . . . . . .03 . 9

i 11 8.0  .25 . . . . . . . . . . . .01 . 8
i 11 9.0  .25 . . . . . . . . . . . <   . <
i 11 9.75 .25 . . . . . . . . . . . <   . <
i 11 10.0 .25 . . . . . . . . . . . <   . <
i 11 11.0 .25 . . . . . . . . . . . <   . <

i 11 12.0 .25 . . . . . . . . . . . <   . <
i 11 12.5 .25 . . . . . . . . . . . <   . <
i 11 13.0 .25 . . . . . . . . . . . <   . <
i 11 13.5 .25 . . . . . . . . . . . <   . <
i 11 14.0 .25 . . . . . . . . . . . <   . <
i 11 14.5 .25 . . . . . . . . . . . <   . <
i 11 15.0 .25 . . . . . . . . . . . <   . <
i 11 15.5 .25 . . . . . . . . . . . .04 . 10

//   Sta Dur Amp   Fqc  Pan Q  SprDec SprTone SprMix SprQ PBend PBTime
i 34 .5  .5  30000 7.00 .3  .7 1      1       1      1    1.5   .1
i 34 1.5 .   .     .    .   <  2      .       .      .    .     .
i 34 2.5 .   .     .    .   <  1      .       .      .    .     .
i 34 3.5 .   .     .    .   1  2      .       .      .    .     .

i 34 4.5  .5 30000 7.00 .3 .7 1 1 1 1 1.5 .1
i 34 5.5  .  .     .    .  <  1 . . . .   .
i 34 6.5  .  .     .    .  <  1 . . . .   .
i 34 6.75 .  .     .    .  <  1 . . . .   .
i 34 7.5  .  .     .    .  1  2 . . . .   .

i 34 8.5  .5 30000 7.00 .3 .7 1 1 1 1 1.5 .1
i 34 9.5  .  .     .    .  <  2 . . . .   .
i 34 10.5 .  .     .    .  <  1 . . . .   .
i 34 11.5 .  .     .    .  1  2 . . . .   .

i 34 12.25  .5   30000 7.00 .3 .7 .1 1 .5 1 1.5 .1
i 34 12.75  .    .     .    .  <  <  . <  . <   .
i 34 13.25  .    .     .    .  <  <  . <  . <   .
i 34 13.75  .    .     .    .  <  <  . <  . <   .
i 34 14.25  .    .     .    .  <  <  . <  . <   .
i 34 14.5   .    .     .    .  <  <  . <  . <   .
i 34 14.75  .    .     .    .  <  <  . <  . <   .
i 34 15     .    .     .    .  <  <  . <  . <   .
i 34 15.125 .125 .     .    .  <  <  . <  . <   .
i 34 15.25  .    .     .    .  <  <  . <  . <   .
i 34 15.375 .    .     .    .  <  <  . <  . <   .
i 34 15.5   .    .     .    .  <  <  . <  . <   .
i 34 15.625 .    .     .    .  <  <  . <  . <   .
i 34 15.75  .    .     .    .  <  <  . <  . <   .
i 34 15.875 .    .     .    .  1  1  . 1  . .5  .
</CsScore>
</CsoundSynthesizer>
