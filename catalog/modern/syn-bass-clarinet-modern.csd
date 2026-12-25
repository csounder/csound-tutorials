<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bass-clarinet-modern.csd: Bass Clarinet
// After Andrew Horner and Lydia Ayers. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.
// After the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab84@global:i = ftgen(84, 0, 4097, -10, 2390, 251, 2895, 266, 1251, 148, 358, 146, 300, 93, 81, 65, 50, 20, 28, 3, 19, 2, 8, 12, 60, 38, 39, 61, 9, 34, 25, 42, 37, 6)
Tab87@global:i = ftgen(87, 0, 4097, -10, 3464, 54, 4267, 457, 84, 217, 49, 29, 21, 48, 38, 27, 16, 21, 65, 34, 224, 461, 312, 102)
Tab88@global:i = ftgen(88, 0, 4097, -10, 1516, 179, 890, 59, 566, 60, 257, 17, 94, 39, 172, 44, 40, 41, 77, 10)
Tab90@global:i = ftgen(90, 0, 4097, -10, 3464, 54, 2267, 257, 44, 117, 29, 29, 21)
Tab91@global:i = ftgen(91, 0, 4097, -10, 1516, 179, 990, 59, 266, 60, 157, 17, 94, 39)
Tab92@global:i = ftgen(92, 0, 4097, -10, 14794, 31, 882, 197, 3524, 218, 3723, 61, 2540, 1574, 1262, 333, 689, 395, 602, 165, 85, 265, 147, 22, 119, 149, 28, 61, 17, 69, 100, 26, 143, 46, 118, 65, 12)
Tab93@global:i = ftgen(93, 0, 4097, -10, 3278, 18, 70, 4, 39, 10, 16, 5, 12, 57, 7, 13, 11, 12, 9)
Tab94@global:i = ftgen(94, 0, 4097, -10, 16146, 44, 1093, 292, 4965, 1047, 6341, 28, 4423, 760, 1292, 1316, 659, 1498, 421, 535, 116, 482, 103, 38, 134, 274, 265, 47, 65, 59, 142, 15, 75, 84, 70, 78, 12)
Tab95@global:i = ftgen(95, 0, 4097, -10, 14794, 31, 882, 197, 3524, 218, 1823, 61, 1540, 774, 662, 233, 289, 195, 152, 65, 45, 12)
Tab96@global:i = ftgen(96, 0, 4097, -10, 3278, 18, 70, 4, 39, 10)
Tab97@global:i = ftgen(97, 0, 4097, -10, 16146, 44, 1093, 292, 2965, 1047, 3341, 128, 2423, 760, 392, 316, 159, 148, 61, 45, 26)

// bassclar.orc
// instr 15 - bass clarinet
// instr 194 - reverb
// sr=16000
// kr=160
// ksmps=100

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0

instr 15                                            // bass clarinet

  // parameters
  // p4      overall amplitude scaling factor
  // p5      pitch in Hertz (normal pitch range: sounding Gb1 - Db4)
  // bass clarinet range from Db2 - Db4, contrabass clarinet from Gb1 - Gb3
  // (break bewteen C2 and Db2)
  // p6      percent vibrato depth, recommended values in range [-1., +1.]
  // 0.0     -> no vibrato
  // +1.     -> 1% vibrato depth, where vibrato rate increases slightly
  // 1.     -> 1% vibrato depth, where vibrato rate decreases slightly
  // p7      attack time in seconds
  // recommended value:  .06 for tongued notes (.03 for short notes)
  // p8      decay time in seconds
  // recommended value:  .15 (.04 for short notes)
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

  fdev1:i = 0.015 * gseed                           // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = -0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = 0.003 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.017 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  if ifreq < 67.13 goto range1                      // (cpspch(6.00) + cpspch(6.01))/2
  if ifreq < 95.56 goto range2                      // (cpspch(6.06) + cpspch(6.07))/2
  if ifreq < 135.16 goto range3                     // (cpspch(7.00) + cpspch(7.01))/2
  if ifreq < 191.11 goto range4                     // (cpspch(7.06) + cpspch(7.07))/2
  goto range5
  // wavetable amplitude envelopes
range1:                                             // for low range tones
  amp1:k = linseg:k(0, att, -0.012, att, 0.000, att, 0.494, att, 0.717, att, 1.005, att, 1.396, sus, 1.838, sus, 1.616, sus, 1.579, sus, 1.343, dec, 1.231, dec, 0.958, dec, 0.581, dec, 0.000, dec, -0.089, dec, 0)
  amp2:k = linseg:k(0, att, 0.301, att, 1.000, att, 0.891, att, 0.753, att, 0.499, att, 0.333, sus, 0.065, sus, 0.125, sus, 0.166, sus, -0.002, dec, 0.023, dec, -0.018, dec, 0.029, dec, 0.000, dec, 0.389, dec, 0)
  amp3:k = linseg:k(0, att, -0.009, att, 0.000, att, -0.166, att, -0.298, att, -0.446, att, -0.837, sus, -0.945, sus, -0.644, sus, -0.573, sus, -0.341, dec, -0.254, dec, 0.047, dec, 0.405, dec, 1.000, dec, 0.486, dec, 0)
  iwt1:i = 83                                       // wavetable numbers
  iwt2:i = 84
  iwt3:i = 85
  norm:i = 29786.7
  goto end

range2:                                             // for low mid-range tones

  amp1 = linseg:k(0, att, 0.023, att, 0.062, att, 0.140, att, 0.605, att, 0.902, att, 1.302, sus, 1.355, sus, 1.355, sus, 1.202, sus, 0.934, dec, 0.891, dec, 0.654, dec, 0.225, dec, 0.000, dec, -0.012, dec, 0)
  amp2 = linseg:k(0, att, 0.035, att, 0.230, att, 0.637, att, 0.410, att, 0.279, att, -0.240, sus, -0.259, sus, -0.248, sus, -0.086, sus, -0.090, dec, -0.109, dec, -0.074, dec, -0.037, dec, 0.000, dec, 0.016, dec, 0)
  amp3 = linseg:k(0, att, -0.070, att, -0.144, att, -0.167, att, -0.230, att, -0.350, att, -0.500, sus, -0.650, sus, -0.435, sus, -0.083, sus, 0.009, dec, 0.030, dec, 0.485, dec, 1.477, dec, 1.000, dec, 0.278, dec, 0)
  iwt1 = 86
  iwt2 = 87
  iwt3 = 88
  norm = 23524.2
  goto end

range3:                                             // for high mid-range tones

  amp1 = linseg:k(0, att, 0.023, att, 0.062, att, 0.140, att, 0.605, att, 0.902, att, 1.302, sus, 1.355, sus, 1.355, sus, 1.202, sus, 0.934, dec, 0.891, dec, 0.654, dec, 0.225, dec, 0.000, dec, -0.012, dec, 0)
  amp2 = linseg:k(0, att, 0.035, att, 0.230, att, 0.637, att, 0.410, att, 0.279, att, -0.240, sus, -0.259, sus, -0.248, sus, -0.086, sus, -0.090, dec, -0.109, dec, -0.074, dec, -0.037, dec, 0.000, dec, 0.016, dec, 0)
  amp3 = linseg:k(0, att, -0.070, att, -0.144, att, -0.167, att, -0.230, att, -0.350, att, -0.500, sus, -0.650, sus, -0.435, sus, -0.083, sus, 0.009, dec, 0.030, dec, 0.485, dec, 1.477, dec, 1.000, dec, 0.278, dec, 0)
  iwt1 = 89
  iwt2 = 90
  iwt3 = 91
  norm = 19174.7
  goto end

range4:                                             // for high range tones

  amp1 = linseg:k(0, att, 0.015, att, 0.000, att, 0.504, att, 0.294, att, 0.334, att, 0.000, sus, 0.580, sus, 1.166, sus, 1.017, sus, 0.996, dec, 1.015, dec, 0.308, dec, 0.002, dec, 0.010, dec, -0.005, dec, 0)
  amp2 = linseg:k(0, att, 0.115, att, 1.000, att, 0.567, att, 0.275, att, -0.427, att, 0.000, sus, -1.425, sus, -1.222, sus, -0.760, sus, -0.270, dec, -0.026, dec, 1.483, dec, 1.819, dec, 0.549, dec, 0.188, dec, 0)
  amp3 = linseg:k(0, att, -0.002, att, 0.000, att, -0.020, att, 0.519, att, 0.743, att, 1.000, sus, 0.853, sus, 0.365, sus, 0.371, sus, 0.110, dec, -0.004, dec, 0.185, dec, 0.011, dec, 0.001, dec, 0.003, dec, 0)
  iwt1 = 92
  iwt2 = 93
  iwt3 = 94
  norm = 27370.2
  goto end

range5:                                             // for high range tones

  amp1 = linseg:k(0, att, 0.015, att, 0.000, att, 0.504, att, 0.294, att, 0.334, att, 0.000, sus, 0.580, sus, 1.166, sus, 1.017, sus, 0.996, dec, 1.015, dec, 0.308, dec, 0.002, dec, 0.010, dec, -0.005, dec, 0)
  amp2 = linseg:k(0, att, 0.115, att, 1.000, att, 0.567, att, 0.275, att, -0.427, att, 0.000, sus, -1.425, sus, -1.222, sus, -0.760, sus, -0.270, dec, -0.026, dec, 1.483, dec, 1.819, dec, 0.549, dec, 0.188, dec, 0)
  amp3 = linseg:k(0, att, -0.002, att, 0.000, att, -0.020, att, 0.519, att, 0.743, att, 1.000, sus, 0.853, sus, 0.365, sus, 0.371, sus, 0.110, dec, -0.004, dec, 0.185, dec, 0.011, dec, 0.001, dec, 0.003, dec, 0)
  iwt1 = 95
  iwt2 = 96
  iwt3 = 97
  norm = 22329.4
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
  outs sig / 36818, sig / 36818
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
  outs (ireverb * rev) / 36818, (ireverb * rev) / 36818 // output reverberated signal
  grev = 0                                          // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// bassclar.sco
// Stravinsky - The Rite of Spring

// bass clarinet solo in opening after marking 6

f 83 0 4097 -10 5321 43 5458 112 7869 166 2338 211 5575 104 3280 127 1184 296 1290 742 419 238 248
    481 605 585 619 691 93 242 762 826 831 830 440 62 286 310 409 200 422 101 170 51 177 44 114 93
    27 26 48 80 98 61 69 45 31 13 7 11 33 0 38 21 11

f 85 0 4097 -10 4231 54 3544 101 4989 146 1459 122 3251 157 1310 147 779 6 1326 396 720 235 238 260
    516 123 519 45 36 112 320 112 253 83 216 62 107 52 94 126 32 49 33 35 32 32 15 14

f 86 0 4097 -10 6317 51 6402 115 4155 81 1130 67 609 372 1333 427 1708 490 1817 798 2287 553 1410
    385 421 208 448 70 347 146 753 482 572 119 222 101 158 216 75 155 67 14 27 38 74 3 61 105 109 71
    34 12 14 27 15 23 28 46 24 35 13 10 27 7 42 33 44 24 56 50 53 13

f 89 0 4097 -10 10317 51 3402 115 3855 81 2130 67 1009 872 1233 427 1208 490 1217 398 1187 153 710
    285 261 28 278 10 277 26 153 92 82 9 22 11 28 26 15 25 7

t 0 66

// P1     p2      p3      p4      p5      p6      p7      p8      p9
//        start   dur     amp     Hertz   vibr    att     dec     bright
// pickup at score marking 6
i 15 1.340 0.150 25000 81.750 0.000 0.050 0.050 9
i 15 1.440 0.230 25000 93.013 0.000 0.050 0.100 9
i 15 1.670 0.330 25000 93.013 0.000 0.050 0.200 9
// bar 1 of solo
i 15 2.000 0.150 25000 81.750  0.000 0.050 0.050 9
i 15 2.100 0.150 25000 93.013  0.000 0.050 0.050 9
i 15 2.200 0.200 25000 93.013  0.000 0.050 0.050 9
i 15 2.400 0.200 25000 93.013  0.000 0.050 0.050 9
i 15 2.600 0.200 25000 93.013  0.000 0.050 0.050 9
i 15 2.800 0.200 25000 93.013  0.000 0.050 0.050 9
i 15 3.000 0.200 25000 93.013  0.000 0.050 0.050 9
i 15 3.125 0.200 25000 109.000 0.000 0.050 0.050 9
i 15 3.250 0.200 25000 163.500 0.000 0.050 0.050 9
i 15 3.375 0.200 25000 209.280 0.000 0.050 0.050 9
i 15 3.500 0.200 25000 186.027 0.000 0.050 0.050 9
i 15 3.625 0.200 25000 261.600 0.000 0.050 0.050 9
i 15 3.750 0.200 25000 163.500 0.000 0.050 0.050 9
i 15 3.875 0.200 25000 109.000 0.000 0.050 0.050 9
// bar 2 of solo
i 15 4.000 0.500 25000 93.013  0.000 0.050 0.350 9
i 15 4.500 0.150 25000 81.750  0.000 0.050 0.050 9
i 15 4.600 0.625 25000 93.013  0.000 0.050 0.350 9
i 15 5.125 0.200 25000 109.000 0.000 0.050 0.050 9
i 15 5.250 0.200 25000 163.500 0.000 0.050 0.050 9
i 15 5.375 0.200 25000 209.280 0.000 0.050 0.050 9
i 15 5.500 0.200 25000 186.027 0.000 0.050 0.050 9
i 15 5.625 0.200 25000 261.600 0.000 0.050 0.050 9
i 15 5.750 0.200 25000 163.500 0.000 0.050 0.050 9
i 15 5.875 0.200 25000 109.000 0.000 0.050 0.050 9
// bar 3 of solo
i 15 6.000 0.200 25000 93.013  0.000 0.050 0.050 9
i 15 6.125 0.200 25000 109.000 0.000 0.050 0.050 9
i 15 6.250 0.200 25000 163.500 0.000 0.050 0.050 9
i 15 6.375 0.200 25000 209.280 0.000 0.050 0.050 9
i 15 6.500 0.200 25000 186.027 0.000 0.050 0.050 9
i 15 6.625 0.200 25000 261.600 0.000 0.050 0.050 9
i 15 6.750 0.200 25000 163.500 0.000 0.050 0.050 9
i 15 6.875 0.200 25000 109.000 0.000 0.050 0.050 9
i 15 7.000 0.300 25000 93.013  0.000 0.050 0.100 9
i 15 7.250 0.150 25000 81.750  0.000 0.050 0.050 9
i 15 7.350 0.150 25000 93.013  0.000 0.050 0.050 9
i 15 7.500 0.250 25000 93.013  0.000 0.050 0.100 9
i 15 7.750 0.250 25000 93.013  0.000 0.050 0.100 9

// reverb
// P1     p2      p3      p4      p5      p6
//                        start   final   percent
//    start dur revtime revtime reverb
i 194 0     8   1.1     .5      .05

e
</CsScore>
</CsoundSynthesizer>
