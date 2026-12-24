<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-spatial4.csd: Straight Through the Head
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

          instr     1
          setksmps  1

; SET CONSTANTS FOR USE OF INSTRUMENTS

ic        =         344           ; SPEED OF SOUND 344 METERS/SECOND
idbdist   =         .001          ; DISTANCE AT WHICH P4 IS DB OF SOUND
ileftear  =         -.11          ; POINT ON X AXIS OF LEFT EAR IN METERS
irightear =         .11           ; POINT ON X AXIS OF RIGHT EAR IN METERS
ifreq     =         cpspch(p5)    ; CONVERT FROM PCH NOTATION TO HERTZ
iamp      =         ampdbfs(p4)   ; CONVERT FROM DB TO AMPLITUDE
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

; CALCULATE TIMING DIFFERENCE BETWEEN RECEPTERS

kdelayleft =         kdleft1/ic
kdelayright =         kdright1/ic
kitdleft  =         kdelayleft-kdelayright
kitdright =         kdelayright-kdelayleft

; CALCULATE AMPLITUDE USING INVERSE SQUARE LAW

kcalcleft =         1/(sqrt(kdleft1*kdleft1*kdleft1))
kcalcright =         1/(sqrt(kdright1*kdright1*kdright1))

kampleft  =         iamp*kcalcleft
kampright =         iamp*kcalcright

kampmod   expseg    .0000001, p3/8, .0001, p3/8, .01, p3/4, 1, p3/4, .01, p3/8, .0001, p3/8, .0000001

; SET UP OSCILLATOR WHICH READS FUNC. TABLE FOR REPEATED NOTE AMP.

aphs      oscili    1, p10, 1     ; PHASE GENERATOR FROM 0 TO 1
aamp      tablei    aphs*ftlen(2), 2 ; AMPLITUDE ENV. GENERATOR

; MAKE SOUND FROM VARIABLES

aleft     oscili    iamp*aamp*kampmod, ifreq*kchfreqleft, 3
aright    oscili    iamp*aamp*kampmod, ifreq*kchfreqright, 3

; SET INTERAURAL TIME DELAY

adump     delayr    .0007
asigleft  deltapi   .0014-kitdleft
          delayw    aleft
; aleftsig      balance   asigleft, aleft
adump     delayr    .0007
asigright deltapi   .0014-kitdright
          delayw    aright
; arightsig     balance   asigright, aright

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

; P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .5 2 0 9.00 4.3125 0 -4.3125 0 15
e
i 1 .5 1 -5 9.07 10 .01 10 .01 10
s
i 1 .5 5 -15 8.00 -10 .01 -10 .01 10
s
i 1 .5 3 0 9.00 -200 0 200 0 15
e
</CsScore>
</CsoundSynthesizer>
