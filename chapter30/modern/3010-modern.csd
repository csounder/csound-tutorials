<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3010-modern.csd: Noise Gate
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Curve@global:i = ftgen(6, 0, 1025, 7, 0, 64, 0, 64, 1, 897, 1)  // gain, from soft to loud input

zakinit 30, 30

instr 3002                                   // pluck physical model
  freq:i = cpspch(p5)
  amp:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  zawm pluck:a(amp, freq, freq, p6, p7), p8   // adds the string to a channel
endin

instr 3010                                   // noise gate
  env:k = linseg(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0)
  input:a = zar(p8)
  level:k = rms(delay(input, p5), 1 / p4)
  gain:k = tablei(level * 1.1, p6, 1)        // the table opens and closes the gate
  zaw gain * input * p7 * env, p9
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
//ins   strt  dur  amp   pch   func  meth  outch
i 3002  0     10   0.45  6.00  0     1     1

// NOISE GATE
//ins   strt  dur  rmstime  deltime  table  postgain  inch  outch
i 3010  0     10   .02      .01      6      1         1     2

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     10   2    1     0    2    1     1    2    0     0    2    0     0

// PLUCK
//ins   strt  dur  amp   pch   func  meth  outch
i 3002  11    10   0.45  6.00  0     1     1

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  11    10   1    1     0    1    1     1    2    0     0    2    0     0
</CsScore>
</CsoundSynthesizer>
