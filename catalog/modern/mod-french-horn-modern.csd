<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-french-horn-modern.csd: A French Horn
// After Andrew Horner and Lydia Ayers. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.
// After the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab60@global:i = ftgen(60, 0, 4097, -10, 478, 1277, 2340, 4533, 2413, 873, 682, 532, 332, 364, 188, 258, 256, 114, 80, 68, 36)
Tab61@global:i = ftgen(61, 0, 4097, -10, 414, 906, 831, 507, 268, 36)
Tab62@global:i = ftgen(62, 0, 4097, -10, 74, 50, 68, 156, 50, 48, 52, 66)
Tab63@global:i = ftgen(63, 0, 4097, -10, 677, 2663, 4420, 1597, 1236, 780, 581, 325, 415, 201, 212, 202, 156, 26)
Tab64@global:i = ftgen(64, 0, 4097, -10, 648, 1635, 828, 149, 89, 41)
Tab65@global:i = ftgen(65, 0, 4097, -10, 1419, 3414, 901, 503, 204, 146)
Tab66@global:i = ftgen(66, 0, 4097, -10, 1722, 14359, 5103, 1398, 2062, 696, 652, 266, 264, 176, 164, 75)
Tab67@global:i = ftgen(67, 0, 4097, -10, 1237, 2287, 237, 72)
Tab68@global:i = ftgen(68, 0, 4097, -10, 2345, 7796, 1182, 266, 255, 193, 85)
Tab69@global:i = ftgen(69, 0, 4097, -10, 9834, 16064, 2259, 1625, 1353, 344, 356, 621, 195, 155, 77, 98)
Tab70@global:i = ftgen(70, 0, 4097, -10, 377, 193, 41)
Tab71@global:i = ftgen(71, 0, 4097, -10, 8905, 10946, 1180, 1013, 506, 125, 48)
Tab72@global:i = ftgen(72, 0, 4097, -10, 16460, 4337, 1419, 1255, 43, 205, 81, 73, 60, 38)
Tab73@global:i = ftgen(73, 0, 4097, -10, 16569, 5563, 1838, 1852, 134, 340, 129, 159, 162, 99)
Tab74@global:i = ftgen(74, 0, 4097, -10, 10383, 4175, 858, 502, 241, 165)
Tab75@global:i = ftgen(75, 0, 4097, -10, 15341, 5092, 1554, 640, 101)
Tab76@global:i = ftgen(76, 0, 4097, -10, 16995, 6133, 1950, 788, 136)
Tab77@global:i = ftgen(77, 0, 4097, -10, 22560, 9285, 4691, 1837, 342, 294, 307, 222, 288, 103)
Tab78@global:i = ftgen(78, 0, 4097, -10, 19417, 5904, 1666, 913, 266, 55, 81, 46)
Tab79@global:i = ftgen(79, 0, 4097, -10, 11940, 1211, 111, 38)
Tab80@global:i = ftgen(80, 0, 4097, -10, 25132, 6780, 2886, 1949, 507, 505, 466, 488, 336, 121)

// horn.orc
// instr 25 - French horn
// instr 194 - reverb

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0

instr 25                                          // French horn

  // parameters
  // p4      overall amplitude scaling factor
  // p5      pitch in Hertz (normal pitch range: sounding F2 - F5)
  // p6      percent vibrato depth, recommended values in range [-.5, +.5]
  // 0.0     -> no vibrato
  // +.5     -> 1% vibrato depth, where vibrato rate increases slightly
  // .5     -> 1% vibrato depth, where vibrato rate decreases slightly
  // p7      attack time in seconds

  // recommended value:  .06 for tongued notes (up to .12 for lower notes like G2)
  // (.03 for short notes)
  // p8      decay time in seconds

  // recommended value:  .25 (.04 for short notes)
  // p9      overall brightness / filter cutoff factor

  // 1 -> least bright / minimum filter cutoff frequency (40 Hz)
  // 9 -> brightest / maximum filter cutoff frequency (10,240Hz)

  // initial variables
  ampscale:i = p4                                 // overall amplitude scaling factor
  ifreq:i = p5                                    // pitch in Hertz
  ivibdepth:i = abs(p6 * ifreq / 100.0)           // vibrato depth relative to fundamental frequency
  attack:i = p7 * (1.1 - 0.2 * gseed)             // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                   // reset giseed
  decay:i = p8 * (1.1 - 0.2 * gseed)              // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(p9, 2)                     // lowpass filter cutoff frequency

  attack = (attack < 6 / kr ? 6 / kr : attack)    // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)       // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                                 // use same phase for all wavetables
  gseed = frac(gseed * 105.947)

  // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth * ivibdepth               // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                                 // vibrato rate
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
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed)   // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.012 * gseed                        // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.009 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  if ifreq < 113.26 goto range1                   // (cpspch(6.09) + cpspch(6.10))/2
  if ifreq < 152.055 goto range2                  // (cpspch(7.02) + cpspch(7.03))/2
  if ifreq < 202.74 goto range3                   // (cpspch(7.07) + cpspch(7.08))/2
  if ifreq < 270.32 goto range4                   // (cpspch(8.00) + cpspch(8.01))/2
  if ifreq < 360.43 goto range5                   // (cpspch(8.05) + cpspch(8.06))/2
  if ifreq < 480.29 goto range6                   // (cpspch(8.10) + cpspch(8.11))/2
  goto range7
  // wavetable amplitude envelopes
range1:                                           // for low range tones
  amp1:k = linseg:k(0, att, 0.000, att, 0.000, att, 0.298, att, 1.478, att, 1.901, att, 2.154, sus, 2.477, sus, 2.495, sus, 2.489, sus, 1.980, dec, 1.759, dec, 1.506, dec, 1.000, dec, 0.465, dec, 0.006, dec, 0)
  amp2:k = linseg:k(0, att, 0.000, att, 1.000, att, 2.127, att, 0.694, att, -0.599, att, -1.807, sus, -2.485, sus, -2.125, sus, -2.670, sus, -0.798, dec, -0.056, dec, -0.038, dec, 0.000, dec, 0.781, dec, 0.133, dec, 0)
  amp3:k = linseg:k(0, att, 1.000, att, 0.000, att, -4.131, att, -6.188, att, -1.422, att, 1.704, sus, 6.362, sus, 3.042, sus, 5.736, sus, -0.188, dec, -2.558, dec, -2.409, dec, 0.000, dec, -1.736, dec, 0.167, dec, 0)
  iwt1:i = 60                                     // wavetable numbers
  iwt2:i = 61
  iwt3:i = 62
  norm:i = 5137
  goto end

range2:                                           // for low mid-range tones

  amp1 = linseg:k(0, att, 0.000, att, 0.000, att, 0.000, att, 0.308, att, 0.926, att, 1.370, sus, 3.400, sus, 3.205, sus, 3.083, sus, 2.722, dec, 2.239, dec, 2.174, dec, 1.767, dec, 1.098, dec, 0.252, dec, 0)
  amp2 = linseg:k(0, att, 0.478, att, 1.000, att, 0.000, att, 4.648, att, 1.843, att, 5.242, sus, -0.853, sus, -0.722, sus, -0.860, sus, -0.547, dec, -0.462, dec, -0.380, dec, -0.387, dec, -0.355, dec, -0.250, dec, 0)
  amp3 = linseg:k(0, att, -0.107, att, 0.000, att, 1.000, att, -0.570, att, 0.681, att, -1.097, sus, 1.495, sus, 0.152, sus, 0.461, sus, 0.231, dec, 0.228, dec, 0.256, dec, 0.152, dec, 0.087, dec, 0.042, dec, 0)
  iwt1 = 63
  iwt2 = 64
  iwt3 = 65
  norm = 35685
  goto end

range3:                                           // for high mid-range tones

  amp1 = linseg:k(0, att, 0.039, att, 0.000, att, 0.000, att, 0.230, att, 0.216, att, 0.647, sus, 1.764, sus, 1.961, sus, 1.573, sus, 1.408, dec, 1.312, dec, 1.125, dec, 0.802, dec, 0.328, dec, 0.061, dec, 0)
  amp2 = linseg:k(0, att, 1.142, att, 1.000, att, 0.000, att, -1.181, att, -3.005, att, -1.916, sus, 2.325, sus, 3.249, sus, 2.154, sus, 1.766, dec, 2.147, dec, 1.305, dec, 0.115, dec, 0.374, dec, 0.162, dec, 0)
  amp3 = linseg:k(0, att, -0.361, att, 0.000, att, 1.000, att, 1.369, att, 1.865, att, 1.101, sus, -0.677, sus, -0.833, sus, -0.437, sus, -0.456, dec, -0.465, dec, -0.395, dec, -0.144, dec, -0.061, dec, -0.012, dec, 0)
  iwt1 = 66
  iwt2 = 67
  iwt3 = 68
  norm = 39632
  goto end

range4:                                           // for high range tones

  amp1 = linseg:k(0, att, 0.000, att, -0.147, att, -0.200, att, -0.453, att, -0.522, att, 0.000, sus, 2.164, sus, 1.594, sus, 2.463, sus, 1.506, dec, 1.283, dec, 0.618, dec, 0.222, dec, 0.047, dec, 0.006, dec, 0)
  amp2 = linseg:k(0, att, 1.000, att, 16.034, att, 24.359, att, 12.399, att, 3.148, att, 0.000, sus, 8.986, sus, -2.516, sus, 13.268, sus, 0.541, dec, -2.107, dec, -11.221, dec, -14.179, dec, -7.152, dec, 5.327, dec, 0)
  amp3 = linseg:k(0, att, 0.000, att, -0.318, att, -0.181, att, 0.861, att, 1.340, att, 1.000, sus, -1.669, sus, -0.669, sus, -2.208, sus, -0.709, dec, -0.388, dec, 0.641, dec, 1.101, dec, 0.817, dec, 0.018, dec, 0)
  iwt1 = 69
  iwt2 = 70
  iwt3 = 71
  norm = 26576.1
  goto end

range5:                                           // for high range tones

  amp1 = linseg:k(0, att, 2.298, att, 2.017, att, 2.099, att, 1.624, att, 0.536, att, 1.979, sus, -2.465, sus, -4.449, sus, -4.176, sus, -1.518, dec, -0.593, dec, 0.000, dec, 0.384, dec, 0.386, dec, 0.256, dec, 0)
  amp2 = linseg:k(0, att, -1.498, att, -1.342, att, -0.983, att, -0.402, att, 0.572, att, -0.948, sus, 4.490, sus, 6.433, sus, 5.822, sus, 1.845, dec, 0.618, dec, 0.000, dec, -0.345, dec, -0.295, dec, -0.164, dec, 0)
  amp3 = linseg:k(0, att, -0.320, att, 0.179, att, -0.551, att, -0.410, att, -0.417, att, -0.028, sus, -1.517, sus, -1.523, sus, -1.057, sus, 0.883, dec, 1.273, dec, 1.000, dec, 0.660, dec, 0.271, dec, 0.026, dec, 0)
  iwt1 = 72
  iwt2 = 73
  iwt3 = 74
  norm = 26866.7
  goto end

range6:                                           // for high range tones

  amp1 = linseg:k(0, att, 6.711, att, 4.998, att, 3.792, att, -0.554, att, -1.261, att, -5.584, sus, -4.633, sus, -0.384, sus, -0.555, sus, -0.810, dec, 0.112, dec, 0.962, dec, 1.567, dec, 0.881, dec, 0.347, dec, 0)
  amp2 = linseg:k(0, att, -5.829, att, -4.106, att, -3.135, att, 1.868, att, 1.957, att, 6.851, sus, 5.135, sus, 0.097, sus, 0.718, sus, 1.679, dec, 0.881, dec, -0.009, dec, -0.927, dec, -0.544, dec, -0.225, dec, 0)
  amp3 = linseg:k(0, att, 0.220, att, 0.177, att, 0.333, att, -0.302, att, 0.071, att, -0.563, sus, 0.338, sus, 1.214, sus, 0.840, sus, 0.103, dec, 0.003, dec, -0.114, dec, -0.049, dec, -0.031, dec, -0.017, dec, 0)
  iwt1 = 75
  iwt2 = 76
  iwt3 = 77
  norm = 31013.2
  goto end

range7:                                           // for high range tones

  amp1 = linseg:k(0, att, 0.046, att, 0.000, att, 0.127, att, 0.686, att, 1.000, att, 1.171, sus, 0.000, sus, 0.667, sus, 0.969, sus, 1.077, dec, 1.267, dec, 1.111, dec, 0.964, dec, 0.330, dec, 0.047, dec, 0)
  amp2 = linseg:k(0, att, 0.262, att, 1.000, att, 1.026, att, 0.419, att, 0.000, att, -0.172, sus, 0.000, sus, -0.764, sus, -0.547, sus, -0.448, dec, -0.461, dec, -0.199, dec, -0.015, dec, 0.432, dec, 0.120, dec, 0)
  amp3 = linseg:k(0, att, -0.014, att, 0.000, att, 0.102, att, 0.006, att, 0.000, att, -0.016, sus, 1.000, sus, 0.753, sus, 0.367, sus, 0.163, dec, -0.030, dec, -0.118, dec, -0.207, dec, -0.103, dec, -0.007, dec, 0)
  iwt1 = 78
  iwt2 = 79
  iwt3 = 80
  norm = 26633.5
  goto end

end:
  ampr1:k = randi:k(0.02 * amp1, 10, gseed)       // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)       // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)       // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3

  awt1:a = oscili:a(amp1, kfreq, iwt1, phase)     // wavetable lookup
  awt2:a = oscili:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  grev = grev + sig
  outs (sig * 0.8) / 39480, (sig * 0.8) / 39480
endin

instr 194
  // add reverb to global signal garev
  // parameters
  // p4      starting reverb time
  // p5      final reverb time
  // p6      % of reverb relative to source signal

  irevtime:i = p4                                 // set first duration of reverb time
  chngtime:i = p5                                 // set final duration of reverb time
  ring:i = 0
  ring = (irevtime > chngtime ? irevtime : ring)  // set iring to the starting or ending
  ring = (chngtime > irevtime ? chngtime : ring)  // reverbime, whichever is longer

  ireverb:i = p6                                  // percent for reverberated signal
  dur:i = p3                                      // set the duration at p3, and then
  p3 = p3 + ring                                  // lengthen p3 to include longer reverb time
  krevtime:k = linseg:k(irevtime, dur, irevtime, ring, chngtime) // change duration of reverb time
  rev:a = reverb(grev, krevtime)                  // add reverb to the global signal
  outs (ireverb * rev) / 39480, (ireverb * rev) / 39480 // output reverberated signal
  grev = 0                                        // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// horn.sco

// R. Strauss - Til Eulenspiegel's Merry Pranks
// opening horn solo

t 0 324

// P1     p2      p3      p4      p5      p6      p7      p8      p9
//        start   dur     amp     Hertz   vibr    att     dec     bright
// bar 1
i 25 2.000 0.700 6500 261.600 0.500 0.040 0.040 9
i 25 3.000 0.700 7500 348.800 0.500 0.040 0.040 9
i 25 4.000 0.700 8000 392.400 0.500 0.040 0.040 9
i 25 5.000 3.100 6500 418.560 0.500 0.040 0.040 9
// bar 2
i 25 8.000  0.700 6500 436.000 0.500 0.040 0.040 9
i 25 9.000  0.700 7500 261.600 0.500 0.040 0.040 9
i 25 10.000 0.700 8000 348.800 0.500 0.040 0.040 9
i 25 11.000 0.700 6500 392.400 0.500 0.040 0.040 9
i 25 12.000 3.100 7500 418.560 0.500 0.040 0.040 9
// bar 3
i 25 15.000 0.700 7500 436.000 0.500 0.040 0.040 9
i 25 16.000 0.700 8000 261.600 0.500 0.040 0.040 9
i 25 17.000 0.700 6500 348.800 0.500 0.040 0.040 9
i 25 18.000 0.700 7500 392.400 0.500 0.040 0.040 9
// bar 4
i 25 19.000 1.700 10000 418.560 0.500 0.060 0.150 9
i 25 21.000 1.700 10000 436.000 0.500 0.060 0.150 9
i 25 23.000 0.700 6500  470.080 0.500 0.040 0.040 9
i 25 24.000 0.700 7500  490.500 0.500 0.040 0.040 9
// bar 5
i 25 25.000 0.700 10000 588.600 0.500 0.040 0.040 9
i 25 26.000 0.700 6500  523.200 0.500 0.040 0.040 9
i 25 27.000 0.700 7500  436.000 0.500 0.040 0.040 9
i 25 28.000 0.700 8000  348.800 0.500 0.040 0.040 9
i 25 29.000 0.700 6500  261.600 0.500 0.040 0.040 9
i 25 30.000 0.700 7500  218.000 0.500 0.040 0.040 9
// bar 6
i 25 31.000 2.400 10000 174.400 0.000 0.040 0.200 9
i 25 34.000 2.700 8700  130.800 0.000 0.080 0.200 9
// bar 7
i 25 37.000 2.700 7500 87.200 0.000 0.120 0.200 9

// reverb
// P1     p2      p3      p4      p5      p6
//                        start   final   percent
//    start dur    revtime revtime reverb
i 194 0     39.700 1.2     .1      .1

e
</CsScore>
</CsoundSynthesizer>
