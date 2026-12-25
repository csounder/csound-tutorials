<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-5-modern.csd: Trapped for Keyboard: FM in Motion
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

grvb@global:a init 0

instr 1
  // p6 = amp
  // p7 = reverb send factor
  // p8 = pan direction
  // ... (1.0 = L -> R, 0.1 = R -> L)
  // p9 = carrier freq
  // p10 = modulator freq
  // p11 = modulation index
  // p12 = rand freq

  ip3:i = 4.40157      // controller 28, 1 to 10

  freq:i = cpsmidinn(p4)

  ip6:i = 0.106        // controller 21, 0 to 2000
  kp7:k init 0.0787402 // controller 22, 0 to 1
  ip8:i = 0.1          // controller 23, .1 to 1
  ip9:i = 3.69291      // controller 24, 1 to 10
  ip9 = int(ip9)
  ip10:i = 3.97638     // controller 25, 1 to 10
  ip10 = int(ip10)
  kp11:k init 1.99213  // controller 26, 1 to 10
  ip12:i = 6.45669     // controller 27, 1 to 10

  k1:k = line:k(ip9, ip3, 1)
  k2:k = line:k(1, ip3, ip10)
  k4:k = expon:k(2, ip3, ip12)
  k5:k = linseg:k(0, ip3 * 0.8, 8, ip3 * 0.2, 8)
  k7:k = randh:k(kp11, k4)
  k6:k = oscil:k(k4, k5, 1, 0.3)

  env1:k = linen:k(ip6, 0.03, ip3, 0.2)
  // xamp, xcps,       xcar, xmod, kndx, ifn [,iphs]
  a1:a = foscil(env1, freq + k6, k1, k2, k7, 1)

  kpan:k = linseg:k(int(ip8), ip3 * 0.7, frac(ip8), p3 * 0.3, int(ip8))

  mgate:k = linsegr:k(0, 0.1, 1, 1, 0)
  outs a1 * kpan * mgate, a1 * (1 - kpan) * mgate
  grvb = grvb + (a1 * kp7)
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

i 99 0 30 32

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
