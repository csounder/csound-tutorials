<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-tokbox.csd: Talk Box
; Hans Mikelson. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TALK BOX
; HANS MIKELSON MARCH 1999
          zakinit   50, 50

; PLUCK
          instr     2

iamp      =         p4                            ; AMPLITUDE
ifqc      =         cpspch(p5)                    ; CONVERT PITCH TO FREQUENCY
ioutch    =         p6                            ; OUTPUT CHANNEL

kamp      linseg    0, .002, iamp, p3-.004, iamp, .002, 0 ; Declick

aplk      pluck     kamp, ifqc, ifqc, 0, 1        ; PLUCK WAVEGUIDE MODEL
          zawm      aplk, ioutch                  ; WRITE TO OUTPUT
          endin

; TALK-BOX
          instr     10

idur      =         p3                            ; DURATION
ixtab     =         p4                            ; INDEX TABLE
ifmtab1   =         p5                            ; FORMANT TABLE 1
ifmtab2   =         p6                            ; FORMANT TABLE 2
ifmtab3   =         p7                            ; FORMANT TABLE 3
iatab1    =         p8                            ; AMPLITUDE TABLE 1
iatab2    =         p9                            ; AMPLITUDE TABLE 2
iatab3    =         p10                           ; AMPLITUDE TABLE 3
izin      =         p11                           ; INPUT CHANNEL

iptime    =         idur/16                       ; TIME TO SLIDE HALF WAY TO NEXT FORMANT SET
ibw       =         8                             ; BANDWIDTH

kdeclick  linseg    0, .002, 1, p3-.004, 1, .002, 0 ; DECLICK
kformi    oscil     1, 1/idur, ixtab              ; READ THE FORMANT INDEX TABLE

kform1    table     kformi, ifmtab1               ; READ THE FIRST FORMANT FREQUENCY
kdb1      table     kformi, iatab1                ; READ THE FIRST FORMANT DBS
kamp1     =         dbamp(60+kdb1)                ; CONVERT FROM DECIBELS TO AMPLITUDE
kform2    table     kformi, ifmtab2               ; READ THE SECOND FORMANT FREQUENCY
kdb2      table     kformi, iatab2                ; READ THE SECOND FORMANT DBS
kamp2     =         dbamp(60+kdb2)                ; CONVERT DB TO AMP
kform3    table     kformi, ifmtab3               ; READ THE THIRD FORMANT FREQUENCY
kdb3      table     kformi, iatab3                ; READ THE THIRD FORMNAT DBS
kamp3     =         dbamp(60+kdb3)                ; CONVERT DB TO AMP

kfrm1p    port      kform1, iptime, 300           ; PORTAMENTO TO THE NEXT FORMANT
kamp1p    port      kamp1, iptime, .15            ; PORTAMENTO TO THE NEXT AMPLITUDE
kfrm2p    port      kform2, iptime, 2000          ; REPEAT FOR SECOND
kamp2p    port      kamp2, iptime, .15
kfrm3p    port      kform3, iptime, 4000          ; AND AGAIN FOR THE THIRD
kamp3p    port      kamp3, iptime, .15

asig      zar       izin                          ; OUTPUT CHANNEL
adist     =         tanh(asig/4000)*.186

aform1    butterbp  adist, kfrm1p, kfrm1p/ibw     ; COMPUTE THE THREE RESONANCES
aform2    butterbp  adist, kfrm2p, kfrm2p/ibw
aform3    butterbp  adist, kfrm3p, kfrm3p/ibw

aout      =         (aform1*kamp1p+aform2*kamp2p+aform3*kamp3p)/5 ; SCALE AND SUM

          outs      aout*kdeclick, aout*kdeclick  ; WRITE TO THE OUTPUT CHANNEL

          endin

          instr     99
          zacl      0, 50
          endin
</CsInstruments>
<CsScore>
; TALK BOX
f 1 0 65536 10 1  ; SINE WAVE

; Formants 0="ee", 1="i", 2="e", 3="ae", 4="ah", 5="aw", 6="u^", 7="oo", 8="u", 9="er"
; MALE FORMANTS SPOKEN
f 11 0 16 -2 270 390 530 660 730 570 440 300 640 490
f 12 0 16 -2 2290 1990 1840 1720 1090 840 1020 870 1190 1350
f 13 0 16 -2 3010 2550 2480 2410 2440 2410 2240 2240 2390 1690
; MALE FORMANTS SUNG
f 14 0 16 -2 300 375 530 620 700 610 400 350 500 400
f 15 0 16 -2 1950 1810 1500 1490 1200 1000 720 640 1200 1150
f 16 0 16 -2 2750 2500 2500 2250 2600 2600 2500 2550 2675 2500

; FEMALE FORMANTS SPOKEN
f 17 0 16 -2 310 430 610 860 850 590 470 370 760 500
f 18 0 16 -2 2790 2480 2330 2050 1220 920 1160 950 1400 1640
f 19 0 16 -2 3310 3070 2990 2850 2810 2710 2680 2670 2780 1960
; FEMALE FORMANTS SUNG
f 20 0 16 -2 400 475 550 600 700 625 425 400 550 450
f 21 0 16 -2 2250 2100 1750 1650 1300 1240 900 800 1300 1350
f 22 0 16 -2 3300 3450 3250 3000 3250 3250 3375 3250 3250 3050

; CHILD FORMANTS SPOKEN
f 23 0 16 -2 370 530 690 1010 1030 680 560 430 850 560
f 24 0 16 -2 3200 2730 2610 2320 1370 1060 1410 1170 1590 1820
f 25 0 16 -2 3730 3600 3570 3320 3170 3180 3310 3260 3360 2160

; FORMANT AMPLITUDES
f 26 0 16 -2 -4 -3 -2 -1 -1 0 -1 -3 -1 -5
f 27 0 16 -2 -24 -23 -17 -12 -5 -7 -12 -19 -10 -15
f 28 0 16 -2 -28 -27 -24 -22 -28 -34 -34 -43 -27 -20

; AHHEEEAHHOOO
f 30 0 8 -2 4 4 0 0 4 4 7 7
f 31 0 16 -2 3 3 3 3 7 7 7 7 3 3 3 3 7 7 0 0
f 32 0 16 -2 1 1 1 1 5 5 5 5 4 0 4 0 4 0 4 0

; TALK-BOX
;   Sta Dur Amp   Pitch OutCh
i 2 0   2   16000 5.10  1

;   Sta Dur Amp   Pitch OutCh
i 2 2   2   20000 7.05  2

;   Sta Dur Amp   Pitch OutCh
i 2 4   2   26000 8.00  3

;    Sta Dur I-Table FTab1 FTab2 FTab3 ATab1 ATab2 ATab3 InCh
i 10 0   2   30      11    12    13    26    27    28    1
i 10 2   2   31      20    21    22    26    27    28    2
i 10 4   2   32      23    24    25    26    27    28    3

; CLEAR THE ZAK CHANNEL
i 99 0 6
</CsScore>
</CsoundSynthesizer>
