<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 140-modern.csd - Dual Mono: Pluck and Buzz
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

reverbBus@global:a = init(0)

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

instr 199                             // global reverb
  revTime:i = p4
  highCut:i = p5

  outall(nreverb(reverbBus, revTime, highCut))
  reverbBus = 0
endin

</CsInstruments>
<CsScore>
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

</CsScore>
</CsoundSynthesizer>
