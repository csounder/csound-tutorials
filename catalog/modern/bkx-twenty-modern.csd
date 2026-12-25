<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-twenty-modern.csd: Twenty
// John ffitch. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab3@global:i = ftgen(3, 0, 16, -2, 1, 1.06787109375, 1.125, 1.20135498046875, 1.265625, 1.35152435302734375, 1.423828125, 1.5, 1.601806640625, 1.6875, 1.802032470703125, 1.8984375)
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
Tab38@global:i = ftgen(38, 0, 4097, -10, 1684, 1550, 1439, 1767, 1811, 796, 343, 284, 150, 94, 142, 68, 87, 49, 18)
Tab39@global:i = ftgen(39, 0, 4097, -10, 221, 213, 106, 95, 14, 14, 8, 3)
Tab40@global:i = ftgen(40, 0, 4097, -10, 687, 1970, 878, 1887, 1479, 1229, 309, 236, 70, 101, 190, 62)
Tab41@global:i = ftgen(41, 0, 4097, -10, 1585, 1857, 2574, 1403, 1064, 426, 239, 109, 96, 111, 17)
Tab42@global:i = ftgen(42, 0, 4097, -10, 939, 1120, 1305, 24, 637, 249, 55, 45, 2)
Tab43@global:i = ftgen(43, 0, 4097, -10, 829, 973, 1041, 30, 486, 182, 38, 33)
Tab44@global:i = ftgen(44, 0, 4097, -10, 2078, 1983, 1873, 449, 223, 115, 90, 27)
Tab45@global:i = ftgen(45, 0, 4097, -10, 151, 32, 4, 4, 4, 1)
Tab46@global:i = ftgen(46, 0, 4097, -10, 2776, 4033, 3040, 558, 461, 112, 202)
Tab47@global:i = ftgen(47, 0, 4097, -10, 2044, 1092, 80, 120)
Tab48@global:i = ftgen(48, 0, 4097, -10, 37, 4, 2, 1)
Tab49@global:i = ftgen(49, 0, 4097, -10, 31, 14, 21, 32, 4, 5, 7)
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
Tab99@global:i = ftgen(99, 0, 4097, -10, 382, 616, 1047, 1557, 1695, 810, 512, 375, 377, 437, 604, 541, 433, 374, 224, 113, 97, 45, 63, 48, 18, 16, 8, 3, 3, 12, 4)
Tab100@global:i = ftgen(100, 0, 4097, -10, 71, 65, 54, 70, 48, 14, 0, 2, 3, 8, 10, 7, 3, 1, 3, 1, 1)
Tab101@global:i = ftgen(101, 0, 4097, -10, 533, 733, 1561, 2311, 2952, 1552, 9, 1007, 388, 350, 308, 586, 573, 221, 396, 256, 85, 249, 100, 70, 24, 5, 15, 20, 14)
Tab102@global:i = ftgen(102, 0, 4097, -10, 382, 616, 1047, 1557, 1695, 210, 112, 75, 77, 137, 204, 241, 133, 74, 24, 13, 17, 45, 63, 48, 18, 16, 8, 3, 3, 12, 4)
Tab103@global:i = ftgen(103, 0, 4097, -10, 71, 65, 54, 70, 48, 14, 0, 2, 3, 8, 10, 7, 3, 1, 3, 1, 1)
Tab104@global:i = ftgen(104, 0, 4097, -10, 843, 4712, 4927, 4526, 908, 518, 205, 1400, 944, 550, 647, 300, 294, 48, 137, 62, 63, 168, 111, 16)
Tab105@global:i = ftgen(105, 0, 4097, -10, 253, 207, 90, 12, 10, 1, 11, 12, 1, 8, 1, 2, 5, 3, 3, 1, 3, 5, 3, 7, 2, 2, 0, 2, 1, 6, 9, 13, 9, 8, 13, 2)
Tab106@global:i = ftgen(106, 0, 4097, -10, 839, 3426, 3548, 2161, 139, 171, 177, 119, 88, 163, 76, 57, 69, 54, 52, 42, 24, 34, 18, 36, 11)
Tab107@global:i = ftgen(107, 0, 4097, -10, 1767, 5682, 1287, 510, 728, 1482, 327, 169, 199, 158, 106, 109, 131, 40, 46, 39, 63, 55, 34, 28, 21, 2)
Tab108@global:i = ftgen(108, 0, 4097, -10, 643, 766, 147, 14, 66, 67, 24, 12, 12, 4, 5, 10, 8, 8, 3, 8, 7, 8, 4, 0, 4, 1)
Tab109@global:i = ftgen(109, 0, 4097, -10, 979, 4325, 716, 130, 208, 95, 113, 25, 78, 24, 13, 12, 18, 19, 18, 7, 17, 8, 7, 4, 1)
Tab110@global:i = ftgen(110, 0, 4097, -10, 2574, 10673, 2732, 1609, 475, 412, 60, 147, 183, 105, 85, 63, 32, 83, 15, 9, 21, 4)
Tab111@global:i = ftgen(111, 0, 4097, -10, 115, 36, 8, 25, 12, 13, 4, 6, 14, 5, 16, 14, 7, 8, 2, 3, 1)
Tab112@global:i = ftgen(112, 0, 4097, -10, 1717, 3125, 177, 284, 153, 99, 20, 7, 10, 26, 6, 12, 39, 25, 11, 3, 5, 4, 2)
Tab113@global:i = ftgen(113, 0, 4097, -10, 1410, 766, 451, 339, 48, 10, 2, 17, 4, 3, 4, 5, 3, 3)
Tab114@global:i = ftgen(114, 0, 4097, -10, 585, 34, 32, 34, 4, 6, 1, 2, 1, 1)
Tab115@global:i = ftgen(115, 0, 4097, -10, 30, 21)

gseed@global:i = 0.5
gwtsin@global:i = 1

instr 1                                         // flute

  // initial variables
  ampscale:i = 20000                            // overall amplitude scaling factor
  ifreq:i = cps2pch(p4, -3)
  ivibdepth:i = abs(ifreq / 1000.0)             // vibrato depth relative to fundamental frequency
  attack:i = 0.08 * (1.1 - 0.2 * gseed)         // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                 // reset giseed
  decay:i = 0.08 * (1.1 - 0.2 * gseed)          // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(5, 2)                    // lowpass filter cutoff frequency

  attack = (attack < 6 / kr ? 6 / kr : attack)  // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)     // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                               // use same phase for all wavetables
  gseed = frac(gseed * 105.947)

  // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth * ivibdepth             // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                               // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  vibrate:k = linseg:k(2.5 + vibr1, p3, 4.5 + vibr2) // if p6 positive vibrato gets faster
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed) // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.03 * gseed                       // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.003 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.0015 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.012 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  if ifreq < 427.28 goto range1                 // (cpspch(8.08) + cpspch(8.09))/2
  if ifreq < 608.22 goto range2                 // (cpspch(9.02) + cpspch(9.03))/2
  if ifreq < 1013.7 goto range3                 // (cpspch(9.11) + cpspch(10.00))/2
  goto range4
  // wavetable amplitude envelopes
range1:                                         // for low range tones
  amp1:k = linseg:k(0, att, 0.002, att, 0.045, att, 0.146, att, 0.272, att, 0.072, att, 0.043, sus, 0.230, sus, 0.000, sus, 0.118, sus, 0.923, dec, 1.191, dec, 0.794, dec, 0.418, dec, 0.172, dec, 0.053, dec, 0)
  amp2:k = linseg:k(0, att, 0.009, att, 0.022, att, -0.049, att, -0.120, att, 0.297, att, 1.890, sus, 1.543, sus, 0.000, sus, 0.546, sus, 0.690, dec, -0.318, dec, -0.326, dec, -0.116, dec, -0.035, dec, -0.020, dec, 0)
  amp3:k = linseg:k(0, att, 0.005, att, -0.026, att, 0.023, att, 0.133, att, 0.060, att, -1.245, sus, -0.760, sus, 1.000, sus, 0.360, sus, -0.526, dec, 0.165, dec, 0.184, dec, 0.060, dec, 0.010, dec, 0.013, dec, 0)
  iwt1:i = 26                                   // wavetable numbers
  iwt2:i = 27
  iwt3:i = 28
  norm:i = 3949
  goto end

range2:                                         // for low mid-range tones

  amp1 = linseg:k(0, att, 0.000, att, -0.005, att, 0.000, att, 0.030, att, 0.198, att, 0.664, sus, 1.451, sus, 1.782, sus, 1.316, sus, 0.817, dec, 0.284, dec, 0.171, dec, 0.082, dec, 0.037, dec, 0.012, dec, 0)
  amp2 = linseg:k(0, att, 0.000, att, 0.320, att, 0.882, att, 1.863, att, 4.175, att, 4.355, sus, -5.329, sus, -8.303, sus, -1.480, sus, -0.472, dec, 1.819, dec, -0.135, dec, -0.082, dec, -0.170, dec, -0.065, dec, 0)
  amp3 = linseg:k(0, att, 1.000, att, 0.520, att, -0.303, att, 0.059, att, -4.103, att, -6.784, sus, 7.006, sus, 11, sus, 12.495, sus, -0.562, dec, -4.946, dec, -0.587, dec, 0.440, dec, 0.174, dec, -0.027, dec, 0)
  iwt1 = 29
  iwt2 = 30
  iwt3 = 31
  norm = 27668.2
  goto end

range3:                                         // for high mid-range tones

  amp1 = linseg:k(0, att, 0.005, att, 0.000, att, -0.082, att, 0.36, att, 0.581, att, 0.416, sus, 1.073, sus, 0.000, sus, 0.356, sus, 0.86, dec, 0.532, dec, 0.162, dec, 0.076, dec, 0.064, dec, 0.031, dec, 0)
  amp2 = linseg:k(0, att, -0.005, att, 0.000, att, 0.205, att, -0.284, att, -0.208, att, 0.326, sus, -0.401, sus, 1.540, sus, 0.589, sus, -0.486, dec, -0.016, dec, 0.141, dec, 0.105, dec, -0.003, dec, -0.023, dec, 0)
  amp3 = linseg:k(0, att, 0.722, att, 1.500, att, 3.697, att, 0.080, att, -2.327, att, -0.684, sus, -2.638, sus, 0.000, sus, 1.347, sus, 0.485, dec, -0.419, dec, -0.700, dec, -0.278, dec, 0.167, dec, -0.059, dec, 0)
  iwt1 = 32
  iwt2 = 33
  iwt3 = 34
  norm = 3775
  goto end

range4:                                         // for high range tones

  amp1 = linseg:k(0, att, 0.000, att, 0.000, att, 0.211, att, 0.526, att, 0.989, att, 1.216, sus, 1.727, sus, 1.881, sus, 1.462, sus, 1.28, dec, 0.75, dec, 0.34, dec, 0.154, dec, 0.122, dec, 0.028, dec, 0)
  amp2 = linseg:k(0, att, 0.500, att, 0.000, att, 0.181, att, 0.859, att, -0.205, att, -0.430, sus, -0.725, sus, -0.544, sus, -0.436, sus, -0.109, dec, -0.03, dec, -0.022, dec, -0.046, dec, -0.071, dec, -0.019, dec, 0)
  amp3 = linseg:k(0, att, 0.000, att, 1.000, att, 0.426, att, 0.222, att, 0.175, att, -0.153, sus, 0.355, sus, 0.175, sus, 0.16, sus, -0.246, dec, -0.045, dec, -0.072, dec, 0.057, dec, -0.024, dec, 0.002, dec, 0)
  iwt1 = 35
  iwt2 = 36
  iwt3 = 37
  norm = 4909.05
  goto end

end:
  ampr1:k = randi:k(0.02 * amp1, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3

  awt1:a = oscili:a(amp1, kfreq, iwt1, phase)   // wavetable lookup
  awt2:a = oscili:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  outs1 sig / 37664
endin

instr 2                                         // oboe
  // initial variables
  ampscale:i = 20000                            // overall amplitude scaling factor
  ifreq:i = cps2pch(p4, -3)
  ivibdepth:i = abs(ifreq / 1000.0)             // vibrato depth relative to fundamental frequency
  attack:i = 0.06 * (1.1 - 0.2 * gseed)         // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                 // reset giseed
  decay:i = 0.15 * (1.1 - 0.2 * gseed)          // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(3, 2)                    // lowpass filter cutoff frequency
  attack = (attack < 6 / kr ? 6 / kr : attack)  // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)     // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                               // use same phase for all wavetables
  gseed = frac(gseed * 105.947)                 // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth * ivibdepth             // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                               // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate:k = linseg:k(2.5 + vibr1, p3, 4.5 + vibr2) // if p6 positive vibrato gets faster
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed) // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)
  fdev1:i = -0.01 * gseed                       // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.002 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.001 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = -0.003 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib
  if ifreq < 337.9 goto range1                  // (cpspch(8.04) + cpspch(8.05))/2
  if ifreq < 480.29 goto range2                 // (cpspch(8.10) + cpspch(8.11))/2
  if ifreq < 810.96 goto range3                 // (cpspch(9.07) + cpspch(9.08))/2
  goto range4                                   // wavetable amplitude envelopes
range1:                                         // for low range tones
  amp1:k = linseg:k(0, att, 0.056, att, -0.069, att, -0.236, att, -0.413, att, 0.000, att, 0.595, sus, 1.444, sus, 1.558, sus, 1.525, sus, 1.275, dec, 1.122, dec, 0.970, dec, 0.695, dec, 0.248, dec, 0.000, 0.2 * dec, 0)
  amp2:k = linseg:k(0, att, 0.413, att, 1.457, att, 2.626, att, 3.283, att, 0.000, att, -2.634, sus, -2.653, sus, -3.077, sus, -2.853, sus, -1.397, dec, -0.563, dec, 0.155, dec, 1.314, dec, 1.940, dec, 1.000, 0.2 * dec, 0)
  amp3:k = linseg:k(0, att, -0.028, att, 0.063, att, 0.238, att, 0.643, att, 1.000, att, 0.810, sus, -0.052, sus, -0.055, sus, 0.037, sus, 0.014, dec, 0.006, dec, -0.017, dec, -0.031, dec, -0.015, dec, 0.000, 0.2 * dec, 0)
  iwt1:i = 38                                   // wavetable numbers
  iwt2:i = 39
  iwt3:i = 40
  norm:i = 10202.35
  goto end
range2:                                         // for low mid-range tones
  amp1 = linseg:k(0, att, 0.014, att, 0.096, att, 0.620, att, 2.172, att, 2.284, att, 2.309, sus, 1.627, sus, 1.565, sus, 1.592, sus, 1.48, dec, 1.33, dec, 1.13, dec, 0.82, dec, 0.54, dec, 0.13, dec, 0)
  amp2 = linseg:k(0, att, -1.348, att, -3.222, att, -4.100, att, -4.815, att, -1.985, att, -2.524, sus, 0.205, sus, 0.613, sus, 0.853, sus, 0.54, dec, 0.22, dec, 0.03, dec, 0.09, dec, -0.038, dec, -0.037, dec, 0)
  amp3 = linseg:k(0, att, 1.713, att, 4.041, att, 4.781, att, 3.260, att, -0.578, att, 0.593, sus, -0.252, sus, -0.803, sus, -1.014, sus, -0.565, dec, -0.175, dec, -0.150, dec, -0.042, dec, 0.041, dec, 0.058, dec, 0)
  iwt1 = 41
  iwt2 = 42
  iwt3 = 43
  norm = 11369.2
  goto end
range3:                                         // for high mid-range tones
  amp1 = linseg:k(0, att, 0.071, att, 0.055, att, -0.234, att, -0.689, att, -0.031, att, 0.395, sus, 2.026, sus, 2.263, sus, 1.476, sus, 1.846, dec, 1.754, dec, 1.000, dec, 0.387, dec, 0.215, dec, -0.006, dec, 0)
  amp2 = linseg:k(0, att, 0.679, att, 1.738, att, 5.691, att, 7.474, att, 0.503, att, -2.897, sus, -10.116, sus, -10.649, sus, -7.904, sus, -7.383, dec, -5.589, dec, 0.000, dec, 3.391, dec, 2.780, dec, 0.906, dec, 0)
  amp3 = linseg:k(0, att, -0.035, att, -0.015, att, 0.195, att, 0.902, att, 0.985, att, 0.866, sus, 0.062, sus, -0.054, sus, 0.390, sus, -0.004, dec, -0.114, dec, 0.000, dec, 0.085, dec, -0.073, dec, 0.004, dec, 0)
  iwt1 = 44
  iwt2 = 45
  iwt3 = 46
  norm = 9944.2
  goto end
range4:                                         // for high range tones
  amp1 = linseg:k(0, att, 0.000, att, 0.006, att, 0.012, att, 0.052, att, 1.166, att, 2.659, sus, 3.893, sus, 4.059, sus, 4.068, sus, 2.985, dec, 1.747, dec, 0.948, dec, 0.405, dec, 0.088, dec, -0.002, dec, 0)
  amp2 = linseg:k(0, att, 0.000, att, 6.061, att, 11.223, att, 24.547, att, 38.934, att, 0.0, sus, -53.648, sus, -60.149, sus, -67.900, sus, -34.233, dec, -14.753, dec, -0.239, dec, 3.768, dec, 0.143, dec, 0.754, dec, 0)
  amp3 = linseg:k(0, att, 1.000, att, 0.849, att, 0.781, att, 0.577, att, 0.247, att, 0.064, sus, 6.269, sus, 5.853, sus, 3.976, sus, 3.051, dec, 0.980, dec, -0.086, dec, -0.554, dec, -0.128, dec, -0.013, dec, 0)
  iwt1 = 47
  iwt2 = 48
  iwt3 = 49
  norm = 9008.8
  goto end
end:
  ampr1:k = randi:k(0.02 * amp1, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3
  awt1:a = oscili:a(amp1, kfreq, iwt1, phase)   // wavetable lookup
  awt2:a = oscili:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  // ;  al,ar     pan2        asig, 0.25    ;; replaced for backwards compatability
  al:a = sqrt(0.25) * sig
  ar:a = (1 - sqrt(0.25)) * sig
  outs al / 37664, ar / 37664
endin

instr 3                                         // French horn

  // initial variables
  ampscale:i = 20000                            // overall amplitude scaling factor
  ifreq:i = cps2pch(p4, -3)
  ivibdepth:i = abs(ifreq / 1000.0)             // vibrato depth relative to fundamental frequency
  attack:i = 0.09 * (1.1 - 0.2 * gseed)         // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                 // reset giseed
  decay:i = 0.1 * (1.1 - 0.2 * gseed)           // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(3, 2)                    // lowpass filter cutoff frequency

  attack = (attack < 6 / kr ? 6 / kr : attack)  // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)     // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                               // use same phase for all wavetables
  gseed = frac(gseed * 105.947)

  // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth * ivibdepth             // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                               // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  vibrate:k = linseg:k(2.5 + vibr1, p3, 4.5 + vibr2) // if p6 positive vibrato gets faster
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed) // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.012 * gseed                      // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.009 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  if ifreq < 113.26 goto range1                 // (cpspch(6.09) + cpspch(6.10))/2
  if ifreq < 152.055 goto range2                // (cpspch(7.02) + cpspch(7.03))/2
  if ifreq < 202.74 goto range3                 // (cpspch(7.07) + cpspch(7.08))/2
  if ifreq < 270.32 goto range4                 // (cpspch(8.00) + cpspch(8.01))/2
  if ifreq < 360.43 goto range5                 // (cpspch(8.05) + cpspch(8.06))/2
  if ifreq < 480.29 goto range6                 // (cpspch(8.10) + cpspch(8.11))/2
  goto range7
  // wavetable amplitude envelopes
range1:                                         // for low range tones
  amp1:k = linseg:k(0, att, 0.000, att, 0.000, att, 0.298, att, 1.478, att, 1.901, att, 2.154, sus, 2.477, sus, 2.495, sus, 2.489, sus, 1.980, dec, 1.759, dec, 1.506, dec, 1.000, dec, 0.465, dec, 0.006, dec, 0)
  amp2:k = linseg:k(0, att, 0.000, att, 1.000, att, 2.127, att, 0.694, att, -0.599, att, -1.807, sus, -2.485, sus, -2.125, sus, -2.670, sus, -0.798, dec, -0.056, dec, -0.038, dec, 0.000, dec, 0.781, dec, 0.133, dec, 0)
  amp3:k = linseg:k(0, att, 1.000, att, 0.000, att, -4.131, att, 6.188, att, -1.422, att, 1.704, sus, 6.362, sus, 3.042, sus, 5.736, sus, -0.188, dec, -2.558, dec, -2.409, dec, 0.000, dec, -1.736, dec, 0.167, dec, 0)
  iwt1:i = 60                                   // wavetable numbers
  iwt2:i = 61
  iwt3:i = 62
  norm:i = 5137
  goto end

range2:                                         // for low mid-range tones

  amp1 = linseg:k(0, att, 0.000, att, 0.000, att, 0.000, att, 0.308, att, 0.926, att, 1.370, sus, 3.400, sus, 3.205, sus, 3.083, sus, 2.722, dec, 2.239, dec, 2.174, dec, 1.767, dec, 1.098, dec, 0.252, dec, 0)
  amp2 = linseg:k(0, att, 0.478, att, 1.000, att, 0.000, att, 4.648, att, 1.843, att, 5.242, sus, -0.853, sus, -0.722, sus, -0.860, sus, -0.547, dec, -0.462, dec, -0.380, dec, -0.387, dec, -0.355, dec, -0.250, dec, 0)
  amp3 = linseg:k(0, att, -0.107, att, 0.000, att, 1.000, att, -0.570, att, 0.681, att, -1.097, sus, 1.495, sus, 0.152, sus, 0.461, sus, 0.231, dec, 0.228, dec, 0.256, dec, 0.152, dec, 0.087, dec, 0.042, dec, 0)
  iwt1 = 63
  iwt2 = 64
  iwt3 = 65
  norm = 35685
  goto end

range3:                                         // for high mid-range tones

  amp1 = linseg:k(0, att, 0.039, att, 0.000, att, 0.000, att, 0.230, att, 0.216, att, 0.647, sus, 1.764, sus, 1.961, sus, 1.573, sus, 1.408, dec, 1.312, dec, 1.125, dec, 0.802, dec, 0.328, dec, 0.061, dec, 0)
  amp2 = linseg:k(0, att, 1.142, att, 1.000, att, 0.000, att, -1.181, att, -3.005, att, -1.916, sus, 2.325, sus, 3.249, sus, 2.154, sus, 1.766, dec, 2.147, dec, 1.305, dec, 0.115, dec, 0.374, dec, 0.162, dec, 0)
  amp3 = linseg:k(0, att, -0.361, att, 0.000, att, 1.000, att, 1.369, att, 1.865, att, 1.101, sus, -0.677, sus, -0.833, sus, -0.437, sus, -0.456, dec, -0.465, dec, -0.395, dec, -0.144, dec, -0.061, dec, -0.012, dec, 0)
  iwt1 = 66
  iwt2 = 67
  iwt3 = 68
  norm = 39632
  goto end

range4:                                         // for high range tones

  amp1 = linseg:k(0, att, 0.000, att, -0.147, att, -0.200, att, 0.453, att, -0.522, att, 0.000, sus, 2.164, sus, 1.594, sus, 2.463, sus, 1.506, dec, 1.283, dec, 0.618, dec, 0.222, dec, 0.047, dec, 0.006, dec, 0)
  amp2 = linseg:k(0, att, 1.000, att, 16.034, att, 24.359, att, 12.399, att, 3.148, att, 0.000, sus, 8.986, sus, -2.516, sus, 13.268, sus, 0.541, dec, -2.107, dec, -11.221, dec, -14.179, dec, -7.152, dec, 5.327, dec, 0)
  amp3 = linseg:k(0, att, 0.000, att, -0.318, att, -0.181, att, 0.861, att, 1.340, att, 1.000, sus, -1.669, sus, -0.669, sus, -2.208, sus, -0.709, dec, -0.388, dec, 0.641, dec, 1.101, dec, 0.817, dec, 0.018, dec, 0)
  iwt1 = 69
  iwt2 = 70
  iwt3 = 71
  norm = 26576.1
  goto end

range5:                                         // for high range tones

  amp1 = linseg:k(0, att, 2.298, att, 2.017, att, 2.099, att, 1.624, att, 0.536, att, 1.979, sus, -2.465, sus, -4.449, sus, -4.176, sus, -1.518, dec, -0.593, dec, 0.000, dec, 0.384, dec, 0.386, dec, 0.256, dec, 0)
  amp2 = linseg:k(0, att, -1.498, att, -1.342, att, -0.983, att, -0.402, att, 0.572, att, -0.948, sus, 4.490, sus, 6.433, sus, 5.822, sus, 1.845, dec, 0.618, dec, 0.000, dec, -0.345, dec, -0.295, dec, -0.164, dec, 0)
  amp3 = linseg:k(0, att, -0.320, att, 0.179, att, -0.551, att, -0.410, att, -0.417, att, -0.028, sus, -1.517, sus, -1.523, sus, -1.057, sus, 0.883, dec, 1.273, dec, 1.000, dec, 0.660, dec, 0.271, dec, 0.026, dec, 0)
  iwt1 = 72
  iwt2 = 73
  iwt3 = 74
  norm = 26866.7
  goto end

range6:                                         // for high range tones

  amp1 = linseg:k(0, att, 6.711, att, 4.998, att, 3.792, att, -0.554, att, -1.261, att, -5.584, sus, -4.633, sus, -0.384, sus, -0.555, sus, -0.810, dec, 0.112, dec, 0.962, dec, 1.567, dec, 0.881, dec, 0.347, dec, 0)
  amp2 = linseg:k(0, att, -5.829, att, -4.106, att, -3.135, att, 1.868, att, 1.957, att, 6.851, sus, 5.135, sus, 0.097, sus, 0.718, sus, 1.679, dec, 0.881, dec, -0.009, dec, -0.927, dec, -0.544, dec, -0.225, dec, 0)
  amp3 = linseg:k(0, att, 0.220, att, 0.177, att, 0.333, att, -0.302, att, 0.071, att, -0.563, sus, 0.338, sus, 1.214, sus, 0.840, sus, 0.103, dec, 0.003, dec, -0.114, dec, -0.049, dec, -0.031, dec, -0.017, dec, 0)
  iwt1 = 75
  iwt2 = 76
  iwt3 = 77
  norm = 31013.2
  goto end

range7:                                         // for high range tones

  amp1 = linseg:k(0, att, 0.046, att, 0.000, att, 0.127, att, 0.686, att, 1.000, att, 1.171, sus, 0.000, sus, 0.667, sus, 0.969, sus, 1.077, dec, 1.267, dec, 1.111, dec, 0.964, dec, 0.330, dec, 0.047, dec, 0)
  amp2 = linseg:k(0, att, 0.262, att, 1.000, att, 1.026, att, 0.419, att, 0.000, att, -0.172, sus, 0.000, sus, -0.764, sus, -0.547, sus, -0.448, dec, -0.461, dec, -0.199, dec, -0.015, dec, 0.432, dec, 0.120, dec, 0)
  amp3 = linseg:k(0, att, -0.014, att, 0.000, att, 0.102, att, 0.006, att, 0.000, att, -0.016, sus, 1.000, sus, 0.753, sus, 0.367, sus, 0.163, dec, -0.030, dec, -0.118, dec, -0.207, dec, -0.103, dec, -0.007, dec, 0)
  iwt1 = 78
  iwt2 = 79
  iwt3 = 80
  norm = 26633.5
  goto end

end:
  ampr1:k = randi:k(0.02 * amp1, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3

  awt1:a = oscili:a(amp1, kfreq, iwt1, phase)   // wavetable lookup
  awt2:a = oscili:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  // ;  al,ar     pan2        asig, 0.75    ;; replaced for backwards compatability
  al:a = sqrt(0.75) * sig
  ar:a = (1 - sqrt(0.75)) * sig
  outs al / 37664, ar / 37664
endin

instr 4                                         // bassoon

  // initial variables
  ampscale:i = 20000                            // overall amplitude scaling factor
  ifreq:i = cps2pch(p4, -3)
  ivibdepth:i = abs(ifreq / 300.0)              // vibrato depth relative to fundamental frequency
  attack:i = 0.04 * (1.1 - 0.2 * gseed)         // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                 // reset giseed
  decay:i = 0.1 * (1.1 - 0.2 * gseed)           // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(6, 2)                    // lowpass filter cutoff frequency
  attack = (attack < 6 / kr ? 6 / kr : attack)  // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)     // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                               // use same phase for all wavetables
  gseed = frac(gseed * 105.947)                 // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth * ivibdepth             // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                               // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate:k = linseg:k(2.5 + vibr1, p3, 4.5 + vibr2) // if p6 positive vibrato gets faster
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed) // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)
  fdev1:i = -0.007 * gseed                      // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = -0.004 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = 0.001 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.004 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib
  if ifreq < 84.475 goto range1                 // (cpspch(6.04) + cpspch(6.05))/2
  if ifreq < 120.07 goto range2                 // (cpspch(6.10) + cpspch(6.11))/2
  if ifreq < 180.21 goto range3                 // (cpspch(7.05) + cpspch(7.06))/2
  if ifreq < 270.32 goto range4                 // (cpspch(8.00) + cpspch(8.01))/2
  if ifreq < 405.48 goto range5                 // (cpspch(8.07) + cpspch(8.08))/2
  goto range6                                   // wavetable amplitude envelopes
range1:                                         // for low range tones
  amp1:k = linseg:k(0, att, 0.000, att, 0.054, att, 0.000, att, 0.248, att, 0.390, att, 0.931, sus, 1.264, sus, 1.256, sus, 1.160, sus, 1.049, dec, 1.044, dec, 1.000, dec, 0.904, dec, 0.611, dec, 0.029, dec, 0)
  amp2:k = linseg:k(0, att, 0.000, att, 0.531, att, 1.000, att, 1.063, att, 0.853, att, -0.158, sus, -0.074, sus, -0.041, sus, -0.064, sus, 0.002, dec, 0.006, dec, 0.000, dec, -0.078, dec, 0.068, dec, 0.022, dec, 0)
  amp3:k = linseg:k(0, att, 1.000, att, 1.743, att, 0.000, att, -1.556, att, -0.856, att, 2.652, sus, -1.290, sus, -0.665, sus, 1.013, sus, 1.561, dec, 0.959, dec, 0.000, dec, 0.518, dec, -0.728, dec, -0.285, dec, 0)
  iwt1:i = 98                                   // wavetable numbers
  iwt2:i = 99
  iwt3:i = 100
  norm:i = 18461.5
  goto end
range2:                                         // for low mid-range tones
  amp1 = linseg:k(0, att, 0.000, att, 0.054, att, 0.000, att, 0.248, att, 0.390, att, 0.931, sus, 1.264, sus, 1.256, sus, 1.160, sus, 1.049, dec, 1.044, dec, 1.000, dec, 0.904, dec, 0.611, dec, 0.029, dec, 0)
  amp2 = linseg:k(0, att, 0.000, att, 0.531, att, 1.000, att, 1.063, att, 0.853, att, -0.158, sus, -0.074, sus, -0.041, sus, -0.064, sus, 0.002, dec, 0.006, dec, 0.000, dec, -0.078, dec, 0.068, dec, 0.022, dec, 0)
  amp3 = linseg:k(0, att, 1.000, att, 1.743, att, 0.000, att, -1.556, att, -0.856, att, 2.652, sus, -1.290, sus, -0.665, sus, 1.013, sus, 1.561, dec, 0.959, dec, 0.000, dec, 0.518, dec, -0.728, dec, -0.285, dec, 0)
  iwt1 = 101
  iwt2 = 102
  iwt3 = 103
  norm = 11806.8
  goto end
range3:                                         // for high mid-range tones
  amp1 = linseg:k(0, att, 0.000, att, 0.017, att, 0.000, att, 0.254, att, 0.429, att, 0.637, sus, 1.089, sus, 1.055, sus, 1.040, sus, 1.017, dec, 0.994, dec, 0.998, dec, 0.601, dec, 0.208, dec, 0.026, dec, 0)
  amp2 = linseg:k(0, att, 1.000, att, 2.060, att, 0.000, att, -0.602, att, -1.749, att, -2.181, sus, -1.200, sus, -0.438, sus, -0.247, sus, 0.222, dec, 0.204, dec, 0.163, dec, 0.413, dec, 0.432, dec, 0.076, dec, 0)
  amp3 = linseg:k(0, att, 0.000, att, 0.383, att, 1.000, att, 0.773, att, 0.702, att, 0.500, sus, -0.032, sus, -0.057, sus, -0.077, sus, -0.066, dec, -0.074, dec, -0.239, dec, -0.114, dec, -0.086, dec, -0.004, dec, 0)
  iwt1 = 104
  iwt2 = 105
  iwt3 = 106
  norm = 13936.9
  goto end
range4:                                         // for high range tones
  amp1 = linseg:k(0, att, -0.006, att, 0.000, att, -0.052, att, 0.000, att, 0.111, att, 0.596, sus, 1.066, sus, 1.199, sus, 1.220, sus, 1.241, dec, 1.090, dec, 0.987, dec, 0.649, dec, 0.213, dec, 0.026, dec, 0)
  amp2 = linseg:k(0, att, 0.433, att, 1.000, att, 1.122, att, 0.000, att, -0.548, att, -1.235, sus, -0.714, sus, -0.457, sus, -0.220, sus, -0.062, dec, -0.074, dec, -0.002, dec, 0.033, dec, 0.020, dec, 0.005, dec, 0)
  amp3 = linseg:k(0, att, -0.019, att, 0.000, att, 0.358, att, 1.000, att, 1.265, att, 1.057, sus, 0.262, sus, 0.086, sus, 0.043, sus, 0.006, dec, 0.005, dec, 0.003, dec, 0.002, dec, 0.001, dec, 0.00, dec, 0)
  iwt1 = 107
  iwt2 = 108
  iwt3 = 109
  norm = 9656
  goto end
range5:                                         // for high range tones
  amp1 = linseg:k(0, att, 0.026, att, 0.076, att, 0.185, att, 0.368, att, 0.407, att, 0.437, sus, 0.977, sus, 1.040, sus, 1.050, sus, 0.993, dec, 0.960, dec, 1.033, dec, 0.816, dec, 0.220, dec, 0.014, dec, 0)
  amp2 = linseg:k(0, att, 0.000, att, 0.000, att, 0.000, att, 0.000, att, 0.000, att, 0.000, sus, 0.421, sus, 1.055, sus, 1.354, sus, 0.742, dec, -0.254, dec, -0.747, dec, -2.145, dec, -2.469, dec, -0.231, dec, 0)
  amp3 = linseg:k(0, att, 0.000, att, 0.000, att, 0.040, att, 0.231, att, 0.800, att, 1.373, sus, 0.048, sus, -0.150, sus, -0.228, sus, -0.167, dec, -0.103, dec, -0.148, dec, 0.033, dec, 0.159, dec, 0.017, dec, 0)
  iwt1 = 110
  iwt2 = 111
  iwt3 = 112
  norm = 15143.7
  goto end
range6:                                         // for high range tones
  amp1 = linseg:k(0, att, 0.034, att, 0.015, att, -0.028, att, 0.000, att, 0.153, att, 2.053, sus, 2.64, sus, 2.76, sus, 2.630, sus, 2.246, dec, 1.93, dec, 1.64, dec, 1.014, dec, 0.098, dec, 0.000, dec, 0)
  amp2 = linseg:k(0, att, 0.028, att, 0.044, att, 0.570, att, 1.000, att, 2.814, att, -1.628, sus, -2.85, sus, -2.173, sus, -2.147, sus, -1.233, dec, -1.101, dec, 0.064, dec, 0.929, dec, 1.206, dec, 0.000, dec, 0)
  amp3 = linseg:k(0, att, -0.615, att, -0.463, att, 0.450, att, 0.000, att, 1.812, att, 9.95, sus, 5.67, sus, 0.000, sus, -4.605, sus, 5.210, dec, 8.76, dec, 4.85, dec, -1.823, dec, 2.031, dec, 1.200, dec, 0)
  iwt1 = 113
  iwt2 = 114
  iwt3 = 115
  norm = 5081
  goto end
end:
  ampr1:k = randi:k(0.02 * amp1, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)     // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3
  awt1:a = oscili:a(amp1, kfreq, iwt1, phase)   // wavetable lookup
  awt2:a = oscili:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  outs2 sig / 37664
endin
</CsInstruments>
<CsScore>
f 98 0 4097 -10 533 733 1561 2311 2952 2752 1507 988 1250 1408 1086 773 521 696 456 285 249 697 532
    304 238 244 295 120 80 53 125 126 194 132 105 60 54 53 62 54 48 25

i 1 0 0.5 8.00
i 1 + .   8.02
i 1 + .   8.07
i 1 + .   8.05
i 1 + .   8.04
i 1 + .   8.09
i 1 + .   8.02
i 1 + .   8.04
i 1 + .   8.05
i 1 + .   8.07
i 1 + .   8.04
i 1 + .   8.11
i 1 + .   8.09
i 1 + .   9.00
i 1 + .   8.11
i 1 + .   9.00
i 2 0 0.5 8.00
i 2 + .   7.11
i 2 + .   7.07
i 2 + .   7.09
i 2 + .   8.00
i 2 + .   7.09
i 2 + .   7.11
i 2 + .   8.00
i 2 + .   8.02
i 2 + .   7.07
i 2 + .   8.00
i 2 + .   7.07
i 2 + .   8.02
i 2 + .   7.09
i 2 + .   8.02
i 2 + .   8.00

s

i 1 0 0.5 8.00
i 1 + .   8.02
i 1 + .   8.07
i 1 + .   8.05
i 1 + .   8.04
i 1 + .   8.09
i 1 + .   8.02
i 1 + .   8.04
i 1 + .   8.05
i 1 + .   8.07
i 1 + .   8.04
i 1 + .   8.11
i 1 + .   8.07
i 1 + .   9.00
i 1 + .   8.11
i 1 + .   9.00
i 2 0 0.5 8.00
i 2 + .   7.11
i 2 + .   7.07
i 2 + .   7.09
i 2 + .   8.00
i 2 + .   7.09
i 2 + .   7.11
i 2 + .   8.00
i 2 + .   8.02
i 2 + .   7.07
i 2 + .   8.00
i 2 + .   7.07
i 2 + .   7.11
i 2 + .   7.09
i 2 + .   8.02
i 2 + .   8.00

s

i 1 0 0.5 8.00
i 1 + .   8.02
i 1 + .   8.07
i 1 + .   8.05
i 1 + .   8.04
i 1 + .   8.09
i 1 + .   8.05
i 1 + .   8.07
i 1 + .   8.09
i 1 + .   8.07
i 1 + .   8.02
i 1 + .   8.04
i 1 + .   7.09
i 1 + .   8.00
i 1 + .   7.11
i 1 + .   8.00
i 2 0 0.5 8.00
i 2 + .   7.11
i 2 + .   7.07
i 2 + .   7.09
i 2 + .   8.00
i 2 + .   7.05
i 2 + .   7.09
i 2 + .   7.07
i 2 + .   7.05
i 2 + .   7.04
i 2 + .   7.07
i 2 + .   7.04
i 2 + .   7.05
i 2 + .   7.00
i 2 + .   7.02
i 2 + .   7.00

s

i 1 0 0.5 8.00
i 1 + .   8.02
i 1 + .   8.07
i 1 + .   8.05
i 1 + .   8.04
i 1 + .   8.09
i 1 + .   8.05
i 1 + .   8.07
i 1 + .   8.09
i 1 + .   8.07
i 1 + .   8.02
i 1 + .   8.04
i 1 + .   7.09
i 1 + .   8.04
i 1 + .   7.11
i 1 + .   8.00
i 2 0 0.5 8.00
i 2 + .   7.11
i 2 + .   7.07
i 2 + .   7.09
i 2 + .   8.00
i 2 + .   7.05
i 2 + .   7.09
i 2 + .   7.07
i 2 + .   7.05
i 2 + .   7.04
i 2 + .   7.07
i 2 + .   7.04
i 2 + .   7.05
i 2 + .   7.00
i 2 + .   7.02
i 2 + .   7.00

s

i 1 0 0.5 8.00
i 1 + .   8.02
i 1 + .   8.07
i 1 + .   8.05
i 1 + .   8.04
i 1 + .   8.09
i 1 + .   8.05
i 1 + .   8.07
i 1 + .   8.09
i 1 + .   8.07
i 1 + .   8.00
i 1 + .   8.04
i 1 + .   7.09
i 1 + .   8.00
i 1 + .   7.11
i 2 0 0.5 8.00
i 2 + .   7.11
i 2 + .   7.07
i 2 + .   7.09
i 2 + .   8.00
i 2 + .   7.05
i 2 + .   7.09
i 2 + .   7.07
i 2 + .   7.05
i 2 + .   7.04
i 2 + .   7.09
i 2 + .   7.04
i 2 + .   7.05
i 2 + .   7.00
i 2 + .   7.02

s

s

s

s

s

s

s

s

s

s

s

s

s

s

s

s
</CsScore>
</CsoundSynthesizer>
