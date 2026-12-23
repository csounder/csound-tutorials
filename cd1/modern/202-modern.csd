<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 202-modern.csd: A Tuning Table for the Gamelan
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Gamelan@global:i = ftgen(1, 0, 64, -2, 59, 62, 62, 73, 73, 80, 84, 86, 93, 102, 109, 110, 118, 126, 128, 146, 145, 159, 167, 172, 189, 204, 219, 220, 234, 248, 257, 287, 294, 321, 332, 348, 381, 406, 437, 439, 471, 501, 519, 580, 597, 641, 671, 698, 778, 817, 898, 886, 946, 1040, 1041, 1202, 1248, 1318, 1388, 1432, 1604, 1656, 1824, 1820, 1935, 2134, 2142)  // the gamelan Kyahi Kanyutmesem, in Hz

instr 202                               // tuning from a table of several octaves
  oct:i = int(p5)                       // the octave
  pchclass:i = 100 * frac(p5)           // the pitch class number
  lookup:i = 12 * (oct - 6) + pchclass  // octaves below 6 are not valid
  freq:i = table:i(lookup + 0.5, 1)
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// SLENDRO, ON THE BLACK KEYS
//ins  strt  dur  amp  pch
i 202  0     0.6  .4   8.01
i 202  0.4   0.6  .4   8.03
i 202  0.8   0.6  .4   8.06
i 202  1.2   0.6  .4   8.08
i 202  1.6   0.6  .4   8.10
i 202  2     0.6  .4   9.01

// PELOG, ON THE WHITE KEYS
//ins  strt  dur  amp  pch
i 202  3     0.6  .4   8.00
i 202  3.4   0.6  .4   8.02
i 202  3.8   0.6  .4   8.04
i 202  4.2   0.6  .4   8.05
i 202  4.6   0.6  .4   8.07
i 202  5     0.6  .4   8.09
i 202  5.4   0.6  .4   8.11
i 202  5.8   0.6  .4   9.00
</CsScore>
</CsoundSynthesizer>
