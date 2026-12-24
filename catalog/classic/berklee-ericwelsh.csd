<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-ericwelsh.csd: Two Choruses Multiplied
; Eric Welsh. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot4.orc

          instr     4

iduration =         p3
iamp      =         ampdb(p4)
iscaledamp =         iamp/6
inote     =         cpspch(p5)
iattacktime =         p6
ireleasetime =         p7
iwaveshape1 =         p8
iwaveshape2 =         p9

kenv      linen     iscaledamp, iattacktime, iduration, ireleasetime
a3        oscil     kenv, inote*.996, iwaveshape1
a2        oscil     kenv, inote*1.004, iwaveshape2
a1        oscil     kenv, inote, iwaveshape1
asig1     =         a1+a2+a3

kenv      linen     iscaledamp, iattacktime, iduration, ireleasetime
a6        oscil     kenv, inote*.996, iwaveshape2
a5        oscil     kenv, inote*1.004, iwaveshape1
a4        oscil     kenv, inote, iwaveshape2
asig2     =         (a4+a5+a6)*p10

          outall    (asig1*asig2)/13107
          endin
</CsInstruments>
<CsScore>
; toot4.sco

f 1 0 4096 10 1  ; SINE WAVE
f 2 0 4096 10 2 .5 0 0 .2 .3 .6 .1
f 3 0 4096 10 1 .2 .3 .4 .5 .6
f 4 0 4096 10 3 0 .5 0 .4 0 .3 0 .2 .7
f 5 0 4096 10 20 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20

t 0 15
; ins strt dur amp freq attack release waveshape1 waveshape2 modscale
i 4   0    1   75  8.04 .1     .7      1          1          .001
i 4   1    1   70  8.02 .07    .6      2
i 4   2    4   75  8.00 .05    .9      3
i 4   3    5   70  8.02 .05    .4      4
i 4   4    6   55  8.04 .1     .9      5
i 4   5    1   60  8.02 .05    .5      4
i 4   6    2   70  8.00 .03    1       5
s
t 0 45
;   ins strt dur amp  freq attack release waveshape1 waveshape2
i 4 0   1    75  8.04 .1   .7     1       1          .002
i 4 1   4    70  8.02 .07  .6     2
i 4 2   1    75  8.00 .05  .5     3
i 4 3   5    70  8.02 .05  .4     4
i 4 4   1    55  8.04 .1   .5     5
i 4 5   3    70  8.02 .05  .5     1
i 4 6   2    60  8.00 .03  1      5
s
t 0 120
;   ins strt dur amp  freq attack release waveshape1 waveshape2
i 4 0   1    75  8.04 .1   .7     1       3          .003
i 4 1   1    70  8.02 .07  .6     2
i 4 2   1    75  8.00 .05  .5     3
i 4 3   3    70  8.02 .05  .4     4
i 4 4   6    65  8.04 .1   .5     5
i 4 5   2    50  8.02 .05  .5     4
i 4 6   2    70  8.00 .03  1      5

e
</CsScore>
</CsoundSynthesizer>
