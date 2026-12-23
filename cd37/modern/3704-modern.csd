<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3704-modern.csd: Echoes That Become a Melody
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice48@global:i = ftgen(48, 0, 131072, 1, "v48.flac", 0, 0, 0)  // THE LETTER D
Voice59@global:i = ftgen(59, 0, 131072, 1, "v59.flac", 0, 0, 0)  // THE LETTER N
Voice61@global:i = ftgen(61, 0, 131072, 1, "v61.flac", 0, 0, 0)  // THE LETTER R
Voice62@global:i = ftgen(62, 0, 131072, 1, "v62.flac", 0, 0, 0)  // THE LETTER S
Voice65@global:i = ftgen(65, 0, 131072, 1, "v65.flac", 0, 0, 0)  // THE LETTER T
Fn102@global:i   = ftgen(102, 0, 256, 7, 1, 256, 1)  // ALWAYS 1

ggain@global:i = 1.7 // level of the whole piece
instr 9           // echoes, filtered to two pitches
  nrp:i = p4      // p4: sound file function number
  amp:i = p5      // p5: global amplitude
  amax:i = p6     // p6: max frequency
  iff:i = p7      // p7: frequency change function
  freqf:i = p8    // p8: mid frequency of filter
  wart:i = p9     // p9: filter band width at the end
  obd:i = p10     // p10: echo frequency
  nterw:i = p11   // p11: pitch gap
  time:i = p12    // p12: time of filtration
  irtime:i = p13  // p13: reverb time function
  irf:i = p14     // p14: max reverb
  ifiltr:i = p15  // p15: add global filter or not: 1 yes, 0 no
  amp = p16       // p16: reverb amplitude
  ampp:i = p17    // p17: factor of output signal amplitude
  ifi:i = freqf * nterw
  iap:i = amp * 0.5
  app:i = ampp * 0.5
  freq:k = oscil:k(amax, 1 / p3, iff)
  ain:a = loscil(amp, freq, nrp, 200)
  acomb:a = comb(ain, 0.5 * p3, obd)
  pasm:k = expseg:k(15000, p3 - time, wart, time, wart)
  filtr1:a = reson(0.5 * acomb, freqf, pasm)
  filtr2:a = reson(0.5 * acomb, ifi, pasm)
  afiltr:a = filtr1 + filtr2
  if irtime == 0 goto contin1
  krtime:k = oscil:k(irf, 1 / p3, irtime)
  aout:a = reverb(afiltr, krtime)
  goto contin2
contin1:
  aout = afiltr
contin2:
  if ifiltr == 0 goto cont1
  gfiltr@global:a = aout * iap + afiltr * app
  goto cont2
cont1:
  sign:a = aout * iap + afiltr * app
  outch 1, ggain * (sign), 2, ggain * (sign)
cont2:
endin
</CsInstruments>
<CsScore>
//ins  strt   dur  sound  x     freq  ffn  filter  band  echo  ratio  t    revfn  rvt  filt  rvamp  amp
i 9    0      5    65     0.9   200   102  200     200   0.4   1      0    102    0.1  0     0.16   1.12
i 9    0.2    5    65     0.9   200   102  200     200   0.38  1      0    102    0.1  0     0.16   0.96
i 9    1.7    5    65     1     200   102  200     200   0.36  1      0    102    0.1  0     0.16   1.28
i 9    1.88   5    65     1     200   102  200     200   0.34  1      0    102    0.1  0     0.16   1.12
i 9    2.5    5    62     0.9   200   102  200     200   0.4   1      0    102    0.1  0     0.16   1.04
i 9    2.7    5    62     0.9   200   102  200     200   0.42  1      0    102    0.1  0     0.16   0.96
i 9    5.7    5    65     0.8   200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.64
i 9    6.7    5    59     0.7   200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   0.48
i 9    7.7    5    65     0.2   200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   0.64
i 9    9.7    5    65     0.6   200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   0.8
i 9    11.6   5    65     0.7   200   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   1.28
i 9    13.5   5    65     0.85  200   102  200     200   0.17  1.33   0.3  102    0.1  0     0.16   2.08
i 9    15.4   4    65     1     220   102  200     200   0.16  1.33   0.3  102    0.1  0     0.16   2.88
i 9    8.7    5    62     0.3   200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.8
i 9    10.6   5    62     0.65  200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   1.44
i 9    12.5   5    62     0.85  200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   2.08
i 9    14.4   4    62     1     214   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   2.72
i 9    10.2   5    59     0.41  200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.8
i 9    12.1   5    59     0.72  200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   1.44
i 9    14     4    59     1     215   102  200     200   0.17  1.33   0.3  102    0.1  0     0.16   2.4
i 9    11.2   5    48     0.45  200   102  200     200   0.22  1.33   0.3  102    0.1  0     0.16   0.96
i 9    13.1   5    48     0.8   200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   1.44
i 9    15     4    48     1     209   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   2.4
i 9    12.45  5    61     0.23  200   102  200     200   0.23  1.33   0.3  102    0.1  0     0.16   0.16
i 9    12.9   5    61     0.45  200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.32
i 9    13.35  5    61     0.53  213   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   0.48
i 9    13.8   5    61     0.55  200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   0.64
i 9    14.25  5    61     0.57  200   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   0.8
i 9    14.75  4    61     0.6   218   102  200     200   0.16  1.33   0.3  102    0.1  0     0.16   0.96
</CsScore>
</CsoundSynthesizer>
