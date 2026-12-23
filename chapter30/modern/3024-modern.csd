<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3024-modern.csd: Ring Modulator
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

zakinit 30, 30

instr 3002                                   // pluck physical model
  freq:i = cpspch(p5)
  amp:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  zawm pluck:a(amp, freq, freq, p6, p7), p8   // adds the string to a channel
endin

instr 3024                                   // ring modulator
  one:a = zar(p4)
  two:a = zar(p5)
  zaw balance(one * two, (one + two) / 2), p6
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
i 3002  0     2    0.48  6.00  0     1     1
i 3002  0     2    0.48  7.00  0     1     2

// RING MODULATOR
//ins   strt  dur  in1  in2  outch
i 3024  0     2    1    2    3

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    3    2     .5   3    0     .5   3    0     1    3    0     0

// PLUCK
//ins   strt  dur  amp   pch   func  meth  outch
i 3002  2     2    0.48  6.00  0     1     1
i 3002  2     2    0.48  6.02  0     1     2

// RING MODULATOR
//ins   strt  dur  in1  in2  outch
i 3024  2     2    1    2    3

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  2     2    3    2     .5   3    0     .5   3    0     1    3    0     0
</CsScore>
</CsoundSynthesizer>
