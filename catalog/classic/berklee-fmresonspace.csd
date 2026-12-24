<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-fmresonspace.csd: FM Voice Walking Past
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

          instr     1

; SET CONSTANTS FOR USE OF INSTRUMENTS

ic        =         344          ; SPEED OF SOUND 344 METERS/SECOND
ileftear  =         -.11         ; POINT ON X AXIS OF LEFT EAR IN METERS
irightear =         .11          ; POINT ON X AXIS OF RIGHT EAR IN METERS
iyaxispoint =         0          ; LINE ON Y AXIS WHICH BOTH EARS LIE
ifreq     =         cpspch(p5)   ; CONVERT FROM PCH NOTATION TO HERTZ
iamp      =         ampdbfs(p4)  ; CONVERT FROM DB TO AMPLITUDE

; INITIALIZE VARIABLES FOR USE AT START OF INSTRUMENT

kinstphs  init      0
kdleft1   init      0
kdright1  init      0

; SET MOVEMENT BETWEEN POINTS

kx        line      p6, p3, p8   ; X AXIS MOVEMENT
ky        line      p7, p3, p9   ; Y AXIS MOVEMENT

; COMPUTE DISTANCE BETWEEN POINT (KX, KY) AND LISTENER

kdistleft =         sqrt( ((kx - ileftear)*(kx - ileftear)) + ((ky-iyaxispoint)*(ky-iyaxispoint)) )
kdistright =         sqrt( ((kx - irightear)*(kx - irightear)) + ((ky-iyaxispoint)*(ky-iyaxispoint)) )

; DETERMINE CURRENT DISTANCE AND PREVIOUS DISTANCE
; SET THE PREVIOUS = CURRENT DISTANCE AT START OF INST.

kdleft2   =         ( kinstphs>0  ?  kdleft1 :  kdistleft)
kdright2  =         ( kinstphs>0  ?  kdright1 :  kdistright)
kdleft1   =         kdistleft
kdright1  =         kdistright
kinstphs  =         kinstphs + 1 ; INCREMENT PHASE VALUE OF INST.

; CALCULATE DOPPLER SHIFT

kchdleft  =         kdleft1 - kdleft2
kchdright =         kdright1 - kdright2
kchfreqleft =         ( ic/(ic + (kchdleft*kr)) )
kchfreqright =         ( ic/(ic + (kchdright*kr)) )
; kfreqleft     =         ( (p6-p8)>0  ?  1/kchfreqleft  :  kchfreqleft)
; kfreqright    =         ( (p6-p8)>0  ?  1/kchfreqright  :  kchfreqright)

; CALCULATE AMPLITUDE MOD RELATING TO DISTANCE

kphleft   =         abs(kdleft1)*10
kphright  =         abs(kdright1)*10
kcalcleft tablei    kphleft, 4
kcalcright tablei    kphright, 4
kcalcleft =         (kphleft>ftlen(4)  ?  0 :  kcalcleft)
kcalcright =         (kphright>ftlen(4)  ?  0 :  kcalcright)
kampleft  =         iamp*kcalcleft
kampright =         iamp*kcalcright

kfreqleft1 =         ifreq*kchfreqleft
kfreqleft2 =         kfreqleft1*2
kfreqleft3 =         kfreqleft1*(7/6)
kfreqleft4 =         kfreqleft1/6
kfreqright1 =         ifreq*kchfreqright
kfreqright2 =         kfreqright1*2
kfreqright3 =         kfreqright1*(7/6)
kfreqright4 =         kfreqright1/6

k1        linseg    0, (p3*.1), 1, (p3*.15), 1, (p3*.75), 0
k2        linseg    0, (p3*.25), 1, (p3*.25), 1, (p3*.5), 0
k3        linseg    0, (p3*.5), 1, (p3*.25), 1, (p3*.25), 0
k4        linseg    0, (p3*.75), 1, (.15*p3), 1, (p3*.1), 0

aleft1    foscili   kampleft, kfreqleft1, 1, 2, 4*k1, 3
aleft2    foscili   kampleft, kfreqleft2, 1, 2, 4*k1, 3
aleft3    foscili   kampleft, kfreqleft3, 1, 2, 4*k1, 3
aleft4    foscili   kampleft, kfreqleft4, 1, 2, 4*k1, 3
aright1   foscili   kampright, kfreqright1, 1, 2, 4*k1, 3
aright2   foscili   kampright, kfreqright2, 1, 2, 4*k1, 3
aright3   foscili   kampright, kfreqright3, 1, 2, 4*k1, 3
aright4   foscili   kampright, kfreqright4, 1, 2, 4*k1, 3

afiltleft1 reson     aleft1, (k1*900)-250, 25
afiltleft2 reson     aleft2, (k2*900)-250, 25
afiltleft3 reson     aleft3, (k3*900)-250, 25
afiltleft4 reson     aleft4, (k4*900)-250, 25
afiltright1 reson     aright1, (k1*900)-250, 25
afiltright2 reson     aright2, (k2*900)-250, 25
afiltright3 reson     aright3, (k3*900)-250, 25
afiltright4 reson     aright4, (k4*900)-250, 25

atotfiltsleft =         afiltleft1 + afiltleft2 + afiltleft3 + afiltleft4
atotfiltsright =         afiltright1 + afiltright2 + afiltright3 + afiltright4

aballeft  balance   atotfiltsleft, aleft1
abalright balance   atotfiltsright, aright1

; kampenv  expseg    0.00000001, .5, 1, p3-1, 1, .5, 0.00000001

aleft     =         aballeft     ; *kampenv
aright    =         abalright    ; *kampenv

; SET INTERAURAL TIME DELAY

kdiffdist =         kdleft1-kdright1
kdeldiff  =         kdiffdist/ic
adump     delayr    .125
asigleft  deltapi   .0625-kdeldiff
          delayw    aleft
asigright delay     aright, .0625

          outs      asigleft, asigright

          endin
</CsInstruments>
<CsScore>
; Function 1 is table of normalized phase values
; Function 2 is table of amplitude envelope generator
; Function 3 is table of sine wave for sound generatior

f 1 0 4096 7 0 4096 1
f 2 0 4096 7 1 3000 0 1096 0
f 3 0 4096 10 1
; F4  0 1025 8  0.930000 22 0.670000 56 0.370000 165 0.110000 195 0.050000 225 0.000000 361 0.000000
f 4 0 1025 7 1 1024 0
; P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .5    3 -10.2 7.00 0    300 5   -300 15
i 1 2.875 5 -10.2 7.00 -300 15  -10 10

e
</CsScore>
</CsoundSynthesizer>
