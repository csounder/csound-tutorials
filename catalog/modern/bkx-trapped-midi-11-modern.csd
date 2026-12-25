<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-11-modern.csd: Trapped for Keyboard: Six Restless Oscillators
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab14@global:i = ftgen(14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180)

grvb@global:a init 0
gdel@global:a init 0

instr 1

  // p4 = delay send factor
  // p5 = freq
  // p6 = amp
  // p7 = reverb send factor

  freq:i = cpsmidinn(p4)

  ip3:i = 5.55906      // controller 24, 3 to 8
  kp4:k init 0.314961  // controller 22, 0 to 1
  ip6:i = 0.115        // controller 21, 0 to 2000
  kp7:k init 0.15748   // controller 23, 0 to 1

  k1:k = expseg:k(1, ip3 * 0.5, 40, ip3 * 0.5, 2)
  k2:k = expseg:k(10, ip3 * 0.72, 35, ip3 * 0.28, 6)
  k3:k = linen:k(ip6, ip3 * 0.333, ip3, ip3 * 0.333)
  k4:k = randh:k(k1, k2, 0.5)
  a4:a = oscil:a(k3, freq + (freq * 0.05) + k4, 1, 0.1)

  k5:k = linseg:k(0.4, ip3 * 0.9, 26, ip3 * 0.1, 0)
  k6:k = linseg:k(8, ip3 * 0.24, 20, ip3 * 0.76, 2)
  k7:k = linen:k(ip6, ip3 * 0.5, ip3, ip3 * 0.46)
  k8:k = randh:k(k5, k6, 0.4)
  a3:a = oscil:a(k7, freq + (freq * 0.03) + k8, 14, 0.3)

  k9:k = expseg:k(1, ip3 * 0.7, 50, ip3 * 0.3, 2)
  k10:k = expseg:k(10, ip3 * 0.3, 45, ip3 * 0.7, 6)
  k11:k = linen:k(ip6, ip3 * 0.25, ip3, ip3 * 0.25)
  k12:k = randh:k(k9, k10, 0.5)
  a2:a = oscil:a(k11, freq + (freq * 0.02) + k12, 1, 0.1)

  k13:k = linseg:k(0.4, ip3 * 0.6, 46, ip3 * 0.4, 0)
  k14:k = linseg:k(18, ip3 * 0.1, 50, ip3 * 0.9, 2)
  k15:k = linen:k(ip6, ip3 * 0.2, ip3, ip3 * 0.3)
  k16:k = randh:k(k13, k14, 0.8)
  a1:a = oscil:a(k15, freq + (freq * 0.01) + k16, 14, 0.3)

  mgate:k = linsegr:k(0, 0.1, 1, 2, 0)

  mix:a = mgate * (a1 + a2 + a3 + a4)
  outs (a1 + a3) * mgate, (a2 + a4) * mgate
  grvb = grvb + (mix * kp7)
  gdel = gdel + (mix * kp4)
endin

instr 98
  sig:a = delay(gdel, 0.08)
  outs sig, sig
  gdel = 0
endin

instr 99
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

i 98 0 30
i 99 0 30 9

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
