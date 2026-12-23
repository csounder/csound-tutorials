<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 801-modern.csd: A French Horn
// Andrew Horner and Lydia Ayers. From The Csound Book, chapter 8. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Fundamental@global:i  = ftgen(1, 0, 4097, -9, 1, 1.0, 0)  // group 1 for every range: harmonic 1
Brightness@global:i   = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // filter cutoffs for p9
Ranges@global:i       = ftgen(3, 0, 64, -2, 11, 12, 13, 52.476, 14, 15, 16, 18.006, 17, 18, 19, 11.274, 20, 21, 22, 6.955, 23, 24, 25, 2.260, 26, 27, 10, 1.171, 28, 29, 10, 1.106, 30, 10, 10, 1.019)  // for each range: tables for groups 2, 3 and 4, and the normalizer
RangeOf@global:i      = ftgen(4, 0, 2048, -17, 0, 0, 85, 1, 114, 2, 153, 3, 204, 4, 272, 5, 364, 6, 486, 7)  // which range a frequency is in
Silence@global:i      = ftgen(10, 0, 5, -9, 1, 0.0, 0)  // an empty group
Range0Group2@global:i = ftgen(11, 0, 4097, -9, 2, 6.236, 0, 3, 12.827, 0)  // below 85 Hz, group 2
Range0Group3@global:i = ftgen(12, 0, 4097, -9, 4, 21.591, 0, 5, 11.401, 0, 6, 3.570, 0, 7, 2.833, 0)  // below 85 Hz, group 3
Range0Group4@global:i = ftgen(13, 0, 4097, -9, 8, 3.070, 0, 9, 1.053, 0, 10, 0.773, 0, 11, 1.349, 0, 12, 0.819, 0, 13, 0.369, 0, 14, 0.362, 0, 15, 0.165, 0, 16, 0.124, 0, 18, 0.026, 0, 19, 0.042, 0)  // below 85 Hz, group 4
Range1Group2@global:i = ftgen(14, 0, 4097, -9, 2, 3.236, 0, 3, 6.827, 0)  // 85 to 114 Hz, group 2
Range1Group3@global:i = ftgen(15, 0, 4097, -9, 4, 5.591, 0, 5, 2.401, 0, 6, 1.870, 0, 7, 0.733, 0)  // 85 to 114 Hz, group 3
Range1Group4@global:i = ftgen(16, 0, 4097, -9, 8, 0.970, 0, 9, 0.553, 0, 10, 0.373, 0, 11, 0.549, 0, 12, 0.319, 0, 13, 0.119, 0, 14, 0.092, 0, 15, 0.045, 0, 16, 0.034, 0)  // 85 to 114 Hz, group 4
Range2Group2@global:i = ftgen(17, 0, 4097, -9, 2, 5.019, 0, 3, 4.281, 0)  // 114 to 153 Hz, group 2
Range2Group3@global:i = ftgen(18, 0, 4097, -9, 4, 2.091, 0, 5, 1.001, 0, 6, 0.670, 0, 7, 0.233, 0)  // 114 to 153 Hz, group 3
Range2Group4@global:i = ftgen(19, 0, 4097, -9, 8, 0.200, 0, 9, 0.103, 0, 10, 0.073, 0, 11, 0.089, 0, 12, 0.059, 0, 13, 0.029, 0)  // 114 to 153 Hz, group 4
Range3Group2@global:i = ftgen(20, 0, 4097, -9, 2, 4.712, 0, 3, 1.847, 0)  // 153 to 204 Hz, group 2
Range3Group3@global:i = ftgen(21, 0, 4097, -9, 4, 0.591, 0, 5, 0.401, 0, 6, 0.270, 0, 7, 0.113, 0)  // 153 to 204 Hz, group 3
Range3Group4@global:i = ftgen(22, 0, 4097, -9, 8, 0.060, 0, 9, 0.053, 0, 10, 0.023, 0)  // 153 to 204 Hz, group 4
Range4Group2@global:i = ftgen(23, 0, 4097, -9, 2, 1.512, 0, 3, 0.247, 0)  // 204 to 272 Hz, group 2
Range4Group3@global:i = ftgen(24, 0, 4097, -9, 4, 0.121, 0, 5, 0.101, 0, 6, 0.030, 0, 7, 0.053, 0)  // 204 to 272 Hz, group 3
Range4Group4@global:i = ftgen(25, 0, 4097, -9, 8, 0.030, 0)  // 204 to 272 Hz, group 4
Range5Group2@global:i = ftgen(26, 0, 4097, -9, 2, 0.412, 0, 3, 0.087, 0)  // 272 to 364 Hz, group 2
Range5Group3@global:i = ftgen(27, 0, 4097, -9, 4, 0.071, 0, 5, 0.021, 0)  // 272 to 364 Hz, group 3
Range6Group2@global:i = ftgen(28, 0, 4097, -9, 2, 0.309, 0, 3, 0.067, 0)  // 364 to 486 Hz, group 2
Range6Group3@global:i = ftgen(29, 0, 4097, -9, 4, 0.031, 0)  // 364 to 486 Hz, group 3
Range7Group2@global:i = ftgen(30, 0, 4097, -9, 2, 0.161, 0, 3, 0.047, 0)  // above 486 Hz, group 2

Seed@global:i = 0.5
Reverb@global:a = init(0)

instr 801                                    // wavetable French horn
  amp:i = p4
  freq:i = p5
  vibDepth:i = p6 * freq / 100                 // p6 is a percentage of the frequency
  attack:i = p7
  decay:i = p8
  cutoff:i = tablei:i(p9, Brightness)
  sustain:i = p3 - attack - decay - 0.005

  // vibrato that deepens and speeds up, a little different for every note
  rate1:i = 2.5 + Seed
  Seed = frac(Seed * 105.947)
  rate2:i = 4.5 + Seed
  Seed = frac(Seed * 105.947)
  depth:k = linseg(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7) * vibDepth
  pitch:k = freq + oscil:k(depth, linseg:k(rate1, p3, rate2), Fundamental)

  // one envelope, and its powers for the higher groups
  env1:a = linseg(0, 0.001, 0, 0.5 * attack, 0.5, 0.5 * attack, 0.9, 0.5 * sustain, 1, 0.5 * sustain, 0.9, 0.5 * decay, 0.3, 0.5 * decay, 0, 1, 0)
  env2:a = env1 * env1
  env3:a = env2 * env1
  env4:a = env3 * env1

  // the tables and the normalizer for this range
  row:i = table:i(freq, RangeOf) * 4
  norm:i = table:i(row + 3, Ranges)
  phase:i = Seed                               // the same phase for all four
  Seed = frac(Seed * 105.947)

  group1:a = oscil(env1, pitch, Fundamental, phase)
  group2:a = oscil(env2, pitch, table:i(row, Ranges), phase)
  group3:a = oscil(env3, pitch, table:i(row + 1, Ranges), phase)
  group4:a = oscil(env4, pitch, table:i(row + 2, Ranges), phase)
  sig:a = (group1 + group2 + group3 + group4) * amp / norm
  sig = balance(tone(sig, cutoff), sig)      // darker for softer notes
  Reverb += sig
  outall(sig)
endin

instr 899                                    // simple reverb
  outall(0.1 * reverb(Reverb, 1.2))
  clear(Reverb)
endin
</CsInstruments>
<CsScore>
t 0 324
//ins  strt  dur  amp    frq    vib  att  dec  brt
i 801  1     0.7  0.495  261.6  .5   .04  .04  9              // C4
i 801  2     0.7  0.54   348.8  .5   .04  .04  9              // F4
i 801  3     0.7  0.516  392.4  .5   .04  .04  9              // G4
i 801  4     3.1  0.495  418.5  .5   .04  .04  9              // G#4
i 801  7     .65  0.54   436.0  .5   .04  .04  9              // A4
i 801  8     0.7  0.48   261.6  .5   .04  .04  9              // C4
i 801  9     0.7  0.516  348.8  .5   .04  .04  9              // F4
i 801  10    .7   0.54   392.4  .5   .04  .04  9              // G4
i 801  11    3.1  0.525  418.5  .5   .04  .04  9              // G#4
i 801  14    .65  0.57   436.0  .5   .04  .04  9              // A4
i 801  15    0.7  0.465  261.6  .5   .04  .04  9              // C4
i 801  16    0.7  0.495  348.8  .5   .04  .04  9              // F4
i 801  17    0.7  0.525  392.4  .5   .04  .04  9              // G4
i 801  18    1.7  0.6    418.5  .5   .06  .1   9              // G#4
i 801  20    1.7  0.6    436.0  .5   .06  .1   9              // A4
i 801  22    0.7  0.495  470.9  .5   .04  .04  9              // A#4
i 801  23    0.7  0.525  490.5  .5   .04  .04  9              // B4
i 801  24    0.7  0.6    588.6  .5   .04  .04  9              // D5
i 801  25    0.7  0.495  523.2  .5   .04  .04  9              // C5
i 801  26    0.7  0.525  436.0  .5   .04  .04  9              // A4
i 801  27    0.7  0.54   348.8  .5   .04  .04  9              // F4
i 801  28    0.7  0.495  261.6  .5   .04  .04  9              // C4
i 801  29    0.7  0.525  218.0  .5   .04  .04  9              // A3
i 801  30    3.0  0.6    174.4  0    .06  .25  9              // F3
i 801  33    3.0  0.45   130.8  0    .04  .25  9              // C3
i 801  36    3.1  0.36   87.2   0    .04  .25  9              // F2
//ins  strt  dur
i 899  0     46
</CsScore>
</CsoundSynthesizer>
