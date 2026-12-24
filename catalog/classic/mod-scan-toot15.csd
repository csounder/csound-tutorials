<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot15.csd: Scanned Toot 15: Four Paths through the String
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a0        =         0
; icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     1, .01, 6, 2, p5, 4, 5, 2, .01, .4, -.1, .1, .5, 0, 0, a0, 0, 0
a1        scans     30000, 220, p4, 0
a1        dcblock   a1
          outall    a1/32768
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 0 64 1 64 0
; Masses
f 2 0 128 -7 1 128 1
; Spring matrix
f 3 0 16384 -23 "128-string"
f 33 0 16384 -23 "128-stringcircular"
f 333 0 16384 -23 "128x8-cylinder"
f 3333 0 16384 -23 "128x8-torus"
f 33333 0 16384 -23 "128x8-grid"
; Centering force
f 4 0 128 -7 0 128 2
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
f 6 0 128 -7 -.0 128 .0
; Trajectory
f 77 0 128 -7 0 128 128
f 777 0 128 -23 "128-spiral-8x16x128x2x1over2"
f 7777 0 128 -5 1 128 128

i 1 0 4 77   3
i 1 + . 777  3
i 1 . . 7777 3
i 1 . . 77   33
i 1 . . 777  33
i 1 . . 7777 33
i 1 . . 77   333
i 1 . . 777  333
i 1 . . 7777 333
e
</CsScore>
</CsoundSynthesizer>
