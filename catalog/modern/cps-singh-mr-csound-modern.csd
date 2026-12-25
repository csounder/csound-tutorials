<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-singh-mr-csound-modern.csd: Mr. Csound
// Nikhil Singh. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)
Tab4@global:i = ftgen(4, 0, 0, 1, "sing.aif", 0, 4, 0)

// sr    =   44100
// kr    =    4410
// ksmps  =     10

ga1@global:a init 0                  // global reverb variable intialization

// based on etude1.csd

instr 101
  res:a = linen:a(0.5, 0.2, 0.2, 0.5)
  cps:i = cpsmidinn(p4)
  a1:a = oscil:a(res, cps, 1)
  outall a1 * 0.73
  ga1 = ga1 + a1                     // adding a1 to global reverb
endin

instr 102
  res:a = linen:a(0.5, 0.2, 0.2, 0.5)
  cps:i = cpsmidinn(p4)
  a1:a = foscil(res, cps, 1, 2, 3, 1) // simple 2 operator fm opcode
  outall a1 * 0.73
  ga1 = ga1 + a1                     // adding a1 to global reverb
endin

instr 103
  res:a = linen:a(0.5, 0.2, 0.2, 0.5)
  cps:i = cpsmidinn(p4)
  a1:a = buzz(res, cps, 10, 1)       // variable pulse train
  outall a1 * 0.73
  ga1 = ga1 + a1                     // adding a1 to global reverb
endin

instr 104
  cps:i = cpsmidinn(p4)
  a1:a = pluck(0.3, cps, 440, 2, 1)  // karplus-strong plucked string
  fil:a = moogladder(a1, 1900, 0.1)
  outall fil * 0.73
  ga1 = ga1 + fil                    // adding afil to global reverb
endin

instr 105
  res:a = linen:a(1, 0.1, 0.2, 4)
  cps:i = cpsmidinn(p4)
  a1:a loscil res, cps, 4, 440    // sample-based looping oscillator
  outall a1 * 0.73
  ga1 = ga1 + a1                     // adding a1 to global reverb
endin

// voice 2, for harmonies
instr 106
  res:a = linen:a(0.5, 0.1, 0.2, 4)
  cps:i = cpsmidinn(p4)
  a1:a loscil res, cps, 4, 440    // sample-based looping oscillator
  fil:a = clfilt(a1, 400, 1, 4)      // high pass filter for harmonies
  outall fil * 0.73
  // ga1 = ga1 + a1 ;adding a1 to global reverb
endin

// global reverb instrument
instr 199
  res:a = clfilt(ga1, 700, 1, 4)
  rev:a, rev2:a reverbsc res, res, 0.7, 1000
  outs rev * 0.73, rev2 * 0.73

  ga1 = 0
endin
</CsInstruments>
<CsScore>
// Function 1 uses the GEN10 subroutine to compute a sine wave
// Function 2 uses the GEN10 subroutine to compute the first sixteen partials of a sawtooth wave
// Function 3 uses the GEN20 subroutine to compute a Hanning window for use as a grain envelope
// Function 4 uses the GEN01 subroutine to read in an AIF audio file

// inst start dur  note

//intro sequence 1   (sine)
i 101   0        0.3 69
i 101   +        0.3 73
i 101   +        0.3 76
i 101   +        0.3 80
i 101   +        0.3 78
i 101   +        0.3 76
i 101   +        0.3 73
i 101   +        0.3 69
i 101   +        0.3 71
i 101   +        0.3 74
i 101   +        0.3 78
i 101   +        0.3 81
i 101   +        0.6 80
i 101   +        0.6 68

//intro sequence 2   (saw)
i 102   4.8      0.3 57
i 102   +        0.3 61
i 102   +        0.3 64
i 102   +        0.3 68
i 102   +        0.3 66
i 102   +        0.3 64
i 102   +        0.3 61
i 102   +        0.3 57
i 102   +        0.3 59
i 102   +        0.3 62
i 102   +        0.3 66
i 102   +        0.3 69
i 102   +        0.6 71
i 102   +        0.6 56

// melody (voice)
i 105 9.0 0.3 76
i 105 +   0.3 78
i 105 +   0.6 80
i 105 +   1.8 78
i 105 +   0.3 80
i 105 +   0.3 80
i 105 +   0.3 78
i 105 +   2.1 80
i 105 +   0.3 81
i 105 +   0.3 81
i 105 +   0.3 80
i 105 +   0.6 81
i 105 +   0.6 80
i 105 +   0.3 74
i 105 +   0.3 74
i 105 +   0.3 73
i 105 +   2.1 74
i 105 +   0.3 80
i 105 +   0.3 80
i 105 +   0.3 78
i 105 +   0.6 80
i 105 +   0.6 78
i 105 +   0.3 73
i 105 +   0.3 73
i 105 +   0.3 71
i 105 +   0.9 73
i 105 +   0.3 81
i 105 +   0.3 83
i 105 +   0.6 85
i 105 +   0.6 85
i 105 +   0.3 85
i 105 +   0.3 81
i 105 +   0.6 83
i 105 +   1.2 81

//    harmony 1   (voice2)
i 106 9.6     0.6 73
i 106 +       1.8 73
i 106 +       0.3 72
i 106 +       0.3 72
i 106 +       0.3 72
i 106 +       2.1 72
i 106 +       0.3 73
i 106 +       0.3 73
i 106 +       0.3 71
i 106 +       0.6 73
i 106 +       0.6 71
i 106 +       0.3 70
i 106 +       0.3 70
i 106 +       0.3 70
i 106 +       2.1 70
i 106 +       0.3 75
i 106 +       0.3 75
i 106 +       0.3 75
i 106 +       0.6 75
i 106 +       0.6 75
i 106 +       0.3 68
i 106 +       0.3 68
i 106 +       0.3 68
i 106 +       0.9 68
i 106 +       0.3 74
i 106 +       0.3 77
i 106 +       0.6 81
i 106 +       0.6 81
i 106 +       0.3 81
i 106 +       0.3 78
i 106 +       0.6 80
i 106 +       1.2 76

//    harmony 2   (voice2)
i 106 9.6     0.6 69
i 106 +       1.8 69
i 106 +       0.3 66
i 106 +       0.3 66
i 106 +       0.3 63
i 106 +       2.1 66
i 106 +       0.3 69
i 106 +       0.3 69
i 106 +       0.3 68
i 106 +       0.6 69
i 106 +       0.6 65
i 106 +       0.3 66
i 106 +       0.3 66
i 106 +       0.3 66
i 106 +       2.1 66
i 106 +       0.3 71
i 106 +       0.3 71
i 106 +       0.3 71
i 106 +       0.6 71
i 106 +       0.6 71
i 106 +       0.3 64
i 106 +       0.3 64
i 106 +       0.3 64
i 106 +       0.9 64
i 106 +       0.3 71
i 106 +       0.3 74
i 106 +       0.6 76
i 106 +       0.6 76
i 106 +       0.3 78
i 106 +       0.3 71
i 106 +       0.6 76
i 106 +       1.2 73

//    verse arpeggios (pluck)
i 104 9.6   0.3       57
i 104 +     0.3       61
i 104 +     0.3       64
i 104 +     0.3       68
i 104 +     0.3       66
i 104 +     0.3       64
i 104 +     0.3       61
i 104 +     0.3       57
i 104 +     2.4       56

// reverb
i 199 0 30
</CsScore>
</CsoundSynthesizer>
