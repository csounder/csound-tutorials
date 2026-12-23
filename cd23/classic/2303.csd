<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2303.csd: A Diamond and a Circle in a Room
; Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

girevl    =         0.002             ; REVERB CONTROL GAIN
giisoff   =         0.3               ; OFFSET TO INVERSE SQUARE FOR LEVEL CALC
gieps     =         0.02              ; SPLICE TIME
gissnd    =         332               ; SPEED OF SOUND
giear     =         0.1               ; DISTANCE OF EAR FROM CENTER OF HEAD
gicard    =         0.5               ; AMOUNT OF 'CARDIOID' BEHAVIOUR TO APPLY
giangle   =         3.14/2            ; ANGLE OF MIKES (FROM X AXIS)
gimxdel   =         1                 ; MAX DELAY ON DELAY LINE
gimndel   =         0.0001            ; MIN DELAY (BECAUSE CSOUND COMPLAINS AT 0)
gifltsc   =         4                 ; SCALAR FOR FILTER CUTOFF
gimcosl   =         cos(giangle)      ; LEFT MIKE ANGLE
gimsinl   =         sin(giangle)
gimcosr   =         cos(-giangle)     ; RIGHT MIKE ANGLE
gimsinr   =         sin(-giangle)
gipio2    =         1.571
gifeed    =         .5
gilp1     =         1/30
gilp2     =         1/23
gilp3     =         1/41
giroll    =         2500

          instr     1                 ; CLEARS THE REVERB INPUT
garevin   =         0
          endin

          instr     3                 ; MOVES A SOUND IN A STRAIGHT LINE
ain       diskin2   p5, 1, p4
kamp      linseg    0, p14, p6, p7 - p14, p6, gieps, 0, 10, 0
kx        linseg    p8, p7, p11, 10, p11
ky        linseg    p9, p7, p12, 10, p12
kz        linseg    p10, p7, p13, 10, p13
; DISTANCES
kdsl      =         kx * kx + (ky - giear) * (ky - giear) + kz * kz
kdl       =         sqrt (kdsl)
kdsr      =         kx * kx + (ky + giear) * (ky + giear) + kz * kz
kdr       =         sqrt (kdsr)
kd        =         (kdl + kdr) / 2
; AIR FILTERING (AVERAGED)
afilt     tone      ain * kamp, 88000 / (4 + kd * gifltsc)
; DELAY
adummy    delayr    gimxdel
aoutl     deltapi   kdl / gissnd + gimndel
aoutr     deltapi   kdr / gissnd + gimndel
aoutd     deltapi   kd / gissnd + gimndel
          delayw    afilt
; GENERAL REVERB INPUT
garevin   =         garevin + aoutd
; ANGLE OF SOUND TO MIKE
krlcosl   =         (kx * gimcosl + (ky - giear) * gimsinl) / kdl
krlcosr   =         (kx * gimcosr + (ky + giear) * gimsinr) / kdr
; CARDIOID RESPONSE
kcl       =         1 + gicard * krlcosl
kcr       =         1 + gicard * krlcosr
; OVERALL INPUT
klvll     =         kcl / (kdl + giisoff)
klvlr     =         kcr / (kdr + giisoff)
          outch     1, aoutl * klvll, 2, aoutr * klvlr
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
kdsl      =         kx * kx + (ky - giear) * (ky - giear) + kz * kz
kdl       =         sqrt (kdsl)
kdsr      =         kx * kx + (ky + giear) * (ky + giear) + kz * kz
kdr       =         sqrt (kdsr)
kd        =         (kdl + kdr) / 2
; AIR FILTERING (AVERAGED)
afilt     tone      ain * kamp, 88000 / (4 + kd * gifltsc)
; DELAY
adummy    delayr    gimxdel
aoutl     deltapi   kdl / gissnd + gimndel
aoutr     deltapi   kdr / gissnd + gimndel
aoutd     deltapi   kd / gissnd + gimndel
          delayw    afilt
; GENERAL REVERB INPUT
garevin   =         garevin + aoutd
; ANGLE OF SOUND TO MIKE
krlcosl   =         (kx * gimcosl + (ky - giear) * gimsinl) / kdl
krlcosr   =         (kx * gimcosr + (ky + giear) * gimsinr) / kdr
; CARDIOID RESPONSE
kcl       =         1 + gicard * krlcosl
kcr       =         1 + gicard * krlcosr
; OVERALL INPUT
klvll     =         kcl / (kdl + giisoff)
klvlr     =         kcr / (kdr + giisoff)
          outch     1, aoutl * klvll, 2, aoutr * klvlr
          endin

          instr     99                ; LATE REFLECTIONS, AFTER A REVERB BY ERIC LYON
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
          outch     1, arevl, 2, arevl
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 1    0     13

; THE DIRECT SOUND AND ITS SIX REFLECTIONS (NEGATIVE GAIN)
; ins  strt  dur    skip  file        gain    play  x1   y1   z1  x2   y2   z2  splice
i 3    0     2.118  0     "plux.wav"  1.32    2     6    0    0   0    -6   0   .001
i 3    0     2.163  0     "plux.wav"  -1.056  2     -21  0    0   -15  -6   0   .001
i 3    0     2.149  0     "plux.wav"  -1.056  2     9    0    0   15   -6   0   .001
i 3    0     2.163  0     "plux.wav"  -1.056  2     6    15   0   0    21   0   .001
i 3    0     2.149  0     "plux.wav"  -1.056  2     6    -15  0   0    -9   0   .001
i 3    0     2.130  0     "plux.wav"  -1.056  2     6    0    8   0    -6   8   .001
i 3    0     2.119  0     "plux.wav"  -0.792  2     6    0    -2  0    -6   -2  .001
i 3    2     2.118  0     "plux.wav"  1.32    2     0    -6   0   -6   0    0   .001
i 3    2     2.149  0     "plux.wav"  -1.056  2     -15  -6   0   -9   0    0   .001
i 3    2     2.163  0     "plux.wav"  -1.056  2     15   -6   0   21   0    0   .001
i 3    2     2.163  0     "plux.wav"  -1.056  2     0    21   0   -6   15   0   .001
i 3    2     2.149  0     "plux.wav"  -1.056  2     0    -9   0   -6   -15  0   .001
i 3    2     2.130  0     "plux.wav"  -1.056  2     0    -6   8   -6   0    8   .001
i 3    2     2.119  0     "plux.wav"  -0.792  2     0    -6   -2  -6   0    -2  .001
i 3    4     2.118  0     "plux.wav"  1.32    2     -6   0    0   0    6    0   .001
i 3    4     2.149  0     "plux.wav"  -1.056  2     -9   0    0   -15  6    0   .001
i 3    4     2.163  0     "plux.wav"  -1.056  2     21   0    0   15   6    0   .001
i 3    4     2.149  0     "plux.wav"  -1.056  2     -6   15   0   0    9    0   .001
i 3    4     2.163  0     "plux.wav"  -1.056  2     -6   -15  0   0    -21  0   .001
i 3    4     2.130  0     "plux.wav"  -1.056  2     -6   0    8   0    6    8   .001
i 3    4     2.119  0     "plux.wav"  -0.792  2     -6   0    -2  0    6    -2  .001
i 3    6     2.118  0     "plux.wav"  1.32    2     0    6    0   6    0    0   .001
i 3    6     2.163  0     "plux.wav"  -1.056  2     -15  6    0   -21  0    0   .001
i 3    6     2.149  0     "plux.wav"  -1.056  2     15   6    0   9    0    0   .001
i 3    6     2.149  0     "plux.wav"  -1.056  2     0    9    0   6    15   0   .001
i 3    6     2.163  0     "plux.wav"  -1.056  2     0    -21  0   6    -15  0   .001
i 3    6     2.130  0     "plux.wav"  -1.056  2     0    6    8   6    0    8   .001
i 3    6     2.119  0     "plux.wav"  -0.792  2     0    6    -2  6    0    -2  .001
; ins  strt  dur    skip  file        gain    play  cx   cy   cz  ox  oy  oz  ax  ay  az  speed  splice
i 4    8     2.121  0     "plux.wav"  0.99    2     2    0    0   5   0   0   0   0   -1  3.142  .001
i 4    8     2.166  0     "plux.wav"  -0.792  2     -17  0    0   -5  0   0   0   0   1   3.142  .001
i 4    8     2.154  0     "plux.wav"  -0.792  2     13   0    0   -5  0   0   0   0   1   3.142  .001
i 4    8     2.161  0     "plux.wav"  -0.792  2     2    15   0   5   0   0   0   0   1   3.142  .001
i 4    8     2.161  0     "plux.wav"  -0.792  2     2    -15  0   5   0   0   0   0   1   3.142  .001
i 4    8     2.140  0     "plux.wav"  -0.792  2     2    0    8   5   0   0   0   0   -1  3.142  .001
i 4    8     2.124  0     "plux.wav"  -0.594  2     2    0    -2  5   0   0   0   0   -1  3.142  .001
; ins  strt  dur  level
i 99   0     13   4
</CsScore>
</CsoundSynthesizer>
