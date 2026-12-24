<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot10.csd: Scanned Toot 10: Damping
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idisp     =         0
icondfn   =         p7
imasf     =         p8
ivelf     =         p9
ispgmtrxf =         p10
icntrf    =         p11
idampf    =         p12
kspgstf   line      p13, p3, p14
kmasf     line      p15, p3, p16
kcntr     line      p17, p3, p18
iscnrat   =         p19
kdamp     line      p20, p3, p21
a0        =         0
; icondfn,iscnrat,ivelf,imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, idisp, id
          scanu     icondfn, iscnrat, ivelf, imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, .4, .5, .5, 0, a0, idisp, 1
; scans    kamp,  kfreq, itrj, iid
a1        scans     ampdb(p4), cpspch(p5), 7, 1, 3
a1        dcblock   a1
          outall    a1/32768
          endin
</CsInstruments>
<CsScore>
; Initial Condition/State
f 1 0 128 7 0 60 0 2 1 2 0 60 0
f 11 0 128 7 0 30 0 2 1 2 0 30 0 30 0 2 -1 2 0 30 0
f 111 0 128 10 1 0 0 0 1 0 0 0 1
f 1111 0 128 10 1
; Initial Masses
f 2 0 128 -7 1 128 1
; Dynamic Masses
f 22 0 128 -7 1 128 .9
f 222 0 128 -7 1 128 .8
f 2222 0 128 -7 1 128 .6
; Spring matrix
f 3 0 16384 -23 "128-string"
f 33 0 16384 -23 "128-stringcircular"
f 333 0 16384 -23 "128x8-cylinder"
f 3333 0 16384 -23 "128x8-torus"
f 33333 0 16384 -23 "128x8-grid"
; Centering Force
f 4 0 128 -7 0 64 2 64 0
f 44 0 128 -7 0 64 6 64 0
f 444 0 128 -7 0 64 12 64 0
f 4444 0 128 -7 0 64 20 64 0
; Damping
f 5 0 128 -7 1 128 1
f 55 0 128 -7 .01 64 1 64 .01
f 555 0 128 -7 1 128 .0001
; Initial Velocity
f 6 0 128 -7 0 128 0
f 66 0 128 -7 0 128 .02
f 666 0 128 -7 .02 128 0
f 6666 0 128 -7 .01 128 .01
; Trajectory
f 7 0 128 -7 0 128 128
; Pluck
f 8 0 128 7 0 60 0 2 1 2 0 60 0
; Sine wave
f 9 0 1024 10 1
; DAMPING STUDY - DYNAMIC
i 1 0 2  80 7.00 1 1    2 6    3    4    5   .2 .2 2 2 .2  .2   .05 -.05 -.5
i 1 + .  80 7.07 1 1    2 6    3    4    55  .2 .2 2 2 1   3    .01 -.4  -.01
i 1 + 5  80 8.00 1 1    2 6    3    4    555 .2 .2 2 2 2   1    .1  -.1  -.01
i 1 + 2  80 7.00 1 11   2 66   33   44   5   .2 .2 2 2 .2  .4   .05 -.2  -.02
i 1 + .  80 7.07 1 11   2 66   33   44   55  .2 .2 2 2 .4  .8   .03 -.01 -.3
i 1 + 5  80 8.00 1 11   2 66   33   44   555 .2 .2 2 2 .3  .01  .01 -.04 -.2
i 1 + 2  80 7.00 1 111  2 666  333  444  5   .2 .2 2 2 .1  .2   .1  -.3  -.03
i 1 + .  80 7.07 1 111  2 666  333  444  55  .2 .2 2 2 .01 .2   .2  -.03 -.1
i 1 + 5  80 8.00 1 111  2 666  333  444  555 .2 .2 2 2 .5  .01  .02 -.2  -.05
i 1 + 2  80 7.00 1 1111 2 6666 3333 4444 5   .2 .2 2 2 .1  .3   .06 -.02 -.04
i 1 + .  80 7.07 1 1111 2 6666 3333 4444 55  .2 .2 2 2 .01 .02  .02 -.5  -.03
i 1 + 20 80 8.00 1 1111 2 6666 3333 4444 555 .2 .2 2 2 .1  .001 .1  -.01 -.4
e
</CsScore>
</CsoundSynthesizer>
