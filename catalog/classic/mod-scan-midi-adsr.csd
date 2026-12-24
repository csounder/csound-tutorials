<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-midi-adsr.csd: Scanned MIDI 1: With an Envelope
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1            ; controllable scanner with adsr envelope
icps      =         cpsmidinn(p4)
iamp      =         30000*p5/127
kc16      init      0.321811     ; controller 20, .01 to 1
kc17      init      0.551181     ; controller 21, 0 to 1
kc18      init      -0.00787402  ; controller 22, -1 to .5
kc19      init      0.503937     ; controller 23, 0 to 1
kc73      init      13.6008      ; controller 24, 1.1 to 20
ic80      =         0.165906     ; controller 12, .01 to 1
ic81      =         0.477717     ; controller 10, .01 to 1
ic82      =         0.711575     ; controller 8, .01 to 1
ic83      =         1.32843      ; controller 17, .01 to 3
kenv      mxadsr    ic80, ic81, ic82, ic83
a0        =         0
; icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     1, .01, 6, 2, 33, 4, 5, kc73, kc16, kc17, kc18, .1, .3, kc19, 0, a0, 0, 0
a1        scans     iamp, icps, 7, 0, 4
a1        dcblock   a1
a1        butterlp  a1, 1000
          outall    (a1*kenv)/7802
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 0 64 1 64 0
f 11 0 128 7 0 32 1 32 0 32 1 32 0
f 111 0 128 10 1
; Masses
f 2 0 128 -7 1 128 1
f 22 0 128 -7 1 128 .6
; Centering force
f 4 0 128 -7 0 128 2
f 44 0 128 -7 2 64 0 64 2
; Damping
f 5 0 128 -7 1 128 1
f 55 0 128 -7 1 128 .9
; Initial velocity
f 6 0 128 -7 -.0 128 .0
f 66 0 128 -7 -.1 128 .1
; Trajectories
f 7 0 128 -7 0 128 128
f 77 0 128 -23 "spiral-8x16x128x2x1over2"
f 777 0 128 -5 .1 128 128
; Spring matrices
f 3 0 16384 -23 "string-128"
f 33 0 16384 -23 "circularstring-128"
f 333 0 16384 -23 "cylinder-128x8"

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
