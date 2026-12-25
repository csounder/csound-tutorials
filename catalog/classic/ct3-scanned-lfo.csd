<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-scanned-lfo.csd: Scanned String with an LFO
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127
kc16      init      0.318661  ; controller 10, .01 to .5
kc17      init      1.24173   ; controller 11, .1 to 3
kc18      init      0.246457  ; controller 12, -.1 to 1
kc19      init      0.275591  ; controller 13, 0 to 1
kc73      init      3.41732   ; controller 14, 2 to 5
; lfo
kc75      init      39.3701   ; controller 15, 0 to 100
kc76      init      0.472441  ; controller 16, 0 to 20
ic72      =         1.37795   ; controller 17, 0 to 5
; adsr
ic80      =         0.282835  ; controller 7, .01 to 1
ic81      =         0.516693  ; controller 1, .01 to 1

kenv      mxadsr    ic80, ic81, .6, .2
kvib      lfo       kc75, kc76, int(ic72)
a0        =         0
; icondfunc, scnrat,ivelf,imasf,ispgmatrxf,icntrf,idampf,kmas,kspgstf,kcntr,kdamp,ilplkpos,irplkpos,kpos,kstrngth,ain,disp,id
          scanu     -1, .05, 6, 2, 3, 4, 5, kc73, kc16, kc17, kc18, .1, .3, kc19, 0, a0, 0, 0
a1        scans     iamp, icps+kvib, 7, 0
          outall    (a1*kenv)/32768
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 10 1
; Masses
f 2 0 128 -7 4 256 2
; Centering force
f 4 0 128 -7 0 128 2
; Damping
f 5 0 128 -7 2 128 2
; Initial velocity
f 6 0 128 -7 .0 128 .0
; Trajectory
f 7 0 128 -5 1 128 128
; Spring matrix
f 3 0 16384 -23 "torus-128x8"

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
