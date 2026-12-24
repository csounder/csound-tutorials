<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bgsu-mattbuzz-modern.csd: Buzz
// Matthew D. Harder. From The Csound Catalog: Bowling Green State University, students of Burton Beerman. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, .4, .5, .4, .9, .5)

// music technology studio - bowling green state university
// advisor: dr. burton beerman
// student:  matthew d. harder
// instrument:  buzz.orc
// buzz and butterlp filter

instr 1
  dur:i = p3
  ifreq:i = p4
  amp:i = p5
  rise:i = p6
  iphs:i = p7
  knh:k = p8
  kfreq:k = p9

  k1:k = linen:k(p5, p6, p3, 1)

  a1:a = buzz(k1, p4, p8, 1, p7)

  k2:k = oscil:k(0.137, 10, 1)

  a2:a = oscil:a(k2, p4, 2)

  k3:k = oscil:k(10000, 1, 2)

  fil:a = butterlp(a1, k3)

  outall a1 + a2 + fil
endin

instr 2

  dur:i = p3
  freq:i = p4
  amp:i = p5
  rise:i = p6

  k1:k = linen:k(p5, p6, p3, 1)
  a1:a = oscil:a(p5, k1, 2)
  outall a1
endin
</CsInstruments>
<CsScore>
// Music technology studio - bowling green state university
// ADVISOR: DR. BURTON BEERMAN
// STUDENT: MATTHEW D. HARDER
// INSTRUMENT: BUZZ.ORC
// SCORE FILE

//  start dur freq amp   rise iphs #harm
i 1 0     80  220  .549  4    .2   120
i 1 1.5   20  50   .275  3    .    .
i 1 3     60  700  .137  10   .    .
i 1 3.1   5   900  .0687 0    .    .
i 1 +     .   800  .     0    .    .
i 1 +     .   700  .     0    .    .
i 1 +     .   600  .     0    .    .
i 1 +     .   500  .     0    .    .
i 1 +     .   600  .     0    .5   80
i 1 +     .   900  .     0    .6   .
i 1 +     6   1200 .     0    .7   .
i 2 60    20  440  .0687 5
e
</CsScore>
</CsoundSynthesizer>
