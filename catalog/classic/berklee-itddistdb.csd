<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-itddistdb.csd: Seventy-Seven Clicks in Space
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

          instr     1

; SET CONSTANTS FOR USE OF INSTRUMENTS

ic        =         344         ; SPEED OF SOUND 344 METERS/SECOND
ileftear  =         -.11        ; POINT ON X AXIS OF LEFT EAR IN METERS
irightear =         .11         ; POINT ON X AXIS OF RIGHT EAR IN METERS
iyaxispoint =         0         ; LINE ON Y AXIS WHICH BOTH EARS LIE
ifreq     =         cpspch(p5)  ; CONVERT FROM PCH NOTATION TO HERTZ
iamp      =         ampdb(p4)   ; CONVERT FROM DB TO AMPLITUDE

; SET MOVEMENT BETWEEN POINTS

kx        line      p6, p3, p8  ; X AXIS MOVEMENT
ky        line      p7, p3, p9  ; Y AXIS MOVEMENT

; COMPUTE DISTANCE BETWEEN POINT (KX, KY) AND LISTENER

kdistleft =         sqrt( ((kx - ileftear)*(kx - ileftear)) + ((ky-iyaxispoint)*(ky-iyaxispoint)) )
kdistright =         sqrt( ((kx - irightear)*(kx - irightear)) + ((ky-iyaxispoint)*(ky-iyaxispoint)) )

; CALCULATE AMPLITUDE MOD RELATING TO DISTANCE

kphleft   =         abs(kdistleft)
kphright  =         abs(kdistright)
kcalcleft tablei    kphleft, 4
kcalcright tablei    kphright, 4
kcalcleft =         (kphleft>ftlen(4)  ?  0 :  kcalcleft)
kcalcright =         (kphright>ftlen(4)  ?  0 :  kcalcright)
kampleft  =         iamp*kcalcleft
kampright =         iamp*kcalcright

; MAKE SOUND FROM VARIABLES

a2amp     expseg    1, p3, .00000001

aleft     oscili    a2amp*kampleft, ifreq, 3
aright    oscili    a2amp*kampright, ifreq, 3

; SET INTERAURAL TIME DELAY

kdiffdist =         aleft-aright
kdeldiff  =         kdiffdist/ic
adump     delayr    .125
asigleft  deltapi   .0625-kdeldiff
          delayw    aleft

asigright delay     aright, .0625

          outs      asigleft/32768, asigright/32768

          endin
</CsInstruments>
<CsScore>
; Function 1 is table of normalized phase values
; Function 2 is table of amplitude envelope generator
; Function 3 is table of sine wave for sound generatior

f 1 0 4096 7 0 4096 1
f 2 0 4096 7 1 3000 0 1096 0
f 3 0 4096 10 1
f 4 0 1025 8 0.930000 22 0.670000 56 0.370000 165 0.110000 195 0.050000 225 0.000000 361 0.000000

; P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .1 .2 85 8.00 -10 1 -10 1 2
s
i 1 .1 .2 85 8.00 -8 1 -8 1 2
s
i 1 .1 .2 85 8.00 -6 1 -6 1 2
s
i 1 .1 .2 85 8.00 -4 1 -4 1 2
s
i 1 .1 .2 85 8.00 -2 1 -2 1 2
s
i 1 .1 .2 85 8.00 0 1 0 1 2
s
i 1 .1 .2 85 8.00 2 1 2 1 2
s
i 1 .1 .2 85 8.00 4 1 4 1 2
s
i 1 .1 .2 85 8.00 6 1 6 1 2
s
i 1 .1 .2 85 8.00 8 1 8 1 2
s
i 1 .1 .2 85 8.00 10 1 10 1 2
s
i 1 .1 .2 85 8.00 -10 2 -10 2 2
s
i 1 .1 .2 85 8.00 -8 2 -8 2 2
s
i 1 .1 .2 85 8.00 -6 2 -6 2 2
s
i 1 .1 .2 85 8.00 -4 2 -4 2 2
s
i 1 .1 .2 85 8.00 -2 2 -2 2 2
s
i 1 .1 .2 85 8.00 0 2 0 2 2
s
i 1 .1 .2 85 8.00 2 2 2 2 2
s
i 1 .1 .2 85 8.00 4 2 4 2 2
s
i 1 .1 .2 85 8.00 6 2 6 2 2
s
i 1 .1 .2 85 8.00 8 2 8 2 2
s
i 1 .1 .2 85 8.00 10 2 10 2 2
s
i 1 .1 .2 85 8.00 -10 4 -10 4 2
s
i 1 .1 .2 85 8.00 -8 4 -8 4 2
s
i 1 .1 .2 85 8.00 -6 4 -6 4 2
s
i 1 .1 .2 85 8.00 -4 4 -4 4 2
s
i 1 .1 .2 85 8.00 -2 4 -2 4 2
s
i 1 .1 .2 85 8.00 0 4 0 4 2
s
i 1 .1 .2 85 8.00 2 4 2 4 2
s
i 1 .1 .2 85 8.00 4 4 4 4 2
s
i 1 .1 .2 85 8.00 6 4 6 4 2
s
i 1 .1 .2 85 8.00 8 4 8 4 2
s
i 1 .1 .2 85 8.00 10 4 10 4 2
s
i 1 .1 .2 85 8.00 -10 8 -10 8 2
s
i 1 .1 .2 85 8.00 -8 8 -8 8 2
s
i 1 .1 .2 85 8.00 -6 8 -6 8 2
s
i 1 .1 .2 85 8.00 -4 8 -4 8 2
s
i 1 .1 .2 85 8.00 -2 8 -2 8 2
s
i 1 .1 .2 85 8.00 0 8 0 8 2
s
i 1 .1 .2 85 8.00 2 8 2 8 2
s
i 1 .1 .2 85 8.00 4 8 4 8 2
s
i 1 .1 .2 85 8.00 6 8 6 8 2
s
i 1 .1 .2 85 8.00 8 8 8 8 2
s
i 1 .1 .2 85 8.00 10 8 10 8 2
s
i 1 .1 .2 85 8.00 -10 16 -10 16 2
s
i 1 .1 .2 85 8.00 -8 16 -8 16 2
s
i 1 .1 .2 85 8.00 -6 16 -6 16 2
s
i 1 .1 .2 85 8.00 -4 16 -4 16 2
s
i 1 .1 .2 85 8.00 -2 16 -2 16 2
s
i 1 .1 .2 85 8.00 0 16 0 16 2
s
i 1 .1 .2 85 8.00 2 16 2 16 2
s
i 1 .1 .2 85 8.00 4 16 4 16 2
s
i 1 .1 .2 85 8.00 6 16 6 16 2
s
i 1 .1 .2 85 8.00 8 16 8 16 2
s
i 1 .1 .2 85 8.00 10 16 10 16 2
s
i 1 .1 .2 85 8.00 -10 32 -10 32 2
s
i 1 .1 .2 85 8.00 -8 32 -8 32 2
s
i 1 .1 .2 85 8.00 -6 32 -6 32 2
s
i 1 .1 .2 85 8.00 -4 32 -4 32 2
s
i 1 .1 .2 85 8.00 -2 32 -2 32 2
s
i 1 .1 .2 85 8.00 0 32 0 32 2
s
i 1 .1 .2 85 8.00 2 32 2 32 2
s
i 1 .1 .2 85 8.00 4 32 4 32 2
s
i 1 .1 .2 85 8.00 6 32 6 32 2
s
i 1 .1 .2 85 8.00 8 32 8 32 2
s
i 1 .1 .2 85 8.00 10 32 10 32 2
s
i 1 .1 .2 85 8.00 -10 64 -10 64 2
s
i 1 .1 .2 85 8.00 -8 64 -8 64 2
s
i 1 .1 .2 85 8.00 -6 64 -6 64 2
s
i 1 .1 .2 85 8.00 -4 64 -4 64 2
s
i 1 .1 .2 85 8.00 -2 64 -2 64 2
s
i 1 .1 .2 85 8.00 0 64 0 64 2
s
i 1 .1 .2 85 8.00 2 64 2 64 2
s
i 1 .1 .2 85 8.00 4 64 4 64 2
s
i 1 .1 .2 85 8.00 6 64 6 64 2
s
i 1 .1 .2 85 8.00 8 64 8 64 2
s
i 1 .1 .2 85 8.00 10 64 10 64 2
s
</CsScore>
</CsoundSynthesizer>
