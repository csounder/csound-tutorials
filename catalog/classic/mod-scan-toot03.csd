<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot03.csd: Scanned Toot 3: Strings, Grids, Cylinders
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idisp     =         1
icondfn   =         p7
imasf     =         p8
ivelf     =         p9
ispgmtrxf =         p10
a0        =         0
; icondfn, scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, idisp, id
          scanu     icondfn, .05, ivelf, imasf, ispgmtrxf, 4, 5, 2, .2, .2, -.05, .1, .5, .5, 0, a0, idisp, 1
; scans      kamp,      kfreq, itrj, iid
a1        scans     ampdb(p4), cpspch(p5), 7, 1
a1        dcblock   a1
          outall    a1/39010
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
f 22 0 128 -7 1 128 .9
f 222 0 128 -7 1 128 .8
f 2222 0 128 -7 1 128 .6
; Spring matrix
f 3 0 16384 -23 "128-string"
f 33 0 16384 -23 "128-stringcircular"
f 333 0 16384 -23 "128x8-cylinder"
f 3333 0 16384 -23 "128x8-torus"
f 33333 0 16384 -23 "128x8-grid"
; Centering force
; f4 0 128 -7 1 128 1
f 4 0 128 -7 1 64 0 64 1
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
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
; SPRING MATRIX STUDY
i 1 0 2  90 7.00 1 1    2 6 33
i 1 + .  90 7.07 1 1    2 6 333
i 1 + 5  90 8.00 1 1    2 6 33333
i 1 + 2  90 7.00 1 111  2 6 33
i 1 + .  90 7.07 1 111  2 6 333
i 1 + 5  90 8.00 1 111  2 6 33333
i 1 + 2  90 7.00 1 1111 2 6 33
i 1 + .  90 7.07 1 1111 2 6 333
i 1 + 12 90 8.00 1 1111 2 6 33333
e
</CsScore>
</CsoundSynthesizer>
