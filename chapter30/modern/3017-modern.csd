<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3017-modern.csd: Talk-Box
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
HeavyTube@global:i     = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)  // heavy distortion
Man@global:i           = ftgen(11, 0, 16, -2, 270, 2290, 3010, 730, 1090, 2440, 300, 870, 2240, 570, 840, 2410, 660, 1720, 2410, 0)  // formants of a man
Woman@global:i         = ftgen(30, 0, 16, -2, 310, 2790, 3310, 850, 1220, 2810, 370, 950, 2670, 590, 920, 2710, 760, 2050, 2850, 0)  // formants of a woman
Child@global:i         = ftgen(31, 0, 16, -2, 370, 3200, 3730, 1030, 1370, 3170, 430, 1170, 3260, 680, 1060, 3180, 1010, 2320, 3320, 0)  // formants of a child
FormantLevels@global:i = ftgen(12, 0, 16, -2, -4, -24, -28, -1, -5, -28, -3, -19, -43, 0, -7, -34, -1, -12, -22, 0)  // formant levels
Index@global:i         = ftgen(10, 0, 8, -2, 1, 0, 0, 2, 1, 1, 2, 2)  // 0 = ee, 1 = aah, 2 = oo, 3 = aw, 4 = ae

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

opcode formant(x:a, index:k, table:i, glide:i, start:i):(a) // one moving resonance
  value:k = table:k(index, table)
  freq:k = port(value, glide, start)
  amp:k = port(dbamp(60 + value) / 200, glide, 0.15)
  xout(balance(reson(x, freq, freq / 8), x) * amp)
endop

instr 3017                                    // talk-box
  fade:k = linseg(1, p3 - 0.002, 1, 0.002, 0)
  vowel:k = 3 * oscil:k(1, 1 / p3, p4)
  glide:i = p3 / 128
  input:a = zar(p7)
  voice:a = formant(input, vowel, p5, glide, 300)
  voice += formant(input, vowel + 1, p5, glide, 2000)
  voice += formant(input, vowel + 2, p5, glide, 4000)
  zaw voice * fade, p8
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
i 3002  0     2    0.36   7.07  0     1     1
i 3002  0     2    0.39   8.00  0     1     1
i 3002  0     2    0.312  8.05  0     1     1
i 3002  2     2    0.48   6.10  0     1     1
i 3002  2     2    0.36   7.07  0     1     1
i 3002  2     2    0.39   8.00  0     1     1
i 3002  2     2    0.312  8.05  0     1     1
i 3002  4     2    0.48   6.10  0     1     1
i 3002  4     2    0.36   7.07  0     1     1
i 3002  4     2    0.39   8.00  0     1     1
i 3002  4     2    0.312  8.05  0     1     1

// TUBE DISTORTION
//ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     6    .5       1         1     1      1     2      5

// TALK-BOX
//ins   strt  dur  index  freqs  amps  inch  outch
i 3017  0     2    10     11     12    2     3
i 3017  2     2    10     30     12    2     3
i 3017  4     2    10     31     12    2     3

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     6    3    1     1    3    1     0    3    0     1    4    0     0
</CsScore>
</CsoundSynthesizer>
