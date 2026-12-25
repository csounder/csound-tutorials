<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-flute1-modern.csd: A Flute from Groups of Harmonics
// After Andrew Horner and Lydia Ayers. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.
// After the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab26@global:i = ftgen(26, 0, 4097, -10, 2000, 489, 74, 219, 125, 9, 33, 5, 5)
Tab27@global:i = ftgen(27, 0, 4097, -10, 2729, 1926, 346, 662, 537, 110, 61, 29, 7)
Tab28@global:i = ftgen(28, 0, 4097, -10, 2558, 2012, 390, 361, 534, 139, 53, 22, 10, 13, 10)
Tab29@global:i = ftgen(29, 0, 4097, -10, 12318, 8844, 1841, 1636, 256, 150, 60, 46, 11)
Tab30@global:i = ftgen(30, 0, 4097, -10, 1229, 16, 34, 57, 32)
Tab31@global:i = ftgen(31, 0, 4097, -10, 163, 31, 1, 50, 31)
Tab32@global:i = ftgen(32, 0, 4097, -10, 4128, 883, 354, 79, 59, 23)
Tab33@global:i = ftgen(33, 0, 4097, -10, 1924, 930, 251, 50, 25, 14)
Tab34@global:i = ftgen(34, 0, 4097, -10, 94, 6, 22, 8)
Tab35@global:i = ftgen(35, 0, 4097, -10, 2661, 87, 33, 18)
Tab36@global:i = ftgen(36, 0, 4097, -10, 174, 12)
Tab37@global:i = ftgen(37, 0, 4097, -10, 314, 13)

// flute.orc
// instr 11 - flute
// instr 194 - reverb

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0

instr 11                                            // flute

  // parameters
  // p4      overall amplitude scaling factor
  // p5      pitch in Hertz (normal pitch range: C4-C7)
  // p6      percent vibrato depth, recommended values in range [-1., +1.]
  // 0.0     -> no vibrato
  // +1.     -> 1% vibrato depth, where vibrato rate increases slightly
  // 1.     -> 1% vibrato depth, where vibrato rate decreases slightly
  // p7      attack time in seconds
  // recommended value:  .12 for slurred notes, .06 for tongued notes
  // (.03 for short notes)
  // p8      decay time in seconds
  // recommended value:  .1 (.05 for short notes)
  // p9      overall brightness / filter cutoff factor
  // 1 -> least bright / minimum filter cutoff frequency (40 Hz)
  // 9 -> brightest / maximum filter cutoff frequency (10,240Hz)

  // initial variables
  ampscale:i = p4                                   // overall amplitude scaling factor
  ifreq:i = p5                                      // pitch in Hertz
  ivibdepth:i = abs(p6 * ifreq / 100.0)             // vibrato depth relative to fundamental frequency
  attack:i = p7 * (1.1 - 0.2 * gseed)               // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                     // reset giseed
  decay:i = p8 * (1.1 - 0.2 * gseed)                // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(p9, 2)                       // lowpass filter cutoff frequency

  attack = (attack < 6 / kr ? 6 / kr : attack)      // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)         // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                                   // use same phase for all wavetables
  gseed = frac(gseed * 105.947)

  // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth * ivibdepth                 // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed)  // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                                   // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  if p6 < 0 goto vibrato1
  vibrate:k = linseg:k(2.5 + vibr1, p3, 4.5 + vibr2) // if p6 positive vibrato gets faster
  goto vibrato2
vibrato1:
  vibr3:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate = linseg:k(3.5 + vibr1, 0.1, 4.5 + vibr2, p3 - 0.1, 2.5 + vibr3) // if p6 negative vibrato gets slower
vibrato2:
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed)     // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.03 * gseed                           // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.003 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.0015 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.012 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  if ifreq < 427.28 goto range1                     // (cpspch(8.08) + cpspch(8.09))/2
  if ifreq < 608.22 goto range2                     // (cpspch(9.02) + cpspch(9.03))/2
  if ifreq < 1013.7 goto range3                     // (cpspch(9.11) + cpspch(10.00))/2
  goto range4
  // wavetable amplitude envelopes
range1:                                             // for low range tones
  amp1:k = linseg:k(0, att, 0.002, att, 0.045, att, 0.146, att, 0.272, att, 0.072, att, 0.043, sus, 0.230, sus, 0.000, sus, 0.118, sus, 0.923, dec, 1.191, dec, 0.794, dec, 0.418, dec, 0.172, dec, 0.053, dec, 0)
  amp2:k = linseg:k(0, att, 0.009, att, 0.022, att, -0.049, att, -0.120, att, 0.297, att, 1.890, sus, 1.543, sus, 0.000, sus, 0.546, sus, 0.690, dec, -0.318, dec, -0.326, dec, -0.116, dec, -0.035, dec, -0.020, dec, 0)
  amp3:k = linseg:k(0, att, 0.005, att, -0.026, att, 0.023, att, 0.133, att, 0.060, att, -1.245, sus, -0.760, sus, 1.000, sus, 0.360, sus, -0.526, dec, 0.165, dec, 0.184, dec, 0.060, dec, 0.010, dec, 0.013, dec, 0)
  iwt1:i = 26                                       // wavetable numbers
  iwt2:i = 27
  iwt3:i = 28
  norm:i = 3949
  goto end

range2:                                             // for low mid-range tones

  amp1 = linseg:k(0, att, 0.000, att, -0.005, att, 0.000, att, 0.030, att, 0.198, att, 0.664, sus, 1.451, sus, 1.782, sus, 1.316, sus, 0.817, dec, 0.284, dec, 0.171, dec, 0.082, dec, 0.037, dec, 0.012, dec, 0)
  amp2 = linseg:k(0, att, 0.000, att, 0.320, att, 0.882, att, 1.863, att, 4.175, att, 4.355, sus, -5.329, sus, -8.303, sus, -1.480, sus, -0.472, dec, 1.819, dec, -0.135, dec, -0.082, dec, -0.170, dec, -0.065, dec, 0)
  amp3 = linseg:k(0, att, 1.000, att, 0.520, att, -0.303, att, 0.059, att, -4.103, att, -6.784, sus, 7.006, sus, 11, sus, 12.495, sus, -0.562, dec, -4.946, dec, -0.587, dec, 0.440, dec, 0.174, dec, -0.027, dec, 0)
  iwt1 = 29
  iwt2 = 30
  iwt3 = 31
  norm = 27668.2
  goto end

range3:                                             // for high mid-range tones

  amp1 = linseg:k(0, att, 0.005, att, 0.000, att, -0.082, att, 0.36, att, 0.581, att, 0.416, sus, 1.073, sus, 0.000, sus, 0.356, sus, 0.86, dec, 0.532, dec, 0.162, dec, 0.076, dec, 0.064, dec, 0.031, dec, 0)
  amp2 = linseg:k(0, att, -0.005, att, 0.000, att, 0.205, att, -0.284, att, -0.208, att, 0.326, sus, -0.401, sus, 1.540, sus, 0.589, sus, -0.486, dec, -0.016, dec, 0.141, dec, 0.105, dec, -0.003, dec, -0.023, dec, 0)
  amp3 = linseg:k(0, att, 0.722, att, 1.500, att, 3.697, att, 0.080, att, -2.327, att, -0.684, sus, -2.638, sus, 0.000, sus, 1.347, sus, 0.485, dec, -0.419, dec, -0.700, dec, -0.278, dec, 0.167, dec, -0.059, dec, 0)
  iwt1 = 32
  iwt2 = 33
  iwt3 = 34
  norm = 3775
  goto end

range4:                                             // for high range tones

  amp1 = linseg:k(0, att, 0.000, att, 0.000, att, 0.211, att, 0.526, att, 0.989, att, 1.216, sus, 1.727, sus, 1.881, sus, 1.462, sus, 1.28, dec, 0.75, dec, 0.34, dec, 0.154, dec, 0.122, dec, 0.028, dec, 0)
  amp2 = linseg:k(0, att, 0.500, att, 0.000, att, 0.181, att, 0.859, att, -0.205, att, -0.430, sus, -0.725, sus, -0.544, sus, -0.436, sus, -0.109, dec, -0.03, dec, -0.022, dec, -0.046, dec, -0.071, dec, -0.019, dec, 0)
  amp3 = linseg:k(0, att, 0.000, att, 1.000, att, 0.426, att, 0.222, att, 0.175, att, -0.153, sus, 0.355, sus, 0.175, sus, 0.16, sus, -0.246, dec, -0.045, dec, -0.072, dec, 0.057, dec, -0.024, dec, 0.002, dec, 0)
  iwt1 = 35
  iwt2 = 36
  iwt3 = 37
  norm = 4909.05
  goto end

end:
  ampr1:k = randi:k(0.02 * amp1, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3

  awt1:a = oscili:a(amp1, kfreq, iwt1, phase)       // wavetable lookup
  awt2:a = oscili:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  grev = grev + sig
  outs sig / 13107, sig / 13107
endin

instr 194
  // add reverb to global signal garev
  // parameters
  // p4      starting reverb time
  // p5      final reverb time
  // p6      % of reverb relative to source signal

  irevtime:i = p4                                   // set first duration of reverb time
  chngtime:i = p5                                   // set final duration of reverb time
  ring:i = 0
  ring = (irevtime > chngtime ? irevtime : ring)    // set iring to the starting or ending
  ring = (chngtime > irevtime ? chngtime : ring)    // reverbime, whichever is longer

  ireverb:i = p6                                    // percent for reverberated signal
  dur:i = p3                                        // set the duration at p3, and then
  p3 = p3 + ring                                    // lengthen p3 to include longer reverb time
  krevtime:k = linseg:k(irevtime, dur, irevtime, ring, chngtime) // change duration of reverb time
  rev:a = reverb(grev, krevtime)                    // add reverb to the global signal
  outs (ireverb * rev) / 13107, (ireverb * rev) / 13107 // output reverberated signal
  grev = 0                                          // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// flute.sco
// Debussy - Prelude a l'Apres-midi d'un Faune
// opening flute solo

t 0 84

// P1     p2      p3      p4      p5      p6      p7      p8      p9
//        start   dur     amp     Hertz   vibr    att     dec     bright
// bar 1
i 11 1.000 4.700 7000 558.080 1.000 0.230 0.100 5
i 11 5.500 0.700 5000 490.500 1.000 0.080 0.100 5
i 11 6.000 0.480 5500 470.080 1.000 0.080 0.080 5
i 11 6.280 0.530 6000 436.000 1.000 0.080 0.080 5
i 11 6.610 0.590 6500 418.560 1.000 0.080 0.080 5
i 11 7.000 1.700 7000 392.400 1.000 0.120 0.100 5
i 11 8.500 0.660 6500 436.000 1.000 0.080 0.100 5
i 11 8.960 0.700 6000 490.500 1.000 0.080 0.100 5
i 11 9.460 0.740 5500 523.200 1.000 0.080 0.100 5
// bar 2
i 11 10.000 4.700 6000 558.080 1.000 0.160 0.100 5
i 11 14.500 0.700 5500 490.500 1.000 0.080 0.100 5
i 11 15.000 0.490 6000 470.080 1.000 0.080 0.080 5
i 11 15.290 0.530 6500 436.000 1.000 0.080 0.080 5
i 11 15.620 0.580 7000 418.560 1.000 0.080 0.080 5
i 11 16.000 1.700 7500 392.400 1.000 0.120 0.100 5
i 11 17.500 0.670 7000 436.000 1.000 0.080 0.100 5
i 11 17.970 0.700 6500 490.500 1.000 0.080 0.100 5
i 11 18.470 0.730 6000 523.200 1.000 0.080 0.100 5
// bar 3
i 11 19.000 1.160 6500 558.080 1.000 0.120 0.100 5
i 11 19.960 1.200 7000 627.840 1.000 0.120 0.100 5
i 11 20.960 1.240 7500 837.120 1.000 0.120 0.100 5
i 11 22.000 2.150 8000 654.000 1.000 0.140 0.100 5
i 11 24.000 1.200 5000 418.560 1.000 0.120 0.100 5
i 11 25.000 4.200 7500 490.500 1.000 0.160 0.100 5
// bar 4
i 11 29.000 1.150 6500 490.500 1.000 0.120 0.100 5
i 11 29.950 1.250 5500 558.080 1.000 0.120 0.100 5
i 11 31.000 2.500 4500 470.080 1.000 0.140 0.100 5

// reverb
// P1     p2      p3      p4      p5      p6
//                        start   final   percent
//    start dur  revtime revtime reverb
i 194 0     33.5 1.5     1.0     .1

e
</CsScore>
</CsoundSynthesizer>
