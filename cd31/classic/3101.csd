<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3101.csd: A Voice Dissolves
; after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A VOICE BECOMES SIX STREAMS, AND A VOICE AGAIN
; HOW FAR WE ARE FROM THE VOICE: 0, 1, 0
kfar      linseg    0, p3*.2, 0, p3*.2, 1, p3*.2, 1, p3*.2, 0, p3*.2, 0
; K14 -> K19: LIKE A VOICE AT BOTH ENDS, EQUAL IN THE MIDDLE
k14       =         1+(.6-1)*kfar
k15       =         0.45+(.6-0.45)*kfar
k16       =         0.35+(.6-0.35)*kfar
k17       =         0.4+(.6-0.4)*kfar
k18       =         0.14+(.6-0.14)*kfar
k19       =         0.1+(.6-0.1)*kfar
; A5: THE COMMON FUNDAMENTAL, WITH VIBRATO
avib      poscil    p4*.012, 5.5
a5        =         p4+avib
; A20 -> A25: EACH STREAM MULTIPLIES THE FUNDAMENTAL ON ITS OWN PATH
a20       expseg    1, p3*.2, 1, p3*.25, .02, p3*.2, .05, p3*.15, 1, p3*.2, 1
a21       expseg    1, p3*.25, 1, p3*.15, .08, p3*.25, .015, p3*.15, 1, p3*.2, 1
a22       expseg    1, p3*.22, 1, p3*.2, .05, p3*.15, .012, p3*.23, 1, p3*.2, 1
a23       expseg    1, p3*.3, 1, p3*.2, .03, p3*.2, .12, p3*.12, 1, p3*.18, 1
a24       expseg    1, p3*.18, 1, p3*.2, .1, p3*.2, .025, p3*.24, 1, p3*.18, 1
a25       expseg    1, p3*.26, 1, p3*.14, .04, p3*.3, .09, p3*.12, 1, p3*.18, 1
; A30 -> A35: AND ITS OWN PATH FOR THE FORMANT
a30       linseg    1, p3*.25, 1, p3*.25, 1.9, p3*.3, 1, p3*.2, 1
a31       linseg    1, p3*.25, 1, p3*.25, .55, p3*.3, 1, p3*.2, 1
a32       linseg    1, p3*.25, 1, p3*.15, .4, p3*.4, 1, p3*.2, 1
a33       linseg    1, p3*.25, 1, p3*.35, 1.6, p3*.2, 1, p3*.2, 1
a34       linseg    1, p3*.25, 1, p3*.25, .7, p3*.3, 1, p3*.2, 1
a35       linseg    1, p3*.25, 1, p3*.2, .3, p3*.35, 1, p3*.2, 1
; K40: ONE OCTAVE LOWER BY THE END
k40       linseg    0, p3*.4, 0, p3*.4, 1, p3*.2, 1
; THE GRAINS ARE LONGER WHEN YOU CAN HEAR THEM ONE BY ONE
kdur      =         .02+.08*kfar
kdec      =         .007+.04*kfar
a9        fof       k14, a5*a20, 609*a30, k40, 100*(1-.9*kfar), .003, kdur, kdec, 200, 1, 2, p3
a10       fof       k15, a5*a21, 1000*a31, k40, 100*(1-.9*kfar), .003, kdur, kdec, 200, 1, 2, p3
a11       fof       k16, a5*a22, 2450*a32, k40, 120*(1-.9*kfar), .003, kdur, kdec, 200, 1, 2, p3
a12       fof       k17, a5*a23, 2700*a33, k40, 130*(1-.9*kfar), .003, kdur, kdec, 200, 1, 2, p3
a13       fof       k18, a5*a24, 3240*a34, k40, 135*(1-.9*kfar), .003, kdur, kdec, 200, 1, 2, p3
a14       fof       k19, a5*a25, 4400*a35, k40, 140*(1-.9*kfar), .003, kdur, kdec, 200, 1, 2, p3
; K41 AND K42: THE ODD AND THE EVEN STREAMS GO THEIR OWN WAYS
k41       linseg    1, p3*.2, 1, p3*.2, .2, p3*.2, .8, p3*.2, 0, p3*.2, 0
k42       linseg    1, p3*.25, 1, p3*.2, .9, p3*.2, .1, p3*.2, 0, p3*.15, 0
kenv      linseg    0, .5, 1, p3-2, 1, 1.5, 0
aodd      =         (a9+a11+a13)*kenv*p5
aeven     =         (a10+a12+a14)*kenv*p5
          outch     1, aodd*k41+aeven*k42, 2, aodd*(1-k41)+aeven*(1-k42)
          endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1            ; SINE
f2   0  1024  19 .5 .5 270 .5 ; THE RISE OF EVERY GRAIN

; ins  strt  dur  freq  amp
i 1    0     30   220   .3
</CsScore>
</CsoundSynthesizer>
