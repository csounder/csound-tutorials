<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-rhythm-section.csd: Rhythm Section on the Keyboard
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ginsr     =         44100
gisize65  =         ginsr/65536
gisize32  =         ginsr/32768
gisize16  =         ginsr/16384
gisize8   =         ginsr/8192
gisize4   =         ginsr/4096

          instr     1                       ; EL. PIANO
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY

ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .2, .01    ; GATE
a1        oscil     10000, (inote/440) * gisize65, 121

          outall    (a1 * ipn * kgate)/32768

ga1l      =         a1 * ipn * kgate        ; AUX OUT L
ga1r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     2                       ; SYNTH BASS
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY
isem      =         .059463094              ; 1 SEMITONE = 2^(1/12)
kpb       init      0                       ; BEND OF 2 SEMITONES
ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .5, .01    ; GATE
a1        oscil     25000, ((inote + kpb)/220) * gisize32, 110

          outall    (a1 * ipn * kgate)/32768

ga2l      =         a1 * ipn * kgate        ; AUX OUT L
ga2r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     4                       ; MUTED GUITAR
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY

ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .4, .01    ; GATE
a1        oscil     30000, (inote/220) * gisize32, 112

          outall    (a1 * ipn * kgate)/32768

ga1l      =         a1 * ipn * kgate        ; AUX OUT L
ga1r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     5                       ; WOOD BASS
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY

ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .4, .01    ; GATE
a1        oscil     30000, (inote/220) * gisize32, 120

          outall    (a1 * ipn * kgate)/32768

ga1l      =         a1 * ipn * kgate        ; AUX OUT L
ga1r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     6                       ; JUMP BRASS
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY

ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .1, .01    ; GATE
a1        oscil     8000, (inote/440) * gisize32, 115

          outall    (a1 * ipn * kgate)/32768

ga1l      =         a1 * ipn * kgate        ; AUX OUT L
ga1r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     8                       ; STRINGS
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY
ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .1, .01    ; GATE
a1        loscil    30000, (inote/440) * gisize65, 114, 2/3, 1, 40002, 64641

          outall    (a1 * ipn * kgate)/32768

ga2l      =         a1 * ipn * kgate        ; AUX OUT L
ga2r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     10                      ; SYNTH LEAD
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY
isem      =         .059463094              ; 1 SEMITONE = 2^(1/12)
kpb       init      0                       ; BEND OF 2 SEMITONES
ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, .02, .02, .01 ; gate
kpeg      linseg    -isem*inote, .3, 0, 10, 0
a1        oscil     25000, (inote + kpb + kpeg), 116

          outall    (a1 * ipn * kgate)/32768

ga2l      =         a1 * ipn * kgate        ; AUX OUT L
ga2r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     15                      ; IVAN'S GUITAR
inote     =         cpsmidinn(p4)           ; GET NOTE
ivel      =         p5                      ; GET VELOCITY
ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

kgate     linenr    ivel/127, 0, .7, .1     ; gate
a1        oscilx    25000, (inote/((4/3)*220)) * gisize32, 119, 1

          outall    (a1 * ipn * kgate)/32768

ga2l      =         a1 * ipn * kgate        ; AUX OUT L
ga2r      =         a1 * (1 - ipn) * kgate  ; AUX OUT R

          endin

          instr     16
ivl       =         p5                      ; GET VELOCITY

ipn       gauss     .5                      ; GAUSSIAN PANNING!
ipn       =         ipn + .5                ; CENTER IT!

imod      =         0
ilvl      =         10000
irel      =         .2
inn       =         p4                      ; Find which drum

          if inn == 44 igoto pbd
          if inn == 45 igoto tbd
          if inn == 46 igoto psd
          if inn == 52 igoto lsd
          if inn == 57 igoto hhc
          if inn == 59 igoto hho
          if inn == 61 igoto lcr
          if inn == 62 igoto rdb
          if inn == 63 igoto rde
          if inn == 66 igoto hcr
          if inn == 76 igoto hst
          if inn == 74 igoto mst
          if inn == 72 igoto lst
          if inn == 56 igoto shk
          if inn == 86 igoto lbk
          if inn == 88 igoto hbk
          if inn == 43 igoto htm
          if inn == 42 igoto mtm
          if inn == 41 igoto ltm
          if inn == 40 igoto ftm
          if inn == 92 igoto hmr

          igoto oops

pbd:
ift       =         10
irel      =         .5
          igoto kstuff
tbd:
ift       =         1
          igoto kstuff
psd:
ift       =         11
irel      =         .4
          igoto kstuff
lsd:
ift       =         2
          igoto kstuff
hhc:
ift       =         3
ilvl      =         7000
          igoto kstuff
hho:
ift       =         4
ilvl      =         7000
          igoto kstuff
lcr:
ift       =         5
irel      =         .4
          igoto kstuff
hcr:
ift       =         5
imod      =         .4
irel      =         .5
          igoto kstuff
hst:
ift       =         6
imod      =         0
          igoto kstuff
mst:
ift       =         6
imod      =         -.2
          igoto kstuff
lst:
ift       =         6
imod      =         -.4
          igoto kstuff
shk:
ift       =         7
          igoto kstuff
hbk:
ift       =         8
          igoto kstuff
lbk:
ift       =         8
imod      =         -.4
          igoto kstuff
htm:
ift       =         9
ilvl      =         7000
          igoto kstuff
mtm:
ift       =         9
ilvl      =         7000
imod      =         -.2
          igoto kstuff
ltm:
ift       =         9
ilvl      =         7000
imod      =         -.4
          igoto kstuff
ftm:
ift       =         9
ilvl      =         7000
imod      =         -.6
          igoto kstuff
rdb:
ift       =         13
irel      =         .5
          igoto kstuff
rde:
ift       =         14
irel      =         .5
ilvl      =         7000
          igoto kstuff
hmr:
ift       =         12
          igoto kstuff
oops:                                       ; DUMMY FTABLE FOR WRONG NOTE
ift       =         2876

kstuff:

kgt       linenr    200 * ivl, 0, irel, .01 ; gate

a1        oscilx    ilvl, gisize32 + imod, ift, 1

          outall    (a1 * ipn)/32768

ga16l     =         a1 * ipn                ; AUX OUT L
ga16r     =         a1 * (1 - ipn)          ; AUX OUT R

          endin

          instr     99
ga1l      init      0
ga1r      init      0
ga2l      init      0
ga2r      init      0
ga16l     init      0
ga16r     init      0

galll     =         ga1l + ga2l + ga16l
gallr     =         ga1r + ga2r + ga16r

arevl     reverb    galll/7, .7
arevr     reverb    gallr/7, .8

          outall    arevl/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 1 "syTightBD" 0 4 1
f 2 0 32768 1 "syLightSD" 0 4 1
f 3 0 32768 1 "syHHclosed" 0 4 1
f 4 0 32768 1 "syHHopen" 0 4 1
f 5 0 32768 1 "syCrash" 0 4 1
f 6 0 32768 1 "syTom" 0 4 1
f 7 0 32768 1 "syShaker" 0 4 1
f 8 0 32768 1 "syBlock" 0 4 1
f 9 0 32768 1 "syTom" 0 4 1
f 10 0 32768 1 "syTightBD" 0 4 1
f 11 0 32768 1 "syLightSD" 0 4 1
f 12 0 32768 1 "syHammer" 0 4 1
f 13 0 32768 1 "syRideWet" 0 4 1
f 14 0 32768 1 "syRideWet" 0 4 1

f 110 0 32768 1 "syQBass2" 0 4 1
; lf111 0 65536 1 "SY Dyno E. Pno" 0 4 1
f 112 0 32768 1 "syMuteElGtr" 0 4 1
f 113 0 32768 1 "syHammer" 0 4 1
; f114 0 65536 1 "SY Strings" 0 4 1
f 115 0 32768 1 "syJump" 0 4 1
; f117 0 32768 1 "Ivan's mute" 0 4 1
; f118 0 32768 1 "Ivan's damp" 0 4 1
; f119 0 32768 1 "Ivan's Guitar" 0 4 1
f 120 0 32768 1 "syWoodBass" 0 4 1
f 121 0 65536 1 "syGrand" 0 4 1

; F210 0 4096 7 0 24 1 2000 1 48 -1 2000 -1 24 0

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

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 17.6 0.66 48 100
i 4 18.2 0.66 55 80
i 4 18.8 0.66 60 90
i 4 19.4 0.66 63 85
i 4 20   0.66 67 95
i 4 20.6 0.66 72 110
i 4 21.2 0.66 70 90
i 4 21.8 1.32 67 80
i 4 23   3    48 85
i 4 23   3    60 85
i 4 23   3    63 85
i 4 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 5 26.4 0.66 48 100
i 5 27   0.66 55 80
i 5 27.6 0.66 60 90
i 5 28.2 0.66 63 85
i 5 28.8 0.66 67 95
i 5 29.4 0.66 72 110
i 5 30   0.66 70 90
i 5 30.6 1.32 67 80
i 5 31.8 3    48 85
i 5 31.8 3    60 85
i 5 31.8 3    63 85
i 5 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
