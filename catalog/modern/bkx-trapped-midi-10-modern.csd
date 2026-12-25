<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-10-modern.csd: Trapped for Keyboard: Shaking Chord with Reverb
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

grvb@global:a init 0

instr 1
  // p5 = freq
  // p6 = amp
  // p7 = reverb send factor
  // p8 = rand amp
  // p9 = rand freq

  cps:i = cpsmidinn(p4)

  ip3:i = 7.37795      // controller 16, 1 to 10
  ip4:i = 0.314961     // controller 12, 0 to 1
  freq:i = cps * 0.5
  ip6:i = 0.115        // controller 7, 0 to 2000
  kp7:k init 0.472441  // controller 15, 0 to 1
  kp8:k init 2.51969   // controller 14, 0 to 8
  kp9:k init 220.472   // controller 13, 0 to 400

  k2:k = randh:k(kp8, kp9, 0.1)
  k3:k = randh:k(kp8 * 0.98, kp9 * 0.91, 0.2)
  k4:k = randh:k(kp8 * 1.2, kp9 * 0.96, 0.3)
  k5:k = randh:k(kp8 * 0.9, kp9 * 1.3)

  env:k = linen:k(ip6, ip3 * 0.1, ip3, ip3 * 0.8)

  a1:a = oscil:a(env, freq + k2, 1, 0.2)
  a2:a = oscil:a(env * 0.91, (freq + 0.004) + k3, 2, 0.3)
  a3:a = oscil:a(env * 0.85, (freq + 0.006) + k4, 3, 0.5)
  a4:a = oscil:a(env * 0.95, (freq + 0.009) + k5, 4, 0.8)

  mgate:k = linsegr:k(0, 0.01, 1, 1, 0)
  mix:a = mgate * (a1 + a2 + a3 + a4)
  outs (a1 + a3) * mgate, (a2 + a4) * mgate
  grvb = grvb + (mix * kp7)
endin

instr 99
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb2(grvb, 4.1, 0.7)
  outs sig * k2, (sig * k3) * (-1)
  grvb = 0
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

i 99 0 30 .2

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
