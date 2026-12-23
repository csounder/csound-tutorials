<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3104.csd: Around Eight Speakers
; after Michael Clarke. From The Csound Book, CD-ROM chapter 31. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaglob    init      0

          instr     1                 ; A SOUND MOVES AROUND EIGHT SPEAKERS
; THE SOURCE: ONE STREAM OF GRAINS
asrc      fog       .5, p4, p5, a(0), 0, 0, .001, .3, .1, 60, 1, 2, p3, 0, 1
; THE PATH: TURNS PER SECOND, AND THE DISTANCE. 1 IS THE CIRCLE OF SPEAKERS
kturn     linseg    0, p3*.6, p6*p3*.6, p3*.4, p6*p3*1.3
kdist     linseg    p7, p3/2, p8, p3/2, p7
; DOPPLER SHIFT: THE TIME FROM THE SOURCE TO THE MIDDLE, WITH SPEAKERS AT 5 METERS
asrc      vdelay3   asrc, a(port(kdist, .05, p7)*5/344*1000), 200
; CHOWNING: DIRECT SOUND 1/D, GLOBAL REVERB 1/D * 1/SQRT(D)
adry      =         asrc/kdist
gaglob    =         gaglob+asrc/kdist/sqrt(kdist)*.25
; WHICH TWO OF THE EIGHT SPEAKERS, AND HOW MUCH OF EACH
kpos      =         frac(kturn)*8
kfrom     =         int(kpos)
kbet      =         (kpos-kfrom)*1.5708
kto       =         (kfrom+1)%8
; SPEAKER 0 IS IN FRONT, 2 AT THE RIGHT, 4 BEHIND, 6 AT THE LEFT.
; WITH EIGHT SPEAKERS: NCHNLS = 8, OUTCH KFROM+1, ADRY*COS(KBET), KTO+1, ADRY*SIN(KBET)
; HERE, TWO CHANNELS: EVERY SPEAKER HAS ITS PLACE BETWEEN LEFT AND RIGHT
kr1       =         .5+.5*sin(kfrom*.7854)
kr2       =         .5+.5*sin(kto*.7854)
aleft     =         adry*(cos(kbet)*sqrt(1-kr1)+sin(kbet)*sqrt(1-kr2))
aright    =         adry*(cos(kbet)*sqrt(kr1)+sin(kbet)*sqrt(kr2))
          outch     1, aleft, 2, aright
          endin

          instr     99                ; GLOBAL REVERB
al, ar    reverbsc  gaglob, gaglob, .82, 9000
          outch     1, al, 2, ar
gaglob    =         0
          endin
</CsInstruments>
<CsScore>
f1   0  65536 1 "marimba.wav" 0 0 0 ; ONE MARIMBA NOTE
f2   0  1024  19 .5 .5 270 .5       ; THE RISE OF EVERY GRAIN

; ON THE CIRCLE
; ins  strt  dur  dens  pitch  turns  dist1  dist2
i 1    0     14   9     1      .25    1      1

; FROM FAR AWAY, FASTER
; ins  strt  dur  dens  pitch  turns  dist1  dist2
i 1    14.5  14   13    1.5    .5     5      1
; ins  strt  dur
i 99   0     32
</CsScore>
</CsoundSynthesizer>
