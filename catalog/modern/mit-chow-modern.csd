<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-chow-modern.csd: Chowning's Wood Drum
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, 5, 1, 1025, .004)
Tab3@global:i = ftgen(3, 0, 1025, 7, .8, 100, 1, 400, .3, 525, 0)
Tab4@global:i = ftgen(4, 0, 1025, 7, 1, 150, 0, 875, 0)
Tab5@global:i = ftgen(5, 0, 1025, 7, 0, 100, 1, 100, .8, 725, .7, 100, 0)

instr 1
  k1:k = oscil:k(1, 1 / p4, p8)         // F1 function in fn(p8)
  k2:k = oscil:k(1, 1 / p4, p9)         // F2 function in fn(p9)
  a1:a = oscil:a(k2 * p6 * p7, p6, 1)   // modulating oscilator
  a2:a = oscil:a(k1 * p10, p5 + a1, 1)  // carrier oscilator
  outall a2
endin
</CsInstruments>
<CsScore>
//     st   segdur    totdur    fc   fm   imax F1(fc)    F2(fm)    AMP

// BELL
i 1 0 15 15 200 280 10 2 2 .854

// WOOD-DRUM
// I1  0    .25  .25  80   55   25   3    4    10000
// I1  1.5  .    .    160  110  25   3    4    10000
// I1  3    .    .    240  220  25   3    4    10000

// BRASS
// I1  0    .6   .6   440  440  5    5    5    10000
// I1  1.5  2    2    .    .    .    .    .    .

e
</CsScore>
</CsoundSynthesizer>
