<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot00.csd: Scanned Toot 0: Four Ways to Pluck
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icondfn   =         p7
ispgmtrxf =         p8
a0        =         0
; icondfn,scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     icondfn, .015, 6, 2, 3, 4, 5, 2, .2, .15, -.05, .1, .5, .5, 0, a0, 0, 1
; scans      kamp,      kfreq, itrj, iid
a1        scans     ampdb(p4), cpspch(p5), 7, 1, 3
a1        dcblock   a1
          outall    a1/65536
          endin
</CsInstruments>
<CsScore>
; Initial Condition/State
f 1 0 128 7 0 60 0 2 1 2 0 60 0  ; pluck in center
f 11 0 128 7 0 30 0 2 1 2 0 30 0 30 0 2 -1 2 0 30 0  ; pluck up and down on both sides
f 111 0 128 10 1 0 0 0 1 0 0 0 1  ; pulse-wave
f 1111 0 128 10 1  ; sinewave
; Initial Masses
f 2 0 128 -7 1 128 1
; Spring matrix
f 3 0 16384 -23 "128-stringcircular"
; Centering force
f 4 0 128 -7 10 64 1 64 40
; Damping
f 5 0 128 -7 .01 128 1
; Initial velocity
f 6 0 128 -7 0 128 0
; Trajectory
f 7 0 128 -7 0 128 128
; Pluck
f 8 0 128 7 0 60 0 2 1 2 0 60 0
; Sine wave
f 9 0 1024 10 1
; initial conditions
i 1 0 2  90 7.00 1 1    2
i 1 + .  90 7.07 1 1    2
i 1 + 5  90 8.00 1 1    2
i 1 + 2  90 7.00 1 11   2
i 1 + .  90 7.07 1 11   2
i 1 + 5  90 8.00 1 11   2
i 1 + 2  90 7.00 1 111  2
i 1 + .  90 7.07 1 111  2
i 1 + 5  90 8.00 1 111  2
i 1 + 2  90 7.00 1 1111 2
i 1 + .  90 7.07 1 1111 2
i 1 + 12 90 8.00 1 1111 2
e
</CsScore>
</CsoundSynthesizer>
