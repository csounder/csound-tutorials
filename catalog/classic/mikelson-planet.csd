<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-planet.csd: The planet Opcode
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         p3
iamp      =         p4
km1       =         p5
km2       =         p6
ksep      =         p7
ix        =         p8
iy        =         p9
iz        =         p10
ivx       =         p11
ivy       =         p12
ivz       =         p13
ih        =         p14
ifric     =         p15

kamp      linseg    0, .002, iamp, idur-.004, iamp, .002, 0

ax, ay, az planet    km1, km2, ksep, ix, iy, iz, ivx, ivy, ivz, ih, ifric

          outs      ax*kamp, ay*kamp

          endin
</CsInstruments>
<CsScore>
;   Sta Dur Amp  M1  M2  Sep X Y  Z VX VY VZ  h  Frict
i 1 0   1   .153 .5  .35 2.2 0 .1 0 .5 .6 -.1 .5 -0.1
i 1 +   .   .    .5  0   0   0 .1 0 .5 .6 -.1 .5 0.1
i 1 .   .   .    .4  .3  2   0 .1 0 .5 .6 -.1 .5 0.0
i 1 .   .   .    .3  .3  2   0 .1 0 .5 .6 -.1 .5 0.1
i 1 .   .   .    .25 .3  2   0 .1 0 .5 .6 -.1 .5 1.0
i 1 .   .   .    .2  .5  2   0 .1 0 .5 .6 -.1 .1 1.0
</CsScore>
</CsoundSynthesizer>
