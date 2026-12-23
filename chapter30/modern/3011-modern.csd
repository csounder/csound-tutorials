<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3011-modern.csd: Compressor and Limiter
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Curve@global:i  = ftgen(6, 0, 1024, 7, 1, 128, 1, 128, .4, 256, .2, 256, .1, 256, .01)  // gain, from soft to loud input
Curve2@global:i = ftgen(30, 0, 1025, 7, 1, 256, 1, 512, .01, 257, .01)  // gain, from soft to loud input

zakinit 30, 30

instr 3002                                   // pluck physical model
  freq:i = cpspch(p5)
  amp:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  zawm pluck:a(amp, freq, freq, p6, p7), p8   // adds the string to a channel
endin

instr 3011                                   // compressor/limiter
  env:k = linseg(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0)
  input:a = zar(p8)
  level:k = rms(input, 1 / p4)
  gain:k = tablei(level * 1.1, p6, 1)        // the compression curve
  zaw gain * delay(input, p5) * p7 * env, p9
endin

instr 3099                                   // zak-based mixer: channel, gain, pan, four times
  one:a = zar(p4) * p5
  two:a = zar(p7) * p8
  three:a = zar(p10) * p11
  four:a = zar(p13) * p14
  outch 1, one * p6 + two * p9 + three * p12 + four * p15
  outch 2, one * (1 - p6) + two * (1 - p9) + three * (1 - p12) + four * (1 - p15)
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// PLUCK
//ins   strt  dur  amp    pch   func  meth  outch
i 3002  0     1.6  0.48   7.00  0     1     1
i 3002  0.2   1.4  0.36   7.05  0     1     1
i 3002  0.4   1.2  0.312  8.00  0     1     1
i 3002  0.6   1    0.36   8.05  0     1     1
i 3002  0.8   0.8  0.48   7.00  0     1     1
i 3002  1     0.6  0.36   7.05  0     1     1
i 3002  1.2   0.4  0.312  8.00  0     1     1
i 3002  1.4   0.2  0.36   8.05  0     1     1

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    1    .9    1    1    .9    0    3    0     1    4    0     0

// PLUCK
//ins   strt  dur  amp    pch   func  meth  outch
i 3002  2     1.6  0.48   7.00  0     1     1
i 3002  2.2   1.4  0.36   7.05  0     1     1
i 3002  2.4   1.2  0.312  8.00  0     1     1
i 3002  2.6   1    0.36   8.05  0     1     1
i 3002  2.8   0.8  0.48   7.00  0     1     1
i 3002  3     0.6  0.36   7.05  0     1     1
i 3002  3.2   0.4  0.312  8.00  0     1     1
i 3002  3.4   0.2  0.36   8.05  0     1     1

// COMPRESSOR/LIMITER
//ins   strt  dur  rmstime  deltime  table  postgain  inch  outch
i 3011  2     1.6  .02      .01      6      1.5       1     2

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  2     2    2    .9    1    2    .9    0    6    0     1    7    0     0

// PLUCK
//ins   strt  dur  amp    pch   func  meth  outch
i 3002  4     1.6  0.48   7.00  0     1     1
i 3002  4.2   1.4  0.36   7.05  0     1     1
i 3002  4.4   1.2  0.312  8.00  0     1     1
i 3002  4.6   1    0.36   8.05  0     1     1
i 3002  4.8   0.8  0.48   7.00  0     1     1
i 3002  5     0.6  0.36   7.05  0     1     1
i 3002  5.2   0.4  0.312  8.00  0     1     1
i 3002  5.4   0.2  0.36   8.05  0     1     1

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  4     2    1    .9    1    1    .9    0    3    0     1    4    0     0

// PLUCK
//ins   strt  dur  amp    pch   func  meth  outch
i 3002  6     1.6  0.48   7.00  0     1     1
i 3002  6.2   1.4  0.36   7.05  0     1     1
i 3002  6.4   1.2  0.312  8.00  0     1     1
i 3002  6.6   1    0.36   8.05  0     1     1
i 3002  6.8   0.8  0.48   7.00  0     1     1
i 3002  7     0.6  0.36   7.05  0     1     1
i 3002  7.2   0.4  0.312  8.00  0     1     1
i 3002  7.4   0.2  0.36   8.05  0     1     1

// COMPRESSOR/LIMITER
//ins   strt  dur  rmstime  deltime  table  postgain  inch  outch
i 3011  6     1.6  .02      .01      30     1.5       1     2

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  6     2    2    .9    1    2    .9    0    6    0     1    7    0     0
</CsScore>
</CsoundSynthesizer>
