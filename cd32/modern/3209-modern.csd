<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3209-modern.csd: Eight Tracks and a Crescendo
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cymbal@global:i = ftgen(1, 0, 262144, 1, "cym.flac", 0, 0, 1)  // ONE OF THE TWO CYMBALS

gal@global:a init 0
gar@global:a init 0

instr 1  // one track: the cymbal of 3207
  k1:k = expseg:k(p6, p3 * 0.1, p6 * 0.9, p3 * 0.2, p6, p3 * 0.1, p6 * 0.95, p3 * 0.1, p6, p3 * 0.2, p6 * 0.9, p3 * 0.1, p6, p3 * 0.1, p6 * 0.95, p3 * 0.1, p6)
  a1:a = loscil(p4, k1, 1, 120, 2, 15000, 50000)
  // every track fades in
  fade:k = linseg:k(0, 2, 1, p3 - 2, 1)
  gal = gal + a1 * fade * (1 - p5)
  gar = gar + a1 * fade * p5
endin

instr 2  // the volume graph of the mix
  vol:k = expseg:k(0.05, p3 * 0.7, 1, p3 * 0.13, 0.5, p3 * 0.17, 0.001)
  left:a = reverb(gal, 3)
  right:a = reverb(gar, 3)
  outch 1, p4 * vol * (gal + left * 0.15), 2, p4 * vol * (gar + right * 0.15)
  gal = 0
  gar = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur   amp  pan   freq
i 1    0     20    .16  0.5   100
i 1    1.3   18.7  .16  0.15  100
i 1    2.6   17.4  .16  0.85  75
i 1    3.9   16.1  .16  0.3   125
i 1    5.2   14.8  .16  0.7   50
i 1    6.5   13.5  .16  0     100
i 1    7.8   12.2  .16  1     75
i 1    9.1   10.9  .16  0.5   50
//ins  strt  dur  amp
i 2    0     24   2.6
</CsScore>
</CsoundSynthesizer>
