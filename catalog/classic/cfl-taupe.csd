<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-taupe.csd: Taupe
; Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Taupe
; ; by Richard Boulanger
; ;  from "Trapped in Convert - 1979"
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com

gkatt     init      0.06                                ; Attack, 0.001 to 6
gkdec     init      0.8                                 ; Decay, 0 to 1
gksus     init      0.8                                 ; Sustain, 0 to 1
gkrel     init      1                                   ; Release, 0.001 to 6
gkcenttmp init      0                                   ; Cents, -100 to 100
gksemi    init      0                                   ; Semitones, -12 to 12
gkdetune  init      0                                   ; Detune, -0.5 to 0.5
gkvoices  init      12                                  ; Number of voices, 1 to 24
gkspread  init      1                                   ; Spread, 0 to 1
gkrand    init      200                                 ; Random frequency, 20 to 400
gkrandamp init      20                                  ; Random amplitude, 1 to 72
          seed      0

          turnon    22

; TAUPE
          instr     1999                                ; the end
          event_i   "e", 0, 9
          endin

          instr     1
; ;Tuning Block:
gkbend    init      0                                   ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127

; krand tonek gkrand, 20
; ifreq   =      cpspch(p5)                    ; p5 = freq

; p6 = amp
k2        randh     gkrandamp, gkrand, .1               ; p7 = reverb send factor
k3        randh     gkrandamp * .98, gkrand * .91, .2   ; p8 = rand amp
k4        randh     gkrandamp * 1.2, gkrand * .96, .3   ; p9 = rand freq
k5        randh     gkrandamp * .9, gkrand * 1.3

; kenv    linenr  iamp, i(gkatt), i(gkrel), 0.001
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)

a1        oscil     kenv, kfrq1 + k2, 1, .2
a2        oscil     kenv * .91, (kfrq1 + .004) + k3, 2  ; , .3
a3        oscil     kenv * .85, (kfrq2 + .006) + k4, 3  ; , .5
a4        oscil     kenv * .95, (kfrq2 + .009) + k5, 4  ; , .8

aout1     =         a1 + a2
aout2     =         a3 + a4
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5
          outs      (aoutL*iamp)*.71, (aoutR*iamp)*.71

          endin

; ; Voice "Stealing" Instrument
          instr     22
kinstr    init      1
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 9  ; stops after 9 seconds
f 1 0 8192 10 1
f 2 0 512 10 10 8 0 6 0 4 0 1
f 3 0 512 10 10 0 5 5 0 4 3 0 1
f 4 0 2048 10 10 0 9 0 0 8 0 7 0 4 0 2 0 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
