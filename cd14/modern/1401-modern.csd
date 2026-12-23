<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1401-modern.csd: Beat Frequencies
// David Rossiter. From The Csound Book, CD-ROM chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1                               // two sine waves beat at the difference of their frequencies
  // attack, decay, sustain and release are fractions of the duration
  k1:k = linseg:k(0, p6 * p3, 1, p7 * p3, 0.8, p8 * p3, 0.8, p9 * p3, 0)
  osc1:a = oscil:a(0.3, 200, 1)       // frequency 1
  osc2:a = oscil:a(0.3, 200 + p4, 1)  // frequency 2
  outall (osc1 + osc2) * p5 * k1
endin
</CsInstruments>
<CsScore>
// THE DATA ARE THE NUMBER OF BEATS IN A SECOND
//ins  strt  dur  freq  amp  att  dec  sus  rel  low  high  band
i 1    0     2    10    1    .1   .05  .6   .25  80   1500  400
i 1    2.2   2    5     1    .1   .05  .6   .25  80   1500  400
i 1    4.4   2    2     1    .1   .05  .6   .25  80   1500  400
i 1    6.6   2    1     1    .1   .05  .6   .25  80   1500  400
i 1    8.8   2    20    1    .1   .05  .6   .25  80   1500  400
i 1    11    2    40    1    .1   .05  .6   .25  80   1500  400
</CsScore>
</CsoundSynthesizer>
