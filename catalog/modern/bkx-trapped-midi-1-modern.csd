<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-1-modern.csd: Trapped in Convert for Keyboard: The Opening
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)
Tab5@global:i = ftgen(5, 0, 2048, 10, 5, 3, 2, 1, 0)
Tab6@global:i = ftgen(6, 0, 2048, 10, 8, 10, 7, 4, 3, 1)
Tab7@global:i = ftgen(7, 0, 2048, 10, 7, 9, 11, 4, 2, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 2048, 10, 0, 0, 0, 0, 7, 0, 0, 0, 0, 2, 0, 0, 0, 1, 1)
Tab9@global:i = ftgen(9, 0, 2048, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
Tab10@global:i = ftgen(10, 0, 2048, 10, 10, 0, 9, 0, 8, 0, 7, 0, 6, 0, 5)
Tab11@global:i = ftgen(11, 0, 2048, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1)
Tab12@global:i = ftgen(12, 0, 2048, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3)
Tab13@global:i = ftgen(13, 0, 2048, 10, 10, 0, 0, 0, 0, 3, 1)
Tab14@global:i = ftgen(14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180)
Tab15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)
Tab16@global:i = ftgen(16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)
Tab17@global:i = ftgen(17, 0, 9, 5, .1, 8, 1)
Tab18@global:i = ftgen(18, 0, 17, 5, .1, 10, 1, 6, .4)
Tab19@global:i = ftgen(19, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab20@global:i = ftgen(20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0)
Tab21@global:i = ftgen(21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0)
Tab22@global:i = ftgen(22, 0, 9, -2, .001, .004, .007, .003, .002, .005, .009, .006)

instr 1
  ip5:i = cpsmidinn(p4)
  freq:i = ip5 + (ip5 * 0.0001)

  gamp@global:k init 0.787402  // controller 21, 0 to 1
  kp8:k init 4.14961           // controller 22, 1 to 5
  kp9:k init 0.911598          // controller 23, .999 to .888

  vibfrq:k init 5.96063        // controller 24, 1 to 22

  vibdep:k init 2.95276        // controller 25, 0 to 5

  dur:k init 6.31496           // controller 26, 1 to 10

  glis:k = linseg:k(1, i(kp8), 1, 10 - i(kp8), i(kp9))

  k1:k = line:k(0, 10, 5)
  k2:k = oscil:k(k1 * vibdep, vibfrq, 1)
  k3:k = linseg:k(0, 10 * 0.7, 0.378, 10 * 0.3, 0)
  a1:a = oscil:a(k3, (freq + k2) * glis, 1)

  k4:k = linseg:k(0, 10 * 0.6, 6, 10 * 0.4, 0)
  k5:k = oscil:k(k4 * vibdep, vibfrq * 0.9, 1, 1.4)
  k6:k = linseg:k(0, 10 * 0.9, 0.378, 10 * 0.1, 0)
  a3:a = oscil:a(k6, ((freq + 0.009) + k5) * glis, 9, 0.2)

  k10:k = linseg:k(1, 10 * 0.99, 3.1, 10 * 0.01, 3.1)
  k11:k = oscil:k(k10 * vibdep, vibfrq * 0.97, 1, 0.6)
  k12:k = linseg:k(0.001, 10 * 0.8, 0.378, 10 * 0.2, 0.001)
  a7:a = oscil:a(k12, ((freq + 0.005) + k11) * glis, 11, 0.5)

  k13:k = linseg:k(1, 10 * 0.4, 3, 10 * 0.6, 0.02)
  k14:k = oscil:k(k13 * vibdep, vibfrq * 0.99, 1, 0.4)
  k15:k = linseg:k(0.001, 10 * 0.5, 0.378, 10 * 0.1, 0.378 * 0.6, 10 * 0.2, 0.378 * 0.97, 10 * 0.2, 0.001)
  a9:a = oscil:a(k15, ((freq + 0.003) + k14) * glis, 12, 0.8)

  mgate:k = madsr:k(0.6, 0.6, 0.8, 3.3)

  outs (a1 + a3) * mgate * gamp, (a7 + a9) * mgate * gamp
endin
</CsInstruments>
<CsScore>
// TRAPPED IN CONVERT
// Richard Boulanger
// i1: p6=amp,p7=vibrat,p8=glisdeltime (default < 1),p9=frqdrop
// i2: p6=amp,p7=rvbsnd,p8=lfofrq,p9=num of harmonics,p10=sweeprate
// i3: p6=amp,p7=rvbsnd,p8=rndfrq
// i4: p6=amp,p7=fltrswp:strtval,p8=fltrswp:endval,p9=bdwth,p10=rvbsnd
// i5: p6=amp,p7=rvbatn,p8=pan:1.0,p9=carfrq,p10=modfrq,p11=modndx,p12=rndfrq
// i6: p5=swpfrq:strt,p6=swpfrq:end,p7=bndwth,p8=rvbsnd,p9=amp
// i7: p4=amp,p5=frq,p6=strtphse,p7=endphse,p8=ctrlamp(.1-1),p9=ctrlfnc
// p10=audfnc(f2,f3,f14,p11=rvbsnd
// i8: p4=amp,p5=swpstrt,p6=swpend,p7=bndwt,p8=rnd1:cps,p9=rnd2:cps,p10=rvbsnd
// i9: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i10: p4=0,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i11: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd
// i12: p6=amp,p7=swpstrt,p8=swppeak,p9=bndwth,p10=rvbsnd
// i13: p6=amp,p7=vibrat,p8=dropfrq
// i98: p2=strt,p3=dur
// i99: p4=pancps
// FUNCTIONS

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  9 36 100
i 1 9.5  9 43 90
i 1 19.0 9 48 95
i 1 28.5 9 60 85
i 1 38.0 9 36 80
i 1 38.0 9 43 80
e
</CsScore>
</CsoundSynthesizer>
