<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3707-modern.csd: A Voice from 45 Sine Waves
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Fn102@global:i = ftgen(102, 0, 256, 7, 1, 256, 1)  // ALWAYS 1
Fn114@global:i = ftgen(114, 0, 256, 10, 1)  // SINE
Fn127@global:i = ftgen(127, 0, 256, 7, 0, 32, 1, 128, 1, 64, 1, 32, 0)  // FADE IN AND OUT

ggain@global:i = 1.8 // level of the whole piece
instr 10         // adsyn
  itime:i = p4   // p4: max amplitude
  ftime:i = p5   // p5: amplitude function
  ifmod:i = p6   // p6: max frequency
  ffmod:i = p7   // p7: frequency function
  ispeed:i = p8  // p8: max time
  fspeed:i = p9  // p9: time function
  bal:i = p10    // p10: panorama
  rev:i = p14    // p14: add global reverb or not: 1 yes, 0 no
  filtr:i = p15  // p15: add global filter or not: 1 yes, 0 no
  ktime:k = oscil:k(itime, 1 / p3, ftime)
  kfmod:k = oscil:k(ifmod, 1 / p12, ffmod)
  kspeed:k = oscil:k(ispeed, 1 / p3, fspeed)
  aout:a = adsyn(ktime, p13 + kfmod, kspeed, p11)
  if filtr == 0 goto cont1
  gfiltr@global:a = aout
  goto cont2
cont1:
  outch 1, ggain * (aout * bal), 2, ggain * (aout * (1 - bal))
cont2:
  if rev == 0 goto cont
  grev@global:a = aout
cont:
endin
</CsInstruments>
<CsScore>
// THE LETTER A, AS IT WAS ANALYZED
//ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   0     2.5  0.8   127    0.006  114    1      102   0.5   "h4.het"   0.7     1      0    0

// A FIFTH HIGHER, BUT NOT SHORTER
//ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   3     2.5  0.8   127    0.006  114    1      102   0.5   "h4.het"   0.7     1.5    0    0

// SLOWER, BUT NOT LOWER
//ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   6     7    0.8   127    0.006  114    0.35   102   0.5   "h4.het"   0.7     1      0    0

// THE LETTER S: NOISE BECOMES A TONE
//ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   13.5  0.5  1     102    0      114    0.4    102   0.5   "h62.het"  0.7     1      0    0
i 10   14.5  2    1     102    0      114    0.1    102   0.5   "h62.het"  0.7     0.75   0    0

// A CLUSTER: MAJOR TRIADS OF A AND U
//ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   18    9    0.33  127    0.008  114    0.28   102   0.5   "h4.het"   0.8     0.5    0    0
i 10   18.5  8.5  0.33  127    0.008  114    0.12   102   0.2   "h34.het"  0.93    0.625  0    0
i 10   19    8    0.33  127    0.008  114    0.3    102   0.8   "h4.het"   1.06    0.75   0    0
i 10   19.5  7.5  0.33  127    0.008  114    0.13   102   0.35  "h34.het"  1.19    1      0    0
i 10   20    7    0.33  127    0.008  114    0.31   102   0.65  "h4.het"   1.32    1.25   0    0
i 10   20.5  6.5  0.33  127    0.008  114    0.14   102   0.1   "h34.het"  1.45    1.5    0    0
i 10   21    6    0.33  127    0.008  114    0.33   102   0.9   "h4.het"   1.58    2      0    0
</CsScore>
</CsoundSynthesizer>
