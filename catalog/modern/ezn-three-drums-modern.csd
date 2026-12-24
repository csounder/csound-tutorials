<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-three-drums-modern.csd: Three Drums: Snare, Kick, Tom
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// 3 Drums
// Coded by Hans Mikelson October 9, 1999

// Formant pop
instr 10
  setksmps 1

  dur:i = p3                                              // Duration
  iamp:i = p4                                             // Amplitude
  fqc:i = cpspch(p5)
  panl:i = sqrt(p6)                                       // Pan left
  panr:i = sqrt(1 - p6)                                   // Pan right
  if1:i = p7 * fqc                                        // Formant fqc 1
  ia1:i = p8                                              // Formant amp 1
  wdth:i = p9 * 0.1                                       // Band width

  dclck:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope
  kamp:k = linseg:k(0, 0.001, 1, 0.002, 0, dur - 0.003, 0)

  arnd:a = rand:a(kamp * 6 / wdth)                        // Genrate impulse
  sig:a = butterbp(arnd, fqc, fqc * wdth)                 // Band pass filter
  sig1:a = butterbp(arnd, if1, if1 * wdth)                // Band pass filter

  aout:a = (sig + sig1 * ia1) * iamp * dclck              // Apply amp envelope and declick

  outs (aout * panl) / 56497, (aout * panr) / 56497       // Output the sound

endin

// Kick Drum
instr 11
  setksmps 1

  dur:i = p3                                              // Duration
  amp:i = p4                                              // Amplitude
  acc:i = p5                                              // Accent
  rez:i = p6                                              // Resonance
  iod:i = p7                                              // Overdrive
  lowf:i = p8                                             // Low Frequency

  fenv:k = linseg:k(1000 * acc, 0.02, 180, 0.04, 120, dur - 0.06, lowf) // Freq Envelope
  aenv:k = expseg:k(0.1, 0.001, 1, 0.02, 1, 0.04, 0.7, dur - 0.062, 0.7) // Amp Envelope
  dclck:k = linseg:k(0, 0.002, 1, dur - 0.042, 1, 0.04, 0) // Declick
  sig:a = rand:a(2)                                       // Random number

  flt:a = rezzy(sig, fenv, rez * 40)                      // Filter

  out1:a = flt * aenv * 3 * iod / acc                     // Scale the sound

  krms:k = rms(out1, 1000)                                // Limiter, get rms
  lim:k = table3:k(krms * 0.5, 5, 1)                      // Get limiting value
  aout:a = out1 * lim * amp * dclck / sqrt(iod) * 1.3     // Scale again and ouput

  outs aout / 56497, aout / 56497                         // Output the sound

endin

// FM Tom-Tom
instr 12
  setksmps 1

  dur:i = p3                                              // Duration
  amp:i = p4                                              // Amplitude
  ifqc:i = cpspch(p5)                                     // Convert pitch to frequency
  rez:i = p6                                              // Resonance or Q
  fco:i = p7                                              // Cut off frequency
  hit:i = p8                                              // Noise duration
  hamp:i = p9                                             // Noise amplitude
  panl:i = sqrt(p10)                                      // Pan left
  panr:i = sqrt(1 - p10)                                  // Pan right

  fqc1:a = linseg:a(1 + amp / 30000, hit * 0.5 * dur, 1, 0.1, 1) // Pitch bend
  afqc:a = fqc1 * fqc1                                    // Pitch bend squared
  dclck:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope
  amp1:a = expseg:a(0.01, 0.001, 1, dur - 0.001, 0.04)    // Tone envelope
  amp2:a = expseg:a(0.01, 0.001, 1, dur * hit - 0.001, 0.01) // Noise envelope

  rnd1:a = rand:a(hamp)                                   // Genrate noise
  arnd:a = rezzy(rnd1, fco, rez, 1)                       // High pass mode
  sig:a = oscil:a(1, afqc * ifqc * (1 + arnd * amp2), 1)  // Frequency modulation with noise

  aout:a = sig * amp * amp1 * dclck                       // Apply amp envelope and declick

  outs (aout * panl) / 56497, (aout * panr) / 56497       // Output the sound

endin
</CsInstruments>
<CsScore>
f 5 0 1024 -8 1 256 1 256 .5 128 .3 128 .1 256 .1

// Formant pop
//   Sta   Dur Amp   Pitch Pan FrmFqc FrmAmp BW
i 10 0.000 .15 25000 7.00  .5  4      .6     .18
i 10 0.250 .15 18000 7.04  .9  3.5    .8     .18
i 10 0.500 .15 25000 7.00  .7  4      .6     .16
i 10 0.750 .15 25000 7.00  .3  4      .6     .17

i 10 0.750 .25 0 7.00 .5 2 .6 2
s

i 10 0.000 .15 25000 7.00 .5 1   .6 .13
i 10 0.125 .15 25000 7.04 .1 1.5 .6 .18
i 10 0.375 .15 25000 7.04 .8 6   .6 .18
i 10 0.500 .15 25000 7.00 .7 2   .6 .16
i 10 0.625 .15 20000 7.07 .2 3   .6 .18
i 10 0.750 .15 25000 7.00 .3 4   .6 .17

i 10 0.750 .25 0 7.00 .5 2 .6 2
s

f 5 0 1024 -8 1 256 1 256 .5 128 .3 128 .1 256 .1

// Techno Bass Drum
//   Sta Dur Amp   Accent Q   Overdrive LowFqc
i 11 0.0 .18 30000 1.2    1   2         60
i 11 0.5 .   .     1      <   2.5       .
i 11 1.0 .   .     .      <   2         80
i 11 1.5 .2  .     .      1.5 3         40

s
i 11 0.0  .18 30000 1 1   2   60
i 11 0.5  .   .     . <   2.5 .
i 11 1.0  .   .     . <   2   .
i 11 1.5  .   .     . <   2   80
i 11 1.75 .25 .     . 1.5 3   60

//   Sta Dur Amp   Accent Q   Overdrive LowFqc
i 11 0.0 .18 30000 1.2    1   2         60
i 11 0.5 .   .     1      <   2.5       .
i 11 1.0 .   .     .      <   2         80
i 11 1.5 .2  .     .      1.5 3         40

s
i 11 0.0  .18 30000 1 1   2   60
i 11 0.5  .   .     . <   2.5 .
i 11 1.0  .   .     . <   2   .
i 11 1.5  .   .     . <   2   80
i 11 1.75 .25 .     . 1.5 3   60
s

// FM Tom-Toms
//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.125 .13 23000 6.09  30 1200 .18    70     .2
i 12 0.250 .15 25000 6.09  20 300  .22    40     .5
i 12 0.500 .15 25000 6.09  20 600  .22    70     .4
i 12 0.750 .25 29000 7.02  30 900  .11    95     .8

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.125 .13 23000 6.09  30 1200 .18    30     .2
i 12 0.250 .15 25000 6.09  20 300  .22    40     .5
i 12 0.500 .12 21000 6.09  20 600  .22    30     .4
i 12 0.750 .25 29000 6.07  30 900  .11    95     .8

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.125 .13 23000 6.10  10 1200 .18    20     .2
i 12 0.250 .15 25000 6.09  60 2300 .72    10     .5
i 12 0.375 .17 23000 6.10  10 1400 .25    20     .8
i 12 0.500 .15 25000 6.09  60 2600 .72    10     .4
i 12 0.750 .25 29000 7.02  30 900  .11    95     .8

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.000 .18 20000 7.01  20 400  .23    40     .9
i 12 0.125 .13 23000 6.09  30 1200 .18    70     .2
i 12 0.250 .15 25000 6.09  20 300  .22    40     .5
i 12 0.375 .17 23000 6.10  10 1400 .25    40     .8
i 12 0.500 .15 25000 6.09  20 600  .22    70     .4
i 12 0.625 .12 20000 6.10  10 1000 .25    50     .5
i 12 0.750 .25 29000 6.07  30 900  .11    95     .8

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.125 .13 23000 6.09  30 1200 .18    70     .2
i 12 0.250 .19 25000 6.09  20 300  .22    40     .0
i 12 0.375 .13 23000 6.10  30 1400 .35    20     .8
i 12 0.500 .19 25000 6.09  40 3600 .32    20     .4
i 12 0.625 .12 20000 6.10  10 1000 .25    50     .99
i 12 0.750 .19 29000 6.07  30 900  .11    95     .8
i 12 0.875 .11 20000 7.02  10 1000 .25    30     .4

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.000 .18 20000 7.02  20 400  .23    40     .9
i 12 0.125 .13 23000 6.09  30 1200 .18    30     .2
i 12 0.250 .19 25000 6.09  20 300  .22    40     .1
i 12 0.375 .13 23000 6.10  10 1400 .25    40     .8
i 12 0.500 .19 25000 6.07  20 600  .22    30     .4
i 12 0.750 .25 29000 6.10  30 900  .11    95     .8

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.125 .13 23000 6.09  30 1200 .18    70     .2
i 12 0.250 .19 25000 6.09  20 300  .22    40     .5
i 12 0.375 .13 23000 6.10  30 1400 .35    20     .8
i 12 0.500 .19 25000 6.09  40 3600 .32    20     .1
i 12 0.625 .12 20000 6.10  10 1000 .25    50     .5
i 12 0.750 .19 29000 6.07  30 900  .11    95     .8
i 12 0.875 .11 20000 7.02  10 1000 .25    30     .4

i 12 0.00 1 0 6.09 20 500 .7 100 .5
s

//   Sta   Dur Amp   Pitch Q  Fqc  HitDur HitAmp Pan
i 12 0.000 .18 20000 7.02  20 400  .23    40     .9
i 12 0.125 .13 23000 6.09  40 3200 .68    10     .2
i 12 0.250 .19 25000 6.09  20 300  .22    40     .5
i 12 0.375 .13 23000 6.10  40 3400 .65    10     .8
i 12 0.500 .26 25000 6.07  20 600  .08    90     .4
i 12 0.752 .43 25000 6.09  30 900  .08    85     .0
i 12 0.745 .45 25000 6.07  30 900  .08    85     .99

i 12 0.00 1 0 6.09 20 500 .7 100 .5
</CsScore>
</CsoundSynthesizer>
