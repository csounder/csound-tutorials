<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-midi-path.csd: Scanned MIDI 3: Reading in a Spiral
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         20000*p5/127
a0        =         0
; icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     1, .01, 6, 2, 3, 4, 5, 2, .01, .4, -.1, .1, .5, 0, 0, a0, 0, 0
a1        scans     iamp, icps, 77, 0
          outall    a1/47490
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 0 64 1 64 0
; Masses
f 2 0 128 -7 1 128 1
; Spring matrices
f 3 0 16384 -23 "string-128"
; Centering force
f 4 0 128 -7 0 128 2
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
f 6 0 128 -7 -.0 128 .0
; Trajectory
f 77 0 128 -23 "spiral-8x16x128x2x1over2"

; Basic midi instruments with complex scanning trajectory

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
