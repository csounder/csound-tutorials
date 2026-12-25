<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-6-modern.csd: Trapped for Keyboard: Rhythm from a Table
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab19@global:i = ftgen(19, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1)

grvb@global:a init 0

instr 1

  // p5 = filtersweep startfreq
  // p6 = filtersweep endfreq
  // p7 = bandwidth
  // p8 = reverb send factor
  // p9 = amp

  freq:i = cpsmidinn(p4)

  ip3:i = 7.93701       // controller 26, 4 to 9
  kp9:k init 0.629921   // controller 21, 0 to 1
  ip4:i = 6.16417       // controller 22, .81 to 17
  ip6:i = 6309.84       // controller 23, 50 to 8000
  kp7:k init 0.0369291  // controller 24, .1 to .01
  kp8:k init 0.503937   // controller 25, 0 to 1

  funcl:i = 8

  k1:k = phasor:k(ip4)
  k2:k = table:k(k1 * funcl, 19)
  anoise:a = rand:a(1.54)
  k3:k = expon:k(freq, ip3, ip6)
  a1:a = butterbp(anoise, k3 * k2, k3 * kp7, 1)
  mgate:k = linsegr:k(0, 0.01, 1, 1, 0)
  sig:a = a1 * mgate * kp9
  outs sig, sig
  grvb = grvb + (sig * kp8)
endin

instr 99
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb2(grvb, 2.1, 0.2)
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

i 99 0 24 4

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 48 100
i 1 5.5  5 60 90
i 1 11.0 5 67 95
i 1 16.5 5 48 80
i 1 16.5 5 60 80
</CsScore>
</CsoundSynthesizer>
