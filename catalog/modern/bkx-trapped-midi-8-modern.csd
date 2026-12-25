<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-8-modern.csd: Trapped for Keyboard: Two Bands of Noise
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab20@global:i = ftgen(20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0)
Tab21@global:i = ftgen(21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0)

grvb@global:a init 0

instr 1

  // p4 = amp
  // p5 = filtersweep startfreq
  // p6 = filtersweep endfreq
  // p7 = bandwidth
  // p8 = CPS of RAND1
  // p9 = CPS of RAND2
  // p10 = reverb send factor

  ip3:i = 3.51181       // controller 27, 2 to 5
  ip4:i = 5.03937       // controller 21, 0 to 10
  freq:i = cpsmidinn(p4)
  freq = freq * 0.25
  ip6:i = 402.913       // controller 22, 10 to 5000
  kp7:k init 0.0952756  // controller 23, .1 to .04
  ip8:i = 2.61181       // controller 24, .1 to 32
  ip9:i = 0.1           // controller 25, .1 to 32
  kp10:k init 0.0787402 // controller 26, 0 to 1

  funcl:i = 16

  k1:k = transeg:k(freq, ip3, 0, ip6)
  k2:k = transeg:k(ip8, ip3, 0, ip8 * 0.93)
  k3:k = phasor:k(k2)
  k4:k = table:k(k3 * funcl, 20)
  anoise:a = rand:a(0.0659)
  flt1:a = butterbp(anoise, k1, 20 + (k4 * k1 * kp7), 1)

  k5:k = linsegr:k(ip6 * 0.9, ip3 * 0.8, freq * 1.4, ip3 * 0.2, freq * 1.4)
  k6:k = transeg:k(ip9 * 0.97, ip3, 0, ip9)
  k7:k = phasor:k(k6)
  k8:k = tablei:k(k7 * funcl, 21)
  flt2:a = butterbp(anoise, k5, 30 + (k8 * k5 * kp7 * 0.9), 1)

  k11:k = linenr:k(ip4, 0.015, ip3, 0.5)
  a3:a = flt1 * k11
  a5:a = flt2 * k11

  k9:k = randh:k(1, k2)
  left:a = ((a3 * k9) * 0.7) + ((a5 * k9) * 0.3)
  k10:k = randh:k(1, k6)
  right:a = ((a3 * k10) * 0.3) + ((a5 * k10) * 0.7)

  mgate:k = linsegr:k(0, 0.001, 1, 1, 0)

  outs left * mgate, right * mgate
  grvb = grvb + ((a3 * kp10) * mgate)
endin

instr 99
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb2(grvb, 2.6, 0.1)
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
// F2   0  512   10   10  8   0   6   0   4   0   1
// F3   0  512   10   10  0   5   5   0   4   3   0   1
// F4   0  2048  10   10  0   9   0   0   8   0   7   0  4  0  2  0  1
// f5   0  2048  10   5   3   2   1   0
// F6   0  2048  10   8   10  7   4   3   1
// F7   0  2048  10   7   9   11  4   2   0   1   1
// F8   0  2048  10   0   0   0   0   7   0   0   0   0  2  0  0  0  1  1
// F9   0  2048  10   10  9   8   7   6   5   4   3   2  1
// F10  0  2048  10   10  0   9   0   8   0   7   0   6  0  5
// F11  0  2048  10   10  10  9   0   0   0   3   2   0  0  1
// F12  0  2048  10   10  0   0   0   5   0   0   0   0  0  3
// F13  0  2048  10   10  0   0   0   0   3   1
// F14  0  512   9    1   3   0   3   1   0   9  .333   180
// f15  0  8192  9    1   1   90
// F16  0  2048  9    1   3   0   3   1   0   6   1   0
// f17  0  9     5   .1   8   1
// f18  0  17    5   .1   10  1   6  .4
// F19  0  16    2    1   7   10  7   6   5   4   2   1   1  1  1  1  1  1  1
// F22  0  9    -2   .001 .004 .007 .003 .002 .005 .009 .006

i 99 0 24 6

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 60 100
i 1 5.5  5 55 90
i 1 11.0 5 72 95
i 1 16.5 5 60 80
i 1 16.5 5 55 80
</CsScore>
</CsoundSynthesizer>
