<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 127-modern.csd - FM and Pluck with Delayed Vibrato
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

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
//ins  strt  dur    dBFS  frq   atk  rel  vibdel  vibdep  vibfrq  modfr1  modfr2  indx1  indx2
i 127  0     3.1    -14   7.09  .01  .3   1.2     6       5       7.10    7.09    10     4
i 127  3     3.1    -14   6.04  .1   .4   2.2     4       7       6.04    8.03    2      12
i 127  6     3.1    -14   5.09  .31  .5   3       5       7       10.09   5.09    7      3
i 127  9     14     -20   5.09  2    5    7       10      36      4.02    12.03   40     20
i 127  9.06  13.94  -20   6.09  1    5    9       14      56      4.03    12.02   30     10
i 127  9.1   13.9   -20   7.09  .5   5    11      18      86      4.04    12.01   15     30

</CsScore>
</CsoundSynthesizer>
