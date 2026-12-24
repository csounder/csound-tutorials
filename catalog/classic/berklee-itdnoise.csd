<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-itdnoise.csd: Noise in Space, with Test Signal
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
; inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

; MAKE A CALABRATION TEST SIGNAL BEFORE LECTURE STARTS

          instr     1

; SET CONSTANTS FOR USE OF INSTRUMENTS

ic        =         344          ; SPEED OF SOUND 344 METERS/SECOND
idbdist   =         .001         ; DISTANCE AT WHICH P4 IS DB OF SOUND
ileftear  =         -.22         ; POINT ON X AXIS OF LEFT EAR IN METERS
irightear =         .22          ; POINT ON X AXIS OF RIGHT EAR IN METERS
iyaxispoint =         0          ; LINE ON Y AXIS WHICH BOTH EARS LIE
ifreq     =         cpspch(p5)   ; CONVERT FROM PCH NOTATION TO HERTZ
iamp      =         ampdb(p4)    ; CONVERT FROM DB TO AMPLITUDE
ieardist  =         sqrt((ileftear-irightear)*(ileftear-irightear))
imaxdelay =         ieardist/ic  ; MAXIMUM INTERAURAL DELAY TIME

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

; MAKE SOUND FROM VARIABLES

a2amp     expseg    1, .3, .000001, p4-.3, .000001
anoise    rand      .61

aleft     =         anoise*a2amp
aright    =         anoise*a2amp

; SET INTERAURAL TIME DELAY

kdiffdist =         kdistleft-kdistright
kdeldiff  =         kdiffdist/ic
adump     delayr    .125
asigleft  deltapi   .0625-kdeldiff
          delayw    aleft
aleftsig  balance   asigleft, aleft
asigright delay     aright, .0625
arightsig balance   asigright, aright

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

i 1 .5 2 85 7.00 -10 1 -10 1 2
s
i 1 .5 2 85 7.00 -8 1 -8 1 2
s
i 1 .5 2 85 7.00 -6 1 -6 1 2
s
i 1 .5 2 85 7.00 -4 1 -4 1 2
s
i 1 .5 2 85 7.00 -2 1 -2 1 2
s
i 1 .5 2 85 7.00 0 1 0 1 2
s
i 1 .5 2 85 7.00 2 1 2 1 2
s
i 1 .5 2 85 7.00 4 1 4 1 2
s
i 1 .5 2 85 7.00 6 1 6 1 2
s
i 1 .5 2 85 7.00 8 1 8 1 2
s
i 1 .5 2 85 7.00 10 1 10 1 2

e
</CsScore>
</CsoundSynthesizer>
