<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-dizi-modern.csd: Dizi, the Chinese Flute
// After Andrew Horner and Lydia Ayers. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.
// After the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab11@global:i = ftgen(11, 0, 4097, -10, 1)
Tab20@global:i = ftgen(20, 0, 4097, -10, 0, 1, .21)
Tab21@global:i = ftgen(21, 0, 4097, -10, 0, 0, 0, 1, 1.3, .66, .9, .5, .8, .6, 1.2, .5, .8, .6, .75, .6, .9, 1.2, .9, 1.1, .85, .9, .4, .3, .45, .3, .25, .15)
Tab22@global:i = ftgen(22, 0, 4097, -10, 0, 1, 0, .33)
Tab23@global:i = ftgen(23, 0, 4097, -10, 0, 0, .75, 0, .28, .45, .36, 1, .54, .5, .81, 1, .95, .9, .08, .24, .45, .41, .25, .07)
Tab24@global:i = ftgen(24, 0, 4097, -10, 20742, 2870, 929, 899, 1567, 958, 318, 1168, 838, 781, 192)
Tab25@global:i = ftgen(25, 0, 4097, -10, 18419, 4615, 1255, 689, 3851, 1889, 498, 3127, 3041, 2262, 422, 136)
Tab26@global:i = ftgen(26, 0, 4097, -10, 1700, 331, 615, 259, 188, 164, 79, 393, 191, 108)
Tab27@global:i = ftgen(27, 0, 4097, -10, 17040, 1836, 3609, 4228, 3600, 1910, 9599, 3722, 925, 862, 1292, 227)
Tab28@global:i = ftgen(28, 0, 4097, -10, 4206, 283, 125, 465, 341, 168, 201, 196, 199, 140)
Tab29@global:i = ftgen(29, 0, 4097, -10, 24, 22, 129, 209, 54, 127)
Tab30@global:i = ftgen(30, 0, 4097, -10, 13283, 1588, 2948, 337, 9009, 1040, 2175, 222)
Tab31@global:i = ftgen(31, 0, 4097, -10, 3831, 572, 332, 252, 209, 243, 91)
Tab32@global:i = ftgen(32, 0, 4097, -10, 61, 59, 120, 196, 26)
Tab33@global:i = ftgen(33, 0, 4097, -10, 22605, 2267, 3470, 1604, 2849, 86)
Tab34@global:i = ftgen(34, 0, 4097, -10, 97, 92, 113, 75, 63)
Tab35@global:i = ftgen(35, 0, 4097, -10, 21615, 1982, 3912, 1422, 2987)
Tab36@global:i = ftgen(36, 0, 4097, -10, 17863, 3388, 257)
Tab37@global:i = ftgen(37, 0, 4097, -10, 97, 136, 50)
Tab38@global:i = ftgen(38, 0, 4097, -10, 28207, 1745, 499)

// dizi.orc

// instr 11 - dizi
// instr 194 - reverb

// sr=16000
// kr=160
// ksmps=100

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0

instr 11                                          // dizi

  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz (normal pitch range: A3-G7)
  // p6 percent vibrato depth, recommended values in range [-1., +1.]
  // 0.0 -> no vibrato
  // +1. -> 1% vibrato depth, where vibrato rate increases slightly
  // 1. -> 1% vibrato depth, where vibrato rate decreases slightly
  // p7 attack time in seconds
  // recommended value:  .12 for slurred notes, .07 for tongued notes
  // (.03 for short notes)
  // p8 decay time in seconds
  // recommended value:  .14 (.04 for short notes)
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / minimum filter cutoff frequency (40 Hz)
  // 9 -> brightest / maximum filter cutoff frequency (10,240Hz)

  // initial variables
  ampscale:i = p4                                 // overall amplitude scaling factor
  ifreq:i = cpspch(p5)                            // pitch in Hertz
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
  kvibdepth:k = linseg:k(0.1, 0.8 * 0.625, 1, 0.2 * 0.625, 0.7)
  kvibdepth = kvibdepth * ivibdepth               // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                                 // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  if p6 < 0 goto vibrato1
  vibrate:k = linseg:k(2.5 + vibr1, 0.625, 4.5 + vibr2, 1, 4.5 + vibr2) // if p6 positive vibrato gets faster
  goto vibrato2
vibrato1:
  vibr3:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate = linseg:k(3.5 + vibr1, 0.1, 4.5 + vibr2, 0.625 - 0.1, 2.5 + vibr3, 1, 2.5 + vibr3) // if p6 negative vibrato gets slower
vibrato2:
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed)   // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.03 * gseed                         // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.003 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.0015 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.012 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  if ifreq < 320 goto range1                      // Eb4 - E4
  if ifreq < 480 goto range2                      // Bb4 - B4
  if ifreq < 680 goto range3                      // E5 - F5
  if ifreq < 905 goto range4                      // A5 - Bb5
  if ifreq < 1280 goto range5                     // Eb6 - E6
  if ifreq < 1710 goto range6                     // Ab6 - A6
  goto range7
  // wavetable amplitude envelopes
range1:                                           // for very low range tones
  mp1:a = linseg:a(0, 0.4 * attack, 1500, 0.6 * attack, 10000, 0.5 * sustain, 11000, 0.5 * sustain, 9000, 0.4 * decay, 8000, 0.3 * decay, 1500, 0.3 * decay, 0)
  mp2:a = linseg:a(0, 0.4 * attack, 200, 0.1 * attack, 1000, 0.5 * attack, 6000, 0.1 * sustain, 11000, 0.3 * sustain, 13000, 0.6 * sustain, 12000, 0.6 * decay, 1500, 0.4 * decay, 0)
  mp3:a = linseg:a(0, 0.5 * attack, 30, 0.5 * attack, 500, 0.1 * sustain, 1200, 0.7 * sustain, 2200, 0.2 * sustain, 1750, 0.5 * decay, 250, 0.2 * decay, 0, 1, 0)
  iwt1:i = 11
  iwt2:i = 20
  iwt3:i = 21
  norm:i = 32875
  goto end

range2:                                           // for very low range tones
  mp1 = linseg:a(0, 0.4 * attack, 2000, 0.3 * attack, 6000, 0.3 * attack, 25000, 0.5 * sustain, 24000, 0.5 * sustain, 20000, 0.4 * decay, 5000, 0.3 * decay, 1500, 0.3 * decay, 0)
  mp2 = linseg:a(0, 0.5 * attack, 100, 0.5 * attack, 3000, 0.1 * sustain, 4500, 0.4 * sustain, 2000, 0.4 * sustain, 2200, 0.1 * sustain, 500, 0.5 * decay, 150, 0.5 * decay, 0)
  mp3 = linseg:a(0, 0.5 * attack, 30, 0.5 * attack, 500, 0.1 * sustain, 1200, 0.7 * sustain, 2200, 0.2 * sustain, 1750, 0.5 * decay, 250, 0.2 * decay, 0, 1, 0)
  iwt1 = 11
  iwt2 = 22
  iwt3 = 23
  norm = 26080
  goto end

range3:                                           // for low range tones
  mp1 = linseg:a(0, att, 0.000, att, 0.219, att, 0.500, att, 0.889, att, 1.035, att, 0.963, sus, 0.424, sus, 0.135, sus, 0.108, sus, 0.204, dec, 0.445, dec, 0.531, dec, 0.513, dec, 0.365, dec, 0.053, dec, 0)
  mp2 = linseg:a(0, att, 0.000, att, -0.106, att, -0.112, att, -0.187, att, -0.091, att, 0.056, sus, 0.558, sus, 0.901, sus, 0.904, sus, 0.729, dec, 0.303, dec, 0.057, dec, 0.016, dec, -0.076, dec, -0.016, dec, 0)
  mp3 = linseg:a(0, att, 1.000, att, 0.607, att, -0.116, att, -0.205, att, -0.530, att, -0.195, sus, 0.601, sus, 0.478, sus, -0.371, sus, -0.916, dec, -0.782, dec, -0.107, dec, -0.811, dec, -0.189, dec, -0.036, dec, 0)
  iwt1 = 24
  iwt2 = 25
  iwt3 = 26
  norm = 24364
  goto end

range4:                                           // for low mid-range tones
  mp1 = linseg:a(0, att, 0.000, att, 0.049, att, 0.027, att, 0.005, att, -0.020, att, 0.378, sus, 0.925, sus, 1.032, sus, 1.106, sus, 0.915, dec, 0.858, dec, 0.722, dec, 0.250, dec, -0.002, dec, 0.004, dec, 0)
  mp2 = linseg:a(0, att, 0.000, att, -0.182, att, -0.029, att, 0.397, att, 2.065, att, 3.136, sus, 0.250, sus, -0.685, sus, -1.369, sus, -1.176, dec, -1.023, dec, -0.212, dec, 0.810, dec, 0.469, dec, 0.018, dec, 0)
  mp3 = linseg:a(0, att, 1.000, att, 0.007, att, 1.039, att, 0.466, att, 0.627, att, 4.181, sus, -2.481, sus, -2.529, sus, -4.838, sus, 0.137, dec, -2.823, dec, -1.899, dec, 4.910, dec, 0.319, dec, 0.039, dec, 0)
  iwt1 = 27
  iwt2 = 28
  iwt3 = 29
  norm = 27832
  goto end

range5:                                           // for high mid-range tones
  mp1 = linseg:a(0, att, 0.000, att, 0.000, att, 0.018, att, 0.000, att, 0.450, att, 1.130, sus, 1.475, sus, 1.682, sus, 1.533, sus, 1.243, dec, 0.945, dec, 0.681, dec, 0.210, dec, 0.046, dec, 0.004, dec, 0)
  mp2 = linseg:a(0, att, 0.000, att, 0.102, att, 0.196, att, 1.000, att, 1.108, att, -0.024, sus, -1.557, sus, -2.443, sus, -1.553, sus, -0.979, dec, -0.268, dec, -0.271, dec, -0.015, dec, 0.017, dec, 0.108, dec, 0)
  mp3 = linseg:a(0, att, 1.000, att, 0.423, att, 0.287, att, 0.000, att, -0.987, att, -0.621, sus, 3.030, sus, 2.349, sus, 3.075, sus, 0.331, dec, 0.994, dec, -1.319, dec, -0.378, dec, 0.000, dec, -0.023, dec, 0)
  iwt1 = 30
  iwt2 = 31
  iwt3 = 32
  norm = 27918
  goto end

range6:                                           // for high range tones
  mp1 = linseg:a(0, att, 0.000, att, 0.322, att, 0.115, att, 0.090, att, -0.148, att, 1.743, sus, 2.079, sus, 0.844, sus, 0.889, sus, 1.914, dec, 0.718, dec, 0.206, dec, 0.361, dec, -0.278, dec, -0.272, dec, 0)
  mp2 = linseg:a(0, att, 1.000, att, 2.675, att, 1.579, att, -0.879, att, -4.025, att, -9.342, sus, 4.570, sus, -3.372, sus, -2.904, sus, 0.755, dec, 5.796, dec, -3.764, dec, 2.193, dec, 0.718, dec, 1.029, dec, 0)
  mp3 = linseg:a(0, att, 0.000, att, -0.334, att, -0.108, att, 0.028, att, 0.765, att, -0.874, sus, -1.222, sus, 0.236, sus, 0.187, sus, -1.036, dec, 0.276, dec, 0.532, dec, -0.204, dec, 0.311, dec, 0.283, dec, 0)
  iwt1 = 33
  iwt2 = 34
  iwt3 = 35
  norm = 23538
  goto end

range7:                                           // for very high range tones
  mp1 = linseg:a(0, att, 0.000, att, -0.071, att, 0.017, att, 0.134, att, -0.068, att, 0.192, sus, 1.375, sus, 1.875, sus, 1.463, sus, 1.446, dec, 0.932, dec, 0.561, dec, 0.100, dec, 0.036, dec, 0.000, dec, 0)
  mp2 = linseg:a(0, att, 1.000, att, 3.541, att, 3.665, att, -0.651, att, 1.017, att, 1.331, sus, -4.611, sus, -2.534, sus, -4.241, sus, -2.738, dec, -0.609, dec, -1.065, dec, 1.122, dec, 0.605, dec, 0.093, dec, 0)
  mp3 = linseg:a(0, att, 0.000, att, 0.061, att, 0.093, att, 0.323, att, 1.011, att, 0.819, sus, 0.162, sus, -0.152, sus, 0.080, sus, -0.139, dec, 0.051, dec, -0.054, dec, -0.019, dec, -0.013, dec, 0.003, dec, 0)
  iwt1 = 36
  iwt2 = 37
  iwt3 = 38
  norm = 30675
  goto end

end:
  mpr1:a = randi:a(0.02 * mp1, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  mp1 = mp1 + mpr1
  mpr2:a = randi:a(0.02 * mp2, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  mp2 = mp2 + mpr2
  mpr3:a = randi:a(0.02 * mp3, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  mp3 = mp3 + mpr3

  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)      // wavetable lookup
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  grev = grev + sig
  outall sig / 32768
endin

instr 194                                         // add reverb to global signal garev
  // parameters
  // p4 starting reverb time
  // p5 final reverb time
  // p6 % of reverb relative to source signal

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
  outall (ireverb * rev) / 32768                  // output reverberated signal
  grev = 0                                        // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// dizi.sco from Witleben p 94-95 "Zhonghua Liuban" as performed by Lu Chunling

t0 72

// p1 p2 p3 p4 p5  p6 p7 p8 p9
//  start dur amp Hertz  vibr att dec bright

// bar 69
i 11 1.0000 .5  10000 9.06 1 0.03 0.04 9  // trill
i 11 1.5    .5  7200  9.04 1 0.03 0.04 9
i 11 2      .75 8100  9.09 1 0.03 0.04 9
i 11 2.75   .25 6500  9.06 1 0.03 0.04 9  // trill
i 11 3      .25 9000  9.04 1 0.03 0.04 9
i 11 3.25   .25 6500  9.06 1 0.03 0.04 9
i 11 3.5    .25 7200  9.02 1 0.03 0.04 9
i 11 3.75   .25 5900  8.11 1 0.03 0.04 9  // short trill
i 11 4      .5  8100  9.04 1 0.03 0.04 9
i 11 4.75   .25 6500  9.06 1 0.03 0.04 9

// bar 70
i 11 5     .25  10000 9.04 1 0.03 0.04 9
i 11 5.25  .25  6500  9.02 1 0.03 0.04 9
i 11 5.5   .125 7200  9.04 1 0.03 0.04 9
i 11 5.75  .25  6500  9.11 1 0.03 0.04 9  // short trill
i 11 6     .25  8100  9.09 1 0.03 0.04 9
i 11 6.25  .125 6500  9.09 1 0.03 0.04 9
i 11 6.375 .125 5900  9.11 1 0.03 0.04 9
i 11 6.5   .25  7200  9.07 1 0.03 0.04 9
i 11 6.75  .25  6500  9.09 1 0.03 0.04 9
i 11 7     .5   9000  9.06 1 0.03 0.04 9  // short trill
i 11 7.5   .5   7200  9.06 1 0.03 0.04 9  // short trill
i 11 8     .2   7200  9.07 1 0.03 0.04 9
i 11 8.1   .4   8100  9.06 1 0.03 0.04 9  // short trill
i 11 8.5   .25  7200  9.06 1 0.03 0.04 9
i 11 8.75  .25  6500  9.09 1 0.03 0.04 9
// bar 71
i 11 9      .125 10000 9.11  1 0.03 0.04 9
i 11 9.25   .25  6500  10.01 1 0.03 0.04 9  // short trill
i 11 9.5    .125 7200  9.11  1 0.03 0.04 9
i 11 9.625  .125 5900  10.01 1 0.03 0.04 9
i 11 9.75   .125 6500  9.11  1 0.03 0.04 9
i 11 9.875  .125 5900  9.09  1 0.03 0.04 9
i 11 10     .325 8100  9.06  1 0.03 0.04 9
i 11 10.375 .125 5900  9.09  1 0.03 0.04 9
i 11 10.5   .125 7200  9.06  1 0.03 0.04 9
i 11 10.625 .125 5900  9.09  1 0.03 0.04 9
i 11 10.75  .125 6500  9.11  1 0.03 0.04 9
i 11 10.875 .125 5900  10.02 1 0.03 0.04 9
i 11 11     .25  9000  9.11  1 0.03 0.04 9
i 11 11.25  .25  6500  10.04 1 0.03 0.04 9  // short trill
i 11 11.5   .25  7200  10.02 1 0.03 0.04 9
i 11 11.75  .125 6500  10.04 1 0.03 0.04 9
i 11 11.875 .125 5900  10.06 1 0.03 0.04 9
i 11 12.    .125 8100  9.11  1 0.03 0.04 9
i 11 12.125 .125 5900  10.01 1 0.03 0.04 9
i 11 12.25  .125 6500  9.11  1 0.03 0.04 9
i 11 12.375 .125 5900  9.09  1 0.03 0.04 9
i 11 12.5   .125 7200  9.06  1 0.03 0.04 9
i 11 12.625 .125 5900  9.09  1 0.03 0.04 9
i 11 12.75  .125 6500  9.11  1 0.03 0.04 9
i 11 12.875 .125 5900  10.02 1 0.03 0.04 9
// bar 72
i 11 13     .5   10000 9.09  1 0.03 0.04 9  // short trill
i 11 13.5   .25  7200  9.09  1 0.03 0.04 9
i 11 13.75  .25  6500  9.06  1 0.03 0.04 9
i 11 14     .125 8100  9.09  1 0.03 0.04 9
i 11 14.25  .25  6500  10.04 1 0.03 0.04 9  // short trill
i 11 14.5   .125 7200  10.02 1 0.03 0.04 9
i 11 14.75  .125 6500  10.04 1 0.03 0.04 9
i 11 14.875 .125 5900  10.06 1 0.03 0.04 9
i 11 15     1    9000  9.11  1 0.03 0.04 9
i 11 16     .125 8100  10.06 1 0.03 0.04 9
i 11 16.25  .5   6500  10.09 1 0.03 0.04 9
i 11 16.75  .125 6500  10.06 1 0.03 0.04 9
i 11 16.875 .125 5900  10.04 1 0.03 0.04 9
// bar 73
i 11 17     .25  10000 10.02 1 0.03 0.04 9  // short trill
i 11 17.25  .5   6500  10.02 1 0.03 0.04 9
i 11 17.75  .25  6500  10.06 1 0.03 0.04 9  // short trill
i 11 18     .125 8100  10.04 1 0.03 0.04 9
i 11 18.125 .125 5900  10.06 1 0.03 0.04 9
i 11 18.25  .125 6500  10.02 1 0.03 0.04 9
i 11 18.375 .125 5900  10.04 1 0.03 0.04 9
i 11 18.5   .125 7200  10.06 1 0.03 0.04 9
i 11 18.625 .125 5900  10.09 1 0.03 0.04 9
i 11 18.75  .125 6500  10.06 1 0.03 0.04 9
i 11 18.875 .125 5900  10.04 1 0.03 0.04 9
i 11 19     .25  9000  10.02 1 0.03 0.04 9  // short trill
i 11 19.25  .5   6500  10.02 1 0.03 0.04 9
i 11 19.75  .25  6500  10.06 1 0.03 0.04 9  // short trill
i 11 20     .25  8100  10.04 1 0.03 0.04 9
i 11 20.25  .125 6500  10.06 1 0.03 0.04 9
i 11 20.375 .125 5900  10.09 1 0.03 0.04 9
i 11 20.5   .125 7200  10.06 1 0.03 0.04 9
i 11 20.625 .125 5900  10.04 1 0.03 0.04 9
i 11 20.75  .125 6500  10.02 1 0.03 0.04 9
i 11 20.875 .125 5900  10.01 1 0.03 0.04 9
// bar 74
i 11 21     1    10000 9.11  1 0.03 0.04 9
i 11 22     .375 8100  9.11  1 0.03 0.04 9
i 11 22.375 .125 5900  9.09  1 0.03 0.04 9
i 11 22.5   .25  7200  9.11  1 0.03 0.04 9
i 11 22.75  .25  6500  10.02 1 0.03 0.04 9
i 11 23     .25  9000  10.04 1 0.03 0.04 9
i 11 23.5   1    7200  10.09 1 0.03 0.04 9  // trill
i 11 24.5   .375 7200  10.06 1 0.03 0.04 9  // trill
i 11 24.875 .125 5900  10.04 1 0.03 0.04 9
// bar 75
i 11 25. .5 10000 10.02 1 0.03 0.04 9

// reverb
// p1 p2 p3 p4 p5 p6
// start final percent
//    start dur revtime revtime reverb
i 194 0     27  1.5     1.0     .1

end
</CsScore>
</CsoundSynthesizer>
