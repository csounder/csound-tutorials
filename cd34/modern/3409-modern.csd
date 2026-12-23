<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3409-modern.csd: Beast
// John ffitch. From The Csound Book, CD-ROM chapter 34. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 16384, 10, 1)  // SINE
Partials@global:i = ftgen(11, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)  // INHARMONIC PARTIALS
DecayA@global:i   = ftgen(51, 0, 513, 5, 256, 512, 1)  // DECAY
DecayB@global:i   = ftgen(52, 0, 513, 5, 4096, 512, 1)  // STEEPER DECAY

instr 1  // pure sine wave
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = oscili:a(p4, 333, 1)
  outch 1, a1 * env, 2, a1 * env
endin

instr 2  // white noise at 333 HZ
  band:k = line:k(p5, p3, p6)
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = rand:a(p4)
  a2:a = butterbp(a1, 333, band)
  outch 1, a2 * env, 2, a2 * env
endin

instr 3  // impure sine wave
  k1:k = gauss:k(p5)
  k2:k = gauss:k(p6)
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = oscili:a(p4 / 2, 333, 1)
  a2:a = oscili:a(p4 / 2, 333 + k1, 1)
  a3:a = oscili:a(p4 / 2, 333 + k2, 1)
  outch 1, (a1 + a2) * env, 2, (a1 + a3) * env
endin

instr 4  // pitched drum
  dur:i = p3
  amp7:i = p4
  amp2:i = p4 * 0.8
  amp4:i = p4 * 0.3
  a5:a = randi:a(p4, 1500)
  a5 = oscili:a(a5, 1 / dur, 52)
  a5 = oscili:a(a5, 4000, 1)
  a3:a = oscili:a(amp4, 1 / dur, 52)
  a3 = oscili:a(a3, 33.1, 11)
  a1:a = oscili:a(amp2, 1 / dur, 51)
  a1 = oscili:a(a1, 333, 1)
  outch 1, a1 + a3 + a5, 2, a1 + a3 + a5
endin

instr 5  // white noise, louder or softer
  band:k = line:k(p6, p3, p7)
  env:k = linseg:k(p4, p3 - 0.05, p5, 0.05, 0, 0.01, 0)
  a1:a = rand:a(env)
  a2:a = butterbp(a1, 333, band)
  outch 1, a2, 2, a2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp     band1  band2
i 2    0     10   0.3052  333    0
//ins  strt   dur   amp
i 4    0      2     0.1068
i 4    2      2     0.119
i 4    4      2     0.1312
//ins  strt  dur  amp       dev1  dev2
i 3    5     10   0.1526    33    33
//ins  strt   dur   amp
i 4    6      2     0.1434
i 4    8      2     0.1556
//ins  strt  dur  amp
i 1    10    10   0.1526
//ins  strt   dur   amp
i 4    10     2     0.1678
i 4    12     2     0.1801
i 4    14     2     0.1923
//ins  strt  dur  amp       dev1  dev2
i 3    15    10   0.1526    17.5  33
//ins  strt   dur   amp
i 4    16     2     0.2045
i 4    18     2     0.2167
//ins  strt  dur  amp       dev1  dev2
i 3    20    10   0.1526    33    17.5
//ins  strt   dur   amp
i 4    20     2     0.2289
//ins  strt  dur  amp     band1  band2
i 2    22    8    0.2289  333    0
//ins  strt   dur   amp
i 4    22     2     0.2289
i 4    24     2     0.2289
//ins  strt  dur  amp
i 1    25    10   0.03052
//ins  strt  dur  amp       dev1  dev2
i 3    25    10   0.1526    333   333
//ins  strt   dur   amp
i 4    25     0.3   0.3052
i 4    26     2     0.2289
//ins  strt  dur  amp     band1  band2
i 2    27    7    0.1526  0      666
//ins  strt   dur   amp
i 4    27     0.1   0.3052
i 4    28     2     0.2289
i 4    29     0.1   0.06104
i 4    29.1   0.1   0.06104
i 4    29.2   0.1   0.06104
i 4    29.3   0.1   0.06104
i 4    29.4   0.1   0.06104
i 4    29.5   0.1   0.06104
i 4    29.6   0.1   0.06104
i 4    29.7   0.1   0.06104
i 4    29.8   0.1   0.06104
i 4    29.9   0.1   0.06104
i 4    30     0.1   0.06104
i 4    30     2     0.2289
i 4    30.1   0.1   0.06104
i 4    30.2   0.1   0.06104
i 4    30.3   0.1   0.06104
i 4    30.4   0.1   0.06104
i 4    30.5   0.1   0.06104
i 4    30.6   0.1   0.06104
i 4    30.7   0.1   0.06104
i 4    30.8   0.1   0.06104
i 4    30.9   0.1   0.06104
i 4    32     2     0.2441
i 4    34     2     0.2594
//ins  strt  dur  amp1     amp2      band1  band2
i 5    34    1    0.1526   0.02747   666    333
//ins  strt   dur   amp
i 4    35     0.1   0.3052
//ins  strt  dur  amp1     amp2      band1  band2
i 5    35    9    0.1373   0.003052  333    666
//ins  strt   dur   amp
i 4    36     2     0.2747
i 4    38     2     0.2899
//ins  strt  dur  amp       dev1  dev2
i 3    40    1    0.03052   33    33
//ins  strt   dur   amp
i 4    40     2     0.3052
//ins  strt  dur  amp       dev1  dev2
i 3    41    1    0.06104   33    33
i 3    42    1    0.09155   33    33
//ins  strt   dur   amp
i 4    42     2     0.2719
//ins  strt  dur  amp       dev1  dev2
i 3    43    1    0.1221    33    33
i 3    44    1    0.1526    33    33
//ins  strt   dur   amp
i 4    44     2     0.2387
//ins  strt  dur  amp       dev1  dev2
i 3    45    1    0.03815   33    33
i 3    45    1    0.03815   33    33
i 3    45    1    0.03815   33    33
i 3    45    1    0.03815   33    33
//ins  strt   dur   amp
i 4    45     0.05  0.3052
//ins  strt  dur  amp       dev1  dev2
i 3    46    1    0.03052   33    33
i 3    46    1    0.03815   33    33
i 3    46    1    0.03815   33    33
i 3    46    1    0.03815   33    33
//ins  strt   dur   amp
i 4    46     2     0.2055
//ins  strt  dur  amp       dev1  dev2
i 3    47    1    0.03052   33    33
i 3    47    1    0.03052   33    33
i 3    47    1    0.03815   33    33
i 3    47    1    0.03815   33    33
i 3    48    1    0.03052   33    33
i 3    48    1    0.03052   33    33
i 3    48    1    0.03052   33    33
i 3    48    1    0.03815   33    33
//ins  strt   dur   amp
i 4    48     2     0.1723
//ins  strt  dur  amp       dev1  dev2
i 3    49    1    0.03052   33    33
i 3    49    1    0.03052   33    33
i 3    49    1    0.03052   33    33
i 3    49    1    0.03052   33    33
//ins  strt   dur   amp
i 4    49.75  0.1   0.3052
i 4    49.85  0.1   0.4578
i 4    49.95  0.1   0.6104
//ins  strt  dur  amp       dev1  dev2
i 3    50    1    0.01526   33    33
i 3    50    1    0.01526   33    33
i 3    50    1    0.01526   33    33
//ins  strt   dur   amp
i 4    50     2     0.139
//ins  strt  dur  amp1     amp2      band1  band2
i 5    50    10   0.07629  0         33     333
//ins  strt   dur   amp
i 4    50.05  0.1   0.3052
//ins  strt  dur  amp       dev1  dev2
i 3    51    1    0.01526   33    33
i 3    51    1    0.007629  33    33
i 3    51    1    0.007629  33    33
i 3    51    1    0.007629  33    33
i 3    52    1    0.007629  33    33
//ins  strt   dur   amp
i 4    52     2     0.1058
i 4    54     2     0.07256
i 4    56     2     0.03933
i 4    58     2     0.006104
</CsScore>
</CsoundSynthesizer>
