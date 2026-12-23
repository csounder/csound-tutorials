<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2305.csd: An Ambisonic Sound Field That Turns
; Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

girevl    =         0.002             ; REVERB CONTROL GAIN
giisoff   =         0.3               ; OFFSET TO INVERSE SQUARE FOR LEVEL CALC
gieps     =         0.02              ; SPLICE TIME
gissnd    =         332               ; SPEED OF SOUND
gimxdel   =         1                 ; MAX DELAY ON DELAY LINE
gimndel   =         0.0001            ; MIN DELAY (BECAUSE CSOUND COMPLAINS AT 0)
gifltsc   =         4                 ; SCALAR FOR FILTER CUTOFF
gifeed    =         .5
gilp1     =         1/30
gilp2     =         1/23
gilp3     =         1/41
giroll    =         2500

          instr     1                 ; CLEARS THE REVERB INPUT
garevin   =         0
gaw       =         0
gax       =         0
gay       =         0
gaz       =         0
          endin

          instr     3                 ; MOVES A SOUND IN A STRAIGHT LINE
ain       diskin2   p5, 1, p4
kamp      linseg    0, p14, p6, p7 - p14, p6, gieps, 0, 10, 0
kx        linseg    p8, p7, p11, 10, p11
ky        linseg    p9, p7, p12, 10, p12
kz        linseg    p10, p7, p13, 10, p13
; DISTANCES
kds       =         kx * kx + ky * ky + kz * kz
kd        =         sqrt (kds)
; AIR FILTERING
afilt     tone      ain * kamp, 88000 / (4 + kd * gifltsc)
; DELAY
adummy    delayr    gimxdel
aout      deltapi   kd / gissnd + gimndel
          delayw    afilt
; GENERAL REVERB INPUT
garevin   =         garevin + aout
; AMBISONIC FORMULAE:
kscalr    =         kds + giisoff
klvlw     =         1 / (kd + giisoff)
klvlx     =         kx / kscalr
klvly     =         ky / kscalr
klvlz     =         kz / kscalr
gaw       =         gaw + aout * klvlw
gax       =         gax + aout * klvlx
gay       =         gay + aout * klvly
gaz       =         gaz + aout * klvlz
          endin

          instr     4                 ; MOVES A SOUND AROUND AN AXIS
ain       diskin2   p5, 1, p4
kamp      linseg    0, p18, p6, p7 - p18, p6, gieps, 0, 10, 0
ktime     linseg    0, p3, p3
; IF C=<P8,P9,P10>, O=<P11,P12,P13>, A = <P14,P15,P16>, P = P17 THEN
; <X,Y,Z> = C + (O.A)A + COS(PT)*(A*O)*A + SIN(PT)*(A*O)
; FIRST FIND A*O:
iaox      =         p15*p13-p16*p12
iaoy      =         p16*p11-p14*p13
iaoz      =         p14*p12-p15*p11
; (A*O)*A:
iaoax     =         iaoy*p16-iaoz*p15
iaoay     =         iaoz*p14-iaox*p16
iaoaz     =         iaox*p15-iaoy*p14
; (O.A)A:
ioa       =         p11*p14+p12*p15+p13*p16
ioaax     =         ioa * p14
ioaay     =         ioa * p15
ioaaz     =         ioa * p16
; COS AND SIN:
kca       =         cos (p17 * ktime)
ksa       =         sin (p17 * ktime)
; THE COORDINATES:
kx        =         p8 + ioaax + kca * iaoax + ksa * iaox
ky        =         p9 + ioaay + kca * iaoay + ksa * iaoy
kz        =         p10 + ioaaz + kca * iaoaz + ksa * iaoz
; DISTANCES
kds       =         kx * kx + ky * ky + kz * kz
kd        =         sqrt (kds)
; AIR FILTERING
afilt     tone      ain * kamp, 88000 / (4 + kd * gifltsc)
; DELAY
adummy    delayr    gimxdel
aout      deltapi   kd / gissnd + gimndel
          delayw    afilt
; GENERAL REVERB INPUT
garevin   =         garevin + aout
; AMBISONIC FORMULAE:
kscalr    =         kds + giisoff
klvlw     =         1 / (kd + giisoff)
klvlx     =         kx / kscalr
klvly     =         ky / kscalr
klvlz     =         kz / kscalr
gaw       =         gaw + aout * klvlw
gax       =         gax + aout * klvlx
gay       =         gay + aout * klvly
gaz       =         gaz + aout * klvlz
          endin

          instr     99                ; LATE REFLECTIONS, AFTER A REVERB BY ERIC LYON
; REVERB
adel      delay     garevin, 0.02
irevl     =         girevl * p4
asigin    =         adel * irevl
ajunk     alpass    asigin,.7,.044
aleft     alpass    ajunk,.3,.037
kdel1     randi     .01,1,.666
kdel1     =         kdel1 + .02
addl1     delayr    .3
afeed1    deltapi   kdel1
afeed1    =         afeed1 + gifeed*aleft
          delayw    aleft
; GLOBAL REVERB
aglobin   =         (afeed1)*.2
atap1     comb      aglobin,3.3,gilp1
atap2     comb      aglobin,3.3,gilp2
atap3     comb      aglobin,3.3,gilp3
aglobrev  alpass    atap1+atap2+atap3,2.6,.085
aglobrev  tone      aglobrev,giroll
kdel3     randi     .003,1,.888
kdel3     =         kdel3 + .05
addl3     delayr    .2
agr1      deltapi   kdel3
          delayw    aglobrev
arevl     =         agr1+afeed1
gaw       =         gaw+arevl
; ROTATE THE WHOLE SOUND FIELD COUNTERCLOCKWISE
kangle    line      0, p3, p5*6.2832
abx       =         gax*cos(kangle)-gay*sin(kangle)
aby       =         gax*sin(kangle)+gay*cos(kangle)
; FOR FOUR SPEAKERS AT THE CORNERS OF A SQUARE:
;   FRONT LEFT GAW+ABX+ABY, BACK LEFT GAW-ABX+ABY, BACK RIGHT GAW-ABX-ABY, FRONT RIGHT GAW+ABX-ABY
; HERE, A SIMPLE DECODING FOR TWO
          outch     1, gaw+aby, 2, gaw-aby
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 1    0     21

; FROM LEFT TO RIGHT, AND THEN AT THE LEFT
; ins  strt  dur    skip  file        gain  play  x1  y1  z1  x2  y2  z2  splice
i 3    0     2.120  0     "plux.wav"  2.1   2     6   3   0   6   -3  0   .001
i 3    2.5   2.118  0     "plux.wav"  2.1   2     0   6   0   0   6   0   .001

; A SOUND IN FRONT. NOW THE SOUND FIELD TURNS TWICE
; ins  strt  dur    skip  file        gain  play  x1  y1  z1  x2  y2  z2  splice
i 3    5     2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
i 3    7     2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
i 3    9     2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
i 3    11    2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
; ins  strt  dur  level  turns
i 99   0     4.9  3      0
i 99   5     9    3      2
</CsScore>
</CsoundSynthesizer>
