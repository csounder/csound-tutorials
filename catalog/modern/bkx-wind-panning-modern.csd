<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-panning-modern.csd: Four Ways to Pan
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
Tab76@global:i = ftgen(76, 0, 16384, -17, 0, 0, 70, 1, 99, 2, 140, 3, 198, 4)  // bassclar wavetables
Tab77@global:i = ftgen(77, 0, 64, -2, 78, 79, 80, 5.293, 81, 82, 83, 3.726, 84, 85, 86, 4.229, 87, 88, 89, 1.620, 90, 91, 92, 1.347)
Tab78@global:i = ftgen(78, 0, 4097, -9, 3, 1.148, 0)
Tab79@global:i = ftgen(79, 0, 4097, -9, 4, 0.027, 0, 5, 1.620, 0, 6, 0.023, 0, 7, 0.545, 0)
Tab81@global:i = ftgen(81, 0, 4097, -9, 2, 0.024, 0, 3, 0.985, 0)
Tab82@global:i = ftgen(82, 0, 4097, -9, 4, 0.039, 0, 5, 0.740, 0, 7, 0.178, 0)
Tab84@global:i = ftgen(84, 0, 4097, -9, 3, 0.492, 0)
Tab85@global:i = ftgen(85, 0, 4097, -9, 5, 0.730, 0, 6, 0.061, 0, 7, 0.678, 0)
Tab87@global:i = ftgen(87, 0, 4097, -9, 3, 0.084, 0)
Tab88@global:i = ftgen(88, 0, 4097, -9, 4, 0.025, 0, 5, 0.359, 0, 6, 0.072, 0, 7, 0.440, 0)
Tab89@global:i = ftgen(89, 0, 4097, -9, 9, 0.271, 0, 10, 0.087, 0, 11, 0.095, 0, 12, 0.079, 0, 13, 0.061, 0, 14, 0.093, 0, 15, 0.058, 0, 16, 0.045, 0, 18, 0.026, 0, 19, 0.027, 0, 22, 0.023, 0)
Tab90@global:i = ftgen(90, 0, 4097, -9, 2, 0.040, 0, 3, 0.354, 0)
Tab91@global:i = ftgen(91, 0, 4097, -9, 5, 0.178, 0, 6, 0.058, 0, 7, 0.294, 0)
Tab92@global:i = ftgen(92, 0, 4097, -9, 8, 0.081, 0, 9, 0.073, 0, 10, 0.230, 0, 11, 0.048, 0, 12, 0.052, 0, 13, 0.067, 0, 16, 0.028, 0)

// panning.orc (in the global subdirectory on the CD-ROM)

// instr 96 - general wavetable wind instrument going to stereo panning
// instr 196 - global stereo panning

gseed@global:i = 0.5
gwtsin@global:i = 1
gstereo@global:a init 0
instr 96                             // general wind instrument going to stereo panning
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
  dur:i = p3                         // duration
  amp:i = p4                         // overall amplitude scaling factor
  ifreq:i = p5                       // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)  // vibrato depth relative to fund. freq
  att:i = p7                         // attack time
  dec:i = p8                         // decay time
  brite:i = tablei:i(p9, 2)          // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)         // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005    // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                    // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)   // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                         // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd              // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2) // time-varying vibrato rate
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
  filt:a = tone(sig, brite)          // lowpass filter for brightness control
  sig = balance(filt, sig)
  gstereo = gstereo + sig            // send signal to global stereo panning
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 196                            // global stereo panning
  // parameters
  // p4    initial panning position (1 is full left, 0 is full right, and .5 is center)
  // p5    intermediate panning  position (1 is full left, 0 is full right, and .5 is center)
  // p6    ending panning position (1 is full left, 0 is full right, and .5 is center)
  // p7    percent duration of change from initial panning position to intermediate panning position
  // (e.g., .5 means make the first change over half the note's duration)

  dur:i = p3                         // set the duration at p3
  left1:i = p4                       // initial position for pan - percent left channel
  left2:i = p5                       // second position for pan - percent left channel
  left3:i = p6                       // ending position for pan - percent left channel
  left1 = (left1 <= 0 ? 0.01 : left1)
  left1 = (left1 >= 1 ? 0.99 : left1)
  left2 = (left2 <= 0 ? 0.01 : left2)
  left2 = (left2 >= 1 ? 0.99 : left2)
  left3 = (left3 <= 0 ? 0.01 : left3)
  left3 = (left3 >= 1 ? 0.99 : left3)
  right1:i = 1 - left1               // initial position for pan - percent right channel
  right2:i = 1 - left2               // second position for pan - percent right channel
  right3:i = 1 - left3               // ending position for pan - percent right channel
  p7 = (p7 <= 0 ? 0.01 : p7)         // keep values between 0 and 1
  p7 = (p7 >= 1 ? 0.99 : p7)
  pan1:i = p7 * dur                  // time for first panning segment
  ipan2:i = dur - pan1               // time for second panning segment

  panl:a = linseg:a(left1, pan1, left2, ipan2, left3, 1, left3) // amplitude envelope for left channel
  panr:a = linseg:a(right1, pan1, right2, ipan2, right3, 1, right3) // amplitude envelope for right channel
  panl = sqrt(panl)
  panr = sqrt(panr)
  sigl:a = panl * gstereo            // signal for left channel
  sigr:a = panr * gstereo            // signal for right channel
  outs sigl, sigr                    // output stereo signal
  gstereo = 0                        // set gastereo to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// panning.sco (in the global subdirectory on the CD-ROM)
// example shows bass clarinet with stereo panning by instrument 196

f 80 0 4097 -9 8 0.056 0 9 1.113 0 10 0.033 0 11 0.866 0 12 0.038 0 13 0.324 0 14 0.086 0 15 0.219 0
    16 0.127 0 17 0.057 0 18 0.026 0 19 0.029 0 20 0.081 0 21 0.133 0 22 0.123 0 23 0.157 0 24 0.232
    0 25 0.077 0 26 0.064 0 27 0.241 0 28 0.187 0 29 0.244 0 30 0.202 0 31 0.116 0 32 0.023 0 34
    0.081 0 35 0.157 0 36 0.106 0 37 0.158 0 38 0.036 0 39 0.095 0 41 0.117 0 43 0.048 0 44 0.025 0
f 83 0 4097 -9 9 0.093 0 10 0.050 0 11 0.285 0 12 0.083 0 13 0.317 0 14 0.137 0 15 0.400 0 16 0.047
    0 17 0.476 0 18 0.128 0 19 0.370 0 20 0.054 0 21 0.093 0 22 0.083 0 23 0.110 0 24 0.030 0 25
    0.061 0 26 0.056 0 27 0.113 0 28 0.225 0 29 0.050 0 30 0.091 0 31 0.022 0 32 0.034 0 34 0.055 0
    35 0.039 0
f 86 0 4097 -9 8 0.217 0 9 1.125 0 10 0.131 0 11 0.383 0 12 0.092 0 13 0.314 0 14 0.104 0 15 0.139 0
    16 0.135 0 17 0.218 0 18 0.044 0 19 0.135 0 20 0.283 0 21 0.046 0 22 0.150 0 24 0.059 0 25 0.029
    0 26 0.047 0 29 0.029 0 30 0.044 0 31 0.050 0 32 0.041 0

t0 120
// P1   p2      p3   p4      p5       p6      p7      p8      p9  p10
//   start  dur amp  Hertz  vibr  attk  dec   br inst
i 96 1.000  5   .244 139.52 1.000 0.230 0.100 5  6  // group stereo panning
i 96 5.000  10  .305 69.76  1.000 0.230 0.100 5  6
i 96 7.000  5   .305 104.14 1.000 0.230 0.100 5  6
i 96 9.000  6   .305 87.2   1.000 0.230 0.100 5  6
i 96 13.000 3   .305 122.08 1.000 0.130 0.100 5  6

// [no break needed between notes - the 16 second duration of i196 ends before the last note begins]

i 96 16.000 2 .305 69.76 1.000 0.130 0.100 5 6  // single note stereo panning

// stereo panning
// p1    p2    p3   p4   p5   p6   p7
//    start dur pan1 pan2 pan3 dur1
i 196 1     15  1    0    1    .5  // stereo panning for first group of notes
i 196 16    2   0    1    0    .5  // stereo panning for last note
end
</CsScore>
</CsoundSynthesizer>
