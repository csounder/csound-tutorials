<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-misty.csd: Misty
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                     ; SOPRANO
itab      =         2                     ; SAPRANO TABLE VALUES
iattack   =         .4
irelease  =         .2
iatdec    =         .01
ifund     =         cpsmidinn(p4)
iamp      =         4000*p5/127
inumh     =         sr/2/ifund            ; CREATES A BANDLIMITED PULSE
ifun      =         1
icutoff   =         ifund
; BORROWED VIBRATO
; COMPUTE VIBRATO PARAMETERS:
ilog2pch  =         log(ifund)/log(2)
ivibwth   =         .002*ilog2pch         ; RELATE WIDTH TO FUND PCH
ivibhz    =         5                     ; FROM 5 TO 6.5 HZ AVERAGE
irandhz   =         125                   ; FROM MORRILL TRUMPET DESIGN
iportdev  =         .05                   ; " " " "
iportfn   =         2
; PERFORMANCE...
; VIBRATO
krand     randi     ivibwth, irandhz
kvibwth   linenr    ivibwth, .6, .1, .01  ; GATE VIBRATO WIDTH
kport     oscil1    0, iportdev, .2, iportfn ; INITIAL PORTAMENTO
kv        oscili    kvibwth, ivibhz, 1    ; FN1 = SINE
kvib      =         1+kv+kport+krand      ; VIBRATO FACTOR ALWAYS CA 1
; VIBRATO-    **I KNOW THIS STILL NEEDS WORK!
; idur         =         2
; kvibrate      randh        1,1                   ;RANDOMIZE RATE FROM 4 TO 6 HZ
; iv1           =         ifund*.03
; iv2           =         ifund*.04
; iv3           =         ifund*.05
; iv4           =         ifund*.06
; kvibf        linseg    0,idur/4,iv1,idur/4,iv2,idur/4,iv3,idur/4,iv4
; kvib        oscil      kvibf,    (kvibrate + 5), 1

; TABLE ACCESS
icfreqf1  table     0, itab
icfreqf2  table     1, itab
icfreqf3  table     2, itab
icfreqf4  table     3, itab
icfreqf5  table     4, itab

ibwf1     table     5, itab
ibwf2     table     6, itab
ibwf3     table     7, itab
ibwf4     table     8, itab
ibwf5     table     9, itab

iampf1    table     10, itab
iampf2    table     11, itab
iampf3    table     12, itab
iampf4    table     13, itab
iampf5    table     14, itab

; print    iampf1, iampf2,iampf3, iampf4, iampf5

iampf1    =         iampf1 + dbamp(iamp)
iampf2    =         iampf2 + dbamp(iamp)
iampf3    =         iampf3 + dbamp(iamp)
iampf4    =         iampf4 + dbamp(iamp)
iampf5    =         iampf5 + dbamp(iamp)

; print    iampf1, iampf2, iampf3, iampf4, iampf5

iampf1    =         ampdb(iampf1) + iamp
iampf2    =         ampdb(iampf2) + iamp
iampf3    =         ampdb(iampf3) + iamp
iampf4    =         ampdb(iampf4) + iamp
iampf5    =         ampdb(iampf5) + iamp

; print    icfreqf1,icfreqf2, icfreqf3, icfreqf4, icfreqf5

; print   ibwf1, ibwf2, ibwf3, ibwf4, ibwf5

kamp      linenr    iampf1, iattack, irelease, iatdec
asig      buzz      1, ifund+kvib, inumh, ifun
asig2     reson     asig, icfreqf1, ibwf1
afltsigout tone      asig2, icutoff
asigf1    =         kamp * afltsigout
kamp      linenr    iampf1, iattack, irelease, iatdec
asig      buzz      1, ifund+kvib, inumh, ifun
asig2     reson     asig, icfreqf2, ibwf2
afltsigout tone      asig2, icutoff
asigf2    =         kamp * afltsigout
kamp      linenr    iampf1, iattack, irelease, iatdec
asig      buzz      1, ifund+kvib, inumh, ifun
asig2     reson     asig, icfreqf3, ibwf3
afltsigout tone      asig2, icutoff
asigf3    =         kamp * afltsigout
kamp      linenr    iampf1, iattack, irelease, iatdec
asig      buzz      1, ifund+kvib, inumh, ifun
asig2     reson     asig, icfreqf4, ibwf4
afltsigout tone      asig2, icutoff
asigf4    =         kamp * afltsigout
kamp      linenr    iampf1, iattack, irelease, iatdec
asig      buzz      1, ifund+kvib, inumh, ifun
asig2     reson     asig, icfreqf5, ibwf5
afltsigout tone      asig2, icutoff
asigf5    =         kamp * afltsigout

asigt     =         asigf1 + asigf2 + asigf3 + asigf4 + asigf5

          outall    asigt/84021

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
; SOPRANO VOICES
f 2 0 16 -2 800 1150 2900 3900 4950 80 90 120 130 140 0 -6 -32 -20 -50 0  ; Sop [a]
f 3 0 16 -2 350 2000 2800 3600 4950 60 100 120 150 200 0 -20 -15 -40 -56 0  ; Sop [e]
f 4 0 16 -2 270 2140 2950 3900 4950 60 90 100 120 120 0 -12 -26 -26 -44 0  ; Sop [i]
f 5 0 16 -2 450 800 2830 3800 4950 70 80 100 130 135 0 -11 -22 -22 -50 0  ; Sop [o]
f 6 0 16 -2 325 700 2700 3800 4950 50 60 170 180 200 0 -16 -35 -40 -60 0  ; Sop [u]
; ALTO VOICES
f 7 0 16 -2 800 1150 2800 3500 4950 80 90 120 130 140 0 -4 -20 -36 -60 0  ; Alt [a]
f 8 0 16 -2 400 1600 2700 3300 4950 60 80 120 150 200 0 -24 -30 -35 -60 0  ; Alt [e]
f 9 0 16 -2 350 1700 2700 3700 4950 50 100 120 150 200 0 -20 -30 -36 -60 0  ; Alt [i]
f 10 0 16 -2 450 800 2830 3500 4950 70 80 100 130 135 0 -9 -16 -28 -55 0  ; Alt [o]
f 11 0 16 -2 325 700 2530 3500 4950 50 60 170 180 200 0 -12 -30 -40 -64 0  ; Alt [u]
; COUNTERTENOR VOICES
f 12 0 16 -2 660 1120 2750 3000 3350 80 90 120 130 140 0 -6 -23 -24 -38 0  ; Cntn [a]
f 13 0 16 -2 440 1800 2700 3000 3300 70 80 100 120 120 0 -14 -18 -20 -20 0  ; Cntn [a]
f 14 0 16 -2 270 1850 2900 3350 3590 40 90 100 120 120 0 -24 -24 -36 -36 0  ; Cntn [a]
f 15 0 16 -2 430 820 2700 3000 3300 40 80 100 120 120 0 -10 -26 -22 -34 0  ; Cntn [a]
f 16 0 16 -2 370 630 2750 3000 3400 40 60 100 120 120 0 -20 -23 -30 -34 0  ; Cntn [a]
; TENOR VOICES
f 17 0 16 -2 650 1080 2650 2900 3250 80 90 120 130 140 0 -6 -7 -8 -22 0  ; Tnr [a]
f 18 0 16 -2 400 1700 2600 3200 3580 70 80 100 120 120 0 -14 -12 -14 -20 0  ; Tnr [e]
f 19 0 16 -2 290 1870 2800 3250 3540 40 90 100 120 120 0 -15 -18 -20 -30 0  ; Tnr [i]
f 20 0 16 -2 400 800 2600 2800 3000 40 80 100 120 120 0 -10 -12 -12 -26 0  ; Tnr [o]
f 21 0 16 -2 350 600 2700 2900 3300 40 60 100 120 120 0 -20 -17 -14 -26 0  ; Tnr [u]
; BASS VOICES
f 22 0 16 -2 600 1040 2250 2450 2750 60 70 110 120 130 0 -7 -9 -9 -20 0  ; Bas [a]
f 23 0 16 -2 400 1620 2400 2800 3100 40 80 100 120 120 0 -12 -9 -12 -18 0  ; Bas [e]
f 24 0 16 -2 250 1750 2600 3050 3340 60 90 100 120 120 0 -30 -16 -22 -28 0  ; Bas [i]
f 25 0 16 -2 400 750 2400 2600 2900 40 80 100 120 120 0 -11 -21 -20 -40 0  ; Bas [o]
f 26 0 16 -2 350 600 2400 2675 2950 40 80 100 120 120 0 -20 -32 -28 -36 0  ; Bas [u]
f 27 0 128 5 1 128 8  ; FOR VELOC TO NON-LINEAR AMP

; PORTAMENTO FUNCTION
f 28 0 513 7 -1 200 1 100 0 212 0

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
