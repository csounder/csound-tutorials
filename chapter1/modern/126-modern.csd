<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 126-modern.csd - Simple Delayed Vibrato
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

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

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   atk   rel  vibdel  vibdep  vibfrq  #harm
i 126  0     2.2  -20   6.09  .1    .3   1       6       5       10
i 126  2     2.2  -17   6.11  .2    .4   .5      5       6       9
i 126  4     2.2  -13   7.01  .01   .5   .8      4       5       12
i 126  6     2.2  -10   7.02  .3    .3   1.6     7       7       6
i 126  8     6.2  -20   6.04  1.5   .3   2       6       4.7     8
i 126  8     6.2  -17   6.08  .9    .4   1.5     5       6       11
i 126  8     6.2  -13   6.11  3.01  .5   .18     4       5       5
i 126  8     6.2  -10   7.04  2.4   .3   3.6     5.3     5.6     7

</CsScore>
</CsoundSynthesizer>
