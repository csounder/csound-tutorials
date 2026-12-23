<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1115-modern.csd: Bells, Clarinets, Brass, and Drums from FM
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // sine wave
BellAmp@global:i   = ftgen(11, 0, 512, 5, 1, 512, .0001)  // bell, amplitude
BellIndex@global:i = ftgen(12, 0, 512, 5, 1, 512, .2)  // bell, index
ClarFade@global:i  = ftgen(20, 0, 512, 7, 0, 50, 0.4, 50, 1, 156, 1, 64, 0.8, 64, 0.5, 64, 0.3, 64, 0)  // clarinet, amplitude with fade-out
ClarAmp@global:i   = ftgen(21, 0, 512, 7, 0, 50, 0.4, 50, 1, 348, 1, 16, 0.8, 16, 0.5, 16, 0.3, 16, 0)  // clarinet, amplitude
ClarIndex@global:i = ftgen(22, 0, 512, 7, 0, 50, 0.4, 50, 1, 412, 1)  // clarinet, index
DrumAmp@global:i   = ftgen(31, 0, 2048, 7, 0.8, 256, 0.85, 256, 1, 128, 0.9, 192, 0.45, 64, 0.3, 1152, 0)  // drum, amplitude
DrumIndex@global:i = ftgen(32, 0, 512, 5, 1, 512, .2)  // drum, index
BrassFade@global:i = ftgen(40, 0, 512, 7, 0, 64, 1, 64, .75, 128, 0.45, 128, 0.2, 128, 0)  // brass, amplitude and index with fade-out
BrassAmp@global:i  = ftgen(41, 0, 512, 7, 0, 86, 1, 86, .75, 254, 0.6, 86, 0)  // brass, amplitude and index

instr 1115
  amp:i = p4
  freq:i = cpspch(p5)
  car:i = p6
  mod:i = p7
  maxIndex:i = p8
  minIndex:i = p9
  table:i = p10
  ampTable:i = p11
  indexTable:i = p12

  env:k = oscil1(0, amp, p3, ampTable)
  index:k = minIndex + oscil1:k(0, maxIndex - minIndex, p3, indexTable)
  sig:a = foscili(env, freq, car, mod, index, table)
  outall(sig)
endin
</CsInstruments>
<CsScore>
t 0 60 10.65 60 11.2 58 11.7 63 12.7 59 13 61 13.1 60 13.2 62 14 59 14.5 55 15.55 32

// bells
//ins   strt   dur    amp    pch   car  mod     max  min  fun  afun  ifun
i 1115  0      4      0.3    8.01  1    1.215   6    0    1    11    12
i 1115  3      6      .      8.08  .    .       .    .    .    .     .
i 1115  5.5    .      0.15   8.10  .    .       .    .    .    .     .

// clarinet-like
//ins   strt   dur    amp    pch   car  mod     max  min  fun  afun  ifun
i 1115  1.35   2.5    0.18   6.09  3    2       4    2    1    21    22
i 1115  +      0.23   >      7.03  .    .       .    .    .    .     .
i 1115  +      .      0.255  7.07  .    .       .    .    .    .     .
i 1115  4.31   0.7    0.21   6.11  .    .       .    .    .    .     .
i 1115  4.31   3.43   0.21   6.11  .    .       .    .    .    21    .
i 1115  +      0.2    >      7.02  .    .       .    .    .    .     .
i 1115  +      0.184  >      7.07  .    .       .    .    .    .     .
i 1115  +      0.163  >      7.10  .    .       .    .    .    .     .
i 1115  +      0.142  >      8.01  .    .       .    .    .    .     .
i 1115  +      0.121  >      8.04  .    .       .    .    .    .     .
i 1115  8.55   0.7    0.27   8.05  .    .       .    .    .    .     .
i 1115  8.55   3.43   0.3    8.05  .    .       .    .    .    20    .

// brass-like
//ins   strt   dur    amp    pch   car  mod     max  min  fun  afun  ifun
i 1115  11     0.09   0.18   8.03  1    1.0007  8    2    1    41    41
i 1115  +      .      >      8.06  .    .       .    .    .    .     .
i 1115  +      .      >      8.11  .    .       .    .    .    .     .
i 1115  +      3.5    0.36   9.02  .    .       .    .    .    .     40

// drum-like
//ins   strt   dur    amp    pch   car  mod     max  min  fun  afun  ifun
i 1115  6.25   0.2    0.09   7.00  1    1.4     2    0    1    31    32
i 1115  7.15   .      >      7.05  .    .       .    .    .    .     .
i 1115  7.95   .      >      6.06  .    .       .    .    .    .     .
i 1115  8.65   .      >      7.00  .    .       .    .    .    .     .
i 1115  9.25   .      >      7.05  .    .       .    .    .    .     .
i 1115  9.75   .      >      6.06  .    .       .    .    .    .     .
i 1115  10.15  .      >      7.00  .    .       .    .    .    .     .
i 1115  10.45  .      >      7.05  .    .       .    .    .    .     .
i 1115  10.65  0.2    0.24   7.00  .    .       .    .    .    .     .
i 1115  10.75  .      >      .     .    .       .    .    .    .     .
i 1115  10.85  .      >      .     .    .       .    .    .    .     .
i 1115  10.95  .      >      .     .    .       .    .    .    .     .
i 1115  11.05  .      >      .     .    .       .    .    .    .     .
i 1115  11.15  .      >      .     .    .       .    .    .    .     .
i 1115  11.25  .      >      .     .    .       .    .    .    .     .
i 1115  11.35  .      >      .     .    .       .    .    .    .     .
i 1115  11.45  .      >      .     .    .       .    .    .    .     .
i 1115  11.55  .      >      .     .    .       .    .    .    .     .
i 1115  11.65  .      >      .     .    .       .    .    .    .     .
i 1115  11.75  .      0.39   .     .    .       .    .    .    .     .
i 1115  11.85  .      0.45   .     .    .       .    .    .    .     .
i 1115  11.95  .      >      6.09  .    .       .    .    .    .     .
i 1115  12.05  .      >      6.02  .    .       .    .    .    .     .
i 1115  12.15  .      >      6.09  .    .       .    .    .    .     .
i 1115  12.25  .      >      6.02  .    .       .    .    .    .     .
i 1115  12.35  .      >      6.09  .    .       .    .    .    .     .
i 1115  12.45  .      >      6.02  .    .       .    .    .    .     .
i 1115  12.55  .      >      6.09  .    .       .    .    .    .     .
i 1115  12.65  .      >      6.02  .    .       .    .    .    .     .
i 1115  12.75  .      >      6.09  .    .       .    .    .    .     .
i 1115  12.85  .      >      6.02  .    .       .    .    .    .     .
i 1115  12.95  .      >      6.09  .    .       .    .    .    .     .
i 1115  13.05  .      >      6.02  .    .       .    .    .    .     .
i 1115  13.15  .      >      6.09  .    .       .    .    .    .     .
i 1115  13.25  .      >      6.02  .    .       .    .    .    .     .
i 1115  13.35  .      >      6.09  .    .       .    .    .    .     .
i 1115  13.45  .      >      6.02  .    .       .    .    .    .     .
i 1115  13.55  .      >      6.09  .    .       .    .    .    .     .
i 1115  13.65  .      >      6.02  .    .       .    .    .    .     .
i 1115  13.75  .      >      6.09  .    .       .    .    .    .     .
i 1115  13.85  .      >      6.02  .    .       .    .    .    .     .
i 1115  13.95  .      >      6.09  .    .       .    .    .    .     .
i 1115  14.05  .      >      6.02  .    .       .    .    .    .     .
i 1115  14.15  .      >      6.09  .    .       .    .    .    .     .
i 1115  14.25  .      >      6.02  .    .       .    .    .    .     .
i 1115  14.35  .      >      6.09  .    .       .    .    .    .     .
i 1115  14.45  .      >      6.02  .    .       .    .    .    .     .
i 1115  14.55  .      >      6.09  .    .       .    .    .    .     .
i 1115  14.65  .      >      6.02  .    .       .    .    .    .     .
i 1115  14.75  .      >      6.09  .    .       .    .    .    .     .
i 1115  14.85  .      >      6.02  .    .       .    .    .    .     .
i 1115  14.95  .      >      6.09  .    .       .    .    .    .     .
i 1115  15.05  .      >      6.02  .    .       .    .    .    .     .
i 1115  15.15  .      >      6.09  .    .       .    .    .    .     .
i 1115  15.25  .      >      6.02  .    .       .    .    .    .     .
i 1115  15.35  .      0.03   6.09  .    .       .    .    .    .     .
i 1115  16     .      0.03   6.02  .    .       .    .    .    .     .
</CsScore>
</CsoundSynthesizer>
