<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-planet-modern.csd: The planet Opcode
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  dur:i = p3
  iamp:i = p4
  km1:k = p5
  km2:k = p6
  sep:k = p7
  ix:i = p8
  iy:i = p9
  iz:i = p10
  ivx:i = p11
  ivy:i = p12
  ivz:i = p13
  ih:i = p14
  fric:i = p15

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)

  ax:a, ay:a, az:a planet km1, km2, sep, ix, iy, iz, ivx, ivy, ivz, ih, fric

  outs ax * kamp, ay * kamp

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp  M1  M2  Sep X Y  Z VX VY VZ  h  Frict
i 1 0   1   .153 .5  .35 2.2 0 .1 0 .5 .6 -.1 .5 -0.1
i 1 +   .   .    .5  0   0   0 .1 0 .5 .6 -.1 .5 0.1
i 1 .   .   .    .4  .3  2   0 .1 0 .5 .6 -.1 .5 0.0
i 1 .   .   .    .3  .3  2   0 .1 0 .5 .6 -.1 .5 0.1
i 1 .   .   .    .25 .3  2   0 .1 0 .5 .6 -.1 .5 1.0
i 1 .   .   .    .2  .5  2   0 .1 0 .5 .6 -.1 .1 1.0
</CsScore>
</CsoundSynthesizer>
