<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-earsxy.csd: A Sound on a Straight Line
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

          instr     1

; SET CONSTANTS FOR USE OF INSTRUMENTS

ic        =         344           ; SPEED OF SOUND 344 METERS/SECOND
ileftear  =         -.11          ; POINT ON X AXIS OF LEFT EAR IN METERS
irightear =         .11           ; POINT ON X AXIS OF RIGHT EAR IN METERS
iyaxispoint =         0           ; LINE ON Y AXIS WHICH BOTH EARS LIE
ifreq     =         cpspch(p5)    ; CONVERT FROM PCH NOTATION TO HERTZ
iamp      =         ampdbfs(p4)   ; CONVERT FROM DB TO AMPLITUDE

; INITIALIZE VARIABLES FOR USE AT START OF INSTRUMENT

kinstphs  init      0
kdleft1   init      0
kdright1  init      0

; SET MOVEMENT BETWEEN POINTS

kx        line      p6, p3, p8    ; X AXIS MOVEMENT
ky        line      p7, p3, p9    ; Y AXIS MOVEMENT

; COMPUTE DISTANCE BETWEEN POINT (KX, KY) AND LISTENER

kdistleft =         sqrt( ((kx - ileftear)*(kx - ileftear)) + ((ky-iyaxispoint)*(ky-iyaxispoint)) )
kdistright =         sqrt( ((kx - irightear)*(kx - irightear)) + ((ky-iyaxispoint)*(ky-iyaxispoint)) )

; DETERMINE CURRENT DISTANCE AND PREVIOUS DISTANCE
; SET THE PREVIOUS = CURRENT DISTANCE AT START OF INST.

kdleft2   =         ( kinstphs>0  ?  kdleft1 :  kdistleft)
kdright2  =         ( kinstphs>0  ?  kdright1 :  kdistright)
kdleft1   =         kdistleft
kdright1  =         kdistright
kinstphs  =         kinstphs + 1  ; INCREMENT PHASE VALUE OF INST.

; CALCULATE DOPPLER SHIFT

kchdleft  =         kdleft1 - kdleft2
kchdright =         kdright1 - kdright2
kchfreqleft =         ( ic/(ic + (kchdleft*kr)) )
kchfreqright =         ( ic/(ic + (kchdright*kr)) )

; CALCULATE AMPLITUDE MOD RELATING TO DISTANCE

kphleft   =         abs(kdleft1)
kphright  =         abs(kdright1)
kcalcleft tablei    kphleft, 4
kcalcright tablei    kphright, 4
kcalcleft =         (kphleft>ftlen(4)  ?  0 :  kcalcleft)
kcalcright =         (kphright>ftlen(4)  ?  0 :  kcalcright)
kampleft  =         iamp*kcalcleft
kampright =         iamp*kcalcright

; SET UP OSCILLATOR WHICH READS FUNC. TABLE FOR REPEATED NOTE AMP.

aphs      oscili    1, p10, 1     ; PHASE GENERATOR FROM 0 TO 1
aamp      tablei    aphs*ftlen(2), 2 ; AMPLITUDE ENV. GENERATOR

; MAKE SOUND FROM VARIABLES

aleft     oscili    aamp*kampleft, ifreq*kchfreqleft, 3
aright    oscili    aamp*kampright, ifreq*kchfreqright, 3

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
f 4 0 1025 8 0.930000 22 0.670000 56 0.370000 165 0.110000 195 0.050000 225 0.000000 361 0.000000

; P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .25 3.25 -5 9.00 0 .001 0 5 30
e
i 1 3.25 6.5 -84 30 0 -30 0

e
</CsScore>
</CsoundSynthesizer>
