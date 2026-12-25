<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-note-panning-modern.csd: A Path for Each Note
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, 1.000, 0)  // sine wave
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // filter cutoff table
Tab3@global:i = ftgen(3, 0, 64, -2, 0, 11, 22, 29, 42, 57, 76, 93, 111, 131, 152, 171, 191, 211, 239, 258, 275, 297, 311)  // instr wt# table
Tab4@global:i = ftgen(4, 0, 5, -9, 1, 0.0, 0)  // zero-amp sine wave
Tab311@global:i = ftgen(311, 0, 16384, -17, 0, 0, 68, 1, 90, 2, 121, 3, 161, 4, 216, 5)  // tuba wavetables
Tab312@global:i = ftgen(312, 0, 64, -2, 313, 314, 315, 13.556, 316, 317, 318, 13.193, 319, 320, 321, 2.961, 322, 323, 324, 2.392, 325, 326, 4, 2.348, 327, 328, 4, 1.266)
Tab313@global:i = ftgen(313, 0, 4097, -9, 2, 2.638, 0, 3, 1.176, 0)
Tab314@global:i = ftgen(314, 0, 4097, -9, 4, 3.122, 0, 5, 1.523, 0, 6, 2.396, 0, 7, 1.547, 0)
Tab316@global:i = ftgen(316, 0, 4097, -9, 2, 3.183, 0, 3, 3.822, 0)
Tab317@global:i = ftgen(317, 0, 4097, -9, 4, 2.992, 0, 5, 2.243, 0, 6, 1.999, 0, 7, 1.053, 0)
Tab318@global:i = ftgen(318, 0, 4097, -9, 8, 0.742, 0, 9, 0.501, 0, 10, 0.377, 0, 11, 0.369, 0, 12, 0.288, 0, 13, 0.288, 0, 14, 0.216, 0, 15, 0.130, 0, 16, 0.105, 0, 17, 0.069, 0, 18, 0.021, 0)
Tab319@global:i = ftgen(319, 0, 4097, -9, 2, 0.685, 0, 3, 0.741, 0)
Tab320@global:i = ftgen(320, 0, 4097, -9, 4, 0.791, 0, 5, 0.395, 0, 6, 0.327, 0, 7, 0.175, 0)
Tab321@global:i = ftgen(321, 0, 4097, -9, 8, 0.105, 0, 9, 0.102, 0, 10, 0.074, 0, 11, 0.063, 0, 12, 0.034, 0)
Tab322@global:i = ftgen(322, 0, 4097, -9, 2, 0.329, 0, 3, 0.939, 0)
Tab323@global:i = ftgen(323, 0, 4097, -9, 4, 0.593, 0, 5, 0.240, 0, 6, 0.100, 0, 7, 0.095, 0)
Tab324@global:i = ftgen(324, 0, 4097, -9, 8, 0.082, 0, 9, 0.028, 0)
Tab325@global:i = ftgen(325, 0, 4097, -9, 2, 1.072, 0, 3, 0.537, 0)
Tab326@global:i = ftgen(326, 0, 4097, -9, 4, 0.351, 0, 5, 0.185, 0, 6, 0.054, 0, 7, 0.024, 0)
Tab327@global:i = ftgen(327, 0, 4097, -9, 2, 0.448, 0, 3, 0.183, 0)
Tab328@global:i = ftgen(328, 0, 4097, -9, 4, 0.087, 0, 5, 0.028, 0)

// pannote.orc (in the noteffct subdirectory on the CD-ROM)

// instr 173 - general wavetable wind instrument with stereo panning on each note
// instr 197 - stereo global reverb

gseed@global:i = 0.5
gwtsin@global:i = 1
grevl@global:a init 0
grevr@global:a init 0
instr 173                                   // general wind instrument with stereo panning
  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz
  // p6 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p7 attack time in seconds, recommended values in range [.03, .1]
  // p8 decay time in seconds, recommended values in range [.04, .2]
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // p11 initial panning position (1 is full left, 0 is full right, and .5 is center)
  // p12 intermediate panning  position (1 is full left, 0 is full right, and .5 is center)
  // p13 ending panning position (1 is full left, 0 is full right, and .5 is center)
  // p14 percent duration of change from initial panning position to intermediate panning position
  // (e.g., .5 means make the first change over half the note's duration)
  // ___________________________________________________________; initial variables
  dur:i = p3                                // duration
  amp:i = p4                                // overall amplitude scaling factor
  ifreq:i = p5                              // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)         // vibrato depth relative to fund. freq
  att:i = p7                                // attack time
  dec:i = p8                                // decay time
  brite:i = tablei:i(p9, 2)                 // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)                // select first wavetable number for this
  // instrument (in table 3)
  left1:i = p11                             // initial position for pan - percent left channel
  left2:i = p12                             // second position for pan - percent left channel
  left3:i = p13                             // ending position for pan - percent left channel
  left1 = (left1 <= 0 ? 0.01 : left1)
  left1 = (left1 >= 1 ? 0.99 : left1)
  left2 = (left2 <= 0 ? 0.01 : left2)
  left2 = (left2 >= 1 ? 0.99 : left2)
  left3 = (left3 <= 0 ? 0.01 : left3)
  left3 = (left3 >= 1 ? 0.99 : left3)
  right1:i = 1 - left1                      // initial position for pan - percent right channel
  right2:i = 1 - left2                      // second position for pan - percent right channel
  right3:i = 1 - left3                      // ending position for pan - percent right channel
  p14 = (p14 <= 0 ? 0.01 : p14)             // keep values between 0 and 1
  p14 = (p14 >= 1 ? 0.99 : p14)
  pan1:i = p14 * dur                        // time for first panning segment
  ipan2:i = dur - pan1                      // time for second panning segment

  sus:i = dur - att - dec - 0.005           // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                           // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)          // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                                // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2)  // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                     // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2)    // time-varying vibrato rate
  vib:k = oscil:k(kvibd, vibrat, 1)
  kfreq:k = ifreq + vib
  // ___________________________________________________________; amplitude envelopes
  mp1:a = linseg:a(0, 0.001, 0, 0.5 * att, 0.5, 0.5 * att, 0.9, 0.5 * sus, 1, 0.5 * sus, 0.9, 0.5 * dec, 0.3, 0.5 * dec, 0, 1, 0)
  mp2:a = mp1 * mp1
  mp3:a = mp2 * mp1
  mp4:a = mp3 * mp1
  // ___________________________________________________________; wavetable lookup
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)                 // lowpass filter for brightness control
  sig = balance(filt, sig)
  // ___________________________________________________________; stereo panning
  panl:a = linseg:a(left1, pan1, left2, ipan2, left3, 1, left3) // amplitude envelope for left channel
  panr:a = linseg:a(right1, pan1, right2, ipan2, right3, 1, right3) // amplitude envelope for right channel
  panl = sqrt(panl)
  panr = sqrt(panr)
  sigl:a = panl * sig                       // signal for left channel
  sigr:a = panr * sig                       // signal for right channel
  grevl = sigl + grevl                      // send signals to global stereo reverb
  grevr = sigr + grevr
  // outs    asigl, asigr                              ; DO NOT OUTPUT signals
endin

instr 197                                   // global stereo reverb instrument
  // parameters
  // p4 reverb time
  // p5 % of reverb relative to source signal
  // p6 gain to control the final amplitude of the signal

  dur:i = p3
  revtime:i = p4                            // set duration of reverb time
  ireverb:i = p5                            // percent for reverberated signal
  igain:i = p6                              // gain for the final signal amplitude
  ireverb = (ireverb > 0.99 ? 0.99 : ireverb) // check limit
  ireverb = (ireverb < 0 ? 0 : ireverb)     // check limit
  acoustic:i = 1 - ireverb                  // percent for acoustic signal
  p3 = p3 + revtime + 0.1                   // lengthen p3 to include reverb time

left:
  cl1:a = comb(grevl, revtime, 0.0297)      // reverberate the left global signal
  cl2:a = comb(grevl, revtime, 0.0371)
  cl3:a = comb(grevl, revtime, 0.0411)
  cl4:a = comb(grevl, revtime, 0.0437)
  combl:a = cl1 + cl2 + cl3 + cl4
  apl:a = alpass(combl, 0.09683, 0.005)
  revl:a = alpass(apl, 03292, 0.0017)
  sigl:a = (acoustic * grevl) + (ireverb * revl) // mix the left signal

right:
  cr1:a = comb(grevr, revtime, 0.0297)      // reverberate the right global signal
  cr2:a = comb(grevr, revtime, 0.0371)
  cr3:a = comb(grevr, revtime, 0.0411)
  cr4:a = comb(grevr, revtime, 0.0437)
  combr:a = cr1 + cr2 + cr3 + cr4
  apr:a = alpass(combr, 0.09683, 0.005)
  revr:a = alpass(apr, 03292, 0.0017)
  sigr:a = (acoustic * grevr) + (ireverb * revr) // mix the right signal

  outs sigl * igain, sigr * igain           // attenuate and output the stereo signal
  grevl = 0                                 // set garevs to 0 to prevent feedback
  grevr = 0
endin
</CsInstruments>
<CsScore>
// pannote.sco (in the noteffct subdirectory on the CD-ROM)
// note-specific stereo panning example (with tuba)
// Berlioz - Symphony Fantastique, ending of last movememnt

f 315 0 4097 -9 8 1.347 0 9 1.330 0 10 0.766 0 11 0.739 0 12 0.451 0 13 0.387 0 14 0.388 0 15 0.393
    0 16 0.298 0 17 0.232 0 18 0.172 0 19 0.152 0 20 0.077 0 21 0.063 0 22 0.097 0 23 0.039 0

t0 414
// P1  p2     p3    p4    p5      p6    p7    p8   p9 10 p11   p12   p13   p14
//     start  dur   amp   Hertz   vibr  att   dec  br in pan1  pan2  pan3  dur1
// bar 516
i 173 1.000 0.800 .305 65.400  0.500 0.040 0.040 9 18 0.053 0.914 0.827 0.602
i 173 2.000 0.800 .204 130.800 0.500 0.040 0.040 9 18 0.631 0.785 0.230 0.511
i 173 3.000 0.800 .241 122.625 0.500 0.040 0.040 9 18 0.567 0.350 0.307 0.239
i 173 4.000 0.800 .262 117.520 0.500 0.040 0.040 9 18 0.929 0.216 0.479 0.703
i 173 5.000 0.800 .223 109.000 0.500 0.040 0.040 9 18 0.699 0.090 0.440 0.626
i 173 6.000 0.800 .259 104.640 0.500 0.040 0.040 9 18 0.032 0.329 0.682 0.664
// bar 517
i 173 7.000 6.000 .342 98.100 0.100 0.040 0.100 9 18 0.615 0.961 0.273 0.575
// bar 518
i 173 13.000 0.800 .348 65.400  0.500 0.040 0.040 9 18 0.038 0.923 0.540 0.243
i 173 14.000 0.800 .247 130.800 0.500 0.040 0.040 9 18 0.837 0.368 0.746 0.669
i 173 15.000 0.800 .284 122.625 0.500 0.040 0.040 9 18 0.505 0.328 0.480 0.724
i 173 16.000 0.800 .305 117.520 0.500 0.040 0.040 9 18 0.678 0.139 0.763 0.659
i 173 17.000 0.800 .266 109.000 0.500 0.040 0.040 9 18 0.707 0.242 0.663 0.459
i 173 18.000 0.800 .302 104.640 0.500 0.040 0.040 9 18 0.332 0.455 0.685 0.216
// bar 519
i 173 19.000 6.000 .385 98.100 0.100 0.040 0.100 9 18 0.136 0.720 0.832 0.751
// bar 520
i 173 25.000 0.850 .391 65.400  0.500 0.040 0.040 9 18 0.681 0.106 0.379 0.419
i 173 26.000 0.800 .29  81.750  0.500 0.040 0.040 9 18 0.381 0.919 0.163 0.419
i 173 27.000 0.800 .327 87.200  0.500 0.040 0.040 9 18 0.639 0.261 0.040 0.344
i 173 28.000 0.800 .348 98.100  0.500 0.040 0.040 9 18 0.941 0.872 0.569 0.172
i 173 29.000 0.800 .308 109.000 0.500 0.040 0.040 9 18 0.364 0.684 0.931 0.223
i 173 30.000 0.800 .345 122.625 0.500 0.040 0.040 9 18 0.927 0.594 0.182 0.411
// bar 521
i 173 31.000 0.800 .427 130.800 0.500 0.040 0.040 9 18 0.401 0.868 0.680 0.238
i 173 32.000 0.800 .327 98.100  0.500 0.040 0.040 9 18 0.940 0.512 0.289 0.421
i 173 33.000 0.800 .363 81.750  0.500 0.040 0.040 9 18 0.970 0.668 0.693 0.052
i 173 34.000 0.850 .385 65.400  0.500 0.040 0.040 9 18 0.940 0.208 0.571 0.379
i 173 35.000 0.800 .345 81.750  0.500 0.040 0.040 9 18 0.821 0.963 0.724 0.062
i 173 36.000 0.800 .381 98.100  0.500 0.040 0.040 9 18 0.187 0.645 0.086 0.151
// bar 522
i 173 37.000 0.800 .464 130.800 0.500 0.040 0.040 9 18 0.329 0.018 0.975 0.608
i 173 38.000 0.800 .363 98.100  0.500 0.040 0.040 9 18 0.964 0.157 0.572 0.566
i 173 39.000 0.800 .391 81.750  0.500 0.040 0.040 9 18 0.377 0.252 0.904 0.517
i 173 40.000 0.850 .421 65.400  0.500 0.040 0.040 9 18 0.764 0.545 0.291 0.335
i 173 41.000 0.800 .381 81.750  0.500 0.040 0.040 9 18 0.214 0.336 0.439 0.054
i 173 42.000 0.800 .418 98.100  0.500 0.040 0.040 9 18 0.544 0.362 0.085 0.517
// bar 523
i 173 43.000 0.800 .5   130.800 0.500 0.040 0.040 9 18 0.325 0.161 0.831 0.412
i 173 44.000 0.800 .4   98.100  0.500 0.040 0.040 9 18 0.806 0.918 0.416 0.788
i 173 45.000 0.800 .436 81.750  0.500 0.040 0.040 9 18 0.936 0.391 0.448 0.052
i 173 46.000 0.850 .458 65.400  0.500 0.040 0.040 9 18 0.900 0.020 0.618 0.530
i 173 47.000 0.800 .418 81.750  0.500 0.040 0.040 9 18 0.272 0.522 0.947 0.489
i 173 48.000 0.800 .455 98.100  0.500 0.040 0.040 9 18 0.068 0.590 0.476 0.334
// bar 524
i 173 49.000 9.000 .537 130.800 0.100 0.040 0.300 9 18 0.926 0.267 0.140 0.422

// stereo reverb
// p1  p2    p3  p4      p5      p6
//    start dur revtime %reverb gain
i 197 0.5   59  1.5     .05     1.0
end
</CsScore>
</CsoundSynthesizer>
