<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-randompluck.csd: Random Plucks
; Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; STRETCHY PLUCK   WORKING!

; NEW PANNED PLUCKED INSTRUMENT WITH
; CHOICE OF DYNAMIC PANNING, STRETCH FACTOR, PITCH

          instr     1

imethod   =         p4                                          ; TYPE OF PLUCK
ipitch    =         cpspch(p5)                                  ; PITCH OF THE PLUCK OPCODE

istrtpos  =         p6                                          ; PANNING INFORMATION
ipantime  =         p7
istereopos =         p8

iamp      =         ampdb(p9)                                   ; AMPLITUDE ID DB OF PLUCK SIGNAL
iparm1    =         p10

klocapan  line      istrtpos, ipantime, istereopos              ; PANNING EFFECT WITH START,RATE AND END
kloca     =         sqrt(limit(klocapan, 0, 1))                 ; TRANSFORMS INTO LINEAR FADE

ilforate  =         p11
iseed     =         p12

kindex    randh     int(7), ilforate, iseed
kpitch    table     abs(kindex), 2
istretch  =         i(kpitch)+1
          print     istretch

asound    pluck     iamp, ipitch, ipitch, 1, imethod, iparm1, istretch ; RANDOM STRETCH

          outs ((asound*kloca)/11703)*0.403, ((asound*(1-kloca))/11703)*0.403 ; OUTPUTS IN LINEAR STEREO WITH POSITION

          endin
</CsInstruments>
<CsScore>
; RANDOM PLUCK

; TEST SCORE FOR THE RANDOMPLUCK.ORC FILE

f 1 0 1024 10 1
f 2 0 8 -2 1 10 9 8 3 5 8 4  ; GENERATES A TABLE WITH 32 POINTS
; FROM 1 TO 32

t 0 60 8 120 12 60
; ins strt dur imethod ipitch istrtpos ipantime istereopos kamp iparm1 ilforate iseed
i 1   0    .5  4       7.1    .1       .5       1          80   .2     1        .1
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .4
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .5
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .6
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .7
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .8
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .4
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .5
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .6
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .7
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .8
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .4
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .5
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .3
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .6
i 1   +    .   4       6.1    1        .5       .5         80   .5     2        .2
i 1   +    .   4       8.1    .5       .3       1          80   .1     4        .7
i 1   +    .   4       5.1    1        .2       .1         80   .6     16       .8

e
</CsScore>
</CsoundSynthesizer>
