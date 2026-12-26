<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-bionic.csd: BIONic
; Matthew Hines. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  CrossFM
; ; by Matthew Hines
; ; www.matthewhines.com
; ; Adapted for CsoundForLive by Matthew Hines and Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001  ; Envelope: Attack, 0.001 to 6
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      0.5    ; Envelope: Release, 0 to 6
gkfqstart init      20000  ; Filter: Start, 20 to 20000
gkfqtime  init      0.015625 ; Duration 1, 0.0001 to 3600
gkfqend   init      20000  ; Filter: End, 20 to 20000
gklfotype init      0      ; LFO: Shape, 0 to 5
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      0      ; LFO: Amplitude, 0 to 50
gklforate init      0      ; LFO: Rate, 0 to 50
gkq       init      0.05   ; Filter: Resonance, 0 to 0.99
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkvoices  init      12     ; Number of voices, 1 to 24
gkcpsfac1 init      1      ; Modulation ratio master, 0 to 100
gkcpsfac2 init      1      ; Carrier ratio master, 0 to 100
gkjitter1 init      0.01   ; Jitter 1, 0 to 0.1
gkjitter2 init      0.01   ; Jitter 2, 0 to 0.1
gkindex1  init      6      ; Index 2, 0 to 10
gkindex2  init      0      ; Index 1, 0 to 10

          seed      0

          turnon    3
          instr     1999   ; the end
          event_i   "e", 0, 8
          endin

          instr     2
iampfix   =         .5
; ;Tuning Block:
gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       gklfoamp, gklforate, i(gklfotype)
kfilt     expseg    i(gkfqstart), i(gkfqtime), i(gkfqend), 6000, i(gkfqend)

kjitter1  jspline   gkjitter1, 1, 15
kjitter2  jspline   gkjitter2, 1, 15
aoutL1, aoutR1 crossfm   gkcpsfac1+kjitter1, gkcpsfac2+kjitter2, gkindex1, gkindex2, (kfrq1 + klfo), 1, 1
aoutL2, aoutR2 crossfm   gkcpsfac1+kjitter1, gkcpsfac2+kjitter2, gkindex1, gkindex2, (kfrq2 + klfo), 1, 1

aoutL     =         (aoutL1 + aoutL2) * .5 * kenv
aoutR     =         (aoutR1 + aoutR2) * .5 * kenv

aoutA     moogladder aoutL, kfilt, gkq
aoutB     moogladder aoutR, kfilt, gkq

aout1     balance   aoutA, aoutL
aout2     balance   aoutB, aoutR

kspread   tonek     gkspread, 20
aoutL     =         ((aout1 * kspread) + (aout2 * (1 - kspread))) *.5
aoutR     =         ((aout1 * (1-kspread)) + (aout2 * kspread))   *.5
          outs      aoutL*iampfix, aoutR*iampfix

          endin

; ; Voice "Stealing" Instrument
          instr     3
kinstr    init      2
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 16384 10 1 0

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
