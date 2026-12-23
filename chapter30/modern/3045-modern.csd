<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3045-modern.csd: Reverb, with Delay and Distortion
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // sine
Curve@global:i     = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)  // gain, from soft to loud input
Square@global:i    = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)  // square
Curve2@global:i    = ftgen(4, 0, 8192, 7, 0, 4096, 1, 4096, 0)  // gain, from soft to loud input
HeavyTube@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)  // heavy distortion

zakinit 30, 30

instr 3002                                   // pluck physical model
  freq:i = cpspch(p5)
  amp:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  zawm pluck:a(amp, freq, freq, p6, p7), p8   // adds the string to a channel
endin

instr 3013                                   // distortion
  input:a = p4 * zar(p8) * 0.55
  slope:a = input - delay(input, 10 / sr)
  clipped:a = p5 * tablei:a(input, p10, 1, 0.5) * 0.45
  line:a delayr 0.1
  tube:a = deltapi((2 - p6 * input) / 1500 + p7 * slope / 300 + 2 * ksmps / sr)
  delayw clipped
  zaw tube, p9
endin

instr 3040                                   // stereo delay with cross-feedback
  left:a init 0
  right:a init 0
  left delayr p4
  delayw zar:a(p10) + p5 * left + p6 * right
  right delayr p7
  delayw zar:a(p11) + p8 * right + p9 * left
  zaw left, p12
  zaw right, p13
endin

instr 3045                                   // simple reverb
  zaw nreverb(zar:a(p6), p4, p5) / 5, p7
endin

instr 3050                                   // submix
  zaw p5 * zar:a(p4) + p7 * zar:a(p6), p8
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
i 3002  0     .2   0.48  7.00  0     1     1
i 3002  0     .2   0.48  7.07  0     1     1
i 3002  0.6   .2   0.48  7.00  0     1     1
i 3002  0.6   .2   0.48  7.05  0     1     1
i 3002  1.2   .6   0.48  6.10  0     1     1
i 3002  1.2   .6   0.48  7.07  0     1     1

// TUBE DISTORTION
//ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     2    1        1         1     1      1     2      5

// STEREO DELAY
//ins   strt  dur  del1  fdbk1  xfdbk1  del2  fdbk2  xfdbk2  in1  in2  out1  out2
i 3040  0     3    .15   .3     .2      .25   .4     .2      2    2    3     4

// REVERB
//ins   strt  dur  revtime  hifdiff  inch  outch
i 3045  0     4    3        .3       2     5
i 3045  0     4    2.8      .6       2     6

// SUBMIX
//ins   strt  dur  ch1  gain1  ch2  gain2  outch
i 3050  0     4    2    .5     3    .2     7
i 3050  0     4    2    .5     4    .2     8

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     4    7    1     1    8    1     0    5    .8    1    6    .8    0
</CsScore>
</CsoundSynthesizer>
