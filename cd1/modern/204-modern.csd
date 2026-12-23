<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 204-modern.csd: CPS2PCH, and Multiplier Tables
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
India@global:i    = ftgen(1, 0, 16, -2, 1.000000, 1.065041, 1.134313, 1.208089, 1.246758, 1.327849, 1.414214, 1.506196, 1.604160, 1.708495, 1.819619, 1.877861)  // the North Indian tuning of Bhatkande
Meantone@global:i = ftgen(2, 0, 16, -2, 1.000000, 1.044906, 1.118034, 1.196279, 1.250000, 1.337481, 1.397542, 1.495349, 1.562500, 1.671850, 1.788854, 1.869185)  // one-quarter-comma meantone temperament

instr 204
  freq:i = cps2pch(p5, p6)  // 48 = number of pitches per octave
  // a negative number refers to a table of multipliers
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// FROM PRELUDIO A COLON, 48 PITCHES IN AN OCTAVE
//ins  strt  dur    amp  pch   tuning
i 204  0     .8     .2   7.32  48
i 204  0.5   .8     .3   7.34  48
i 204  1     .8     .4   7.36  48
i 204  1.5   .8     .5   7.38  48
i 204  2     .8     .4   7.36  48
i 204  2.5   .8     .3   7.34  48
i 204  3     .8     .2   7.32  48

// THE NORTH INDIAN TUNING
//ins  strt  dur    amp  pch   tuning
i 204  4.5   0.525  .4   8.00  -1
i 204  4.85  0.525  .4   8.02  -1
i 204  5.2   0.525  .4   8.04  -1
i 204  5.55  0.525  .4   8.05  -1
i 204  5.9   0.525  .4   8.07  -1
i 204  6.25  0.525  .4   8.09  -1
i 204  6.6   0.525  .4   8.11  -1
i 204  6.95  0.525  .4   9.00  -1

// A MAJOR CHORD IN MEANTONE
//ins  strt  dur    amp  pch   tuning
i 204  8     2.5    .2   8.00  -2
i 204  8     2.5    .2   8.04  -2
i 204  8     2.5    .2   8.07  -2
i 204  8     2.5    .2   9.00  -2

// THE SAME CHORD IN TWELVE-TONE EQUAL TEMPERAMENT
//ins  strt  dur    amp  pch   tuning
i 204  11    2.5    .2   8.00  12
i 204  11    2.5    .2   8.04  12
i 204  11    2.5    .2   8.07  12
i 204  11    2.5    .2   9.00  12
</CsScore>
</CsoundSynthesizer>
