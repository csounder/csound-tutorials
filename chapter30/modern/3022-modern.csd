<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3022-modern.csd: Pitch Shifter
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Saw@global:i = ftgen(9, 0, 1024, 7, 1, 1024, 0)  // sawtooth

zakinit 30, 30

PluckFreq@global:i = 0

instr 3002                                   // pluck physical model
  freq:i = cpspch(p5)
  amp:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  zawm pluck:a(amp, freq, freq, p6, p7), p8   // adds the string to a channel
  PluckFreq = freq
endin

instr 3022                                   // delay-based pitch shifter
  shift:i = p4 <= 1 ? p4 - 1 : p4 / 2
  saw:a = oscil(1 / PluckFreq, PluckFreq * shift, p5)
  line:a delayr 0.1
  tap:a = deltapi(saw + 1 / PluckFreq)
  delayw zar:a(p6)
  zaw tap, p7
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
i 3002  0     .8   0.48  7.00  0     1     1
i 3002  0.8   .4   0.48  7.00  0     1     1
i 3002  1.2   .8   0.48  7.00  0     1     1

// PITCH SHIFTER
//ins   strt  dur  shift  table  inch  outch
i 3022  0     .8   .995   9      1     2
i 3022  0.8   .4   1.5    9      1     2
i 3022  1.2   .8   .5     9      1     2

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    1    1     1    2    1     0    6    0     1    7    0     0
</CsScore>
</CsoundSynthesizer>
