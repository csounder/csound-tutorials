<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3015-modern.csd: Resonant Lowpass Filter
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
HeavyTube@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)  // heavy distortion
Cutoff@global:i    = ftgen(20, 0, 8192, -7, 50, 1024, 300, 1024, 50, 2048, 300, 4096, 40)  // cutoff frequency
Resonance@global:i = ftgen(21, 0, 8192, -7, 12, 1024, 10, 1024, 12, 2048, 10, 4096, 18)  // resonance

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

opcode lowpass(x:a, cutoff:k, rez:k):(a)      // the nonlinear filter, used as an ordinary filter
  a1:k = 1000 / rez / cutoff - 1
  a2:k = 100000 / cutoff / cutoff
  b:k = 1 + a1 + a2
  once:a = nlfilt(x / b, (a1 + 2 * a2) / b, -a2 / b, 0, 0, 1)
  xout(nlfilt(once / b, (a1 + 2 * a2) / b, -a2 / b, 0, 0, 1))
endop

instr 3015                                    // resonant lowpass filter
  cutoff:k = oscil(1, 1 / p3, p4)
  rez:k = oscil(1, 1 / p3, p5) * cutoff / 500 // more resonance at a high cutoff
  input:a = zar(p8)
  low:a = lowpass(input, cutoff, 1)           // a resonance of 1 is a lowpass filter
  peak:a = (lowpass(input, cutoff, rez) - low) / cutoff
  zaw low * 6 * p6 + peak * 300 * p7, p9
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

// TUBE DISTORTION
//ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     1.6  .5       1         1     1      1     2      5

// RESONANT LOWPASS FILTER
//ins   strt  dur  cutoff  rez  lpmix  rezmix  inch  outch
i 3015  0     1.6  20      21   1      1.5     2     3

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    3    1     1    3    1     0    3    0     1    4    0     0
</CsScore>
</CsoundSynthesizer>
