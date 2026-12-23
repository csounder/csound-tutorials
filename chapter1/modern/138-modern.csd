<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 138-modern.csd - Sweeping FM with Vibrato and Panning
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

reverbBus@global:a = init(0)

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

instr 199                             // global reverb
  revTime:i = p4
  highCut:i = p5

  outall(nreverb(reverbBus, revTime, highCut))
  reverbBus = 0
endin

</CsInstruments>
<CsScore>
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

</CsScore>
</CsoundSynthesizer>
