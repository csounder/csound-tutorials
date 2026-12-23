<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// etude6-modern.csd - Reverb and Panning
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
Pulse@global:i      = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)

combBus@global:a   = init(0)
reverbBus@global:a = init(0)

instr 137
  amp:i      = ampdbfs(p4)
  freq:i     = cpspch(p5)
  sample:i   = p6
  attack:i   = p7
  release:i  = p8
  revSend:i  = p9
  combSend:i = p10

  env:a = linen(amp, attack, p3, release)
  sig:a = loscil:a(1, freq, sample, 440) * env
  outall(sig)
  reverbBus += sig * revSend
  combBus   += sig * combSend
endin

instr 198                             // global echo
  ringTime:i = p4
  loopTime:i = p5

  env:a = linen(1, .01, p3, .01)
  outall(comb(combBus, ringTime, loopTime) * env)
endin

instr 138
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  carrier:i   = p6
  mod:i       = p7
  attack:i    = p8
  release:i   = p9
  index1:i    = p10
  index2:i    = p11
  indexTime:i = p12
  vibDepth:i  = p13
  vibRate:i   = p14
  pan:i       = p15                   // 1 = left, 0 = right
  revSend:i   = p16

  env:k   = expseg(.00001, attack, amp, p3/9, amp * .6, p3 - (attack + release + p3/9), amp * .7, release, .00001)
  vib:k   = lfo(vibDepth, vibRate)
  index:k = expon(index1, indexTime, index2)
  sig:a   = foscili(env, freq + vib, carrier, mod, index, Sine)
  out(sig * pan, sig * (1 - pan))
  reverbBus += sig * revSend
endin

opcode Cascade(in:a, cutoff:k, poles:i):(a)
  out1:a = tone(in, cutoff)
  if poles > 1 then
    out1 = Cascade(out1, cutoff, poles - 1)
  endif
  xout(out1)
endop

instr 139
  amp:i     = p4
  noise:i   = p5
  attack:i  = p6
  release:i = p7
  revSend:i = linrand(.25)            // a new send and a new position for every note
  pan:i     = betarand(1, 1, 1)

  env:a    = linen(amp, attack, p3, release)
  cutoff:k = expon(p8, p3, p9)
  sig:a    = Cascade(rand:a(noise), cutoff, 4) * env
  out(sig * pan, sig * (1 - pan))
  reverbBus += sig * revSend
endin

instr 140
  amp:i     = ampdbfs(p4)
  freq:i    = cpspch(p5)
  attack:i  = p6
  release:i = p7
  revSend:i = p10

  harmonics:k = line(p8, p3, p9)
  left:a  = pluck(amp, freq, freq, Saw, 1) * linen:a(1, .001, p3, .1)
  right:a = buzz(linen:a(amp, attack, p3, release), freq, harmonics + 1, Sine)
  out(left, right)
  reverbBus += (left + right) * revSend
endin

instr 141
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth:i  = p10
  modRate:i   = p11
  modTab:i    = p12
  panRate:i   = p13
  revSend:i   = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  tremolo:k = poscil(modDepth, modRate, modTab)
  sig:a     = poscil(tremolo * env, freq, wave)

  pan:a = poscil(0.5, panRate) + 0.5   // the bipolar sine becomes unipolar
  out(sig * pan, sig * (1 - pan))
  reverbBus += sig * revSend
endin

instr 142
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth:i  = p10
  modRate:i   = p11
  modTab:i    = p12
  panRate:i   = p13
  revSend:i   = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  tremolo:k = poscil(modDepth, modRate, modTab)
  sig:a     = poscil(tremolo * env, freq, wave)

  pan:a = poscil(0.5, panRate) + 0.5
  out(sig * sqrt(pan), sig * sqrt(1 - pan))
  reverbBus += sig * revSend
endin

instr 143
  amp:i     = ampdbfs(p4)
  freq1:i   = cpspch(p5)
  freq2:i   = cpspch(p6)
  time1:i   = p7
  time2:i   = p8
  pan1:i    = p9
  panMid:i  = p10
  revSend:i = p11

  env:k  = linen(amp, .01, p3, .01)
  freq:k = linseg(freq1, time1, freq2, time2, freq1)
  pan:k  = limit(expseg(pan1, time1, panMid, time2, pan1), 0, 1)   // rounding must not carry it past 1
  sig:a  = pluck(env, freq, freq1, 0, 1)
  out(sig * sqrt(pan), sig * sqrt(1 - pan))
  reverbBus += sig * revSend
endin

instr 199                             // global reverb
  revTime:i = p4
  highCut:i = p5

  outall(nreverb(reverbBus, revTime, highCut))
  reverbBus = 0
endin

instr 200                             // runs last and empties the echo bus
  combBus = 0
endin

</CsInstruments>
<CsScore>
// instr 137: Global Reverb and Echo
//ins  strt  dur  rvbtim  hfroll
i 199  0     3    2.6     .1
i 199  3     9    8.6     .9
i 199  12    2    1.6     .5
i 199  46    6    4.6     .8

//ins  strt  dur  time  loop
i 198  15    10   10    .25
i 198  25    10   10    .56
i 198  35    5    5     .1
i 198  40    2.1  1     .01
i 198  42.2  3    3     .02
i 198  46    6    10    .8
i 198  46    6    10    .3
i 198  46    6    10    .5

//ins  strt  dur   dBFS  frq    sample  atk  rel  rvbsnd  cmbsnd
i 137  0     .4    -20   8.09   5       .01  .01  .3      0
i 137  3     .4    -20   8.085  5       .01  .01  .6      0
i 137  12    .4    -20   8.095  5       .01  .01  .1      0
i 137  15    .4    -20   8.08   5       .01  .01  0       .2
i 137  25    .4    -20   8.10   5       .01  .01  0       .4
i 137  35    .4    -20   8.10   5       .01  .01  0       .3
i 137  40    2.1   -10   8.105  5       .01  .01  0       .4
i 137  42.2  2.36  -10   8.085  5       .01  .01  0       .7
i 137  46    2.1   -20   8.09   5       .01  .01  .3      .6
i 137  47    2.1   -20   8.09   5       .01  .01  .5      .6

// empties the echo bus
i 200  0    52
s
f0 1
s
// instr 138: Sweeping FM with Vibrato and Panning
//ins  strt  dur  rvbtim  hfroll
i 199  0     22   1.3     .1

//ins  strt  dur  dBFS  frq   fc  fm  atk  rel  indx1  indx2  indxt  lfodep  lfofrq  pan  rvbsnd
i 138  0     2    -10   8.09  1   2   .01  .2   20     4      .5     7       5       1    .1
i 138  2     2    -10   .     2   1   .    .    10     1      .8     .       6       0    .2
i 138  5     .2   -10   .     1   2   .    .1   30     .      .01    9       4       1    .1
i 138  +     .    -11   .     2   1   .    .    <      <      <      <       <       <    <
i 138  +     .    -12   .     1   3   .    .    .      .      .      .       .       .    .
i 138  +     .    -13   .     3   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -14   .     1   4   .    .    .      .      .      .       .       .    .
i 138  +     .    -15   .     4   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -16   .     1   5   .    .    .      .      .      .       .       .    .
i 138  +     .    -17   .     5   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -18   .     1   6   .    .    .      .      .      .       .       .    .
i 138  +     1    -19   .     6   1   .    .    10     3      .2     4       10      0    .04
i 138  +     .2   -19   .     6   1   .    .    <      <      <      <       <       <    <
i 138  +     .    -18   .     1   6   .    .    .      .      .      .       .       .    .
i 138  +     .    -17   .     5   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -16   .     1   5   .    .    .      .      .      .       .       .    .
i 138  +     .    -15   .     4   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -14   .     1   4   .    .    .      .      .      .       .       .    .
i 138  +     .    -13   .     3   1   .    .    .      .      .      .       .       .    .
i 138  +     .    -12   .     1   3   .    .    .      .      .      .       .       .    .
i 138  +     .    -11   .     2   1   .    .    .      .      .      .       .       .    .
i 138  +     .2   -10   .     1   2   .    .1   30     1      .01    9       4       1    .1
i 138  +     2    -10   .     2   1   .    .2   10     4      .8     7       6       1    .2
i 138  2.5   4    -10   .     1   2   .    .    20     4      .5     .       5       0    .1
s
f0 1
s
// instr 139: Filtered Noise with Random Panning
//ins  strt  dur  rvbtim  hfroll
i 199  0     18   2.1     .8

//ins  strt  dur  amp  noise  atk  rel  cut1   cut2
i 139  0     .15  1    0.6    .01  .01  10000  50
i 139  +     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .5   .      .    .    100
i 139  .     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     3    1    .      .    .    10000
s
f0 1
s
// instr 140: Dual Mono: Pluck and Buzz
//ins  strt  dur   rvbtim  hfroll
i 199  0     11.1  1.1     .1

//ins  strt  dur  dBFS  frq   atk  rel  harm1  harm2  rvbsnd
i 140  0     1    -10   6.09  .01  .2   20     3      .2
i 140  +     .    -20   6.08  .01  .2   10     1      .1
i 140  .     .    -25   6.07  .01  .2   40     6      .2
i 140  .     .    -30   6.06  .01  .2   15     8      .1
i 140  .     .    -25   6.07  .01  .2   9      3      .2
i 140  .     .    -20   6.08  .01  .2   12     2      .1
i 140  .     .    -15   6.09  .01  .2   16     3      .2
i 140  .     1.5  -10   5.09  .01  .2   50     10     .4
s
f0 1
s
// instr 141: Amplitude Modulation LFO Panner
//ins  strt  dur  rvbtim  hfroll
i 199  0     18   2       .8

//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn  panfrq  rvbsnd
i 141  0     6    -10   8.09  2     .01  .01  9      1       4       17     1       .3
i 141  6     6    -20   7.09  2     .01  .01  9      1       8       17     .5      .2
i 141  12    6    -20   7.09  2     .01  .01  9      1       12      17     .25     .1
s
f0 1
s
// instr 142: Equal-Power LFO Panner
//ins  strt  dur  rvbtim  hfroll
i 199  0     18   2       .8

//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn  panfrq  rvbsnd
i 142  0     6    -10   8.09  2     .01  .01  9      1       4       17     1       .3
i 142  6     6    -20   7.09  2     .01  .01  9      1       8       17     .5      .2
i 142  12    6    -20   7.09  2     .01  .01  9      1       12      17     .25     .1
s
f0 1
s
// instr 143: Bending Strings with Envelope Panning
//ins  strt  dur  rvbtim  hfroll
i 199  0     12   1       .3

//ins  strt  dur  dBFS  frq1   frq2   tim1  tim2  pan1  pan2  rvbsnd
i 143  0     1.2  -10   8.09   8.04   .3    .9    1     .01   .01
i 143  1     1.1  -8    8.08   9.03   .4    .7    .01   1     .02
i 143  2     1.3  -6    8.10   9.06   1     .3    1     .4    .03
i 143  3     .9   -12   8.10   10.03  .89   .01   .2    1     .04
i 143  3.5   1    -19   7.09   7.06   .02   .78   .9    .3    .05
i 143  4.01  .7   -19   7.092  7.075  .5    .2    .2    1     .06
i 143  4.5   .6   -14   9.08   8.01   .2    .4    .01   .8    .07
i 143  5     .5   -6    8.00   8.07   .04   .46   .7    .5    .08
i 143  5.2   .8   -5    7.01   10.11  .1    .7    1     .01   .09
i 143  5.9   .3   -15   9.11   5.11   .05   .25   .1    .7    .1

</CsScore>
</CsoundSynthesizer>
