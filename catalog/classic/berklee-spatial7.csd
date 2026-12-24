<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-spatial7.csd: Faster Than Sound
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

          instr     1

; SET CONSTANTS FOR USE OF INSTRUMENTS

ic        =         344           ; SPEED OF SOUND 344 METERS/SECOND
idbdist   =         .001          ; DISTANCE AT WHICH P4 IS DB OF SOUND
ileftear  =         -.11          ; POINT ON X AXIS OF LEFT EAR IN METERS
irightear =         .11           ; POINT ON X AXIS OF RIGHT EAR IN METERS
ifreq     =         cpspch(p5)    ; CONVERT FROM PCH NOTATION TO HERTZ
iamp      =         ampdb(p4)     ; CONVERT FROM DB TO AMPLITUDE
ieardist  =         sqrt((ileftear-irightear)*(ileftear-irightear))
imaxdelay =         ieardist/ic   ; MAXIMUM INTERAURAL DELAY TIME

; INITIALIZE VARIABLES FOR USE AT START OF INSTRUMENT

kinstphs  init      0
kdleft1   init      0
kdright1  init      0

; SET MOVEMENT BETWEEN POINTS

kx        line      p6, p3, p8    ; X AXIS MOVEMENT
ky        line      p7, p3, p9    ; Y AXIS MOVEMENT

; COMPUTE DISTANCE BETWEEN POINT (KX, KY) AND LISTENER

kdistleft =         sqrt( ((kx - ileftear)*(kx - ileftear)) + (ky*ky) )
kdistright =         sqrt( ((kx - irightear)*(kx - irightear)) + (ky*ky) )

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
; kfreqleft     =         ( (p6-p8)>0  ?  1/kchfreqleft  :  kchfreqleft)
; kfreqright    =         ( (p6-p8)>0  ?  1/kchfreqright  :  kchfreqright)

; CALCULATE AMPLITUDE USING INVERSE SQUARE LAW

; kcalcleft     =         1/(sqrt(kdleft1*kdleft1*kdleft1))
; kcalcright    =         1/(sqrt(kdright1*kdright1*kdright1))

; kampleft      =         iamp*kcalcleft
; kampright     =         iamp*kcalcright

kphleft   =         abs(kdleft1)
kphright  =         abs(kdright1)

kphaseleft =         (kphleft>ftlen(4)  ?  ftlen(4) : kphleft)
kphaseright =         (kphright>ftlen(4)  ?  ftlen(4) : kphright)
kdbmodleft tablei    kphaseleft, 4
kdbmodright tablei    kphaseright, 4
ktestleft =         ampdb(kdbmodleft*p4)
ktestright =         ampdb(kdbmodright*p4)

; SET UP OSCILLATOR WHICH READS FUNC. TABLE FOR REPEATED NOTE AMP.

aphs      oscili    1, p10, 1     ; PHASE GENERATOR FROM 0 TO 1
aamp      tablei    aphs*ftlen(2), 2 ; AMPLITUDE ENV. GENERATOR

; MAKE SOUND FROM VARIABLES

aleft     oscili    aamp*ktestleft, ifreq*kchfreqleft, 3
aright    oscili    aamp*ktestright, ifreq*kchfreqright, 3

; SET INTERAURAL TIME DELAY

kdiffdist =         kdleft1-kdright1
kdeldiff  =         kdiffdist/ic
adump     delayr    2
asigleft  deltapi   1-kdeldiff
          delayw    aleft
aleftsig  balance   asigleft, aleft
asigright delay     aright, 1
arightsig balance   asigright, aright

          outs      aleftsig/32768, arightsig/32768

          endin
</CsInstruments>
<CsScore>
; Function 1 is table of normalized phase values
; Function 2 is table of amplitude envelope generator
; Function 3 is table of sine wave for sound generatior
; Function 4 reads the distance vs. db table created by tablemaker.orc

f 1 0 4096 7 0 4096 1
f 2 0 4096 7 1 3000 0 1096 0
f 3 0 4096 10 1
f 4 0 1024 7 1 1024 0
; f5  0  1024   7  1  1024  0        ;test function

; P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .5 3 85 9.00 0 1 0 2000 30
e
i 1 .5 6 90 9.00 5000 0 0 0 15
e
i 1 .5 1 85 9.07 10 .01 10 .01 10
s
i 1 .5 5 75 8.00 -10 .01 -10 .01 10
s
i 1 .5 3 90 9.00 -200 0 200 0 15
e
</CsScore>
</CsoundSynthesizer>
