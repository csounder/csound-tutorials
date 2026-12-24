<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-strum-modern.csd: Strummed Chords
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, -1)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 16, 1, 368, .6, 512, .4, 128, 0)
Tab4@global:i = ftgen(4, 0, 16, -2, 1.000, 1.067, 1.121, 1.196, 1.273, 1.344, 1.422, 1.496, 1.600, 1.703, 1.798, 1.903, 2.000)  // WERKMEISTER III
Tab5@global:i = ftgen(5, 0, 16, -2, 1.000, 1.059, 1.122, 1.189, 1.260, 1.335, 1.414, 1.498, 1.587, 1.682, 1.782, 1.888, 2.000)  // EQUAL
Tab6@global:i = ftgen(6, 0, 16, -2, 1.000, 2.000, 3.000, 4.000, 1.260, 1.335, 1.414, 1.498, 1.587, 1.682, 1.782, 1.888, 2.000)  // EQUAL
Tab10@global:i = ftgen(10, 0, 4, -2, 0, 4, 7, 12)  // MAJOR
Tab11@global:i = ftgen(11, 0, 4, -2, 0, 3, 7, 12)  // MINOR
Tab12@global:i = ftgen(12, 0, 4, -2, 0, 5, 7, 12)  // SUS4
Tab13@global:i = ftgen(13, 0, 4, -2, 0, 2, 7, 12)  // SUS2
Tab14@global:i = ftgen(14, 0, 4, -2, 0, 4, 7, 10)  // 7TH
Tab15@global:i = ftgen(15, 0, 4, -2, 0, 3, 7, 10)  // MINOR7TH
Tab16@global:i = ftgen(16, 0, 4, -2, 0, 3, 7, 11)  // MIN/MAJ7TH
Tab17@global:i = ftgen(17, 0, 4, -2, 0, 4, 7, 11)  // MAJ7TH
Tab18@global:i = ftgen(18, 0, 4, -2, 0, 4, 7, 9)  // MAJOR6TH
Tab19@global:i = ftgen(19, 0, 4, -2, 0, 3, 7, 9)  // MINOR6TH
Tab20@global:i = ftgen(20, 0, 4, -2, 0, 4, 10, 14)  // 9TH
Tab21@global:i = ftgen(21, 0, 4, -2, 0, 4, 10, 17)  // 11TH
Tab22@global:i = ftgen(22, 0, 4, -2, 0, 4, 10, 21)  // 13TH
Tab23@global:i = ftgen(23, 0, 4, -2, 0, 3, 6, 12)

// orchestra
// this instrument is designed for strumming chords.
// coded by hans mikelson 11/15/97

// strummer instrument
instr 1

  dur:i = p3                            // duration
  amp:i = p4                            // amplitude
  root:i = p5                           // root of the chord
  chord:i = p6                          // the type of chord
  wave:i = p7                           // wave form
  reps:i = p8                           // number of strums
  env:i = p9                            // envelope shape
  phase:i = 1 - p10                     // time between individual picks
  temper:i = p11                        // temperament
  carr:i = 1                            // carrier
  modu:i = 3                            // modulator

  // first note of the chord
  amp1:k = oscil:k(1, reps / dur, env)  // used for envelope
  chd1:i = table:i(0, chord)            // read the chord table
  fqc1:i = cps2pch(root + chd1 / 100, 12) // compute the frequency
  // Amp    Fqc    Car    Mod    Index    Wave
  sig1:a = foscil(amp1, fqc1, carr, modu, amp1 * 4, wave) // use a simple FM tone

  // second note of the chord
  amp2:k = oscil:k(1, reps / dur, env, phase)
  chd2:i = table:i(1, chord)
  fqc2:i = cps2pch(root + chd2 / 100, 12)
  sig2:a = foscil(amp2, fqc2, carr, modu, amp2 * 4, wave)

  // third note of the chord
  amp3:k = oscil:k(1, reps / dur, env, frac(phase * 2))
  chd3:i = table:i(2, chord)
  fqc3:i = cps2pch(root + chd3 / 100, 12)
  sig3:a = foscil(amp3, fqc3, carr, modu, amp3 * 4, wave)

  // fourth note of the chord
  amp4:k = oscil:k(1, reps / dur, env, frac(phase * 3))
  chd4:i = table:i(3, chord)
  fqc4:i = cps2pch(root + chd4 / 100, 12)
  sig4:a = foscil(amp4, fqc4, carr, modu, amp4 * 4, wave)

  // sum and output the happy result
  aout:a = sig1 + sig2 + sig3 + sig4
  outs aout * amp, aout * amp

endin

// equal temperament test
instr 2

  dur:i = p3
  amp:i = p4
  pch:i = p5
  wave:i = p6
  env:i = p7
  temper:i = p8
  carr:i = 1
  modu:i = 3

  amp1:k = oscil:k(1, 1 / dur, env)
  fqc1:i = cps2pch(pch, -4)

  // Amp    Fqc    Car    Mod    Index    Wave
  sig1:a = foscil(amp1, fqc1, carr, modu, amp1 * 4, wave)

  aout:a = sig1
  outs aout * amp, aout * amp

endin
</CsInstruments>
<CsScore>
// Temperaments i cant figure out how to get the temperaments to work.

// CHORDS

// 6/9:            0  4  7  9 14
// MIN9TH:         0  3  7 10 14
// MIN11TH:        0  3  7 10 17
// MIN13TH:        0  3  7 10 21
// MAJ9TH:         0  4  7 11 14
// MAJ11TH:        0  4  7 11 17
// MAJ13TH:        0  4  7 11 21
// ADD2:           0  2  4  7

//    sta  dur  amp   root  chord  wave  repeat  env  phase  temperament
i 1 0 1.6 .244 7.02 10 1 2 3 .20 4
i 1 + 1.6 .    7.04 11 . 2 . .   .
i 1 . 0.8 .    6.09 10 . 1 . .   .
i 1 . 1.6 .    7.07 10 . 2 . .10 .
i 1 . 1.6 .    7.02 10 . 1 . .20 .
i 1 . 0.8 .    7.02 10 . 1 . .05 .
i 1 . 0.8 .    7.02 11 . 1 . .05 .
i 1 . 0.8 .    7.02 12 . 1 . .00 .
i 1 . 0.8 .    7.02 13 . 1 . .00 .
i 1 . 0.8 .    7.02 23 . 1 . .05 .
i 1 . 1.6 .    7.02 10 . 1 . .10 .

//    sta  dur  amp   pitch  wave  env  temperament
// i2  0    .2   8000  7.00   1     3    4
// i2 + . . 7.01 . . .
// i2 . . . 7.02 . . .
// i2 . . . 7.03 . . .
// i2 . . . 7.04 . . .
// i2 . . . 7.05 . . .
// i2 . . . 7.06 . . .
// i2 . . . 7.07 . . .
// i2 . . . 7.08 . . .
// i2 . . . 7.09 . . .
// i2 . . . 7.10 . . .
// i2 . . . 7.11 . . .
// i2 . . . 7.12 . . .
</CsScore>
</CsoundSynthesizer>
