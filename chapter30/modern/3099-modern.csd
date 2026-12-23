<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3099-modern.csd: A Zak-Based Mixer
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
//ins   strt  dur  amp  pch   func  meth  outch
i 3002  0     4    .45  7.00  0     1     1
i 3002  0.2   3.8  .45  7.07  0     1     2
i 3002  0.4   3.6  .45  8.00  0     1     3
i 3002  0.6   3.4  .45  8.04  0     1     4

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     4    1    1     1    2    1     .67  3    1     .33  4    1     0
</CsScore>
</CsoundSynthesizer>
