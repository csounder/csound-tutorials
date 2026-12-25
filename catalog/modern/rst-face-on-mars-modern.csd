<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-face-on-mars-modern.csd: Face on Mars
// Michael Ward-Bergeman. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, .45, .31, .38, .9, .32, .28, 0, 0, .2, .18, 0, 0, 0, 0, .2, .3, .4, .24, .24, .24, .3)
Tab3@global:i = ftgen(3, 0, 4096, 10, .86, .9, .32, .2, 0, 0, 0, 0, 0, 0, 0, 0, 0, .3, .5)
Tab4@global:i = ftgen(4, 0, 4096, 10, .34, .9, .88, .32, 0, .32, 0, .32, 0, .22, .29, 0, .29, 0, .29, 0, .52, 0, .34, 0, .49, 0, .52)
Tab5@global:i = ftgen(5, 0, 4096, 10, .52, 0, .86, 0, .2, .156, 0, .156, 0, 0, .156, 0, .156, 0, .28, 0, .48, 0, .4, 0, .7, 0, .22)
Tab6@global:i = ftgen(6, 0, 4096, 10, .3, .3, .44, .34, .56, .3, .06, .03)
Tab7@global:i = ftgen(7, 0, 4096, 10, .28, 1, .74, .66, .78, .48, .05, .33, .12, .08, .01, .54, .19, .08, .05, .16, .01, .11, .3, .02, .2)
Tab8@global:i = ftgen(8, 0, 4096, 10, .6, .4, 1, .22, .09, .24, .02, .06, .05)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, .41, .95, .45, .18, 0, .05)
Tab10@global:i = ftgen(10, 0, 4096, 10, 1, 1, .1, .2, .156, .02, .02, .02)
Tab11@global:i = ftgen(11, 0, 4096, 10, 1, 0, .5, .1, .6, .3, .5, .3, .1, .01)
Tab12@global:i = ftgen(12, 0, 4096, 10, 1, .7, .12, .5, .08, 0, 0, .02, .05, 0, 0, .03)
Tab13@global:i = ftgen(13, 0, 4096, 10, .9, 1, .2, .1, .3, .1, 0, 0, .05)
Tab14@global:i = ftgen(14, 0, 4096, 10, .3, .1, .6, .15)
Tab15@global:i = ftgen(15, 0, 4096, 10, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0)
Tab16@global:i = ftgen(16, 0, 512, 7, 0, 128, 1, 128, .7, 128, .7, 128, 0)
Tab17@global:i = ftgen(17, 0, 512, 5, .01, 128, 1, 128, .7, 128, .7, 128, .01)
Tab18@global:i = ftgen(18, 0, 512, 7, 1, 128, .8, 128, .6, 128, .4, 64, .2, 64, 0)
Tab19@global:i = ftgen(19, 0, 512, 5, 1, 128, .8, 128, .4, 64, .6, 32, .2, 32, .4, 64, .2, 64, .01)
Tab20@global:i = ftgen(20, 0, 512, 7, 0, 128, 1, 128, .7, 128, .5, 128, 0)
Tab21@global:i = ftgen(21, 0, 512, 7, 0, 64, 1, 128, .8, 64, .6, 128, .4, 128, 0)
Tab22@global:i = ftgen(22, 0, 512, 7, 0, 128, .5, 128, 1, 128, .7, 128, 0)
Tab23@global:i = ftgen(23, 0, 9, -2, 110, 146.6, 165, 293, 330, 440, 586.4, 660, 880)
Tab24@global:i = ftgen(24, 0, 17, -2, 27.5, 41.25, 55, 73.3, 82.5, 110, 146.6, 165, 220, 293, 330, 440, 586.4, 660, 880, 1172.8, 1320)
Tab25@global:i = ftgen(25, 0, 8, -2, 220, 293, 330, 440, 586.4, 660, 1172.8, 1320)
Tab26@global:i = ftgen(26, 0, 5, -2, 27.5, 36.65, 41.25, 55, 73.3, 82.5)

grvbsig1@global:a init 0
grvbsig2@global:a init 0
grvbsig3@global:a init 0
grvbsig4@global:a init 0

instr 1
  idb:i = ampdbfs(p4)
  isc:i = idb * 0.333
  k1:k = line:k(40, p3, 800)
  k2:k = line:k(440, p3, 220)
  k3:k = linen:k(isc, p6, p3, p7)
  k4:k = line:k(800, p3, 40)
  k5:k = line:k(220, p3, 440)
  k6:k = linen:k(isc, p6, p3, p7)
  a5:a = oscil:a(k3, p8, p5)
  a6:a = oscil:a(k3, p8 * 0.999, p5)
  a7:a = oscil:a(k3, p8 * 1.001, p5)
  a1:a = a5 + a6 + a7
  a8:a = oscil:a(k6, p9, p5)
  a9:a = oscil:a(k6, p9 * 0.999, p5)
  a10:a = oscil:a(k6, p9 * 1.001, p5)
  a11:a = a8 + a9 + a10
  a2:a = butterbp(a1, k1, 40)
  a3:a = butterbp(a2, k5, k2 * 0.8)
  a4:a = balance(a3, a1)
  a12:a = butterbp(a11, k4, 40)
  a13:a = butterbp(a12, k2, k5 * 0.8)
  a14:a = balance(a13, a11)
  outs a4, a14
endin

instr 2
  db1:i = ampdbfs(p9)
  db2:i = ampdbfs(p11)
  rvgain1:i = p12
  rvgain2:i = p13
  k1:k = oscil:k(db1, 1 / p3, p8)
  k2:k = oscil:k(db2, 1 / p3, p10)
  k3:k = linen:k(3, 0.9, p3, 0.3)
  k4:k = randi:k(k3, 10)
  k5:k = randi:k(k3, 15)
  k6:k = linen:k(p20, p14, p3, p16)
  k7:k = linen:k(p21, p15, p3, p17)
  k8:k = oscil:k(k6, p18, 1)
  k9:k = oscil:k(k7, p19, 1)
  a1:a = oscil:a(k1, p4 + k4 + k8, p5)
  a2:a = oscil:a(k2, p6 + k5 + k9, p7)
  outs a1, a2
  grvbsig1 = grvbsig1 + a1 * rvgain1
  grvbsig2 = grvbsig2 + a2 * rvgain2
endin

instr 3
  func:i = p4
  meth:i = p5
  amp:i = ampdbfs(p6)
  iseed:i = p7
  lforate:i = p8
  ita:i = 23
  itb:i = 24
  itc:i = 25
  itd:i = 26
  if (meth == 1) kgoto randoma
  if (meth == 2) kgoto randomb
  if (meth == 3) kgoto randomc
  if (meth == 4) kgoto randomd
randoma:
  index:k = randh:k(int(10), lforate, iseed)
  kpitch:k = table:k(abs(index), ita)
  kgoto next
randomb:
  index = randh:k(int(18), lforate, iseed)
  kpitch = table:k(abs(index), itb)
  kgoto next
randomc:
  index = randh:k(int(9), lforate, iseed)
  kpitch = table:k(abs(index), itc)
  kgoto next
randomd:
  index = randh:k(int(6), lforate, iseed)
  kpitch = table:k(abs(index), itd)
  kgoto next
next:
  if p6 < 50 kgoto ra
  if p6 > 49 kgoto rb
ra:
  k1:k = linen:k(amp, 0.25 * p3, p3, 0.2 * p3)
  k2:k = linen:k(amp, 0.2 * p3, p3, 0.25 * p3)
  k5:k = line:k(1500, p3, 50)
  k6:k = line:k(1000, p3, 50)
  a1:a = oscil:a(k1, kpitch, func)
  a2:a = oscil:a(k2, kpitch * 1.002, func)
  a5:a = butterbp(a1, k5, 30)
  a6:a = butterbp(a2, k6, 25)
  a7:a = balance(a5, a1)
  a8:a = balance(a6, a2)
  outs a7, a8
  grvbsig3 = grvbsig3 + (a1 + a2) * 4
rb:
  k3:k = linen:k(amp, 0.25 * p3, p3, 0.2 * p3)
  k4:k = linen:k(amp, 0.2 * p3, p3, 0.25 * p3)
  k7:k = line:k(1500, p3, 50)
  k8:k = line:k(1500, p3, 50)
  a3:a = oscil:a(k3, kpitch, func)
  a4:a = oscil:a(k4, kpitch * 0.998, func)
  a9:a = butterbp(a3, k7, 25)
  a10:a = butterbp(a4, k8, 25)
  a11:a = balance(a9, a3)
  a12:a = balance(a10, a4)
  outs a11, a12
  grvbsig4 = grvbsig4 + (a3 + a4) * 2
endin

instr 96
  rvtime:i = p4
  a1:a = reverb2(grvbsig3, rvtime, 0.9)
  k1:k = line:k(50, p3, 2500)
  a13:a = butterbr(a1, k1, 10)
  a14:a = balance(a13, a1)
  outs a14, (a14) * 0
  grvbsig3 = 0
endin

instr 97
  rvtime:i = p4
  a1:a = reverb2(grvbsig4, rvtime, 0.1)
  k1:k = line:k(2500, p3, 100)
  a13:a = butterbr(a1, k1, 50)
  a14:a = balance(a13, a1)
  outs (a14) * 0, a14
  grvbsig4 = 0
endin

instr 98
  rvtime:i = p4
  a1:a = reverb2(grvbsig1, rvtime, 0.5)
  outs a1, (a1) * 0
  grvbsig1 = 0
endin

instr 99
  rvtime:i = p4
  a1:a = reverb2(grvbsig2, rvtime, 0.25)
  outs (a1) * 0, a1
  grvbsig2 = 0
endin
</CsInstruments>
<CsScore>
//ins st dur revti
i 98  0  36  3
i 99  0  36  5

//ins st dur db  func at dec freq1 freq2
i 1   0  10  -15 7    .9 4   27.5  27.51
i 1   5  10  -15 15   .9 6   .     .
i 1   6  14  -15 4    4  5   .     .
i 1   12 13  -15 5    4  4   .     .
i 1   15 15  -15 12   5  5   30.9  31
i 1   15 15  -15 2    8  5   .     .
i 1   28 12  -15 7    4  4   27.5  27.51

//ins st dur freq1 func1 freq2  func2 fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
i 2   0  5.4 146.7 2     220    4     16    -17 16    -47 .9    9     0   0   0   0   0   0   0   0
i 2   5  .   165   2     165.5  6     20    -27 21    -37 2.5   5     2   3   .5  .3  4   2   2   3
i 2   10 5   220   3     220    3     16    -37 22    -27 5     2.5   .   .   .   .   9   11  2   3
i 2   15 10  165   3     165    3     21    -47 20    -20 9     .9    3   2   1   2   15  10  6   4
i 2   28 12  220   4     220.2  2     16    -47 16    -47 7     7     5   7   2   3   13  9   8   2
i 2   28 12  110   2     110.18 3     17    -47 17    -47 7     7     3   5   1   2   11  4   6   8
i 2   36 10  880   2     881    3     17    -47 17    -47 7     7     3   5   1   2   11  4   6   8
// ins  st  dur  db func   at  dec freq1  freq2
// ins  st  dur   revti
// ins  st  dur  func meth db seed rasp
// ins  st  dur  db func   at  dec freq1  freq2
// ins  st  dur  freq1 func1 freq2 func2  fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
// ins  st  dur  freq1 func1 freq2 func2  fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
// ins  st  dur  freq1 func1 freq2 func2  fuen1 db1 fuen2 db2 revg1 revg2 va1 va2 vd1 vd2 vr1 vr2 vi1 vi2
e
</CsScore>
</CsoundSynthesizer>
