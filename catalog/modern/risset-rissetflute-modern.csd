<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-rissetflute-modern.csd: Flute-like Melody with Reverb
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // fundamental
Tab2@global:i = ftgen(2, 0, 512, 10, 1, .2, .08, .07)  // four harmonics
Tab3@global:i = ftgen(3, 0, 512, 10, 1, .4, .2, .1, .1, .05)  // six harmonics
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 1, 0, 49, .2, 90, .6, 40, .99, 25, .9, 45, .5, 50, .25, 50, .12, 50, .06, 50, .02, 62, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 1, 0, 49, .2, 100, .6, 50, .99, 150, .2, 162, 0)
Tab6@global:i = ftgen(6, 0, 512, 7, 0, 1, 0, 49, .2, 200, .5, 100, .2, 162, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 0, 1, 0, 79, .5, 60, .5, 20, .99, 120, .4, 140, .6, 92, 0)
Tab8@global:i = ftgen(8, 0, 512, 7, 0, 1, 0, 149, .4, 200, .99, 50, .5, 50, .24, 62, 0)
Tab9@global:i = ftgen(9, 0, 512, 7, 0, 1, .895, 511, .99)
Tab10@global:i = ftgen(10, 0, 512, 7, 0, 1, .99, 511, .99)
Tab12@global:i = ftgen(12, 0, 512, 9, 1, .26, 0)
Tab13@global:i = ftgen(13, 0, 512, 9, 1, .3, 0)

ga1@global:a init 0

// Flute-like #100

instr 1
  if p12 == 12 igoto dc1
  i1:i = 0.6
  goto start

dc1:
  i1 = 0.74
  goto start

start:
  k1:k = randi:k((p4 * 0.01), p9)
  k1 = k1 + p4
  k2:k = oscil:k(k1, 1 / p11, p12)
  k2 = k2 + i1
  k3:k = oscil:k(k2, 1 / p6, p9)
  a1:a = oscili:a(k3, p5, p10)
  a2:a = a1 * 10
  ga1 = ga1 + (p13 * a2)  // p13 = rvb send level
  outall a2 / 32768
endin

instr 2
  k1:k = oscil:k(p4, 1 / p6, p7)
  k2:k = oscil:k(p5, 1 / p6, p8)
  a1:a = oscili:a(k1, k2, 1)
  a2:a = a1 * 10
  ga1 = ga1 + (p9 * a2)   // p9 = rvb send level
  outall a2 / 32768
endin

// Global Reverb Instrument

instr 6
  ga1 init 0
  a1:a = reverb(ga1, p4)  // p4 = reverb time in seconds
  a2:a = a1 * p5          // p5 = reverb return level
  outall a2 / 32768
  ga1 = 0
endin
</CsInstruments>
<CsScore>
// Score for Risset's "Flute-Like" Instrument(s)

// Waveforms: Instrument 1

// Amplitude Envelope Functions: Instrument 1

// Amplitude Envelope Fynctions: Instrument 2

// Pitch Envelope Functions: Instrument 2

// DC bias functions

// "Flute-like" Score

i 6 0 17 1.3 .5  // Turn on Reverb

i 2 .88   .12 1200 988  .12  8  10 .5
i 1 1     2   800  1109 2    20 60 5  2 .24 12 .5
i 2 1     .7  300  1107 .7   8  10 .5
i 1 3     .9  300  784  .9   30 50 4  2 .24 13 .5
i 2 4.5   .15 1200 1397 .2   4  10 .5
i 2 4.85  .15 1200 992  .15  8  9  .5
i 2 5.01  .7  300  1100 .7   8  9  .5
i 1 5.01  2   1200 1109 2    30 80 6  2 .24 13 .5
i 1 7     .2  400  784  .2   40 70 7  2 .24 13 .5
i 1 7.2   .3  300  698  .3   30 60 5  2 .24 13 .5
i 1 7.51  1   300  370  1    30 50 6  3 .24 13 .5
i 2 7.5   .5  150  368  .5   8  9
i 1 8.5   .5  400  415  .5   50 60 5  3 .24 13 .5
i 1 9     .12 900  1396 .12  30 80 4  2 .24 13 .5
i 1 9.1   1.2 900  1568 1.2  30 90 4  2 .24 13 .5
i 1 10.25 1   900  277  1.08 40 60 7  3 .31 13 .5
i 2 10.25 1   200  275  1    6  10
i 1 11.35 .36 500  329  .36  30 60 5  2 .28 13 .5
i 1 11.72 .36 800  528  .36  30 60 5  2 .28 13 .5
i 2 12.09 .2  950  2217 .2   6  9
i 1 12.10 .15 700  1975 .15  40 90 5  1 .28 13 .5
i 1 12.25 2.5 999  2217 2.5  40 90 4  1 .28 13 .5
e
</CsScore>
</CsoundSynthesizer>
