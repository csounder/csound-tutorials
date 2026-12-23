<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3102.csd: A Voice in FOG
; after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; FOG TRANSFORMS A SOUND FILE
isize     =         ftlen(1)
ilen      =         p4                ; LENGTH OF THE SOUND, IN SECONDS
; A2: PITCH, FROM 3 TIMES THE ORIGINAL TO .2
a2        linseg    1, p3*.12, 1, p3*.2, 3, p3*.2, .7, p3*.23, .2, p3*.15, 1, p3*.1, 1
; K2: THE SPEED. 1 IS THE ORIGINAL
k2        linseg    1, p3*.1, 1, p3*.1, .15, p3*.35, .3, p3*.25, .1, p3*.1, 1, p3*.1, 1
a5        phasor    k2/ilen
; A1: A RANDOM VARIATION, LARGEST IN THE MIDDLE
krnd      linseg    0, p3*.12, 0, p3*.4, .12, p3*.3, .02, p3*.08, 0, p3*.1, 0
a1        randi     krnd, 9
aspd      =         (a5-a1)*ilen*sr/isize
kdens     linseg    60, p3*.15, 60, p3*.3, 18, p3*.35, 45, p3*.2, 60
asig      fog       p5, kdens, a2, aspd, 0, 0, .01, .05, .02, 60, 1, 2, p3, 0, 1
asig2     fog       p5, kdens*.97, a2*1.004, aspd, 0, 0, .01, .05, .02, 60, 1, 2, p3, .5, 1
kenv      linseg    0, .05, 1, p3-1.05, 1, 1, 0
          outch     1, asig*kenv, 2, asig2*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "speech.wav" 0 0 0 ; THE SOUND FILE
f2   0  1024  19 .5 .5 270 .5      ; THE RISE OF EVERY GRAIN

; ins  strt  dur  length  amp
i 1    0     40   5.9     .38
</CsScore>
</CsoundSynthesizer>
