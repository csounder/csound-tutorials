<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-ianaro-phases.csd: Phases
; Glenn Ianaro. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; PHASES
; 2000 Glenn Ianaro

garvb     init      0
garvb2    init      0
gapan1    init      0
gapan2    init      0
gatone    init      0
gatone2   init      0

          instr     11                                          ; TONE GENERATOR
iamp      =         1
ipch      =         cpspch(p4-2.00)
kamp      linseg    0, .03*p3, 1, .1*p3, .7, .3*p3, .7, .57*p3, .1
a1        oscil     kamp*iamp, ipch, 2
a2        oscil     kamp*iamp, ipch-.5, 2
a3        oscil     kamp*(.5*iamp), ipch*.5, 2
gatone    =         a1+a2+a3

          endin

          instr     12                                          ; TONE GENERATOR
iamp      =         1
ipch      =         cpspch(p4-2.00)
kamp      linseg    0, .03*p3, 1, .1*p3, .7, .3*p3, .7, .57*p3, .1
a1        oscil     kamp*iamp, ipch, 2
a2        oscil     kamp*iamp, ipch-.5, 2
a3        oscil     kamp*(.5*iamp), ipch*.5, 2
gatone2   =         a1+a2+a3

          endin

          instr     13                                          ; FILTER
; afilt  tone gatone, 1000
; afilt2  tone gatone2, 1000
kfilt     oscili    1.1, 1/p3, 3
kfilt2    oscili    1, 1.2/p3, 3
garvb     moogvcf   gatone, kfilt*5009, .7
garvb2    moogvcf   gatone2, kfilt2*4000, .8
; garvb  = afilt3
; garvb2  = afilt4
; garvb = 0
; garvb2 = 0
; gapan1 = 0
; gapan2 = 0
gatone    =         0
gatone2   =         0
          endin

          instr     14                                          ; GLOBAL REVERB
irvbtm    =         2
ihiatn    =         .8
krvb1     linseg    .01, p3/14, .01, p3/14, 1, p3/7, .01, p3/14, .01, p3/14, 1, p3/14, 1, p3/14, .01, p3/14, .01, p3/14, 1, p3/7, .01, p3/7, .5 ; Causes high pitched ringing sound when irvbtm is small
krvb2     linseg    .01, p3/8, 1, p3/8, .01, p3/8, 1, p3/8, .01, p3/16, .01, p3/16, 1, p3/8, .01, p3/8, 1, p3/8, .5 ; P3/7 for 504 seconds... may need small subdivision for longer piece

arvb      nreverb   garvb, krvb1* irvbtm, ihiatn
arvb2     nreverb   garvb2, irvbtm, ihiatn

gapan1    =         arvb*.244
gapan2    =         arvb2*.244

          endin

          instr     15                                          ; PANNING
kpan1     oscil     1, .01, 1
kpan2     oscil     1, .002, 1
krtl      =         sqrt(2)/2*cos(kpan1)+sin(kpan1)             ; CONSTANT POWER PANNING
krtr      =         sqrt(2)/2*cos(kpan1)-sin(kpan1)             ; FROM ROADS "COMPUTER MUSIC TUTORIAL"
krtl2     =         sqrt(2)/2*cos(kpan2)+sin(kpan2)             ; CONSTANT POWER PANNING
krtr2     =         sqrt(2)/2*cos(kpan2)-sin(kpan2)             ; FROM ROADS "COMPUTER MUSIC TUTORIAL"
; outs gapan1*krtl, gapan1*(1-kpan1)+gapan2*kpan2   ; MIXED PANNING
; outs gapan1*krtl+gapan2*krtl2, gapan1*krtr+gapan2*krtr2
          outs      (gapan1*kpan1+gapan2*(1-kpan2))*0.741, (gapan1*(1-kpan1)+gapan2*kpan2)*0.741 ; "HOLE IN THE MIDDLE" PANNING

          endin
</CsInstruments>
<CsScore>
; PHASES

; 2000 Glenn Ianaro

f 1 0 4096 10 1

f 2 0 4096 10 1 3 1 3 1 1 3

f 3 0 16 2 6 7 5 8 5 6 4 8 4 5 9 7 6 7 1 10

t 0 300

i 13 0 1311  ; when p3=1500 "Negative Time?" occurs around time 427

i 14 0 1311  ; when p3=1400 no errors occur

i 15 0 1311  ; Total notecount of piece = 1580 (These #'s and errors apply to i13, i14 & i15

; a 0 0 1270

i 11 0 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

i 11 + 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

i 11 + 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

i 11 + 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

; Delete the #include statements to hear the reverb ringing.

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

b 27

v 1.01

; i13 0 1416

; i14 0 1416

; i15 0 1416

i 12 0 1 9.00

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.05

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.07

; V 1.01

i 12 + 1 9.00

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.05

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.07

; V 1

i 12 + 1 9.00

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.05

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.07

; V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

; V 1

#include  "mel2.inc"

#include  "mel2.inc"

; V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

; V 1

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

; V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

; V 1

#include  "mel2.inc"

#include  "mel2.inc"

; V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

; V 1

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

; V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

; V 1

#include  "mel2.inc"

#include  "mel2.inc"

; V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

; V 1
</CsScore>
</CsoundSynthesizer>
