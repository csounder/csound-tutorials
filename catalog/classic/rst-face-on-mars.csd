<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-face-on-mars.csd: Face on Mars
; Michael Ward-Bergeman. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig1 init      0
garvbsig2 init      0
garvbsig3 init      0
garvbsig4 init      0

          instr     1
idb       =         ampdbfs(p4)
isc       =         idb*.333
k1        line      40, p3, 800
k2        line      440, p3, 220
k3        linen     isc, p6, p3, p7
k4        line      800, p3, 40
k5        line      220, p3, 440
k6        linen     isc, p6, p3, p7
a5        oscil     k3, p8, p5
a6        oscil     k3, p8*.999, p5
a7        oscil     k3, p8*1.001, p5
a1        =         a5+a6+a7
a8        oscil     k6, p9, p5
a9        oscil     k6, p9*.999, p5
a10       oscil     k6, p9*1.001, p5
a11       =         a8+a9+a10
a2        butterbp  a1, k1, 40
a3        butterbp  a2, k5, k2*.8
a4        balance   a3, a1
a12       butterbp  a11, k4, 40
a13       butterbp  a12, k2, k5*.8
a14       balance   a13, a11
          outs      a4, a14
          endin

          instr     2
idb1      =         ampdbfs(p9)
idb2      =         ampdbfs(p11)
irvgain1  =         p12
irvgain2  =         p13
k1        oscil     idb1, 1/p3, p8
k2        oscil     idb2, 1/p3, p10
k3        linen     3, .9, p3, .3
k4        randi     k3, 10
k5        randi     k3, 15
k6        linen     p20, p14, p3, p16
k7        linen     p21, p15, p3, p17
k8        oscil     k6, p18, 1
k9        oscil     k7, p19, 1
a1        oscil     k1, p4+k4+k8, p5
a2        oscil     k2, p6+k5+k9, p7
          outs      a1, a2
garvbsig1 =         garvbsig1+a1*irvgain1
garvbsig2 =         garvbsig2+a2*irvgain2
          endin

          instr     3
ifunc     =         p4
imeth     =         p5
iamp      =         ampdbfs(p6)
iseed     =         p7
ilforate  =         p8
ita       =         23
itb       =         24
itc       =         25
itd       =         26
          if (imeth==1) kgoto randoma
          if (imeth==2) kgoto randomb
          if (imeth==3) kgoto randomc
          if (imeth==4) kgoto randomd
randoma:
kindex    randh     int(10), ilforate, iseed
kpitch    table     abs(kindex), ita
          kgoto next
randomb:
kindex    randh     int(18), ilforate, iseed
kpitch    table     abs(kindex), itb
          kgoto next
randomc:
kindex    randh     int(9), ilforate, iseed
kpitch    table     abs(kindex), itc
          kgoto next
randomd:
kindex    randh     int(6), ilforate, iseed
kpitch    table     abs(kindex), itd
          kgoto next
next:
          if p6<50 kgoto ra
          if p6>49 kgoto rb
ra:
k1        linen     iamp, .25*p3, p3, .2*p3
k2        linen     iamp, .2*p3, p3, .25*p3
k5        line      1500, p3, 50
k6        line      1000, p3, 50
a1        oscil     k1, kpitch, ifunc
a2        oscil     k2, kpitch*1.002, ifunc
a5        butterbp  a1, k5, 30
a6        butterbp  a2, k6, 25
a7        balance   a5, a1
a8        balance   a6, a2
          outs      a7, a8
garvbsig3 =         garvbsig3+(a1+a2)*4
rb:
k3        linen     iamp, .25*p3, p3, .2*p3
k4        linen     iamp, .2*p3, p3, .25*p3
k7        line      1500, p3, 50
k8        line      1500, p3, 50
a3        oscil     k3, kpitch, ifunc
a4        oscil     k4, kpitch*.998, ifunc
a9        butterbp  a3, k7, 25
a10       butterbp  a4, k8, 25
a11       balance   a9, a3
a12       balance   a10, a4
          outs      a11, a12
garvbsig4 =         garvbsig4+(a3+a4)*2
          endin

          instr     96
irvtime   =         p4
a1        reverb2   garvbsig3, irvtime, .9
k1        line      50, p3, 2500
a13       butterbr  a1, k1, 10
a14       balance   a13, a1
          outs      a14, (a14)*0
garvbsig3 =         0
          endin

          instr     97
irvtime   =         p4
a1        reverb2   garvbsig4, irvtime, .1
k1        line      2500, p3, 100
a13       butterbr  a1, k1, 50
a14       balance   a13, a1
          outs      (a14)*0, a14
garvbsig4 =         0
          endin

          instr     98
irvtime   =         p4
a1        reverb2   garvbsig1, irvtime, .5
          outs      a1, (a1)*0
garvbsig1 =         0
          endin

          instr     99
irvtime   =         p4
a1        reverb2   garvbsig2, irvtime, .25
          outs      (a1)*0, a1
garvbsig2 =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 10 .45 .31 .38 .9 .32 .28 0 0 .2 .18 0 0 0 0 .2 .3 .4 .24 .24 .24 .3
f 3 0 4096 10 .86 .9 .32 .2 0 0 0 0 0 0 0 0 0 .3 .5
f 4 0 4096 10 .34 .9 .88 .32 0 .32 0 .32 0 .22 .29 0 .29 0 .29 0 .52 0 .34 0 .49 0 .52
f 5 0 4096 10 .52 0 .86 0 .2 .156 0 .156 0 0 .156 0 .156 0 .28 0 .48 0 .4 0 .7 0 .22
f 6 0 4096 10 .3 .3 .44 .34 .56 .3 .06 .03
f 7 0 4096 10 .28 1 .74 .66 .78 .48 .05 .33 .12 .08 .01 .54 .19 .08 .05 .16 .01 .11 .3 .02 .2
f 8 0 4096 10 .6 .4 1 .22 .09 .24 .02 .06 .05
f 9 0 4096 10 1 .41 .95 .45 .18 0 .05
f 10 0 4096 10 1 1 .1 .2 .156 .02 .02 .02
f 11 0 4096 10 1 0 .5 .1 .6 .3 .5 .3 .1 .01
f 12 0 4096 10 1 .7 .12 .5 .08 0 0 .02 .05 0 0 .03
f 13 0 4096 10 .9 1 .2 .1 .3 .1 0 0 .05
f 14 0 4096 10 .3 .1 .6 .15
f 15 0 4096 10 1 0 0 0 0 0 1 0 0 0 1 0
f 16 0 512 7 0 128 1 128 .7 128 .7 128 0
f 17 0 512 5 .01 128 1 128 .7 128 .7 128 .01
f 18 0 512 7 1 128 .8 128 .6 128 .4 64 .2 64 0
f 19 0 512 5 1 128 .8 128 .4 64 .6 32 .2 32 .4 64 .2 64 .01
f 20 0 512 7 0 128 1 128 .7 128 .5 128 0
f 21 0 512 7 0 64 1 128 .8 64 .6 128 .4 128 0
f 22 0 512 7 0 128 .5 128 1 128 .7 128 0
f 23 0 9 -2 110 146.6 165 293 330 440 586.4 660 880
f 24 0 17 -2 27.5 41.25 55 73.3 82.5 110 146.6 165 220 293 330 440 586.4 660 880 1172.8 1320
f 25 0 8 -2 220 293 330 440 586.4 660 1172.8 1320
f 26 0 5 -2 27.5 36.65 41.25 55 73.3 82.5

; ins st dur revti
i 98  0  36  3
i 99  0  36  5

; ins st dur db  func at dec freq1 freq2
i 1   0  10  -15 7    .9 4   27.5  27.51
i 1   5  10  -15 15   .9 6   .     .
i 1   6  14  -15 4    4  5   .     .
i 1   12 13  -15 5    4  4   .     .
i 1   15 15  -15 12   5  5   30.9  31
i 1   15 15  -15 2    8  5   .     .
i 1   28 12  -15 7    4  4   27.5  27.51

; ins st dur freq1 func1 freq2  func2 fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
i 2   0  5.4 146.7 2     220    4     16    -17 16    -47 .9    9     0   0   0   0   0   0   0   0
i 2   5  .   165   2     165.5  6     20    -27 21    -37 2.5   5     2   3   .5  .3  4   2   2   3
i 2   10 5   220   3     220    3     16    -37 22    -27 5     2.5   .   .   .   .   9   11  2   3
i 2   15 10  165   3     165    3     21    -47 20    -20 9     .9    3   2   1   2   15  10  6   4
i 2   28 12  220   4     220.2  2     16    -47 16    -47 7     7     5   7   2   3   13  9   8   2
i 2   28 12  110   2     110.18 3     17    -47 17    -47 7     7     3   5   1   2   11  4   6   8
i 2   36 10  880   2     881    3     17    -47 17    -47 7     7     3   5   1   2   11  4   6   8
; ins  st  dur  db func   at  dec freq1  freq2
; ins  st  dur   revti
; ins  st  dur  func meth db seed rasp
; ins  st  dur  db func   at  dec freq1  freq2
; ins  st  dur  freq1 func1 freq2 func2  fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
; ins  st  dur  freq1 func1 freq2 func2  fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
; ins  st  dur  freq1 func1 freq2 func2  fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
e
</CsScore>
</CsoundSynthesizer>
