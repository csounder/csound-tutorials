<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-space-modern.csd: Reverb and Stereo Echo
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
Tab29@global:i = ftgen(29, 0, 16384, -17, 0, 0, 355, 1, 503, 2, 888, 3)  // oboe wavetables
Tab30@global:i = ftgen(30, 0, 64, -2, 31, 32, 33, 4.683, 34, 35, 36, 6.794, 37, 38, 39, 3.331, 40, 41, 4, 1.369)
Tab31@global:i = ftgen(31, 0, 4097, -9, 2, 0.929, 0, 3, 0.953, 0)
Tab32@global:i = ftgen(32, 0, 4097, -9, 4, 0.881, 0, 5, 1.443, 0, 6, 0.676, 0, 7, 0.257, 0)
Tab33@global:i = ftgen(33, 0, 4097, -9, 8, 0.198, 0, 9, 0.100, 0, 10, 0.081, 0, 11, 0.113, 0, 12, 0.049, 0, 13, 0.092, 0, 14, 0.071, 0, 15, 0.038, 0)
Tab34@global:i = ftgen(34, 0, 4097, -9, 2, 1.460, 0, 3, 2.713, 0)
Tab35@global:i = ftgen(35, 0, 4097, -9, 4, 1.360, 0, 5, 1.192, 0, 6, 0.615, 0, 7, 0.256, 0)
Tab36@global:i = ftgen(36, 0, 4097, -9, 8, 0.228, 0, 9, 0.320, 0, 10, 0.158, 0, 11, 0.063, 0, 12, 0.039, 0, 13, 0.062, 0, 14, 0.047)
Tab37@global:i = ftgen(37, 0, 4097, -9, 2, 1.386, 0, 3, 1.370, 0)
Tab38@global:i = ftgen(38, 0, 4097, -9, 4, 0.360, 0, 5, 0.116, 0, 6, 0.106, 0, 7, 0.201, 0)
Tab39@global:i = ftgen(39, 0, 4097, -9, 8, 0.037, 0, 9, 0.019, 0)
Tab40@global:i = ftgen(40, 0, 4097, -9, 2, 0.646, 0, 3, 0.034, 0)
Tab41@global:i = ftgen(41, 0, 4097, -9, 4, 0.136, 0, 5, 0.026, 0)

// spatial.orc (in the global subdirectory on the CD-ROM)

// instr 98 - general wavetable wind instrument going to spatialization
// instr 198 - global spatialization (reverb & stereo panning)

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0
instr 98                                    // general wind instrument going to spatialization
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
  grev = grev + sig                         // send signal to global spatialization
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 198                                   // global spatialization instrument
  // parameters
  // p4    initial panning position (1 is full left, 0 is full right, and .5 is center)
  // p5    intermediate panning  position (1 is full left, 0 is full right, and .5 is center)
  // p6    ending panning position (1 is full left, 0 is full right, and .5 is center)
  // p7    percent duration of change from initial panning position to intermediate panning position
  // (e.g., .5 means make the first change over half the note's duration)
  // p8    initial reverb time
  // p9    intermediate reverb time
  // p10   final reverb time
  // p11   % of reverb relative to source signal at start of note
  // p12   % of reverb relative to source signal at middle of note (intermediate position)
  // p13   % of reverb relative to source signal at end of note
  // p14   gain to control the final amplitude of the signal

  dur:i = p3                                // set the duration at p3
  left1:i = p4                              // initial position for pan - percent left channel
  left2:i = p5                              // second position for pan - percent left channel
  left3:i = p6                              // ending position for pan - percent left channel
  left1 = (left1 <= 0 ? 0.01 : left1)
  left1 = (left1 >= 1 ? 0.99 : left1)
  left2 = (left2 <= 0 ? 0.01 : left2)
  left2 = (left2 >= 1 ? 0.99 : left2)
  left3 = (left3 <= 0 ? 0.01 : left3)
  left3 = (left3 >= 1 ? 0.99 : left3)
  right1:i = 1 - left1                      // initial position for pan - percent right channel
  right2:i = 1 - left2                      // second position for pan - percent right channel
  right3:i = 1 - left3                      // ending position for pan - percent right channel
  p7 = (p7 <= 0 ? 0.01 : p7)                // keep values between 0 and 1
  p7 = (p7 >= 1 ? 0.99 : p7)
  pan1:i = p7 * dur                         // time for first panning segment
  ipan2:i = dur - pan1                      // time for second panning segment

  revtime1:i = p8                           // set first duration of reverb time
  revtime2:i = p9                           // set middle duration of reverb time
  revtime3:i = p10                          // set final duration of reverb time
  rev1:i = p11                              // first percent for reverberated signal
  rev2:i = p12                              // middle percent for reverberated signal
  rev3:i = p13                              // last percent for reverberated signal
  attn:i = p14                              // attenuation
  rev1 = (rev1 <= 0 ? 0.01 : rev1)          // keep values between 0 and 1
  rev1 = (rev1 >= 1 ? 0.99 : rev1)
  rev2 = (rev2 <= 0 ? 0.01 : rev2)
  rev2 = (rev2 >= 1 ? 0.99 : rev2)
  rev3 = (rev3 <= 0 ? 0.01 : rev3)
  rev3 = (rev3 >= 1 ? 0.99 : rev3)
  unrev1:i = 1 - rev1
  unrev2:i = 1 - rev2
  unrev3:i = 1 - rev3
  ring:i = (revtime3 > revtime2 ? revtime3 : revtime2)
  ring = (revtime1 > ring ? revtime1 : ring)
  p3 = p3 + ring                            // lengthen p3 by longest reverb time

reverb:
  percent:a = linseg:a(rev1, pan1, rev2, ipan2, rev3, 1, rev3) // percent reverb
  unreverb:a = linseg:a(unrev1, pan1, unrev2, ipan2, unrev3, 1, unrev3) // remaining percent
  revtime:k = linseg:k(revtime1, pan1, revtime2, ipan2, revtime3, 1, revtime3) // reverb time
  ac1:a = comb(grev, revtime, 0.0297)       // reverberate the signal
  ac2:a = comb(grev, revtime, 0.0371)
  ac3:a = comb(grev, revtime, 0.0411)
  ac4:a = comb(grev, revtime, 0.0437)
  acomb:a = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 03292, 0.0017)
  areverb:a = (unreverb * grev) + (percent * rev) // mix first percent of reverberated signal
  areverb = areverb * attn                  // attenuation

leftchannel:
  panl:a = linseg:a(left1, pan1, left2, ipan2, left3, 1, left3) // amplitude envelope for left channel
  panl = sqrt(panl)
  sigl:a = panl * areverb

rightchannel:
  panr:a = linseg:a(right1, pan1, right2, ipan2, right3, 1, right3) // amplitude envelope for right channel
  panr = sqrt(panr)
  sigr:a = panr * areverb

  outs sigl, sigr                           // output reverberated stereo signal
  grev = 0                                  // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// spatial.sco (in the global subdirectory on the CD-ROM)
// Bach's Fugue #2 in C Minor for oboe duet

t 0 80
// P1   p2       p3      p4     p5        p6      p7      p8      p9  p10
//      start    dur     amp    Hertz     vibr    att     dec     br  in#
// bar 1
i 98 1.500 0.300 .527 523.200 0.700 0.045 0.150 9 3
i 98 1.750 0.300 .476 490.500 0.700 0.045 0.150 9 3
i 98 2.000 0.550 .593 523.200 0.700 0.045 0.150 9 3
i 98 2.500 0.550 .527 392.400 0.700 0.045 0.150 9 3
i 98 3.000 0.550 .659 418.560 0.700 0.045 0.150 9 3
i 98 3.500 0.300 .527 523.200 0.700 0.045 0.150 9 3
i 98 3.750 0.300 .476 490.500 0.700 0.045 0.150 9 3
i 98 4.000 0.550 .593 523.200 0.700 0.045 0.150 9 3
i 98 4.500 0.550 .527 588.600 0.700 0.045 0.150 9 3
// bar 2
i 98 5.000 0.550 .732 392.400 0.700 0.045 0.150 9 3
i 98 5.500 0.300 .527 523.200 0.700 0.045 0.150 9 3
i 98 5.750 0.300 .476 490.500 0.700 0.045 0.150 9 3
i 98 6.000 0.550 .593 523.200 0.700 0.045 0.150 9 3
i 98 6.500 0.550 .527 588.600 0.700 0.045 0.150 9 3
i 98 7.000 0.300 .659 348.800 0.700 0.045 0.150 9 3
i 98 7.250 0.300 .476 392.400 0.700 0.045 0.150 9 3
i 98 7.500 1.050 .527 418.560 0.700 0.045 0.150 9 3
i 98 8.500 0.300 .527 392.400 0.700 0.045 0.150 9 3
i 98 8.750 0.300 .476 348.800 0.700 0.045 0.150 9 3
// bar 3 (upper)
i 98 9.500  0.300 .527 784.800 0.700 0.045 0.150 9 3
i 98 9.750  0.300 .476 744.107 0.700 0.045 0.150 9 3
i 98 10.000 0.550 .593 784.800 0.700 0.045 0.150 9 3
i 98 10.500 0.550 .527 523.200 0.700 0.045 0.150 9 3
i 98 11.000 0.550 .659 627.840 0.700 0.045 0.150 9 3
i 98 11.500 0.300 .527 784.800 0.700 0.045 0.150 9 3
i 98 11.750 0.300 .476 744.107 0.700 0.045 0.150 9 3
i 98 12.000 0.550 .593 784.800 0.700 0.045 0.150 9 3
i 98 12.500 0.550 .527 872.000 0.700 0.045 0.150 9 3
// bar 3 (lower)
i 98 9.000  0.300 .732 313.920 0.700 0.045 0.150 9 3
i 98 9.250  0.300 .476 523.200 0.700 0.045 0.150 9 3
i 98 9.500  0.300 .527 490.500 0.700 0.045 0.150 9 3
i 98 9.750  0.300 .476 436.000 0.700 0.045 0.150 9 3
i 98 10.000 0.300 .593 392.400 0.700 0.045 0.150 9 3
i 98 10.250 0.300 .476 348.800 0.700 0.045 0.150 9 3
i 98 10.500 0.300 .527 313.920 0.700 0.045 0.150 9 3
i 98 10.750 0.300 .476 294.300 0.700 0.045 0.150 9 3
i 98 11.000 0.550 .659 261.600 0.700 0.045 0.150 9 3
i 98 11.500 0.550 .527 627.840 0.700 0.045 0.150 9 3
i 98 12.000 0.550 .593 588.600 0.700 0.045 0.150 9 3
i 98 12.500 0.550 .527 523.200 0.700 0.045 0.150 9 3
// bar 4 (upper)
i 98 13.000 0.550 .732 588.600 0.700 0.045 0.150 9 3
i 98 13.500 0.300 .527 784.800 0.700 0.045 0.150 9 3
i 98 13.750 0.300 .476 744.107 0.700 0.045 0.150 9 3
i 98 14.000 0.550 .593 784.800 0.700 0.045 0.150 9 3
i 98 14.500 0.550 .527 872.000 0.700 0.045 0.150 9 3
i 98 15.000 0.300 .659 523.200 0.700 0.045 0.150 9 3
i 98 15.250 0.300 .476 588.600 0.700 0.045 0.150 9 3
i 98 15.500 1.050 .593 627.840 0.700 0.045 0.150 9 3
i 98 16.500 0.300 .527 588.600 0.700 0.045 0.150 9 3
i 98 16.750 0.300 .476 523.200 0.700 0.045 0.150 9 3
// bar 4 (lower)
i 98 13.000 0.550 .732 470.080 0.700 0.045 0.150 9 3
i 98 13.500 0.550 .527 436.000 0.700 0.045 0.150 9 3
i 98 14.000 0.550 .593 470.080 0.700 0.045 0.150 9 3
i 98 14.500 0.550 .527 523.200 0.700 0.045 0.150 9 3
i 98 15.000 0.550 .659 372.053 0.700 0.045 0.150 9 3
i 98 15.500 0.550 .527 392.400 0.700 0.045 0.150 9 3
i 98 16.000 0.550 .593 436.000 0.700 0.045 0.150 9 3
i 98 16.500 0.550 .527 372.053 0.700 0.045 0.150 9 3
// bar 5 (upper)
i 98 17.000 0.550 .732 470.080 0.700 0.045 0.150 9 3
i 98 17.500 0.300 .527 627.840 0.700 0.045 0.150 9 3
i 98 17.750 0.300 .476 588.600 0.700 0.045 0.150 9 3
i 98 18.000 0.550 .593 627.840 0.700 0.045 0.150 9 3
i 98 18.500 0.550 .527 392.400 0.700 0.045 0.150 9 3
i 98 19.000 0.550 .659 418.560 0.700 0.045 0.150 9 3
i 98 19.500 0.300 .527 697.600 0.700 0.045 0.150 9 3
i 98 19.750 0.300 .476 627.840 0.700 0.045 0.150 9 3
i 98 20.000 0.550 .593 697.600 0.700 0.045 0.150 9 3
i 98 20.500 0.550 .527 436.000 0.700 0.045 0.150 9 3
// bar 5 (lower)
i 98 17.000 1.050 .732 392.400 0.700 0.045 0.150 9 3
i 98 18.250 0.300 .476 261.600 0.700 0.045 0.150 9 3
i 98 18.500 0.300 .527 294.300 0.700 0.045 0.150 9 3
i 98 18.750 0.300 .476 313.920 0.700 0.045 0.150 9 3
i 98 19.000 0.300 .659 348.800 0.700 0.045 0.150 9 3
i 98 19.250 0.300 .476 392.400 0.700 0.045 0.150 9 3
i 98 19.500 0.800 .527 418.560 0.700 0.045 0.150 9 3
i 98 20.250 0.300 .476 294.300 0.700 0.045 0.150 9 3
i 98 20.500 0.300 .527 313.920 0.700 0.045 0.150 9 3
i 98 20.750 0.300 .476 348.800 0.700 0.045 0.150 9 3
// bar 6 (upper)
i 98 21.000 0.550 .732 470.080 0.700 0.045 0.150 9 3
i 98 21.500 0.300 .527 784.800 0.700 0.045 0.150 9 3
i 98 21.750 0.300 .476 697.600 0.700 0.045 0.150 9 3
i 98 22.000 0.550 .593 784.800 0.700 0.045 0.150 9 3
i 98 22.500 0.550 .527 490.500 0.700 0.045 0.150 9 3
i 98 23.000 0.550 .659 523.200 0.700 0.045 0.150 9 3
i 98 23.500 0.300 .527 588.600 0.700 0.045 0.150 9 3
i 98 23.750 0.300 .476 627.840 0.700 0.045 0.150 9 3
i 98 24.000 2.050 .593 697.600 0.700 0.045 0.150 9 3
// bar 6 (lower)
i 98 21.000 0.300 .732 392.400 0.700 0.045 0.150 9 3
i 98 21.250 0.300 .476 436.000 0.700 0.045 0.150 9 3
i 98 21.500 0.800 .527 470.080 0.700 0.045 0.150 9 3
i 98 22.250 0.300 .476 313.920 0.700 0.045 0.150 9 3
i 98 22.500 0.300 .527 348.800 0.700 0.045 0.150 9 3
i 98 22.750 0.300 .476 392.400 0.700 0.045 0.150 9 3
i 98 23.000 0.300 .659 418.560 0.700 0.045 0.150 9 3
i 98 23.250 0.300 .476 392.400 0.700 0.045 0.150 9 3
i 98 23.500 0.300 .527 348.800 0.700 0.045 0.150 9 3
i 98 23.750 0.300 .476 313.920 0.700 0.045 0.150 9 3
i 98 24.000 0.550 .593 294.300 0.700 0.045 0.150 9 3
i 98 24.500 0.300 .527 523.200 0.700 0.045 0.150 9 3
i 98 24.750 0.300 .476 490.500 0.700 0.045 0.150 9 3
// bar 7 (lower)
i 98 25.000 1.050 .732 523.200 0.700 0.045 0.150 9 3

// spatial (stereo and reverb)
// P1   p2    p3    p4   p5   p6   p7   p8       p9       p10      p11   p12   p13   p14
//    start dur  pan1 pan2 pan3 dur1 revtime1 revtime2 revtime3 %rev1 %rev2 %rev3 gain
i 198 1.5   24.6 1    0    1    .5   .05      1.5      .5       .01   .5    .01   .5
end
</CsScore>
</CsoundSynthesizer>
