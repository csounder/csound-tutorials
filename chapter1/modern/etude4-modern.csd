<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// etude4-modern.csd - Mixing, Chorusing, Tremolo and Vibrato
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Voice@global:i      = ftgen(5, 0, 0, 1, "hellorcb.aif", 0, 0, 0)
Attack1@global:i    = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Attack2@global:i    = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)
Piano@global:i      = ftgen(11, 0, 0, 1, "piano.aif", 0, 0, 0)
Marimba@global:i    = ftgen(12, 0, 0, 1, "marimba.aif", 0, 0, 0)
Brass@global:i      = ftgen(13, 0, 0, 1, "brass.aif", 0, 0, 0)
Violin@global:i     = ftgen(14, 0, 0, 1, "violin.aif", 0, 0, 0)
Decay@global:i      = ftgen(15, 0, 512, 5, 1, 64, .7, 136, .65, 312, .001)
Triangle@global:i   = ftgen(16, 0, 513, 7, 0, 256, 1, 256, 0)
Pulse@global:i      = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)
OnePulse@global:i   = ftgen(18, 0, 513, 7, 0, 10, 1, 502, 0)

instr 120
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  below:a = poscil(env, freq * 0.99, wave)
  above:a = poscil(env, freq * 1.01, wave)
  mid:a   = poscil(env, freq, wave)
  outall(below + above + mid)
  // display(env, p3)
endin

instr 121
  amp:i     = p4
  freq:i    = cpspch(p5)
  envTab:i  = p6
  sample1:i = p7
  gain1:i   = p8
  sample2:i = p9
  gain2:i   = p10
  middleC:i = cpspch(8.00)            // the pitch of the recordings

  env:a  = poscil(amp, 1/p3, envTab)
  one:a  = loscil:a(gain1, freq, sample1, middleC)
  two:a  = loscil:a(gain2, freq * 1.02, sample2, middleC)
  outall((one + two) * env)
endin

instr 122
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  index1:i    = p10
  index2:i    = p11

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  index:k     = expon(index1, p3, index2)
  harmonics:k = expon(20, p3, 1)

  fm:a      = foscili(env, freq, 1, 1, index, wave)
  pulses:a  = buzz(env, freq * 0.99, harmonics + 1, wave)
  string1:a = pluck(amp, freq * 0.5, freq, 0, 1)
  outall(fm + pulses + string1)
  // dispfft(fm + pulses + string1, 0.25, 1024)
endin

instr 123
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth:i  = p10
  modFreq:i   = p11
  modTab:i    = p12

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  tremolo:a = poscil(modDepth, modFreq, modTab)
  sig:a     = poscil(tremolo, freq, wave)
  outall(sig * env)
endin

instr 124
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth1:i = p10
  modDepth2:i = p11
  modFreq1:i  = cpspch(p12)
  modFreq2:i  = cpspch(p13)
  modTab:i    = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  modDepth:k = expon(modDepth1, p3, modDepth2)
  modFreq:k  = line(modFreq1, p3, modFreq2)
  lfo1:a     = poscil(modDepth, modFreq, modTab)
  sig:a      = poscil(lfo1, freq, wave)
  outall(sig * env)
endin

instr 125
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  sample:i    = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth1:i = p10
  modDepth2:i = p11
  modFreq1:i  = cpspch(p12)
  modFreq2:i  = cpspch(p13)
  modTab:i    = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  modDepth:k = expon(modDepth1, p3, modDepth2)
  modFreq:k  = line(modFreq1, p3, modFreq2)
  lfo1:a     = poscil(modDepth, modFreq, modTab)
  sig:a      = loscil:a(1, freq, sample, 440)
  outall(sig * lfo1 * env)
endin

instr 126
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  attack:i    = p6
  release:i   = p7
  delay:i     = p8
  vibDepth:i  = p9
  vibRate:i   = p10
  harmonics:i = p11

  env:a   = linen(amp, attack, p3, release)
  swell:k = linseg(0, delay, 1, p3 - delay, 0.3)
  vib:k   = lfo(swell * vibDepth, vibRate)
  sig:a   = buzz(env, freq + vib, harmonics, Sine)
  outall(sig)
endin

instr 127
  amp:i      = ampdbfs(p4)
  freq:i     = cpspch(p5)
  attack:i   = p6
  release:i  = p7
  delay:i    = p8
  vibDepth:i = p9
  vibRate:i  = p10
  modFreq1:i = cpspch(p11)
  modFreq2:i = cpspch(p12)
  index1:i   = p13
  index2:i   = p14

  env:a     = linen(amp, attack, p3, release)
  swell:k   = linseg(0, delay, 1, p3 - delay, 0.3)
  vib:k     = lfo(swell * vibDepth, vibRate)
  modFreq:k = line(modFreq1, p3, modFreq2)
  index:k   = linseg(index1, p3/2, index2, p3/2, index1)

  mod:a     = poscil(index * freq, modFreq)
  string1:a = pluck(amp, freq + vib, freq, 0, 1)
  fm:a      = poscil(env, freq + vib + mod)
  outall(fm + string1)
endin

</CsInstruments>
<CsScore>
// instr 120: Simple Chorusing
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn
i 120  0     2    -17   6.09  2     .5   1    9
i 120  2     2    -14   6.08  2     .5   1    10
i 120  4     2    -13   6.06  2     .5   1    9
i 120  6     2    -8    6.04  2     .5   1    10
i 120  8     5    -15   5.09  2     .5   1    9
i 120  8.2   5    -16   6.04  2     .5   1    10
i 120  8.4   5    -20   7.01  2     .5   1    9
i 120  8.6   5    -22   8.09  2     .5   1    10

// instr 121: Two Samples through an Envelope
//ins  strt  dur  amp  frq   envfn  wav1  gain1  wav2  gain2
i 121  14    .4   .1   8.09  15     11    1      12    1
i 121  14.3  .4   .2   8.07  15     11    1      12    .9
i 121  14.6  .4   .3   8.05  15     11    1      12    .8
i 121  14.9  .4   .4   8.04  15     11    1      12    .7
i 121  15.2  .4   .1   8.02  15     14    1      12    .6
i 121  15.5  .4   .2   8.04  15     14    1      12    1
i 121  15.8  .4   .3   8.05  15     14    1      12    .9
i 121  16.1  .4   .4   8.08  15     14    1      12    .8
i 121  16.4  .4   .1   8.09  15     13    1      12    .7
i 121  16.7  .4   .2   8.04  15     13    1      12    .6
i 121  17    .4   .3   8.00  15     13    1      12    1
i 121  17.3  .4   .4   7.09  15     13    1      12    .9
i 121  18    .7   .2   6.09  15     11    1      12    .8
i 121  18.1  .6   .2   7.04  15     13    1      12    .7
i 121  18.2  .5   .2   8.00  15     14    1      12    .6
i 121  18.3  .4   .2   8.09  15     14    1      12    1

// instr 122: Simple Spectral Fusion
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  indx1  indx2
i 122  20    4    -20   7.09  1     .01  .2   10     1      30
i 122  24.5  5    -20   7.00  1     1    .1   9      10     60
i 122  30    10   -20   5.09  1     3    2    10     60     3
i 122  33    7    -24   7.04  1     .5   1    9      3      100

// instr 123: Amplitude Modulation
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn
i 123  40    2    -10   8.09  2     .01  .01  9      1       4       16
i 123  43    2    -10   8.07  2     .01  .01  9      1       4       17
i 123  46    10   -10   8.05  2     .01  .01  9      1       3       16
i 123  48    8    -10   8.00  2     .01  .01  9      1       4       18
i 123  50    6    -10   7.09  2     .01  .01  9      1       5       17
i 123  52    4    -10   6.05  2     .01  .01  9      1       2       18

// instr 124: Sweeping Amplitude Modulation
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 124  57    .6   -20   8.09  1     .01  .01  10     10     1      9.00    8.09    1
i 124  58    .5   -20   8.07  1     .01  .01  10     10     5      5.00    7.07    1
i 124  59    .4   -20   7.05  1     .02  .02  10     10     8      12.05   6.04    1
i 124  60    .7   -20   6.00  1     .03  .03  10     5      10     4.00    14.00   1

// instr 125: Amplitude Modulated Sample
//ins  strt  dur  dBFS  frq   sample  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 125  61    9.7  -20   8.09  5       .01  .01  10     10     1      1.09    10.09   1
i 125  71    9.7  -20   8.09  5       .01  .01  10     1      10     10.09   1.09    1

// instr 126: Simple Delayed Vibrato
//ins  strt  dur  dBFS  frq   atk   rel  vibdel  vibdep  vibfrq  #harm
i 126  82    2.2  -20   6.09  .1    .3   1       6       5       10
i 126  84    2.2  -17   6.11  .2    .4   .5      5       6       9
i 126  86    2.2  -13   7.01  .01   .5   .8      4       5       12
i 126  88    2.2  -10   7.02  .3    .3   1.6     7       7       6
i 126  90    6.2  -20   6.04  1.5   .3   2       6       4.7     8
i 126  90    6.2  -17   6.08  .9    .4   1.5     5       6       11
i 126  90    6.2  -13   6.11  3.01  .5   .18     4       5       5
i 126  90    6.2  -10   7.04  2.4   .3   3.6     5.3     5.6     7

// instr 127: FM and Pluck with Delayed Vibrato
//ins  strt    dur    dBFS  frq   atk  rel  vibdel  vibdep  vibfrq  modfr1  modfr2  indx1  indx2
i 127  97      3.1    -14   7.09  .01  .3   1.2     6       5       7.10    7.09    10     4
i 127  100     3.1    -14   6.04  .1   .4   2.2     4       7       6.04    8.03    2      12
i 127  103     3.1    -14   5.09  .31  .5   3       5       7       10.09   5.09    7      3
i 127  106     14     -20   5.09  2    5    7       10      36      4.02    12.03   40     20
i 127  106.06  13.94  -20   6.09  1    5    9       14      56      4.03    12.02   30     10
i 127  106.1   13.9   -20   7.09  .5   5    11      18      86      4.04    12.01   15     30

</CsScore>
</CsoundSynthesizer>
