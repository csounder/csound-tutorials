<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-scan-lfo-echo.csd: Scanned String with LFO, Echo and Reverb
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gacmb     init      0
garvb     init      0

          instr     1          ; MIDI Controllable Scanner with ADSR, LFO & FX
; init
kcps      =         cpsmidinn(p4)
iamp      =         .5*p5/127
; string mapping
kc21      init      0.477717   ; controller 21, .01 to 1
kc22      init      0.519685   ; controller 22, 0 to 1
kc23      init      -0.255906  ; controller 23, -1 to .5
kc24      init      0.456693   ; controller 24, 0 to 1
kc25      init      17.8819    ; controller 25, 3 to 30
; lfo mapping
kc26      init      1.5748     ; controller 26, 0 to 50
kc27      init      5.90551    ; controller 27, 0 to 150
; fx mapping
kc28      init      0.503937   ; controller 28, 0 to 1

; envelope & lfo
kenv      mxadsr    .5, .3, .8, .9
kvib      lfo       kc26, kc27, 1
; scan
a0        =         0
; icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     1, .01, 6, 2, 3, 4, 5, kc25, kc21, kc22, kc23, .1, .3, kc24, 0, a0, 0, 0
a1        scans     iamp*kenv, kcps+kvib, 7, 0, 4
a1        clip      a1, 0, 1
          outall    a1*3.6
; fx
garvb     =         garvb+(a1*kc28)
gacmb     =         gacmb+(a1*kc28)
          endin

          instr     198
idur      =         p3
itime     =         p4
iloop     =         p5
kenv      linen     1, .01, idur, .01
acomb     comb      gacmb, itime, iloop, 0
          outall    (acomb*kenv)*3.6
gacmb     =         0
          endin

          instr     199
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outall    arvb*3.6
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

i 198 0 40 5   .5
i 199 0 40 6.6 .1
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
