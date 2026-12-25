<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-3-modern.csd: Trapped for Keyboard: Nervous Voices
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab16@global:i = ftgen(16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)

grvb@global:a init 0

instr 1
  ip5:i = cpsmidinn(p4)
  freq:i = ip5
  ip3:i = 4.52756      // controller 24, 1 to 8
  ip6:i = 0.0865       // controller 21, 0 to 3000
  kp7:k init 0.503937  // controller 22, 0 to 1
  ip8:i = 50.3937      // controller 23, 0 to 100

  k3:k = expseg:k(1, ip3 * 0.5, 30, ip3 * 0.5, 2)
  k4:k = expseg:k(10, ip3 * 0.7, ip8, ip3 * 0.3, 6)
  k8:k = linen:k(ip6, ip3 * 0.333, ip3, ip3 * 0.333)
  k13:k = line:k(0, ip3, -1)

  k14:k = randh:k(k3, k4, 0.5)
  a1:a = oscil:a(k8, freq + (ip5 * 0.05) + k14 + k13, 1, 0.1)

  k1:k = expseg:k(1, ip3 * 0.8, 6, ip3 * 0.2, 1)
  k6:k = linseg:k(0.4, ip3 * 0.9, ip8 * 0.96, ip3 * 0.1, 0)
  k7:k = linseg:k(8, ip3 * 0.2, 10, ip3 * 0.76, 2)

  env2:k = expseg:k(0.001, ip3 * 0.4, ip6 * 0.99, ip3 * 0.6, 0.0001)
  k15:k = randh:k(k6, k7)
  a2:a = buzz(env2, freq + (ip5 * 0.009) + k15 + k13, k1, 1, 0.2)

  env1:k = linen:k(ip6, ip3 * 0.25, ip3, ip3 * 0.4)
  k16:k = randh:k(k4 * 1.4, k7 * 2.1, 0.2)
  a3:a = oscil:a(env1, freq + (ip5 * 0.1) + k16 + k13, 16, 0.3)

  mgate:k = linsegr:k(0, 0.1, 1, 1, 0)

  mix:a = (a1 + a2 + a3) * mgate
  outs (a1 + a3) * mgate, (a2 + a3) * mgate
  grvb = grvb + (mix * kp7)
endin

instr 99               // p4 = panrate
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 2.1)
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

i 99 0 30 12

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
e
</CsScore>
</CsoundSynthesizer>
