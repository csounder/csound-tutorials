<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-midi-verb.csd: Scanned MIDI 4: With Echo and Reverb
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gacmb     init      0
garvb     init      0

          instr     1         ; MIDI Controllable Scanner with ADSR, LFO & FX
; init
kcps      =         cpsmidinn(p4)
iamp      =         10000*p5/127
; string mapping
kc16      init      0.505     ; controller 20, .01 to 1
kc17      init      0.5       ; controller 21, 0 to 1
kc18      init      -0.25     ; controller 22, -1 to .5
kc19      init      0.5       ; controller 23, 0 to 1
kc73      init      10.55     ; controller 24, 1.1 to 20
; lfo mapping
kc75      init      50        ; controller 25, 0 to 100
kc76      init      25        ; controller 26, 0 to 50
ic72      =         2.5       ; controller 27, 0 to 5
; fx mapping
kc78      init      0.503937  ; controller 1, 0 to 1
kc77      init      0.787402  ; controller 7, 0 to 1
; envelope & lfo
kenv      mxadsr    .1, .3, .6, .3
kvib      lfo       kc75, kc76, int(ic72)
; scan
a0        =         0
; icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     1, .01, 6, 2, 3, 4, 5, kc73, kc16, kc17, kc18, .1, .3, kc19, 0, a0, 0, 0
a1        scans     iamp*kenv, kcps+kvib, 7, 0, 4
a1        clip      a1, 0, 32768
          outall    a1/8623
; fx
garvb     =         garvb+(a1*kc78)
gacmb     =         gacmb+(a1*kc77)
          endin

          instr     198
idur      =         p3
itime     =         p4
iloop     =         p5
kenv      linen     1, .01, idur, .01
acomb     comb      gacmb, itime, iloop, 0
          outall    (acomb*kenv)/8623
gacmb     =         0
          endin

          instr     199
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outall    arvb/8623
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 0 64 1 64 0
; Masses
f 2 0 128 -7 1 256 1
; Centering force
f 4 0 128 -7 0 128 2
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
f 6 0 128 -7 -.0 128 .0
; Trajectories
f 7 0 128 -7 0 128 128
; Spring matrices
f 3 0 16384 -23 "string-128"
; Sine
f 9 0 1024 10 1
; NoteList

i 198 0 60 5   .5
i 199 0 60 6.6 .1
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
