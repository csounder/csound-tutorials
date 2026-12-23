<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2304.csd: Down the Corridor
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

          instr     2                 ; PLAYS A SOUND AT A FIXED PLACE
ain       diskin2   p5, 1, p4
kamp      linseg    0, p11, p6, p7 - p11, p6, gieps, 0, 10, 0
ix        =         p8
iy        =         p9
iz        =         p10
; DISTANCES
idsl      =         ix * ix + (iy - giear) * (iy - giear) + iz * iz
idl       =         sqrt (idsl)
idsr      =         ix * ix + (iy + giear) * (iy + giear) + iz * iz
idr       =         sqrt (idsr)
id        =         (idl + idr) / 2
; AIR FILTERING (AVERAGED)
afilt     tone      ain * kamp, 88000 / (4 + id * gifltsc)
; DELAY
aoutl     delay     afilt, idl / gissnd + gimndel
aoutr     delay     afilt, idr / gissnd + gimndel
aoutd     delay     afilt, id / gissnd + gimndel
; GENERAL REVERB INPUT
garevin   =         garevin + aoutd
; ANGLE OF SOUND TO MIKE
irlcosl   =         (ix * gimcosl + (iy - giear) * gimsinl) / idl
irlcosr   =         (ix * gimcosr + (iy + giear) * gimsinr) / idr
; CARDIOID RESPONSE
icl       =         1 + gicard * irlcosl
icr       =         1 + gicard * irlcosr
; OVERALL INPUT
ilvll     =         icl / (idl + giisoff)
ilvlr     =         icr / (idr + giisoff)
          outch     1, aoutl * ilvll, 2, aoutr * ilvlr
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

; ONLY THE DIRECT SOUNDS
; ins  strt  dur    skip  file       gain    play  x       y      z    splice
i 2    0     0.303  0     "rnz.wav"  0.28    0.2   0.25    1      0    .001
i 2    1.5   0.325  0     "rnz.wav"  2.8     0.2   2       8      0    .001
i 2    3     0.391  0     "rnz.wav"  17.5    0.2   4       30     0    .001

; WITH REFLECTIONS AND REVERBERATION
; ins  strt  dur    skip  file       gain    play  x       y      z    splice
i 2    5.5   0.303  0     "rnz.wav"  0.28    0.2   0.25    1      0    .001
i 2    5.5   0.331  0     "rnz.wav"  -0.224  0.2   -10.25  1      0    .001
i 2    5.5   0.325  0     "rnz.wav"  -0.224  0.2   8.35    1      0    .001
i 2    5.5   0.538  0     "rnz.wav"  -0.224  0.2   0.25    79     0    .001
i 2    5.5   0.334  0     "rnz.wav"  -0.224  0.2   0.25    -11.4  0    .001
i 2    5.5   0.323  0     "rnz.wav"  -0.224  0.2   0.25    1      7.6  .001
i 2    5.5   0.307  0     "rnz.wav"  -0.168  0.2   0.25    1      -2   .001
i 2    5.5   0.357  0     "rnz.wav"  0.1792  0.2   18.85   1      0    .001
i 2    5.5   0.355  0     "rnz.wav"  0.1792  0.2   -18.35  1      0    .001
i 2    7     0.325  0     "rnz.wav"  2.8     0.2   2       8      0    .001
i 2    7     0.343  0     "rnz.wav"  -2.24   0.2   -12     8      0    .001
i 2    7     0.331  0     "rnz.wav"  -2.24   0.2   6.6     8      0    .001
i 2    7     0.517  0     "rnz.wav"  -2.24   0.2   2       72     0    .001
i 2    7     0.356  0     "rnz.wav"  -2.24   0.2   2       -18.4  0    .001
i 2    7     0.334  0     "rnz.wav"  -2.24   0.2   2       8      7.6  .001
i 2    7     0.326  0     "rnz.wav"  -1.68   0.2   2       8      -2   .001
i 2    7     0.367  0     "rnz.wav"  1.792   0.2   20.6    8      0    .001
i 2    7     0.356  0     "rnz.wav"  1.792   0.2   -16.6   8      0    .001
i 2    8.5   0.391  0     "rnz.wav"  17.5    0.2   4       30     0    .001
i 2    8.5   0.400  0     "rnz.wav"  -14     0.2   -14     30     0    .001
i 2    8.5   0.391  0     "rnz.wav"  -14     0.2   4.6     30     0    .001
i 2    8.5   0.451  0     "rnz.wav"  -14     0.2   4       50     0    .001
i 2    8.5   0.422  0     "rnz.wav"  -14     0.2   4       -40.4  0    .001
i 2    8.5   0.394  0     "rnz.wav"  -14     0.2   4       30     7.6  .001
i 2    8.5   0.391  0     "rnz.wav"  -10.5   0.2   4       30     -2   .001
i 2    8.5   0.413  0     "rnz.wav"  11.2    0.2   22.6    30     0    .001
i 2    8.5   0.400  0     "rnz.wav"  11.2    0.2   -14.6   30     0    .001
; ins  strt  dur  level
i 99   5.5   7.5  6
</CsScore>
</CsoundSynthesizer>
