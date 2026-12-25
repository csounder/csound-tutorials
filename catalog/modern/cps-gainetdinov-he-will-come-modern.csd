<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-gainetdinov-he-will-come-modern.csd: He Will Come
// Shamil Gainetdinov. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 3)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 4096, 20)
Tab3@global:i = ftgen(3, 0, 4096, 11, 2)
Tab4@global:i = ftgen(4, 0, 4096, 11, 1)
Tab5@global:i = ftgen(5, 0, 4096, 20, 1, 100)
Tab7@global:i = ftgen(7, 0, 4096, 20, 3, 1000)
Tab10@global:i = ftgen(10, 0, 2048, 10, 1, .2)
Tab11@global:i = ftgen(11, 0, 65536, 9, 1, 1, 0)
Tab51@global:i = ftgen(51, 0, 512, 5, 128, 512, 1)

// Shamil Gainetdinov
// was born in 1973 in Sterlitamak (Bashkiria, Russia). In 1990 he has graduated the Physical
// Mathematical School at Novosibirsk State University. In 1995 he has graduated the Art College
// in Tobolsk as a flutist. Since 1995 he has been studying a sound producing and musical theory
// at the Ural State Conservatory and CSound class of Vladimir Volkov at the Electro-Acoustic
// Music Studio.
// This piece is his own first experience of creation of music by means of Csound solely.
// There are no both exact reproduction of some concrete national style and a purpose to copy
// a "live" timbres. This better a music picture expressing a mood of tender waiting for
// a signifikant event. Here were used FOF and pluck generatores (and also their modifications)
// in combination with additive synthesis. FOF generatore was used both for synthesis of guttural
// singing timbre and horn-like sound, also for the creation of some other sounds.
// Shamil Gainetdinov
// he will come
// orchestra

instr 1                                 // gong's part 1
  dur:i = p3
  ifr:i = p5 * 0.7501
  amp:i = p4 * 0.9
  if ifr > 400 goto lab2
  if ifr <= 400 goto lab1
lab1:
  kb:k = line:k(0.6, dur, 0.4)
  goto contin
lab2:
  kb = line:k(0.4, dur, 0.6)
  goto contin
contin:
  a2:a = oscil:a(amp, 1 / dur, 51)
  a1:a = oscili:a(a2, ifr, 11)

  kbw:k = linseg:k(200, dur * 0.1, 40, dur * 0.9, 2)
  flt:k = linseg:k(400, dur * 0.05, 250, dur * 0.25, 220, dur * 0.7, ifr)
  ar:a = reson(a1, flt, kbw, 1.3, 0)
  af:a = balance(ar, a1)

  outs (af * kb) / 32768, (af * (1 - kb)) / 32768
endin

instr 13                                // gong's part 2

  p2 = p2 + 0.07

  dur1:i = p3 * 0.9
  dur2:i = p3 * 0.8
  dur3:i = p3 * 0.65
  dur4:i = p3 * 0.55
  dur5:i = p3 * 0.325
  dur6:i = p3 * 0.35
  dur7:i = p3 * 0.25
  dur8:i = p3 * 0.2
  dur9:i = p3 * 0.15
  dur10:i = p3 * 0.1
  dur11:i = p3 * 0.075

  amp1:i = p4
  amp2:i = p4 * 0.87
  amp3:i = p4 * 1.35
  amp4:i = p4 * 1.80
  amp5:i = p4 * 1.67
  amp6:i = p4 * 1.1
  amp7:i = p4 * 0.46
  amp8:i = p4 * 0.73
  amp9:i = p4 * 0.53
  amp10:i = p4 * 0.5
  amp11:i = p4 * 0.5

  fq1:i = 180
  fq2:i = 205.5
  fq3:i = 290.25
  fq4:i = 450.75
  fq5:i = 254.52
  fq6:i = 498.75
  fq7:i = 607.5
  fq8:i = 675.5
  fq9:i = 628
  fq10:i = 749.3
  fq11:i = 781

  k1:k = expon:k(amp1, dur1, 0.0001)
  a1:a = oscili:a(k1, fq1, 11)

  k2:k = expon:k(amp2, dur2, 0.0001)
  a2:a = oscili:a(k2, fq2, 11)

  k3:k = expon:k(amp3, dur3, 0.0001)
  a3:a = oscili:a(k3, fq3, 11)

  k4:k = expon:k(amp4, dur4, 0.0001)
  a4:a = oscili:a(k4, fq4, 11)

  k5:k = expon:k(amp5, dur5, 0.0001)
  a5:a = oscili:a(k5, fq5, 11)

  k6:k = expon:k(amp6, dur6, 0.0001)
  a6:a = oscili:a(k6, fq6, 11)

  k7:k = expon:k(amp7, dur7, 0.0001)
  a7:a = oscili:a(k7, fq7, 11)

  k8:k = expon:k(amp8, dur8, 0.0001)
  a8:a = oscili:a(k8, fq8, 11)

  k9:k = expon:k(amp9, dur9, 0.0001)
  a9:a = oscili:a(k9, fq9, 11)

  k10:k = expon:k(amp10, dur10, 0.001)
  a10:a = oscili:a(k10, fq10, 11)

  k11:k = expon:k(amp11, dur11, 0.001)
  a11:a = oscili:a(k11, fq11, 11)

  src:a = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11
  kbw:k = linseg:k(200, dur1 * 0.1, 40, dur1 * 0.9, 2)
  flt:k = linseg:k(400, dur1 * 0.05, 250, dur1 * 0.25, 220, dur1 * 0.7, fq1)
  ar:a = reson(src, flt, kbw, 1.3, 0)
  af:a = balance(ar, src)
  kb1:k = linseg:k(0.5, dur1 * 0.1, 0.8, dur1 * 0.9, 0.5)
  kb2:k = linseg:k(0.5, dur1 * 0.5, 0.2, dur1 * 0.5, 0.6)
  outs (af * kb1) / 32768, (af * kb2) / 32768
endin

instr 11                                // crescendo of the gong like sound
  dur:i = p3
  fq1:i = p5 * 0.75
  iamp:i = p4 * 1.2
  ibal:i = p6                           // balance
  kbal:k = linseg:k(ibal, dur * 0.9, 1 - ibal, dur * 0.1, ibal)
  if p2 < 50 goto lab1
  if p2 > 50 goto lab2
lab1:
  kamp:k = linseg:k(0, dur * 0.85, 1.8, dur * 0.05, 2.1, dur * 0.06, 1.8, dur * 0.04, 0)
  goto next
lab2:
  kamp = linseg:k(0, dur * 0.65, 1.7, dur * 0.35, 0)
  goto next
next:
  if fq1 > 300 && fq1 < 600 goto lab4
  if fq1 < 300 && fq1 > 600 goto lab3
lab3:
  kmod:k = linseg:k(0, dur * 0.96, 3, dur * 0.04, 0)
  goto contin
lab4:
  kmod = linseg:k(0, dur * 0.96, 6, dur * 0.04, 0)
  goto contin
contin:
  amod:a = oscil:a(kmod, 5, 1)
  af:a = fq1 + amod / 2
  a1:a = oscili:a(iamp * kamp, af, 11)

  kbw:k = linseg:k(2, dur * 0.7, 40, dur * 0.3, 200)
  flt:k = linseg:k(400, dur * 0.05, 250, dur * 0.25, 220, dur * 0.7, fq1)
  ar:a = reson(a1, flt, kbw, 1.3, 0)
  af = balance(ar, a1)

  outs (af * kbal) / 32768, (af * (1 - kbal)) / 32768
endin

instr 12                                // gong spectrum(whithout attack)
  dur:i = p3
  fq1:i = p5 * 0.75
  iamp:i = p4
  bal:i = p6
  kamp:k = linseg:k(0, dur * 0.4, 0.9, dur * 0.6, 0)
  a1:a = oscili:a(iamp, fq1, 11)
  outs (a1 * kamp * bal) / 32768, (a1 * kamp * (1 - bal)) / 32768
endin

instr 2                                 // glock & bass string
  dur:i = p3
  amp:i = ampdb(p4)
  freq:i = cpspch(p5)
  ib:i = p6
  if p5 == 6.02 goto lab1
  if p5 > 7.02 goto contin
lab1:
  amp = amp * 1.73
  goto contin
contin:
  amp1:k = linseg:k(0, 0.0001, amp, dur - 0.0001, 0)
  a03:a = pluck(amp1, freq, 4096, 7, 1)
  outs (a03 * ib) / 32768, (a03 * (1 - ib)) / 32768
endin

instr 21                                // bow-string
  dur:i = p3
  iamp:i = ampdb(p4)
  frq:i = cpspch(p5)
  kb:k = oscil:k(0.9, 1.5 / dur, 10)
  kf:k = randi:k(frq / 6, 0.2)
  kamp:k = linseg:k(0, dur * 0.0001, iamp, dur * 0.98, 0, dur * 0.0199, 0)
  a0:a = pluck(kamp, kf, 4096 / 4, 7, 1)
  kw:k = expon:k(200, dur, 10)
  a1:a = reson(a0, 500, kw, 1)
  a2:a = balance(a0, a1)
  outs (a2 * kb) / 32768, (a2 * (1 - kb)) / 32768
endin

instr 32                                // recitativo 1
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  kamp:k = linseg:k(1, 16, 1, 7, 0)
  k01:k = expseg:k(1, 0.23, 0.12, 0.27, 1.2, 3.5, 1, 0.25, 0.12, 0.25, 1, 0.5, 1.1, 0.25, 0.12, 0.25, 1, 2.5, 0.95, 0.25, 0.12, 0.25, 1, 14.5, 1.02)
  k02:k = expseg:k(1.25, 0.27, 0.12, 0.23, 1, 3.7, 1.3, 0.25, 0.12, 0.25, 1.1, 3, 1, 0.24, 0.14, 0.26, 1.01, 3.4, 0.85, 11.4, 1)
  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp, frq, frq * k01 * 2, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp, frq, frq * k02 * 2, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = (a2 + a3) * kamp
  a01:a = reverb2(a1, 1.7, 0.65)
  a0:a = a1 + a01 * 0.3
  outs (a0 * ib) / 32768, (a0 * (1 - ib)) / 32768
endin

instr 4                                 // percussion
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  ib:i = p6
  kb:k = line:k(ib, dur, 1 - ib)
  kbp:k = expseg:k(500, dur * 0.4, 1.01, dur * 0.6, 4)
  an:a = rand:a(10000)                  // creation a sound from white noise by means butterbp and additive synthesis
  k01:k = expseg:k(0.001, dur * 0.3, 0.5, dur * 0.7, 0.005)
  k00:k = linseg:k(0, dur * 0.4, 0.6, dur * 0.6, 0)
  a04:a = butterbp(an, frq * 0.5, kbp)
  a05:a = butterbp(an, frq * 1, kbp)
  a051:a = oscil:a(amp, frq * 1.2, 4)   // (gen 11)
  a06:a = butterbp(an, frq * 2.4, kbp)
  a061:a = oscil:a(amp, frq * 2.5, 4)
  sig:a = a04 + a05 + a051 / 3.5 + a06 / 4.6 + a061 / 4.7
  sig1:a = a06 / 4 + a061 / 4
  outs ((sig + sig1) * k00 * kb) / 32768, ((sig + sig1) * k00 * (1 - kb)) / 32768
endin

instr 41                                // another percussion (alike methode)
  dur:i = p3
  iamp:i = ampdb(p4)
  frq:i = cpspch(p5)
  ib:i = p6
  kb1:k = line:k(ib, dur, 1 - ib)
  kb2:k = linseg:k(ib, dur * 0.4, 1 - ib, dur * 0.6, 1 - ib)
  kbp:k = expseg:k(10, dur * 0.8, 1.01, dur * 0.2, 4)
  an:a = rand:a(10000)
  kamp:k = linseg:k(0, dur * 0.8, 1, dur * 0.2, 0)
  a04:a = butterbp(an, frq * 0.5, kbp)
  a05:a = butterbp(an, frq * 1, kbp)
  a051:a = oscil:a(iamp, frq * 1.2, 4)
  a06:a = butterbp(an, frq * 2.4, kbp)
  a061:a = oscil:a(iamp, frq * 2.5, 4)
  sig:a = a04 + a05 + a051 / 3.5 + a06 / 4.6 + a061 / 4.7
  sig1:a = a06 / 4 + a061 / 4
  outs ((sig * kb1 + sig1 * kb2) * kamp) / 32768, ((sig * (1 - kb1) + sig1 * (1 - kb2)) * kamp) / 32768
endin

instr 31                                // strange kind of sitar
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  if frq > 6.02 goto lab1
  if frq < 6.02 goto lab2
lab1:
  kamp:k = linseg:k(0, 5, 1, 17, 1, 1, 0)
  k01:k = expseg:k(9.25, 5, 8.2, 3, 8.5, 2, 6.75, 3, 7.9, 10, 5.25)
  k02:k = expseg:k(6, 6, 7.75, 3, 6.9, 3, 8, 11, 6.25)
  goto contin
lab2:
  kamp = linseg:k(0, 5, 1, 5, 1, 12, 1.6, 3, 0)
  k01 = expseg:k(9.25, 5, 8.2, 3, 8.5, 2, 6.75, 3, 7.9, 10, 5.25)
  k02 = expseg:k(6, 6, 7.75, 3, 6.9, 3, 8, 13, 6.25)
  goto contin
contin:
  kb:k = linseg:k(ib, dur * 0.1, 1 - ib, dur * 0.1, 0.5, dur * 0.5, 1 - ib, dur * 0.3, ib)

  // xamp     xfund  xform     koct    kband  kris   kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp, frq, frq * k01, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp, frq, frq * k02, 0.3, 1, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = a2 + a3
  a01:a = reverb2(a1, 3.1, 0.65)
  a0:a = (a1 + a01 * 0.4) * kamp
  a02:a = butterhp(a0, frq * k01)       // this part of sound moves on panorama
  a03:a = butterlp(a0, frq * k01 + 20)  // this part remain the same
  outs (a03 * ib + a02 * kb) / 32768, (a03 * (1 - ib) + a02 * (1 - kb)) / 32768
endin

instr 33                                // recitativo 2
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  kf:k = expseg:k(1, dur * 0.8, 1, dur * 0.2, 0.98)
  kamp:k = linseg:k(0, 0.001, 1, 21, 1, 9.999, 1, 7, 0)
  k01:k = expseg:k(1, 0.23, 0.1, 0.27, 1, 4.5, 1.1, 0.23, 0.1, 0.27, 1.2, 4.5, 1, 0.23, 0.1, 0.27, 1, 20.5, 1.3)
  k02:k = expseg:k(1.25, 1, 1, 0.23, 0.11, 0.27, 1.25, 4, 1.25, 0.23, 0.12, 0.27, 1, 4, 1.25, 0.27, 0.12, 0.23, 1.25, 0.20, 0.1, 0.5, 1)
  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp, kf * frq, frq * k01 * 2, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp, frq, frq * k02 * 2, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = (a2 + a3) * kamp
  a01:a = reverb2(a1, 1.4, 0.65)
  a0:a = a1 + a01 * 0.25
  outs (a0 * ib) / 32768, (a0 * (1 - ib)) / 32768
endin

instr 3                                 // vox 1
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  kb:k = linseg:k(ib, dur * 0.1, 0.95, dur * 0.1, 0.1, dur * 0.5, 0.5, dur * 0.3, ib)
  kamp:k = linseg:k(0, dur * 0.2, 1, dur * 0.6, 1, dur * 0.2, 0)
  kmu:k = expseg:k(1, 26, 1, 4, 4.5, 1, 3, 1, 3.5, 1, 1)
  k01:k = expseg:k(3, 2, 5.1, 3, 0.5, 4, 0.75, 2, 0.5, 2, 1.2, 1, 1, 3, 0.5, 1, 0.75, 4, 1, 4, 1)
  k02:k = expseg:k(1, 1, 1.3, 1, 1, 1, 0.5, 1, 1, 1, 1.3, 1, 1, 1, 1.3, 1, 1, 1, 0.5, 2, 1, 1, 1.2, 2, 1, 3, 0.75, 2, 0.5, 1, 1, 2, 0.5, 4, 0.75)

  // xamp       xfund  xform       koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp * kamp, frq, frq * k01 * kmu, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp * kamp, frq / 2, frq * k02, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = a2 + a3
  a01:a = reverb2(a1, 3.4, 0.65)
  a0:a = a1 + a01 * 0.25
  a02:a = butterhp(a0, frq * k01)       // this part moves on panorama
  a03:a = butterlp(a0, frq * k01 + 15)  // this part remain the same
  outs (a03 * ib + a02 * kb) / 32768, (a03 * (1 - ib) + a02 * (1 - kb)) / 32768
endin

instr 35                                // recitativo 3
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  kamp:k = linseg:k(1.1, 7, 1, 2, 0)
  k01:k = expseg:k(1, 0.25, 1.2, 0.25, 1, 0.25, 0.12, 0.25, 1.2, 1, 0.5, 0.25, 0.12, 0.25, 1, 6.5, 1)
  k02:k = expseg:k(1.25, 1, 1.2, 0.23, 0.12, 0.27, 1.2, 3, 0.75, 0.23, 0.12, 0.27, 1.25, 4, 1)
  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp, frq, frq * k01 * 2, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp, frq, frq * k02 * 2, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = (a2 + a3) * kamp
  a01:a = reverb2(a1, 1.4, 0.65)
  a0:a = a1 + a01 * 0.25
  // display k01,idur
  // display k02,idur
  outs (a0 * ib) / 32768, (a0 * (1 - ib)) / 32768
endin

instr 36                                // vox(Dei)
  dur:i = p3
  iamp:i = ampdb(p4)
  frq:i = cpspch(p5)
  ib:i = p6
  kamp:k = expseg:k(0.1, dur * 0.1, 1, dur * 0.62, 1, dur * 0.28, 0.002)
  mod:k = expseg:k(0.001, 3.4, 0.001, 1.25, 0.2, 1.25, 0.005)
  kf1:k = oscil:k(mod, 8, 1)
  if p7 == 0 goto lab1
  if p7 == 1 goto lab2
lab1:                                   // (horn1)
  k1:k = linseg:k(1, 3.4, 3, 3, 3, 0.39, 4, 0.4, 3, 0.39, 4, 0.4, 3, 0.15, 3.5, 0.15, 3, 0.15, 2.5, 0.15, 3, 8.5, 2.8)
  // (control of form.freqency)
  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur iphs?  ifmode?
  a2:a = fof(iamp * kamp, frq, frq * k1 + kf1, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur) // , 0, 3
  a3:a = fof(iamp * kamp, frq, frq * k1 + kf1, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur) // , 0, 3
  a1:a = a2 + a3
  alp:a = butterlp(a1, frq * k1 + kf1)
  a01:a = reverb2(a1, 3.5, 0.65)
  a0:a = a1 + a01 * 0.3 + alp * 0.5
  goto lab4
lab2:                                   // (horn2)
  k2:k = linseg:k(1, 3.4, 3, 3, 3, 0.39, 4, 0.4, 3, 0.39, 4, 0.4, 3, 0.25, 3.5, 0.15, 3, 0.15, 3.5, 0.15, 3, 0.15, 2.5, 0.15, 3, 8.5, 2.8)

  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur iphs?  ifmode?
  a2 = fof(iamp * kamp, frq, frq * k2 + kf1, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur) // , 0, 3
  a3 = fof(iamp * kamp, frq, frq * k2 + kf1, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur) // , 0, 3
  a1 = a2 + a3
  alp = butterlp(a1, 100)
  a02:a = reverb2(a1, 4, 0.85)
  a0 = a1 + a02 * 0.4 + alp * 0.5
  goto lab4
lab4:
  outs (a0 * ib) / 32768, (a0 * (1 - ib)) / 32768
  goto contin
contin:
endin

instr 37                                // recitativo 4
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  if frq < 6.04 goto lab2
  if frq > 7.00 goto lab1
lab1:
  kf:k = linseg:k(1, 17, 1, 1, 0.75, 13, 0.75)
  goto contin1
lab2:
  kf = line:k(1, dur, 1)
  goto contin1
contin1:
  kamp:k = linseg:k(1, 22, 1, 1, 0.6, 5, 0.05, 3, 0)
  k01:k = expseg:k(1, 0.23, 0.12, 0.27, 1.2, 6.5, 1, 0.25, 0.12, 0.25, 1, 3.5, 1.1, 0.25, 0.12, 0.25, 1, 5.5, 0.95, 0.25, 0.12, 0.25, 1, 14.5, 1)
  k02:k = expseg:k(1.25, 0.27, 0.12, 0.23, 1, 6.7, 1.3, 0.25, 0.12, 0.25, 1.1, 6, 1, 0.24, 0.14, 0.26, 1.01, 6.4, 0.85, 7, 1, 3.4, 1)
  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp, kf * frq, frq * k01 * 2, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp, kf * frq, frq * k02 * 2, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = (a2 + a3) * kamp
  a01:a = reverb2(a1, 1.4, 0.65)
  a0:a = a1 + a01 * 0.2
  outs (a0 * ib) / 32768, (a0 * (1 - ib)) / 32768
endin

instr 38                                // last word
  frq:i = cpspch(p5)
  dur:i = p3
  iamp:i = ampdb(p4)
  ib:i = p6
  kf:k = linseg:k(1, 1, 1, 9, 0.75)
  kamp:k = linseg:k(1, 9.5, 1, 0.5, 0)
  k01:k = expseg:k(1, 0.23, 0.12, 0.27, 1.2, 9.5, 1)
  k02:k = expseg:k(1.25, 0.27, 0.12, 0.23, 1, 9.5, 1.25)
  // xamp       xfund  xform     koct    kband  kris  kdur  kdec  iolaps  ifna ifnb itotdur
  a2:a = fof(iamp, kf * frq, frq * k01 * 2, 0.3, 1, 0.003, 0.02, 0.007, frq / 5, 1, 2, dur)
  a3:a = fof(iamp, kf * frq, frq * k02 * 2, 0.3, 2, 0.005, 0.02, 0.007, frq / 5, 3, 2, dur)
  a1:a = (a2 + a3) * kamp
  a01:a = reverb2(a1, 1.4, 0.65)
  a0:a = a1 + a01 * 0.2
  outs (a0 * ib) / 32768, (a0 * (1 - ib)) / 32768
endin
</CsInstruments>
<CsScore>
// Shamil Gainetdinov
// HE WILL COME
// score

t 0 56 50 57 55 58 58 59 61 60

i 13 0 15 1460 1  // gong's part2

i 1 0 27 2700 240  // gong's part1
i 1 . 27 2500 274
i 1 . 27 2000 387
i 1 . 27 3000 601
i 1 . 6  1000 339
i 1 . 4  .    665
i 1 . 27 .    810
i 1 . 3  900  900
i 1 . 8  800  837
i 1 . 25 600  999
i 1 . 11 600  1041

i 12 23 20 28 240 .6  // gong's spectrum(without attack)
i 12 .  .  29 274 .
i 12 .  .  18 385 .
i 12 .  .  17 611 .
i 12 .  .  16 329 .
i 12 .  .  25 661 .
i 12 .  .  .  810 .
i 12 .  .  12 911 .
i 12 .  .  14 835 .

i 12 35.5 4 30 243 .35  // gong's spectrum
i 12 .    . 29 271 .
i 12 .    . 19 380 .
i 12 .    . 17 601 .
i 12 .    . 16 329 .
i 12 .    . 25 661 .
i 12 .    . .  800 .
i 12 .    . 22 918 .
i 12 .    . 18 845 .

i 32 27   23 54 6.02 .5  // recitativo 1
i 32 27.1 23 53 6.02 .

i 13 49 15 1300 1  // gong's part2

i 1 49 28   2700 240  // gong's part1
i 1 .  28   2500 274
i 1 .  19   2000 387
i 1 .  8.6  3000 601
i 1 .  17.0 1000 339
i 1 .  13.2 .    665
i 1 .  11.0 .    810
i 1 .  9.5  900  900
i 1 .  19.9 800  837

i 13 49.5 10 1100 1  // gong' part2

i 1 49.5 28   2000 241.25  // gong's part1
i 1 .    28   1500 262.25
i 1 .    13   1600 375.5
i 1 .    18.2 500  302.5
i 1 .    25.4 .    315
i 1 .    19.6 .    385
i 1 .    16.4 .    482.5
i 1 .    10.5 900  900
i 1 .    18.1 800  837

i 4 35.8 20 3  11.02 .2  // percussion 1
i 4 52   27 12 11.02 .2
i 4 52.5 27 11 11.04 .9

i 2 64 .25  51 6.02 .4  // bass string
i 2 +  1.75 49 6.02 .4
i 2 66 .25  51 6.02 .4
i 2 +  1.75 49 6.02 .4
i 2 68 .25  52 6.02 .4  // bass string
i 2 +  1.75 50 6.02 .4
i 2 70 .25  52 6.02 .4
i 2 +  1.75 50 6.02 .4
i 2 72 .25  52 6.02 .4
i 2 +  1.75 50 6.02 .4
i 2 74 .25  53 6.02 .4  // bass string
i 2 +  1.75 51 6.02 .4
i 2 76 .25  54 6.02 .4  // bass string
i 2 +  1.75 52 6.02 .4
i 2 78 .25  55 6.02 .4
i 2 +  1.75 53 6.02 .4

i 2 71 1 54 11.02   1  // glock
i 2 .  1 .  11.025  1
i 2 .  1 .  11.0315 1

i 2 73 1 54 11.02   .99  // glock
i 2 .  1 .  11.025  .99
i 2 .  1 .  11.0315 .99

i 2 75 1 54 11.02   .98  // glock
i 2 .  1 .  11.025  .
i 2 .  1 .  11.0315 .

i 2 77 1 54 11.02   .97  // glock
i 2 .  1 .  11.025  .97
i 2 .  1 .  11.0315 .97

i 2 79 1 54 11.02   .96  // glock
i 2 .  1 .  11.025  .96
i 2 .  1 .  11.0315 .96

s  // section 2

i 2 0  .25  55 6.02 .4  // bass (pulse)
i 2 +  1.75 53 6.02 .4
i 2 2  .25  55 6.02 .4
i 2 +  1.75 53 6.02 .4
i 2 4  .25  55 6.02 .4  // bass
i 2 +  1.75 53 6.02 .4
i 2 6  .25  55 6.02 .4
i 2 +  1.75 53 6.02 .4
i 2 8  .25  56 6.02 .4
i 2 +  1.75 54 6.02 .4
i 2 10 .25  56 6.02 .4  // bass
i 2 +  1.75 54 6.02 .4
i 2 12 .25  58 6.02 .4  // bass
i 2 +  1.75 56 6.02 .4
i 2 14 .25  58 6.02 .4  // bass
i 2 +  1.75 56 6.02 .4
i 2 16 .25  59 6.02 .4  // bass
i 2 +  1.75 57 6.02 .4
i 2 18 .25  60 6.02 .4
i 2 +  1.75 58 6.02 .4
i 2 20 .25  61 6.02 .4
i 2 +  1.75 59 6.02 .4
i 2 22 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4  // bass pulse
i 2 24 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4  // bass pulse
i 2 26 .25  64 6.02 .4
i 2 +  1.75 62 6.02 .4  // bass pulse
i 2 28 .25  64 6.02 .4
i 2 +  1.75 62 6.02 .4  // bass pulse
i 2 30 .25  65 6.02 .4
i 2 +  0.75 63 6.02 .4  // bass pulse

// glock
i 2 1 1 54 11.02   .94
i 2 . 1 .  11.025  .94
i 2 . 1 .  11.0315 .94

i 2 3 1 54 11.02   .93  // glock
i 2 . 1 .  11.025  .93
i 2 . 1 .  11.0315 .93

i 2 5 1 54 11.02   .92  // glock
i 2 . 1 .  11.025  .92
i 2 . 1 .  11.0315 .92

i 2 5.5 1 54 11.02   .91  // glock
i 2 .   1 .  11.025  .91
i 2 .   1 .  11.0315 .91

i 2 7 1 55 11.02   .90  // glock
i 2 . 1 .  11.025  .90
i 2 . 1 .  11.0315 .90

i 2 9 1 56 11.02   .89  // glock
i 2 . 1 .  11.025  .89
i 2 . 1 .  11.0315 .89

i 2 9.5 1 56 11.02   .88  // glock
i 2 .   1 .  11.025  .88
i 2 .   1 .  11.0315 .88

i 2 11 1 56 11.02   .87  // glock
i 2 .  1 .  11.025  .87
i 2 .  1 .  11.0315 .87

i 2 13 1 56 11.02   .86  // glock
i 2 .  1 .  11.025  .86
i 2 .  1 .  11.0315 .86

i 2 15 1 57 11.02   .85  // glock
i 2 .  1 .  11.025  .85
i 2 .  1 .  11.0315 .85

i 2 15.5 1 56 11.02   .84  // glock
i 2 .    1 .  11.025  .84
i 2 .    1 .  11.0315 .84

i 2 17 1 58 11.02   .83  // glock
i 2 .  1 .  11.025  .83
i 2 .  1 .  11.0315 .83

i 2 19 1 58 11.02   .82  // glock
i 2 .  1 .  11.025  .82
i 2 .  1 .  11.0315 .82

i 2 21 1 58 11.02   .81  // glock
i 2 .  1 .  11.025  .81
i 2 .  1 .  11.0315 .81

i 2 21.5 1 57 11.02   .80  // glock
i 2 .    1 .  11.025  .80
i 2 .    1 .  11.0315 .80

i 2 23 1 58 11.02   .79  // glock
i 2 .  1 .  11.025  .79
i 2 .  1 .  11.0315 .79

i 2 25 1 58 11.02   .78  // glock
i 2 .  1 .  11.025  .78
i 2 .  1 .  11.0315 .78

i 2 27 1 58 11.02   .77  // glock
i 2 .  1 .  11.025  .77
i 2 .  1 .  11.0315 .77

i 2 29 1 58 11.02   .76  // glock
i 2 .  1 .  11.025  .76
i 2 .  1 .  11.0315 .76

i 31 0 25 37 6.02   .1  // strange kind of sitar
i 31 2 23 37 6.0201 .9
i 31 6 25 43 6.02   .8
i 31 8 23 43 6.022  .2

s  // section 3

i 13 0 10 1700 1  // gong's part2

i 1 0 25   2700 243 0  // gong's part1
i 1 . 25   2500 274 .
i 1 . 19   2300 385 .
i 1 . 8.6  3000 611 .
i 1 . 17.0 1200 329 .
i 1 . 13.2 .    661 .
i 1 . 11.0 .    810 .
i 1 . 9.5  1000 911 .
i 1 . 19.9 800  835 .

i 13 .5 7 1500 1  // g.p.2

i 1 .5 25   2400 241.4  1  // gong's part1
i 1 .  25   1900 262.25 .
i 1 .  13   2000 375.5  .
i 1 .  18.2 1500 304.5  .
i 1 .  25.4 700  315    .
i 1 .  19.6 .    385    .
i 1 .  16.4 .    482.5  .
i 1 .  10.5 900  900    .
i 1 .  18.1 800  837    .

i 13 2.5 10 1500 1  // g.p.2

i 1 2.5 25   2400 242  // gong's part1
i 1 .   25   2100 274
i 1 .   19   1900 383
i 1 .   8.6  1985 611
i 1 .   17.0 1020 329
i 1 .   13.2 .    667
i 1 .   11.0 .    812
i 1 .   9.5  910  911
i 1 .   19.9 804  845

i 11 8 17 2400 240 .3  // crescendo of the gong's spectrum
i 11 . .  2100 274 .
i 11 . .  1900 385 .
i 11 . .  2000 611 .
i 11 . .  1100 329 .
i 11 . .  1000 661 .
i 11 . .  .    810 .
i 11 . .  900  911 .
i 11 . .  800  835 .

i 33 24.8 38 62 6.02   .3  // recitativo 2
i 33 25   38 62 6.0201 .3

i 12 37 9 40 240 .9  // gong's spectrum
i 12 .  . 39 274 .1
i 12 .  . 26 385 .7
i 12 .  . 21 611 .3
i 12 .  . 18 329 .5
i 12 .  . 18 661 .4
i 12 .  . .  810 .3
i 12 .  . 18 911 .8
i 12 .  . 13 835 .2

i 4  15   27 6 11.02   .1  // percussion
i 4  23.5 10 9 11.04   .8
i 41 37   30 9 12.0201 .9  // another percussion
i 4  55   25 6 11.0201 .2
i 41 57   34 9 11.02   .8

i 3 52 26 60 8.02 .7  // vox 3

i 2 32  .25  52 6.02 .4  // bass pulse
i 2 +   1.75 50 6.02 .4
i 2 34  .25  52 6.02 .4
i 2 +   1.75 50 6.02 .4
i 2 36  .25  52 6.02 .4
i 2 +   1.75 50 6.02 .4
i 2 38  .25  52 6.02 .4  // bass
i 2 +   1.75 50 6.02 .4
i 2 40  .25  52 6.02 .4  // bass
i 2 +   1.75 50 6.02 .4
i 2 42  .25  52 6.02 .4  // bass
i 2 +   1.75 50 6.02 .4
i 2 44  .25  53 6.02 .4  // bass
i 2 +   1.75 51 6.02 .4
i 2 46  .25  54 6.02 .4
i 2 +   1.75 52 6.02 .4
i 2 48  .25  55 6.02 .4
i 2 +   1.75 53 6.02 .4
i 2 50  .25  56 6.02 .4  // bass
i 2 +   1.75 54 6.02 .4
i 2 52  .25  56 6.02 .4  // bass
i 2 +   1.75 54 6.02 .4
i 2 54  .25  58 6.02 .4  // bass
i 2 +   1.75 56 6.02 .4
i 2 56  .25  57 6.02 .4  // bass
i 2 +   1.75 55 6.02 .4
i 2 58  .25  57 6.02 .4  // bass
i 2 +   1.75 55 6.02 .4
i 2 60  .25  57 6.02 .4
i 2 +   1.75 55 6.02 .4
i 2 62  .25  57 6.02 .4
i 2 +   1.75 55 6.02 .4
i 2 64  .25  57 6.02 .4  // bass
i 2 +   1.75 55 6.02 .4
i 2 66  .25  58 6.02 .4  // bass
i 2 +   1.75 56 6.02 .4
i 2 68  .25  58 6.02 .4  // bass
i 2 +   1.75 56 6.02 .4
i 2 70  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 72  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 74  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 76  .25  61 6.02 .4  // bass
i 2 +   1.75 59 6.02 .4
i 2 78  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 80  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 82  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 84  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 86  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 88  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 90  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 92  .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 94  .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 96  .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 98  .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 100 .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 102 .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 104 .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 106 .25  60 6.02 .4  // bass
i 2 +   1.75 58 6.02 .4
i 2 108 .25  61 6.02 .4  // bass
i 2 +   1.75 59 6.02 .4
i 2 110 .25  60 6.02 .4  // bass(string)
i 2 +   1.75 58 6.02 .4
i 2 112 .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 114 .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4
i 2 116 .25  59 6.02 .4  // bass
i 2 +   1.75 57 6.02 .4

i 35 68   9 54 6.02 .5  // recitativo3
i 35 69.5 . 55 .    .4
i 35 74   . 56 .    .2
i 35 76   . 57 .    .6
i 35 78   . 59 .    .3
i 35 79.5 . 59 .    .7
i 35 83   . 60 .    .2
i 35 84.5 . 61 .    .6
i 35 87.5 . 63 .    .7
i 35 89   . 65 .    .4
i 35 91   . 67 .    .3
i 35 91.5 . 67 .    .6
i 35 95   . 66 .    .5
i 35 95.5 . 66 .    .4
i 35 96   . 66 .    .7
i 35 101  . 63 .    .5  // recitativo3

i 36 96 16.9 68 7.02 .7 0  // vox(horn1)

i 31 90 23 35 6.02 .7  // strange kind of sitar

i 4 55    8   4  11.02 .2  // percussion
i 4 59    2.5 13 .     .
i 4 63    .   .  .     .
i 4 65    .   .  .     .3
i 4 67    .   .  .     .
i 4 69    .   .  .     .
i 4 71    .   .  .     .2
i 4 73    .   .  .     .3
i 4 73.5  .   .  .     .3
i 4 75    .   14 .     .
i 4 77    .   .  .     .2
i 4 79    .   .  .     .2
i 4 81    .   .  .     .
i 4 83    .   .  .     .1
i 4 83.5  .   .  .     .3
i 4 85    4   .  .     .2
i 4 87    2   .  .     .3
i 4 87.5  .   .  .     .1
i 4 89    .   15 .     .2
i 4 89.5  .   .  .     .4
i 4 91    .   .  .     .3
i 4 91.5  .   .  .     .7
i 4 93    .   .  .     .3
i 4 93.5  .   .  .     .7
i 4 95    .   .  .     .3
i 4 95.5  .   .  .     .7
i 4 97    .   .  .     .3
i 4 97.5  .   .  .     .7
i 4 99    .   .  .     .3
i 4 99.5  .   .  .     .7
i 4 101   .   .  .     .3
i 4 101.5 .   .  .     .7
i 4 103   .   .  .     .3
i 4 103.5 .   .  .     .7
i 4 105   .   .  .     .3
i 4 105.5 .   .  .     .7
i 4 107   .   .  .     .3
i 4 107.5 .   .  .     .7
i 4 109   8   5  11.02 .3
i 4 109.5 6   3  11.04 .7  // percussion

i 2 111 1 58 11.02   .75  // glock
i 2 .   1 .  11.025  .75
i 2 .   1 .  11.0315 .75

i 2 113 1 59 11.02   .74  // glock
i 2 .   1 .  11.025  .74
i 2 .   1 .  11.0315 .74

i 2 115 1 59 11.02   .73  // glock
i 2 .   1 .  11.025  .73
i 2 .   1 .  11.0315 .73

i 2 117 1 59 11.02   .72  // glock
i 2 .   1 .  11.025  .72
i 2 .   1 .  11.0315 .72

s  // section 4

i 12 0 4 44 240 .4  // gong's spectrum
i 12 . . 44 274 .
i 12 . . 30 385 .5
i 12 . . 29 611 .
i 12 . . 25 329 .7
i 12 . . 21 661 .
i 12 . . .  810 .4
i 12 . . 19 911 .5
i 12 . . 18 835 .6

i 2 0  .25  60 6.02 .4  // bass pulse
i 2 +  1.75 58 6.02 .4
i 2 2  .25  60 6.02 .4
i 2 +  1.75 58 6.02 .4
i 2 4  .25  60 6.02 .4
i 2 +  1.75 58 6.02 .4
i 2 6  .25  61 6.02 .4
i 2 +  1.75 59 6.02 .4
i 2 8  .25  61 6.02 .4
i 2 +  1.75 59 6.02 .4
i 2 10 .25  61 6.02 .4
i 2 +  1.75 59 6.02 .4
i 2 12 .25  61 6.02 .4
i 2 +  1.75 59 6.02 .4
i 2 14 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 16 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 18 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4
i 2 20 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 22 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 24 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 26 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4
i 2 28 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 30 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 32 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 34 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4
i 2 36 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 38 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 40 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 42 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4
i 2 44 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 46 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 48 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4
i 2 50 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 52 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 54 .25  62 6.02 .4
i 2 +  1.75 60 6.02 .4
i 2 56 .25  63 6.02 .4
i 2 +  1.75 61 6.02 .4
i 2 58 .25  64 6.02 .4
i 2 +  1.75 62 6.02 .4
i 2 60 .25  64 6.02 .4
i 2 +  1.75 62 6.02 .4
i 2 62 .25  64 6.02 .4
i 2 +  1.75 62 6.02 .4
i 2 64 .25  65 6.02 .4
i 2 +  1.75 63 6.02 .4
i 2 66 .25  65 6.02 .4
i 2 +  1.75 63 6.02 .4
i 2 68 .25  66 6.02 .4
i 2 +  1.75 64 6.02 .4
i 2 70 .5   66 6.02 .4
i 2 +  .5   65 6.02 .6
i 2 +  .    66 6.02 .4
i 2 +  .    67 6.02 .6
i 2 72 .5   67 6.02 .4
i 2 +  .    .  .    .6
i 2 73 .5   68 6.02 .4
i 2 +  .    .  .    .6
i 2 74 .5   69 6.02 .4
i 2 +  .    .  .    .6
i 2 75 .5   69 6.02 .4
i 2 +  .    .  .    .6
i 2 76 .5   70 6.02 .4
i 2 +  .    .  .    .6
i 2 77 .5   71 6.02 .4
i 2 +  .    .  .    .6
i 2 78 .5   72 6.02 .4
i 2 +  .    .  .    .6
i 2 79 .5   73 6.02 .4
i 2 +  .    .  .    .6  // bass pulse

i 2 1 1 59 11.02   .72  // glock
i 2 . 1 .  11.025  .72
i 2 . 1 .  11.0315 .72

i 2 1.5 1 59 11.02   .70  // glock
i 2 .   1 .  11.025  .70
i 2 .   1 .  11.0315 .70

i 2 3 1 59 11.02   .68  // glock
i 2 . 1 .  11.025  .68
i 2 . 1 .  11.0315 .68

i 2 5 1 59 11.02   .66  // glock
i 2 . 1 .  11.025  .66
i 2 . 1 .  11.0315 .66

i 2 5.5 1 59 11.02   .64  // glock
i 2 .   1 .  11.026  .64
i 2 .   1 .  11.0315 .64

i 2 7 1 59 11.02   .62  // glock
i 2 . 1 .  11.025  .62
i 2 . 1 .  11.0315 .62

i 2 9 1 59 11.02   .61  // glock
i 2 . 1 .  11.025  .61
i 2 . 1 .  11.0315 .61

i 2 9.5 1 59 11.02   .61  // glock
i 2 .   1 .  11.025  .61
i 2 .   1 .  11.0315 .61

i 2 11 1 59 11.02   .60  // glock
i 2 .  1 .  11.025  .60
i 2 .  1 .  11.0315 .60

i 2 13 1 59 11.021  .59  // glock
i 2 .  1 .  11.025  .59
i 2 .  1 .  11.0315 .59

i 2 15 1 59 11.021  .58  // glock
i 2 .  1 .  11.025  .58
i 2 .  1 .  11.0315 .58

i 2 15.5 1 59 11.021  .57  // glock
i 2 .    1 .  11.025  .57
i 2 .    1 .  11.0315 .57

i 2 17 1 61 11.021  .56  // glock
i 2 .  1 .  11.025  .56
i 2 .  1 .  11.0315 .56

i 2 17.5 1 60 11.021  .55  // glock
i 2 .    1 .  11.025  .55
i 2 .    1 .  11.0315 .55

i 2 19 1 61 11.021  .54  // glock
i 2 .  1 .  11.025  .54
i 2 .  1 .  11.0315 .54

i 2 21 1 61 11.021  .53  // glock
i 2 .  1 .  11.025  .53
i 2 .  1 .  11.0315 .53

i 2 23 1 61 11.021  .52  // glock
i 2 .  1 .  11.025  .52
i 2 .  1 .  11.0315 .52

i 2 23.5 1 61 11.021  .51  // glock
i 2 .    1 .  11.025  .51
i 2 .    1 .  11.0315 .51

i 2 25 1 61 11.021  .50  // glock
i 2 .  1 .  11.025  .50
i 2 .  1 .  11.0315 .50

i 2 27 1 61 11.021  .49  // glock
i 2 .  1 .  11.025  .49
i 2 .  1 .  11.0315 .49

i 2 29 1 61 11.021  .48  // glock
i 2 .  1 .  11.025  .48
i 2 .  1 .  11.0315 .48

i 2 29.5 1 61 11.021  .47  // glock
i 2 .    1 .  11.025  .47
i 2 .    1 .  11.0315 .47

i 2 31 1 61 11.021  .46  // glock
i 2 .  1 .  11.025  .46
i 2 .  1 .  11.0315 .46

i 2 33 1 62 11.021  .45  // glock
i 2 .  1 .  11.025  .45
i 2 .  1 .  11.0315 .45

i 2 35 1 61 11.021  .45  // glock
i 2 .  1 .  11.025  .45
i 2 .  1 .  11.0315 .45

i 2 37 1 62 11.021  .44  // glock
i 2 .  1 .  11.025  .44
i 2 .  1 .  11.0315 .44

i 2 39 1 61 11.021  .43  // glock
i 2 .  1 .  11.025  .43
i 2 .  1 .  11.0315 .43

i 2 41 1 62 11.021  .42  // glock
i 2 .  1 .  11.025  .42
i 2 .  1 .  11.0315 .42

i 2 43 1 61 11.021  .41  // glock
i 2 .  1 .  11.025  .41
i 2 .  1 .  11.0315 .41

i 2 45 1 62 11.021  .40  // glock
i 2 .  1 .  11.025  .40
i 2 .  1 .  11.0315 .40

i 2 47 1 61 11.021  .39  // glock
i 2 .  1 .  11.025  .39
i 2 .  1 .  11.0315 .39

i 2 49 1 62 11.021  .38  // glock
i 2 .  1 .  11.025  .38
i 2 .  1 .  11.0315 .38

i 2 51 1 61 11.021  .37  // glock
i 2 .  1 .  11.025  .37
i 2 .  1 .  11.0315 .37

i 2 53 1 62 11.021  .36  // glock
i 2 .  1 .  11.025  .36
i 2 .  1 .  11.0315 .36

i 2 55 1 61 11.021  .34  // glock
i 2 .  1 .  11.025  .34
i 2 .  1 .  11.0315 .34

i 2 57 1 62 11.021  .33  // glock
i 2 .  1 .  11.025  .33
i 2 .  1 .  11.0315 .33

i 2 59 1 61 11.021  .32  // glock
i 2 .  1 .  11.025  .32
i 2 .  1 .  11.0315 .32

i 2 61 1 62 11.021  .31  // glock
i 2 .  1 .  11.025  .31
i 2 .  1 .  11.0315 .31

i 2 63 1 61 11.021  .30  // glock
i 2 .  1 .  11.025  .30
i 2 .  1 .  11.0315 .30

i 2 65 1 62 11.021  .28  // glock
i 2 .  1 .  11.025  .28
i 2 .  1 .  11.0315 .28

i 2 67 1 62 11.021  .27  // glock
i 2 .  1 .  11.025  .27
i 2 .  1 .  11.0315 .27

i 31 2 25 30 6.02  .8  // strange kind of sitar
i 31 4 23 30 6.024 .2

i 4 9    6   5  11.0203 .7  // percussion
i 4 11   3   9  11.02   .3
i 4 13   .   .  .       .7
i 4 15   .   .  .       .3
i 4 17   .   .  .       .7
i 4 19   .   .  .       .3
i 4 21   2.5 10 .       .7
i 4 23   .   .  .       .3
i 4 25   .   .  .       .7
i 4 27   .   11 11.00   .3
i 4 29   .   .  .       .7
i 4 31   .   .  .       .3
i 4 33   .   12 12.00   .6
i 4 35   .   .  .       .2
i 4 37   6   .  12.02   .7
i 4 39   2.5 12 11.02   .2
i 4 39.5 .   .  .       .8
i 4 41   .   .  .       .1
i 4 41.5 .   .  .       .3
i 4 43   .   12 .       .7
i 4 45   .   .  .       .4
i 4 45.5 .   .  .       .8
i 4 47   .   .  .       .6
i 4 47.5 .   .  .       .3
i 4 49   .   .  .       .6
i 4 49.5 .   .  .       .3
i 4 51   .   .  .       .7
i 4 51.5 .   .  .       .2
i 4 53   .   13 .       .7
i 4 53.5 .   .  .       .3
i 4 55   .   .  .       .7
i 4 55.5 10  .  11.09   .1
i 4 55.5 2.5 .  11.02   .3
i 4 57   .   .  .       .7
i 4 57.5 .   14 11.02   .1
i 4 59   .   .  .       .7
i 4 59.5 .   .  .       .2
i 4 61   .   .  .       .7
i 4 61   10  14 11.06   .2
i 4 63   2.5 .  11.02   .7
i 4 63.5 2.5 .  11.02   .3
i 4 65   .   .  .       .6
i 4 65.5 .   15 .       .2
i 4 67   .   .  .       .4
i 4 67.5 .   .  .       .8
i 4 69   .   .  .       .2
i 4 69.5 .   .  .       .7
i 4 70   10  15 10.09   .3
i 4 70   2.5 .  11.02   .7
i 4 70.5 .   .  .       .3
i 4 71   .   .  .       .7
i 4 71.5 .   15 .       .9
i 4 73   .   .  .       .1
i 4 73.5 .   .  .       .8
i 4 75   .   15 .       .2
i 4 75.5 .   .  .       .7
i 4 75.5 6   .  11.04   .3
i 4 76   .   .  .       .6
i 4 76.5 .   .  .       .4
i 4 77   .   .  .       .8
i 4 77.5 .   .  .       .2
i 4 78   .   .  .       .9
i 4 79   .   .  .       .1
i 4 79.5 .   .  .       .73
i 4 80   36  16 .       .13
i 4 80.5 35  16 11.05   .68  // percussion

i 36 2 16.9 54 7.02 .45 1  // vox(horn2)

i 36 26 16.9 65 7.02 .8 0  // vox proposta(horn1)
i 36 28 16.9 63 7.02 .2 0  // risposta .
i 36 30 16.9 59 7.02 .7 1  // risposta (horn2)
i 36 32 16.9 55 7.02 .1 0
i 36 34 16.9 49 7.02 .2 0
i 36 34 16.9 32 7.07 .6 0  // in quarta

i 35 16   9 40 6.02   .5  // recitativo3
i 35 17.5 . 40 .      .
i 35 21   . 40 .      .
i 35 25   . 40 .      .
i 35 26.5 . 40 .      .2
i 35 27.5 . 40 .      .6
i 35 31   . 40 .      .
i 35 34   . .  .      .4
i 35 36   . .  .      .
i 35 36.5 . 40 .      .6
i 35 38.5 . .  .      .4
i 35 39.5 . 43 .      .
i 35 40   . 44 .      .7
i 35 40.5 . 44 .      .3
i 35 41.5 . 45 .      .4
i 35 42   . 46 .      .7
i 35 42.5 . 46 .      .8
i 35 43   . 48 .      .3
i 35 43.5 . 49 .      .1
i 35 44   . 50 .      .5
i 35 44.5 . 51 6.021  .7
i 35 45   . 51 6.02   .3
i 35 45.5 . 53 .      .7
i 35 46   . 54 .      .4
i 35 46.5 . 55 .      .8
i 35 47   . 56 .      .3
i 35 47.5 . 57 .      .8
i 35 48   . 58 .      .6
i 35 48.5 . 59 6.0205 .5
i 35 49   . 59 .      .8
i 35 49.5 . 59 .      .2
i 35 50   . 59 6.021  .9
i 35 50.1 . .  6.02   .4
i 35 51   . .  .      .6

i 31 27 25 38 6.02  .8  // strange kind of sound
i 31 29 23 38 6.027 .2
i 31 32 25 38 6.02  .7
i 31 34 23 38 6.023 .3

i 11 48.5 35 500 240 .9  // crescendo
i 11 .    .  500 274 .8
i 11 .    .  200 385 .7
i 11 .    .  200 611 .5
i 11 .    .  100 329 .6
i 11 .    .  .   661 .4
i 11 .    .  .   810 .2
i 11 .    .  90  911 .6
i 11 .    .  80  835 .7

i 13 51 10 1300 1  // g.p.2

i 1 51 10 2000 240  // gong's part1
i 1 .  10 2000 274
i 1 .  4  1800 387
i 1 .  4  1000 601
i 1 .  6  1000 339
i 1 .  2  .    665
i 1 .  7  .    810
i 1 .  3  900  900

i 13 51.5 6 1300 1  // g.p.2

i 1 51.5 10 1900 241  // gong's part1
i 1 .    10 1900 274
i 1 .    4  1800 388
i 1 .    4  1000 611
i 1 .    6  1000 336
i 1 .    2  .    665
i 1 .    7  .    804
i 1 .    3  900  900

i 13 52.5 . 1300 .  // g.p.2

i 1 52.5 20 1900 241  // gong's part1
i 1 .    10 1900 274
i 1 .    2  2000 387
i 1 .    8  1400 600
i 1 .    6  1400 349
i 1 .    15 .    665
i 1 .    7  .    812
i 1 .    2  900  910

i 11 60 30 1000 402 1  // crescendo
i 11 .  .  1000 274 1
i 11 .  .  1000 385 1
i 11 .  .  1000 611 1
i 11 .  .  1000 329 1
i 11 .  .  .    661 1
i 11 .  .  .    810 1
i 11 .  .  990  911 1
i 11 .  .  980  835 1

i 37 50    31 67 7.02   .4  // recitativo4
i 37 50.1  .  56 .      .6
i 37 53    .  60 6.02   .4
i 37 .     .  60 6.0201 .7
i 37 .     .  60 6.0222 .3
i 37 53.07 .  60 6.05   .7

i 38 63.6  10 63 6.02 .6  // last word
i 38 63.61 10 70 7.02 .4

i 13 80 15 1500 1  // gong's part2

i 1 80 24 2540 241  // gong's part1
i 1 .  24 2400 274
i 1 .  24 2000 387
i 1 .  24 3000 601
i 1 .  6  1800 339
i 1 .  4  .    665
i 1 .  24 1300 810
i 1 .  3  900  900
i 1 .  8  800  837
i 1 .  14 600  999
i 1 .  11 600  1041

i 13 80.5 15 1600 1  // g.p.2

i 1 80.5 27   2300 241.25  // gong's part1
i 1 .    27   2000 262.25
i 1 .    10   2000 375.5
i 1 .    18.2 500  302.5
i 1 .    27   .    315
i 1 .    6    .    385
i 1 .    14   .    482.5
i 1 .    26   900  900
i 1 .    27   800  837

i 21 105.5 10 76 11.02  // bow-string
i 21 .     .  .  11.025
i 21 .     .  .  11.0315

i 2 116.5 3 62 11.02   .5  // glock
i 2 .     2 .  11.025  .54
i 2 .     1 .  11.0315 .45

e
</CsScore>
</CsoundSynthesizer>
