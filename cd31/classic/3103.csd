<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3103.csd: A Marimba Comes into Focus
; after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A MARIMBA COMES INTO FOCUS
ifar      =         p5                ; HOW FAR AWAY WE START
; K3: THE AMOUNT OF CHANCE GOES TO 0
k3        linseg    ifar, p3*.65, 0, p3*.35, 0
a1        randi     1, 11, p6
; A3: THE DENSITY, FROM A CLOUD TO SEPARATE STROKES
a3        expseg    p7, p3*.65, 7, p3*.35, 5
a3        =         a3*(1+.6*a1*k3)
; A6: THE PITCH ENVELOPE A8, WITH THE SAME CHANCE
a8        linseg    p8, p3*.65, 1, p3*.35, 1
a6        =         a8*p4*(1+.8*a1*k3)
; A5: THE SPEED CONTROL IS STATIC. EVERY GRAIN STARTS AT THE STROKE
a5        =         a(p9*k3)
; THE GRAINS GET LONGER, AND THEN THEY ARE WHOLE MARIMBA NOTES
kdur      linseg    .03, p3*.65, .7, p3*.35, .7
kris      linseg    .012, p3*.6, .001, p3*.4, .001
kdec      linseg    .012, p3*.65, .25, p3*.35, .25
; A7: THE AMPLITUDE ENVELOPE
a7        linseg    0, p3*.2, .5, p3*.45, 1, p3*.3, 1, p3*.05, 0
asig      fog       a7*.3, a3, a6, a5, 0, 0, kris, kdur, kdec, 120, 1, 2, p3, 0, 1
          outch     1, asig*(1-p10), 2, asig*p10
          endin
</CsInstruments>
<CsScore>
f1   0  65536 1 "marimba.wav" 0 0 0 ; ONE MARIMBA NOTE
f2   0  1024  19 .5 .5 270 .5       ; THE RISE OF EVERY GRAIN

; ins  strt  dur  pitch   chance  seed  dens  pch1  place  pan
i 1    0     14   1       .5      .11   50    3     .06    .3
i 1    4     13   1.5     .7      .37   70    .4    .1     .75
i 1    8     14   .75     .4      .62   40    2     .04    .1
i 1    12    14   1.1892  .8      .83   90    .6    .12    .6
</CsScore>
</CsoundSynthesizer>
