<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1401.csd: Beat Frequencies
; David Rossiter. From The Csound Book, CD-ROM chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; TWO SINE WAVES BEAT AT THE DIFFERENCE OF THEIR FREQUENCIES
; ATTACK, DECAY, SUSTAIN AND RELEASE ARE FRACTIONS OF THE DURATION
k1        linseg    0, p6*p3, 1, p7*p3, .8, p8*p3, .8, p9*p3, 0
aosc1     oscil     .3, 200, 1        ; FREQUENCY 1
aosc2     oscil     .3, 200+p4, 1     ; FREQUENCY 2
          outall    (aosc1+aosc2)*p5*k1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; THE DATA ARE THE NUMBER OF BEATS IN A SECOND
; ins  strt  dur  freq  amp  att  dec  sus  rel  low  high  band
i 1    0     2    10    1    .1   .05  .6   .25  80   1500  400
i 1    2.2   2    5     1    .1   .05  .6   .25  80   1500  400
i 1    4.4   2    2     1    .1   .05  .6   .25  80   1500  400
i 1    6.6   2    1     1    .1   .05  .6   .25  80   1500  400
i 1    8.8   2    20    1    .1   .05  .6   .25  80   1500  400
i 1    11    2    40    1    .1   .05  .6   .25  80   1500  400
</CsScore>
</CsoundSynthesizer>
