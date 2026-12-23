<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3009-modern.csd: Enhancer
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

instr 3009                                   // enhancer: three bands, each with its own delay
  input:a = zar(p12)
  low:a = butterlp(input, p7 * 1.25)
  mid:a = butterlp(butterhp(input, p7 * 0.75), p8 * 1.25)
  high:a = butterhp(input, p8 * 0.75)
  zaw p4 * delay(low, p9 / 1000) + p5 * delay(mid, p10 / 1000) + p6 * delay(high, p11 / 1000), p13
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
i 3002  0     2    0.48   6.10  0     1     1
i 3002  0.1   1.9  0.36   7.07  0     1     1
i 3002  0.2   1.8  0.39   8.00  0     1     1
i 3002  0.3   1.7  0.312  8.05  0     1     1

// ENHANCER
//ins   strt  dur  lo   mid  hi   lofco  hifco  lodel  middel  hidel  inch  outch
i 3009  0     2    1.0  1.0  1.0  200    2000   2      4       8      1     2

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    2    1.8   .5   3    0     .5   3    0     1    3    0     0
</CsScore>
</CsoundSynthesizer>
