<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3014-modern.csd: Distortion with Feedback
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // sine
Curve@global:i     = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)  // gain, from soft to loud input
Square@global:i    = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)  // square
HeavyTube@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)  // heavy distortion
Curve2@global:i    = ftgen(6, 0, 1025, 7, 1, 128, 1, 128, .8, 256, .6, 256, .1, 257, .01)  // gain, from soft to loud input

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

instr 3014                                   // distortion with feedback
  fade:k = linseg(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0)
  input:a = zar(p12)
  // the feedback loop: a resonance whose level is held back by a compressor
  loop:a delayr p9
  ring:a = butterbp(loop, p8, p8 / 4)
  gain:k = tablei(rms(ring) * 1.1, p11, 1)
  delayw input / 100 + gain * p10 * ring
  // the distortion
  drive:a = ring * fade * 0.55
  slope:a = drive - delay(drive, 10 / sr)
  clipped:a = p5 * tablei:a(drive, p7, 1, 0.5) * 0.45
  line:a delayr 0.1
  tube:a = deltapi((2 - p6 * drive) / 1500 + p6 * slope / 300 + 2 * ksmps / sr)
  delayw clipped
  zaw tube, p13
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
i 3002  0     2    0.48   7.00  0     1     1
i 3002  0     2    0.36   7.05  0     1     1
i 3002  0     2    0.312  8.00  0     1     1
i 3002  2     2    0.48   7.10  0     1     1
i 3002  2     2    0.48   7.00  0     1     1
i 3002  2     2    0.36   7.05  0     1     1

// TUBE DISTORTION
//ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     4    1        1         1     1      1     2      5

// DISTORTION WITH FEEDBACK
//ins   strt  dur  pregain  postgain  duty  table  res  delay  fdbk  comp  inch  outch
i 3014  0     4    1        1         1     5      440  .02    1.4   6     1     3
i 3014  2     2    1        1         1     5      330  .02    1.3   6     1     3

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     4    2    1     1    2    1     0    3    1     1    3    1     0
</CsScore>
</CsoundSynthesizer>
