<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// etude3-modern.csd - Four Enveloping Techniques
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)
Sing@global:i       = ftgen(4, 0, 0, 1, "sing.aif", 0, 0, 0)
Voice@global:i      = ftgen(5, 0, 0, 1, "hellorcb.aif", 0, 0, 0)
GateEnv@global:i    = ftgen(6, 0, 1024, 7, 0, 10, 1, 1000, 1, 14, 0)
LinearADSR@global:i = ftgen(7, 0, 1024, 7, 0, 128, 1, 128, .6, 512, .6, 256, 0)
ExponADSR@global:i  = ftgen(8, 0, 1024, 5, .001, 256, 1, 192, .5, 256, .5, 64, .001)

instr 113
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  attack:i  = p7
  release:i = p8

  env:a = linen(amp, attack, p3, release)
  sig:a = poscil(env, freq, wave)
  outall(sig)
endin

instr 114
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  attack:i  = p7
  release:i = p8
  carrier:i = p9
  mod:i     = p10

  env:a   = linen(amp, attack, p3, release)
  index:k = line(p11, p3, p12)
  sig:a   = foscili(env, freq, carrier, mod, index, wave)
  outall(sig)
endin

instr 115
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  attack:i  = p7
  release:i = p8

  env:a       = linen(amp, attack, p3, release)
  harmonics:k = expon(p9, p3, p10)
  sig:a       = buzz(1, freq, harmonics + 1, wave)
  outall(sig * env)                   // the envelope is applied by multiplication
endin

instr 116
  amp:i     = p4
  freq:i    = p5
  start:i   = p6
  attack:i  = p7
  release:i = p8
  method:i  = p9
  bend:i    = p10

  env:k   = linen(amp, attack, p3, release)
  pitch:k = linseg(freq, p3/2, bend, p3/2, freq)
  sig:a   = pluck(env, pitch, freq, start, method)
  outall(sig)
endin

instr 117
  amp:i     = p4
  freq:i    = p5
  window:i  = p6
  attack:i  = p7
  release:i = p8
  bend:i    = p9

  pitch:k    = linseg(freq, p3/2, bend, p3/2, freq)
  density:k  = line(p10, p3, p11)
  ampOff:k   = line(p12, p3, p13)
  pitchOff:k = expon(p14, p3, p15)
  grainDur:k = expon(p16, p3, p17)

  grains:a = grain(amp, pitch, density, ampOff, pitchOff, grainDur, Sine, window, 1)
  outall(linen(grains, attack, p3, release))     // the signal goes through the envelope
endin

instr 118
  amp:i    = p4
  freq:i   = p5
  sample:i = p6
  envTab:i = p7

  env:a   = poscil(amp, 1/p3, envTab)          // one cycle per note
  pitch:k = expseg(freq, p3/3, p8, p3/3, p9, p3/3, freq)
  sig:a   = loscil:a(1, pitch, sample, 440)
  outall(sig * env)
endin

instr 119
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  envTab:i  = p7
  repeats:i = p8                      // envelopes per note
  carrier:i = p9
  mod:i     = p10

  env:a   = poscil(amp, repeats/p3, envTab)
  index:k = line(p11, p3, p12)
  sig:a   = foscili(env, freq, carrier, mod, index, wave)
  outall(sig)
endin

</CsInstruments>
<CsScore>
// instr 113: Simple Oscil with Envelope
//ins  strt  dur  amp  frq    wave  atk  rel
i 113  0     2    0.3  440    1     1    1
i 113  2.5   2    0.3  220    2     .01  1.99
i 113  5     4    0.3  110    2     3.9  .1
i 113  10    10   0.3  138.6  2     9    1
i 113  10    10   0.3  329.6  1     5    5
i 113  10    10   0.3  440    1     1    9

// instr 114: Sweeping FM with Envelope
//ins  strt  dur  amp  frq    wave  atk  rel  fc  fm  indx1  indx2
i 114  21    3    0.3  440    1     1    1    1   1   6      1
i 114  24.5  3    0.3  220    1     .1   2.9  1   .5  1      6
i 114  28    3    0.3  110    1     .1   .1   1   3   10     1
i 114  32    10   0.3  130.8  1     9    1    1   9   1      7
i 114  32    10   0.3  329.6  1     1    9    1   1   9      1
i 114  32    10   0.3  440    1     5    5    .5  1   3      2

// instr 115: Sweeping Buzz with Envelope
//ins  strt  dur  amp  frq    wave  atk  rel  #harm1  #harm2
i 115  43    3    0.3  440    1     1    1    30      2
i 115  47.5  3    0.3  220    1     2    .1   2       30
i 115  51    3    0.3  110    1     .01  .01  20      6
i 115  55    10   0.3  130.8  1     .01  .01  1       15
i 115  55    10   0.3  311.1  1     8    1    33      2
i 115  55    10   0.3  440    1     5    .5   3       11

// instr 116: Bending Strings with Envelope
//ins  strt  dur  amp  frq    wave  atk  rel  meth  bend
i 116  66    3    0.9  440    0     .6   .1   1     329.6
i 116  69.5  3    0.9  220    0     1    .1   1     138.6
i 116  72    3    0.3  110    0     .05  1    1     220
i 116  76    10   0.9  138.6  0     .2   1    1     220
i 116  76    10   0.9  329.6  0     .3   1    1     220
i 116  76    10   0.9  440    0     .4   .1   1     220

// instr 117: Grains through an Envelope
//ins  strt  dur  amp    frq   env  atk  rel  bend  dens1  dens2  ampof1  ampof2  pchof1  pchof2  gdur1  gdur2
i 117  87    5    0.028  440   3    1    .1   430   12000  4000   0.0033  0.0014  .01     .05     .1     .01
i 117  93    10   0.12   1760  3    5    .1   60    5      200    0.015   0.03    10      20000   1      .01

// instr 118: Loscil with Oscil Envelope
//ins  strt   dur   amp  frq1   sample  envfn  frq2  frq3
i 118  104    2.31  0.9  440    4       7      430   450
i 118  107    4.62  0.9  220    4       8      225   215
i 118  112    2.28  0.3  442    5       6      444   438
i 118  112.3  2.28  0.3  438    5       6      441   435
i 118  112.8  2.1   0.3  450    5       6      460   445
i 118  115    4.62  0.3  219    4       3      221   218
i 118  115    4.62  0.3  440    4       7      438   442
i 118  115.5  2.31  0.3  554.4  4       8      550   560
i 118  116    2.31  0.3  659.2  4       7      640   666
i 118  118    3     0.6  440    5       6      439   441

// instr 119: Retriggering FM with Oscil Envelope
//ins  strt  dur  amp   frq    wave  envfn  repeat  fc  fm  indx1  indx2
i 119  122   3    0.3   440    1     8      30      1   1   10     1
i 119  126   3    0.3   220    1     7      15      1   .5  1      10
i 119  130   3    0.3   110    1     2      12      1   3   20     1
i 119  134   20   0.15  110.9  1     8      100     1   1   3      20
i 119  136   12   0.15  329.6  1     7      94      1   1   15     6
i 119  138   12   0.15  659.2  1     2      70      1   .5  3      14
i 119  140   12   0.15  329.6  1     7      67      4   1   10     2
i 119  142   12   0.15  130.8  1     8      56      1   1   1      11
i 119  144   10   0.15  440    1     2      41      1   2   20     3

</CsScore>
</CsoundSynthesizer>
