<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-lazzarini-mouvements-modern.csd: Mouvements
// Victor Lazzarini. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr= 44100
// ksmps=10

// function tables
gpan@global:i = ftgen(3, 0, 512, 7, 0.00001, 128, 0.00001, 256, 1, 128, 1)
gblk@global:i = ftgen(21, 0, 4096, 20, 5)        // Blackman-Harris
ggau@global:i = ftgen(22, 0, 4096, 20, 6)        // Gaussian
gbar@global:i = ftgen(23, 0, 4096, 20, 3)        // Bartlett
gkai@global:i = ftgen(24, 0, 4096, 20, 7, 1, 5)  // Kaiser
genv@global:i = ftgen(4, 0, 4097, 5, 0.000001, 4096, 1)
gwav@global:i = ftgen(11, 0, 4096, 10, 1, 1, 0, 1, 0, 1)

// first section

schedule(2, 0.5, 62, -12, 1000, 1100, 1.3, 1.1, 18, 0.6, 1, 0.75, 22, 2, 500)
schedule(1, 45, 40, -16, 1050, 980, 1.04, 1.06, 1, 4, -1, 0.1, 23, 8)
schedule(2, 50, 30, -13, 800, 500, 1.03, 1.5, 0.3, 10, 1, 0, 21, 2, 250)
schedule(1, 65, 36, -13, 100, 110, 1.6, 1.01, 2, 4, -1, 0.5, 22, 1)
schedule(2, 75, 25, -18, 800, 950, 1.5, 1.15, 0.9, 2, -1, 0.7, 23, 9, 50)
schedule(1, 87, 20, -15, 1200, 1100, 1.3, 1.09, 1, 3, 1, 25, 21, 2)
schedule(3, 95, 20, -13, 110, 130, 1.55, 1.2, 4, 2, -1, 0.5, 23, 3, 20, 0, 0)
schedule(1, 100, 30, -18, 5000, 7000, 1.004, 1.09, 2, 1, -1, 0, 23, 4)
schedule(2, 105, 20, -15, 4000, 4500, 1.1, 1.17, 1.3, 0.8, 1, 0, 21, 6, 100)
schedule(2, 115, 27, -24, 2500, 1000, 1.1, 1.3, 5, 8, -1, 0.75, 22, 4, 50)
schedule(1, 123, 22, -18, 2000, 2050, 1.008, 1.02, 0.3, 3, 1, 0, 21, 2)
schedule(3, 125, 6, -20, 800, 850, 1.1, 1.3, 6, 6, -1, 0.5, 22, 3, 500, 0, 0)

// examples
// schedule(1,0,40,-16,1050,980,1.04,1.06,1,4,-1,.1,23,8)
// schedule(2,0,62,-12,1000,1100,1.3,1.1,18,.6,1,.75,22,2,500)
// schedule(3,0,6,-13,800,850,1.1,1.3,6,6,-1,.5,22,3,500,0,0)
// schedule(3,0,20,-13,110,130,1.55,1.2,4,2,-1,.5,23,3,20,0,0)
// schedule(11,0,30,-24,50,55,.08,.09,3,6,1,0,24,2)
// schedule(21,0,48,-15,110,100,1.01,1.6,8,0.5,-1,0,22,3,50,100)
// schedule(4,0,40,-12,117,120,1.66,1.4,10,4,1,.75,21,4,5,0,5)
// schedule(4,0,43,-12,482,467,1.38,1.43,2.3,7,1,.25,21,4,5,0,3)
// schedule(4,0,38,-12,975,990,1.22,1.15,1.4,6,1,.75,22,4,5,1,0)
// schedule(31,0,45,-13,110,105,1.69,1.3,4,2,1,.75,21,.5,100,10,4,7)
// schedule(32,0,12,-13,120,117,1.4,1.6,1.1,2,1,.5,21,1,50,500,1,4,1.5)
// schedule(33,0,25,-13,123,80,1.3,1.61,1.6,3,-1,.5,giblk,1,150,15,3,6,1.2,.04,.08)
schedule(100, 0, 1)
instr 1999                                       // the end
  event_i "e", 0, 180
endin

instr 100
  a1:a = rand:a(0.0001)
  outs a1, a1
endin

opcode Oscs, aa, akkiiio
  aph:a, freq:k, kint:k, win:i, ifn:i, imx:i, cnt:i xin
  amp:a = tablei:a(aph, win, 1, cnt / 10, 1)
  apa:a = tablei:a(aph, gpan, 1, cnt / 10, 1)
  aout:a = oscili(amp, freq * kint^cnt, ifn)
  out1:a = apa * aout
  out2:a = -(apa - 1) * aout
  cnt += 1
  if cnt < imx then
  sig1:a, sig2:a Oscs aph, freq, kint, win, ifn, imx, cnt
  endif
  xout out1 + sig1, out2 + sig2
endop

instr 1
  freq:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  dir:i = p11
  iphs:i = p12
  win:i = p13
  aph:a = phasor:a(dir / gdur, iphs)
  a1:a, a2:a Oscs aph, freq, kint, win, -1, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

instr 11
  freq:k = expon:k(p5, p3, p6)
  kint:k = oscili:k(p7, randi:k(p8, 10))
  kint += 1
  gdur:k = line:k(p9, p3, p10)
  dir:i = p11
  iphs:i = p12
  win:i = p13
  aph:a = phasor:a(dir / gdur, iphs)
  a1:a, a2:a Oscs aph, freq, kint, win, gwav, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

opcode Fils, aa, aakkkiio
  sig:a, aph:a, freq:k, kint:k, kq:k, win:i, imx:i, cnt:i xin
  amp:a = tablei:a(aph, win, 1, cnt / 10, 1)
  apa:a = tablei:a(aph, gpan, 1, cnt / 10, 1)
  kcf:k = freq * kint^cnt
  aout:a = reson(sig * amp, kcf, kcf / kq, 2)
  out1:a = apa * aout
  out2:a = -(apa - 1) * aout
  cnt += 1
  if cnt < imx then
  sig1:a, sig2:a Fils sig, aph, freq, kint, kq, win, imx, cnt
  endif
  xout out1 + sig1, out2 + sig2
endop

instr 2
  freq:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  dir:i = p11
  iphs:i = p12
  win:i = p13
  iq:i = p15
  sig:a = rand(1)
  aph:a = phasor:a(dir / gdur, iphs)
  a1:a, a2:a Fils sig, aph, freq, kint, iq, win, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

instr 21
  freq:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  dir:i = p11
  iseed:i = p12
  win:i = p13
  kq:k = line:k(p15, p3, p16)
  sig:a = rand(1)
  aph:a = randi:a(1, 1 / gdur, iseed)
  a1:a, a2:a Fils sig, aph, freq, kint, kq, win, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

opcode Fofs, aa, akkkkkikiiio
  aph:a, fun:k, freq:k, oct:k, kint:k, kq:k, ris:i, dur:k, dec:i, win:i, imx:i, cnt:i xin
  amp:a = tablei:a(aph, win, 1, cnt / 10, 1)
  apa:a = tablei:a(aph, gpan, 1, cnt / 10, 1)
  kcf:k = freq * kint^cnt
  aout:a = amp * fof(1, fun, kcf, oct, kcf / kq, ris, dur, dec, 1000, -1, genv, p3)
  out1:a = apa * aout
  out2:a = -(apa - 1) * aout
  cnt += 1
  if cnt < imx then
  sig1:a, sig2:a Fofs aph, fun, freq, oct, kint, kq, ris, dur, dec, win, imx, cnt
  endif
  xout out1 + sig1, out2 + sig2
endop

instr 3
  fun:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  oct:k = line:k(p16, p3, p17)
  dir:i = p11
  iphs:i = p12
  win:i = p13
  iq:i = p15
  dur:i = 0.04
  ris:i = 0.007
  dec:i = 0.003
  aph:a = phasor:a(dir / gdur, iphs)
  ran:k = randi:k(fun * 0.005, 4)
  freq:k = fun + ran
  a1:a, a2:a Fofs aph, fun, freq, oct, kint, iq, ris, dur, dec, win, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs * 0.6, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

instr 31
  fun:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  oct:k = abs(randi:k(line:k(p17, p3, p18), 2.3, 2))
  dir:i = p11
  iphs:i = p12
  win:i = p13
  kq:k = line:k(p15, p3, p16)
  dur:i = 0.04
  ris:i = 0.007
  dec:i = 0.003
  olaps:i = 1000
  aph:a = phasor:a(dir / gdur, iphs)
  ran:k = randi:k(fun * 0.005, 4)
  freq:k = fun + ran
  a1:a, a2:a Fofs aph, fun, freq, oct, kint, kq, ris, dur, dec, win, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs * 0.6, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

instr 32
  fun:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  oct:k = abs(randi:k(p18 - p17, p19, 2)) + p17
  dir:i = p11
  iphs:i = p12
  win:i = p13
  kq:k = line:k(p15, p3, p16)
  dur:i = 0.04
  ris:i = 0.007
  dec:i = 0.003
  olaps:i = 1000
  aph:a = phasor:a(dir / gdur, iphs)
  ran:k = randi:k(fun * 0.005, 4)
  freq:k = fun + ran
  a1:a, a2:a Fofs aph, fun, freq, oct, kint, kq, ris, dur, dec, win, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs * 0.6, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

instr 33
  fun:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  oct:k = abs(randi:k(p18 - p17, p19, 2)) + p17
  dir:i = p11
  iphs:i = p12
  win:i = p13
  kq:k = line:k(p15, p3, p16)
  dur:k = line:k(p20, p3, p21)
  ris:i = 0.01
  dec:i = 0.01
  olaps:i = 1000
  aph:a = phasor:a(dir / gdur, iphs)
  ran:k = randi:k(fun * 0.005, 4)
  freq:k = fun + ran
  a1:a, a2:a Fofs aph, fun, freq, oct, kint, kq, ris, dur, dec, win, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs * 0.6, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin

opcode FMs, aa, aakkiiio
  aph:a, mod:a, freq:k, kint:k, win:i, ihr:i, imx:i, cnt:i xin
  amp:a = tablei:a(aph, win, 1, cnt / 10, 1)
  apa:a = tablei:a(aph, gpan, 1, cnt / 10, 1)
  kcf:k = freq * kint^cnt
  if cnt < ihr then
  khr:k = int((kcf / freq) + 0.5)
  kfc:k = freq * khr
  endif
  aout:a = oscili(amp, kfc + mod * cnt / 10)
  out1:a = apa * aout
  out2:a = -(apa - 1) * aout
  cnt += 1
  if cnt < imx then
  sig1:a, sig2:a FMs aph, mod, freq, kint, win, ihr, imx, cnt
  endif
  xout out1 + sig1, out2 + sig2
endop

instr 4
  freq:k = expon:k(p5, p3, p6)
  kint:k = expon:k(p7, p3, p8)
  gdur:k = line:k(p9, p3, p10)
  dir:i = p11
  iphs:i = p12
  win:i = p13
  aph:a = phasor:a(dir / gdur, iphs)
  ndx:k = line:k(p15, p3, p16)
  mod:a = oscili(ndx * freq, freq)
  a1:a, a2:a FMs aph, mod, freq, kint, win, p17, 10
  kline:k = linen:k(ampdb(p4) * 0dbfs, p14, p3, p14)
  outs a1 * kline, a2 * kline
endin
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
