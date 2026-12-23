<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3023-modern.csd: Auto-Panner
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // sine
Square@global:i    = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)  // square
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

instr 3023                                   // auto-panner
  input:a = zar(p8)
  pan:k = (oscil:k(p4, p5, p6, p7) + 1) / 2
  zaw input * pan, p9
  zaw input * (1 - pan), p10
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
i 3002  0     2    0.48  7.00  0     1     1
i 3002  0     2    0.48  7.07  0     1     1
i 3002  2     2    0.48  7.00  0     1     1
i 3002  2     2    0.48  7.07  0     1     1

// TUBE DISTORTION
//ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     4    1        1         1     1      1     2      5

// AUTO-PANNER
//ins   strt  dur  depth  freq  wave  phase  inch  outL  outR
i 3023  0     2    .9     4     1     0      2     3     4
i 3023  2     2    .9     4     3     0      2     3     4

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     4    3    1     1    4    1     0    4    0     1    5    0     0
</CsScore>
</CsoundSynthesizer>
