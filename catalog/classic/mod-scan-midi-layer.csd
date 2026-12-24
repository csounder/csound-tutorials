<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-midi-layer.csd: Scanned MIDI 7: Two Strings in a Layer
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; layered with controllers plus new initial conditions (new ftables)
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         5000*p5/127
kc16      init      0.241496  ; controller 16, .01 to .5
kc17      init      2.38346   ; controller 17, .1 to 3
kc18      init      0.679528  ; controller 18, -.1 to 1
kc19      init      0.787402  ; controller 19, 0 to 1
kc73      init      4.3622    ; controller 73, 2 to 5
a0        =         0
ic80      =         0.368583  ; controller 80, .01 to 1
ic81      =         0.633622  ; controller 81, .01 to 1
ic82      =         0.86748   ; controller 82, .01 to 1
ic83      =         1.51677   ; controller 83, .01 to 3

kenv      mxadsr    ic80, ic81, ic82, ic83
; icondfunc, scnrat,   ivelf,  imasf, ispgmatrxf,  icntrf, idampf, kmas,  kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     1, .04, 6, 2, 3, 4, 5, 3, .4, 1, -1, .4, .5, 0, 0, a0, 0, 1
a2        scans     iamp, icps*2, 77, 1
a2        dcblock   a2
          scanu     -111, .09, 666, 222, 333, 444, 555, kc73, kc16, kc17, kc18, .3, .1, kc19, 0, a0, 0, 2
a3        scans     iamp, icps, 777, 2
a3        dcblock   a3
          outall    ((a3+a2)*kenv)/8856
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 10 1 0 0 0 1 0 0 0 1
f 111 0 128 -7 0 32 1 32 0 64 0
; Masses
f 2 0 128 -7 2 128 3
f 222 0 128 -7 .99 128 1
; Spring matrices
f 3 0 16384 -23 "circularstring-128"
f 333 0 16384 -23 "grid-128x8"
; Centering force
f 4 0 128 -7 1 128 .6
f 444 0 128 -7 .1 128 .2
; Damping
f 5 0 128 -7 .2 128 .2
f 555 0 128 -7 -1 128 .2
; Initial velocity
f 6 0 128 -7 -.02 128 .01
f 666 0 128 -7 -.01 128 .01
; Trajectories
f 77 0 128 -23 "spiral-8x16x128x2x1over2"
f 777 0 128 -7 0 128 128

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
