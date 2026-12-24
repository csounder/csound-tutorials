<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-pkfinal.csd: Final Project for Eight Instruments
; Phillip A. Keddie. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Phillip A. Keddie ------Final Project
; Dr. B : Unfortunately, time restrictions and failed experiments
; mean that I was not able to downsize my soundin audio files.
; I therefore do not realistically expect to see this on your CD-ROM.
; I did not change these stereo files to mono, because I found out,
; long after the piece was designed around these files at their slow
; speed, that in mono perf was playing them twice as fast, which would
; simply not work. I had wondered why they were playing at half speed
; but accepted it because they sounded much more interesting that way.
; Until my attempt to "mono-ize" them, I did not realize that their
; stereo format was the cause...Anyway, I thank you for bringing a
; fascinating and enlightening technology to my attention, and for
; being infectiously passionate about it!!!  Later.
; Phil

garvbsig  init      0

          instr     1

idur      =         p3
iamp      =         ampdbfs(p4)
ifreq     =         cpspch(p5)
iatt      =         p6
irel      =         p7
ifunc     =         p8
irvbgain  =         p9*1.5
girev     =         p10
kenv2     linen     iamp*.5, iatt, idur, irel
kenv      linen     iamp*.5, iatt, idur, irel
a1        oscil     kenv, ifreq*1.003, ifunc
a2        oscil     kenv, ifreq*.997, ifunc
a3        oscil     kenv, ifreq*.5, ifunc
a4        oscil     kenv2, ifreq*.25, ifunc
asig      oscil     kenv, ifreq, ifunc
asig      =         asig+a1+a2+a3+a4
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain
          endin

          instr     2
idur      =         p3
iamp      =         ampdbfs(p4)
ifreq     =         cpspch(p5)
iatt      =         p6
irel      =         p7
ifunc     =         p8
irvbgain  =         p9*1.5
girev     =         p10
kenv      linen     iamp/2, iatt, idur, irel
a1        oscil     kenv, ifreq*1.003, ifunc
a2        oscil     kenv, ifreq*.997, ifunc
asig      oscil     kenv, ifreq, ifunc
asig      =         asig+a1+a2
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain

          endin

          instr     3

idur      =         p3
iamp      =         ampdbfs(p4)
ifreq     =         cpspch(p5)
iatt      =         p6
irel      =         p7
ifunc     =         p8
irvbgain  =         p9*1.3
girev     =         p10
kenv      linen     iamp*.3, iatt, idur, irel
kbnd      linseg    1, p3-1.5, 1.059
a1        oscil     kenv, (ifreq*1.003)*kbnd, ifunc
a2        oscil     kenv, (ifreq*.997)*kbnd, ifunc
asig      oscil     kenv, ifreq*kbnd, ifunc
asig      =         asig+a1+a2
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain

          endin

          instr     4
idur      =         p3
iamp      =         p4
iatt      =         p5
irel      =         p6
irvbgain  =         p7
girev     =         p8
; kamp  linen   iamp*.1,iatt,idur,irel
asig      soundin   "dl_break1.aif", 0
asig      =         asig*iamp
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain

          endin

          instr     5
idur      =         p3
iamp      =         p4
iatt      =         p5
irel      =         p6
irvbgain  =         p7
girev     =         p8
; kamp  linen   iamp*.1,iatt,idur,irel
asig      soundin   "hamlet.aif", 0
asig      =         asig*iamp
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain

          endin

          instr     6
idur      =         p3
iamp      =         p4
iatt      =         p5
irel      =         p6
irvbgain  =         p7
girev     =         p8
ipanfunc  =         p9
kamp      linen     iamp/2, iatt, idur, irel
asig      soundin   "guitar.aif", 0
asig      =         asig*kamp
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain

          endin

          instr     7

idur      =         p3
iamp      =         ampdbfs(p4)
ifreq     =         cpspch(p5)
iatt      =         p6
irel      =         p7
ifunc     =         p8
irvbgain  =         p9*1.5
girev     =         p10
kenv      linen     iamp/2, iatt, idur, irel
kbnd      linseg    1, p3-1.5, .891
a1        oscil     kenv, (ifreq*1.003)*kbnd, ifunc
a2        oscil     kenv, (ifreq*.997)*kbnd, ifunc
asig      oscil     kenv, ifreq*kbnd, ifunc
asig      =         asig+a1+a2
          outs      asig, asig
garvbsig  =         garvbsig+asig*irvbgain

          endin

          instr     99
irvbtime  =         girev
asig      reverb2   garvbsig, irvbtime, 0
          outs      asig, asig
garvbsig  =         0
girev     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1 0 1
f 2 0 2048 10 1 .5 .3 .25 .167 .14 .125
f 3 0 2048 9 .2 1 0 .5 2 0 .8 3 0 1.2 4 0
f 4 0 2048 9 .1 1 0 .2 1 0 .6 1 0 .7 1.5 0 1.3 2
f 5 0 2049 11 13 -7 5
f 6 0 2048 7 1 2048 0
f 7 0 2048 7 0 2048 1

i 99 0 195
; a 0 0 164
;   start dur amp pitch att rel wave rvbg rvt
i 2 0     2   -45 10    .5  .5  4    .7   2
i . 1     .   -47 9.07  .   .   .    .    .
i . 2     .   -48 9.03  .   .   .    .    .
i . 3     .   -49 8.1   .   .   .    .    .
i . 4     4   -48 8.03  .   4   .    .    .
i . .     6   -55 5.11  1   .   3    .    5
i . .     6   -55 6.11  2   .   3    .    .
i . .     .   -50 7.11  1   .   .    .    .
i . .     .   -50 8.03  1   .   .    .    .

i . 11 . -49 7.11 3.5 3 . . .
i . .  . .   6.11 .   . . . .
i . .  . .   8.03 .   . . . .
i . .  . .   8.05 .   . . . .
i . .  . .   8.11 .   . . . .
i . .  . .   9.03 .   . . . .
i . .  . .   9.05 .   . . . .
i . 18 6 -47 7.11 3.5 . . . .
i . .  . .   6.11 .   . . . .
i . .  . .   8.03 .   . . . .
i . .  . .   8.05 .   . . . .
i . .  . .   8.06 .   . . . .
i . .  . .   8.11 .   . . . .
i . .  . .   9.03 .   . . . .
i . .  . .   9.05 .   . . . .
i . .  . .   9.06 .   . . . .

i 4 8 10.5 .17 2 0 .7 1

i 2 18    .5 -59 11.06 .05  .5 1 .5 1
i . 18.05 .5 .   11.05 .045 .  . .  .
i . 18.1  .5 .   11.03 .04  .  . .  .
i . 18.15 .5 .   11.02 .03  .  . .  .
i . 18.2  .5 .   10.11 .02  .  . .  .
i . 18.25 .5 .   10.10 .015 .  . 1  3
i . 18.3  2  .   10.03 .005 1  . 1  3

i 2 20.3 1 -45 8.11 .05 .5 1 .25 3
i . 20.8 1 -45 9.05 .05 .5 . .   3
i . 21.3 1 -45 9.06 .05 .5 . .   3

i 3 21.8 5 -48 9.10 .05 2 1 1 5

i 2 24   4 -45 9.02  1 1 3 0 0
i . .    . .   9.06  . 1 3 . .
i . .    . .   8.10  . 1 3 . .
i 2 .    . .   8.02  1 1 3 . .
i . .    . .   8.06  . 1 3 . .
i . .    . .   7.10  . 1 3 . .
i 2 27.5 4 -44 9.02  1 1 3 . .
i . .    . .   9.07  . 1 3 . .
i . .    . .   8.09  . 1 3 . .
i 2 .    . .   8.02  . 1 3 . .
i . .    . .   8.07  . 1 3 . .
i . .    . .   7.09  . 1 3 . .
i . .    . .   10.02 . 1 3 . .
i 2 31   6 -43 6.07  1 1 3 . .
i . .    . .   10.01 . 1 3 . .
i . .    . .   9.09  . 1 3 . .
i . .    . .   9.02  . 1 3 . 3
i . .    . .   8.10  . 1 3 . 3
i 2 .    . .   8.07  . 1 3 . 3
i . .    . .   8.02  . 1 3 . 3
i . .    . .   7.07  . 1 3 . 3

i . 33    .5 -46 11.01 .1   .5 2 .5 1
i . 33.05 .5 .   10.10 .09  .  . .  .
i . 33.1  .5 .   10.09 .08  .  . .  .
i . 33.15 .5 .   10.07 .07  .  . .  .
i . 33.2  .5 .   10.02 .06  .  . .  .
i . 33.25 .5 .   9.10  .05  .  . .  .
i . 33.3  2  -45 9.09  .04  .  . .  5
i . 33.35 2  .   9.07  .04  .  . .  5
i . 33.40 .5 .   9.01  .03  .5 2 .  1
i . 33.45 .5 .   8.10  .02  .  . .  .
i . 33.50 .5 .   8.09  .015 .  . .  .
i . 33.55 .5 .   8.07  .01  .  . .  .
i . 33.60 .5 -44 8.02  .005 .  . .  .
i . 33.65 .5 .   7.10  .001 .  . .  .
i . 33.70 2  .   7.09  .001 .  . .5 .
i . 33.75 4  .   6.07  .001 .  . .3 5

i 5 37 10 .7 0 2.5 .5 1

i 2 38 9 -45 8.00  1.5 2  1 .5 3
i . 41 5 -49 9.00  1   1  1 .  .
i . 39 8 -59 9.03  1.5 1  5 .  .
i . 41 5 -59 9.07  1   1  5 .  .
i . 45 3 -59 9.11  .5  1  5 .  .
i . 47 2 -59 10.00 .3  1  5 .  .
i . 48 2 -59 10.03 .7  .7 5 .  .
i . 50 4 -59 10.02 .9  .5 5 .  .
i . 52 4 -52 9.00  .9  .5 5 .  .

i 3 46    2 -48 7.07 0  1 1
i 3 47    . .   .    .  . .
i 3 48    . .   .    .  . .
i 3 49    . .   .    .  . .
i 3 50    . .   .    .  . .
i 3 51    . .   .    .  . .
i 3 52    . .   .    .  . .
i 3 53    . .   .    .  . .
i 3 54    2 .   7.08 0  1 1
i 3 55    . .   .    .  . .
i 3 56    . .   .    .  . .
i 3 57    . .   .    .  . .
i 3 58    . .   .    .  . .
i 3 59    . .   .    .  . .
i 3 60    . .   .    .  . .
i 3 61    . .   .    .  . .
i 3 62    2 -48 7.09 0  1 1
i 3 63.1  . .   .    .  . .
i 3 64.2  . .   .    .  . .
i 3 65.35 . .   .    .  . .
i 3 66.5  . .   7.04 .  . .
i 3 67.7  . .   .    .  . .
i 3 68.95 . .   .    .  . .
i 3 70.25 . .   .    .  . .
i 3 71.60 . .   7.00 .  . .
i 3 73.00 . .   .    .  . .
i 3 74.4  . .   6.09 .  . .
i 3 75.8  . .   .    .  . .
i 3 77.2  . .   .    .  . .
i 3 78.6  . .   .    .  . .
i 7 79    4 -49 6.09 .5 1 1

; i1 50 3  40  10.07  1  1  4  2  3
; i1 50 .  40  10.09  .  .  4  .  3
; i1 50 .  40  10.10  .  .  4  .  3

i 1 54 3 -60 10.01 1 1 4 1.5 4
i 1 54 . .   10.08 . . 4 .   .
i 1 54 . .   10.09 . . 4 .   .
i 1 54 . .   10.11 . . 4 .   .

i 2 56.25 1 -48 8.11 .01 1 5 .5 2
i 2 56.50 1 .   8.01 .01 1 5 .5 2
i 2 56.75 1 .   8.00 .01 1 5 .5 2
i 2 57.00 2 .   8.08 .01 1 5 .5 2
i 2 57.5  1 -45 7.01 .01 1 5 .5 2
i 2 58.0  1 -45 7.05 .01 1 5 .5 2

i 2 56.25 1 -49 8.11 .01 1 2 .5 2
i 2 56.50 1 .   8.01 .01 1 . .5 2
i 2 56.75 1 .   8.00 .01 1 . .5 2
i 2 57.00 2 .   8.08 .01 1 . .5 2
i 2 57.5  1 -46 7.01 .01 1 . .5 2
i 2 58.0  1 -46 7.05 .01 1 . .5 2

i 1 58 3 -60 10.00 1 1 4 1.5 4
i 1 58 . .   10.03 . . 4 .   .
i 1 58 . .   10.08 . . 4 .   .
i 1 58 . .   10.09 . . 4 .   .

i 2 60.25 1 -48 8.09 .01 1 5 .5 2
i 2 60.50 1 .   8.03 .01 1 5 .5 2
i 2 60.75 1 .   8.00 .01 1 5 .5 2
i 2 61.00 2 .   8.08 .01 1 5 .5 2
i 3 61.5  1 -47 7.02 .01 1 5 .5 2
i 7 62.0  1 -47 7.08 .01 1 5 .5 2

i 2 60.25 1 -50 8.09 .01 1 2 .5 2
i 2 60.50 1 .   8.03 .01 1 . .5 2
i 2 60.75 1 .   8.00 .01 1 . .5 2
i 2 61.00 2 .   8.08 .01 1 . .5 2
i 3 61.5  1 -49 7.02 .01 1 . .5 2
i 7 62.0  1 -49 7.08 .01 1 . .5 2

i 7 62 9 -60 9.09  .5 4.5 4 2 3
i . .  . .   10.09 .  .   . . .
i . .  . .   10.11 .  .   . . .
i . .  . .   10.00 .  .   . . .

i 7 69 3 . 8.02 .01 .5 5 1 2

i 1 71.6 6 -55 10.00 3  3 4 1 4
i 1 .    . .   10.03 .5 . 4 . .
i 1 .    . .   10.08 .5 . 4 . .
i 1 .    . .   10.09 .5 . 4 . .

i 6 79 49 .9 20 10 .5 1

i 2 82 4 -48 8.03 .5 4 4 .5 10
i . .  6 -50 5.11 1  . 3 .5 .
i . .  6 -50 6.11 2  . 3 .  .
i . .  . -45 7.11 1  . . .  .
i . .  . -45 8.03 1  . . .  .

i . 89 . -45 7.11 3.5 3 . . 5
i . .  . .   6.11 .   . . . .
i . .  . .   8.03 .   . . . .
i . .  . .   8.05 .   . . . .
i . .  . .   8.11 .   . . . .
i . .  . .   9.03 .   . . . .
i . .  . .   9.05 .   . . . .
i . 96 6 .   7.11 3.5 . . . 5
i . .  . .   6.11 .   . . . .
i . .  . .   8.03 .   . . . .
i . .  . .   8.05 .   . . . .
i . .  . .   8.06 .   . . . .
i . .  . .   8.11 .   . . . .
i . .  . .   9.03 .   . . . .
i . .  . .   9.05 .   . . . .
i . .  . .   9.06 .   . . . .

i . 103 4 -48 8.03 .5 4 4 .5 5
i . .   6 -50 5.11 1  . 3 .  .
i . .   6 -50 6.11 2  . 3 .  .
i . .   . -45 7.11 1  . . .  .
i . .   . -45 8.03 1  . . .  .

i . 110 . -45 7.11 3.5 3 . . 5
i . .   . .   6.11 .   . . . .
i . .   . .   8.03 .   . . . .
i . .   . .   8.05 .   . . . .
i . .   . .   8.11 .   . . . .
i . .   . .   9.03 .   . . . .
i . .   . .   9.05 .   . . . .
i . 117 6 .   7.11 3.5 . . . 5
i . .   . .   6.11 .   . . . .
i . .   . .   8.03 .   . . . .
i . .   . .   8.05 .   . . . .
i . .   . .   8.06 .   . . . .
i . .   . .   8.11 .   . . . .
i . .   . .   9.03 .   . . . .
i . .   . .   9.05 .   . . . .
i . .   . .   9.06 .   . . . .

i . 124 9 -48 7.11 3.5 5 . . 8
i . .   . .   6.11 .   . . . .
i . .   . .   8.03 .   . . . .
i . .   . .   8.05 .   . . . .
i . .   . .   8.11 .   . . . .
i . .   . .   9.03 .   . . . .
i . .   . .   9.05 .   . . . .
i 1 133 6 -50 7.00 1   1 1 . .

i 2 127   .5 -48 7.11 .05 .4 5 .5 .5
i 2 127.5 .  .   8.03 .   .  . .  .
i 2 128   .  .   8.05 .   .  . .  .
i 2 128.4 .  .   7.11 .04 .  . .6 .
i 2 128.8 .  .   8.03 .   .  . .  .
i 2 129.2 .  .   8.05 .   .  . .  .
i 2 129.5 .  .   7.11 .03 .  . .7 .
i 2 129.8 .  .   8.03 .   .  . .  .
i 2 130.1 .  .   8.05 .02 .  . .  .
i 2 130.3 .  .   7.11 .   .  . 1  .
i 2 130.5 .  .   8.03 .   .  . .  .
i 2 130.7 .  .   8.05 .01 .  . .  3
i 7 130.9 4  -47 8.01 .1  1  5 2  3

i 1 138 12 -52 8.00  1   2.5 1 .5 3
i . 139 11 -55 8.07  .   .   . .  .
i . 140 10 .   9.02  .   .   . .  .
i . 141 9  .   9.09  .   .   . .  .
i . 142 8  .   9.11  .   .   . .  .
i . 143 7  .   10.02 .   .   . .  .
i . 144 6  .   10.09 .   .   . .  .
i . 145 5  -48 5.00  .01 .   . .  .

i 1 138 12 -56 8.00  2   2.5 2 .5 3
i . 139 11 .   8.07  .   .   . .  .
i . 140 10 .   9.02  .   .   . .  .
i . 141 9  .   9.09  .   .   . .  .
i . 142 8  .   9.11  .   .   . .  .
i . 143 7  .   10.02 .   .   . .  .
i . 144 6  .   10.09 .   .   . .  .
i . 145 5  -48 5.00  .01 .   . .  .

i 1 148 12 -52 8.00  1  2   3 .5 3
i . 148 12 .   8.07  .  .   . .  .
i . .   12 .   9.02  .  .   . .  .
i . .   12 .   9.09  .  .   . .  .
i . .   12 .   9.11  .  .   . .  .
i . .   12 .   10.02 .  .   . .  .
i . .   12 .   10.09 .  .   . .  .
i . .   12 -50 5.00  .  .   . .  .
i 2 152 3  -46 10.04 .5 .   3 .  .
i . 154 3  -46 10.02 .4 2.6 . .  .

i 1 158 9 -57 8.00  2 1.5 1 .5 3
i . .   . .   8.07  . .   . .  .
i . .   . .   9.02  . .   . .  .
i . .   . .   9.09  . .   . .  .
i . .   . .   9.11  . .   . .  .
i . .   . .   10.02 . .   . .  .
i . .   . .   10.09 . .   . .  .
i . .   . .   5.00  . .   . .  .

i 1 158 9 -60 8.00  2 1.5 2 .5 3
i . .   . .   8.07  . .   . .  .
i . .   . .   9.02  . .   . .  .
i . .   . .   9.09  . .   . .  .
i . .   . .   9.11  . .   . .  .
i . .   . .   10.02 . .   . .  .
i . .   . .   10.09 . .   . .  .
i . .   . .   5.00  . .   . .  .

i 2 158   1 -40 7.11 .005 1 5 .7 1
i 2 158.5 1 -42 8.02 .005 . . .  .
i 2 159   . -44 7.09 .005 . . .  .
i 2 160   2 -46 7.11 .005 . . .  .
i 2 162   1 -40 7.11 .005 . . .  .
i 2 162.6 . -42 8.02 .005 . . .  .
i 2 163.3 . -42 8.09 .005 . . .  .
i 2 164.4 2 -42 8.02 .005 . . .  .

i 2 158   1 -44 7.11 .005 1 2 .7 1
i 2 158.5 1 -45 8.02 .005 . . .  .
i 2 159   . -46 7.09 .005 . . .  .
i 2 160   2 -47 7.11 .005 . . .  .
i 2 162   1 -44 7.11 .005 . . .  .
i 2 162.6 . -44 8.02 .005 . . .  .
i 2 163.3 . -44 8.09 .005 . . .  .
i 2 164.4 2 -45 8.02 .005 . . .  .

i 1 164.5 8.5 -52 8.00  1  1.5 3 .5 1
i . .     .   .   8.07  .  .   . .  .
i . .     .   .   9.02  .  .   . .  .
i . .     .   .   9.09  .  .   . .  .
i . .     .   .   9.11  .  .   . .  .
i . .     .   .   10.02 .  .   . .  .
i . .     .   .   10.09 .  .   . .  .
i . .     .   .   5.00  .  .   . .  .
i 2 169   2   -48 10.04 .5 .   3 .  .
i . 170.5 2   .   9.09  .4 2.6 . .  .
i . 172   4   -47 10.07 .3 3.7 . .  .

i 1 172 12 -52 8.03 2 4 3 .5 1
i . .   .  .   8.07 . . . .  .
i . .   .  .   8.10 . . . .  .
i . .   .  .   9.03 . . . .  .
i . .   .  .   9.07 . . . .  .
i . .   .  .   9.10 . . . .  .
i . .   .  .   9.05 . . . .  .
i . .   .  .   4.03 . . . .  .

i 1 172 12 -52 9.03 2 4 4 .5 1
i . .   .  .   9.07 . . . .  .
i . .   .  .   9.10 . . . .  .

i . 175    .5 -46 11.01 .1   .5 2 .5 1
i . 175.05 .5 .   10.10 .09  .  . .  .
i . 175.10 .5 .   10.08 .08  .  . .  .
i . 175.15 .5 .   10.07 .07  .  . .  .
i . 175.20 .5 .   10.03 .06  .  . .  .
i . 175.25 .5 .   9.10  .05  .  . .  .
i . 175.30 2  .   9.07  .04  .  . .  .
i . 175.35 2  .   9.05  .04  .  . .  .
i . 175.40 .5 .   9.03  .03  .5 2 .  1
i . 175.45 .5 .   8.10  .02  .  . .  .
i . 175.55 .5 .   8.07  .01  .  . .  .
i . 175.60 .5 .   8.03  .005 .  . .  .
i . 175.65 .5 .   7.10  .001 .  . .  .
i . 175.75 1  .   6.07  .001 .  . .3 .
i . 175.80 4  .   6.03  .001 .  . .7 5

i 2 176.75 1 -35 6.03 .005 1 5 .4 2
i 2 176.75 1 -39 6.03 .005 1 2 .  .
i 2 178    1 -37 6.03 .005 1 2 .  .
i 2 178    1 -41 6.03 .005 1 2 .  .

i 2 180   2 -40 6.03 .005 1 5 .  3
i 2 180   2 -43 6.03 .005 1 2 .  .
i 2 182   3 -42 6.03 .005 1 5 .  3
i 2 182   3 -44 6.03 .005 1 2 .7 .
i 2 184.5 3 -47 6.03 .005 1 5 .  5
i 2 184.5 3 -49 6.03 .005 1 2 .7 .
e
</CsScore>
</CsoundSynthesizer>
