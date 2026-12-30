<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-hunkins-gloria-magnum-modern.csd: Gloria Magnum
// Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)
Tab2@global:i = ftgen(2, 0, 8193, 10, 1, .2, .1, .05, .02, .01, .005)
Tab3@global:i = ftgen(3, 0, 1025, 16, 0, 1024, 1, 1)
Tab4@global:i = ftgen(4, 0, 1025, 16, 0, 1024, 2, 1)
Tab5@global:i = ftgen(5, 0, 512, 16, 1, 320, 0, 0)

gport@global:i = 0.1
seed 0

instr 1

  port2:i = 4 * 1

  time:k = times:k()
  amp:k = linsegr:k(0, 0.01 + 0, 0, 10, 1, 360, 1, 10, 0)
  if (time >= 360) && (360 > 0) then
  turnoff2 1, 0, 1
  endif

  wait2:i = random:i(5 * 1, 20 * 1)
  next2:k init 0 + 10 + wait2
  trig2:k = trigger(time, next2, 0)
  if trig2 == 1 then
  krand:k = unirand:k(1)
  len2:k = random:k(5 * 1, 8 * 1)
  next2 = next2 + len2
  endif
  krand = tlineto(krand, port2, trig2)

  wait3:i = random:i(5 * 1, 20 * 1)
  next3:k init 0 + 10 + wait3
  trig3:k = trigger(time, next3, 0)
  if trig3 == 1 then
  factor:k = unirand:k(1)
  len3:k = random:k(5 * 1, 8 * 1)
  next3 = next3 + len3
  endif
  factor = tlineto(factor, port2, trig3)

  wait4:i = random:i(5 * 1, 20 * 1)
  next4:k init 0 + 10 + wait4
  trig4:k = trigger(time, next4, 0)
  if trig4 == 1 then
  kbuzz:k = unirand:k(1)
  len4:k = random:k(5 * 1, 8 * 1)
  next4 = next4 + len4
  endif
  kbuzz = tlineto(kbuzz, port2, trig4)

  wait5:i = random:i(5 * 1, 20 * 1)
  next5:k init 0 + 10 + wait5
  trig5:k = trigger(time, next5, 0)
  if trig5 == 1 then
  rbuzz1a:k = unirand:k(1)
  len5:k = random:k(5 * 1, 8 * 1)
  next5 = next5 + len5
  endif
  rbuzz1a = tlineto(rbuzz1a, port2, trig5)

  wait6:i = random:i(5 * 1, 20 * 1)
  next6:k init 0 + 10 + wait6
  trig6:k = trigger(time, next6, 0)
  if trig6 == 1 then
  saw:k = unirand:k(1)
  len6:k = random:k(5 * 1, 8 * 1)
  next6 = next6 + len6
  endif
  saw = tlineto(saw, port2, trig6)

  wait7:i = random:i(5 * 1, 20 * 1)
  next7:k init 0 + 10 + wait7
  trig7:k = trigger(time, next7, 0)
  if trig7 == 1 then
  filt:k = unirand:k(1)
  len7:k = random:k(5 * 1, 8 * 1)
  next7 = next7 + len7
  endif
  filt = tlineto(filt, port2, trig7)

  wait8:i = random:i(5 * 1, 20 * 1)
  next8:k init 0 + 10 + wait4
  trig8:k = trigger(time, next8, 0)
  if trig8 == 1 then
  gpan@global:k = unirand:k(1)
  len8:k = random:k(5 * 1, 8 * 1)
  next8 = next8 + len8
  endif
  gpan = tlineto(gpan, port2, trig8)

  // overall amp
  ampA:k = amp
  amp = tab:k(amp, 3, 1)
  amp = amp * 33
  amp = port(amp, gport)

  // random amp
  krand = krand * amp * 0.25

  // freq factor var HFO
  factor = tab:k(factor, 4, 1)
  factor = factor * 0.015
  factor = port(factor, gport)

  // buzz spectrum
  kbuzz = tab:k(kbuzz, 3, 1)
  kbuzz = kbuzz * 0.5
  kbuzz = portk(kbuzz, gport)
  ampA = ampA * 33
  ampA = portk(ampA, gport)
  amp1:k = amp + (ampA * kbuzz * 0.27)
  rbuzz1:k = rspline:k(0.5 - kbuzz, 1.2 - kbuzz, 0.35, 0.7)
  rbuzz1a = rbuzz1a * rbuzz1

  // spectral amplitude
  part:k = saw
  saw = tab:k(saw, 3, 1)
  saw = 1 + (saw * 16)

  part = 1 - (part * 0.4)

  isaw:k = saw

  // filtering of fundamental
  filt = tab:k(filt, 3, 1)
  filt = (200 * 4) + (200 * 11 * filt)
  filt = port(filt, gport)

  // spectral amplitude weight
  // equal /

  tsaw:i = 5

  isaw = 17 - isaw

  isaw1:k = 0
  isaw2:k = isaw
  isaw3:k = 2 * isaw
  isaw4:k = 3 * isaw
  isaw5:k = 4 * isaw
  isaw6:k = 5 * isaw
  isaw7:k = 6 * isaw
  isaw8:k = 7 * isaw
  isaw9:k = 8 * isaw
  isaw10:k = 9 * isaw
  isaw11:k = 10 * isaw
  isaw12:k = 11 * isaw
  isaw13:k = 12 * isaw
  isaw14:k = 13 * isaw
  isaw15:k = 14 * isaw
  isaw16:k = 15 * isaw
  isaw17:k = 16 * isaw
  isaw18:k = 17 * isaw
  isaw19:k = 18 * isaw
  isaw20:k = 19 * isaw
  isaw21:k = 20 * isaw
  isaw22:k = 21 * isaw
  isaw23:k = 22 * isaw
  isaw24:k = 23 * isaw

  saw1:k = tablei:k(isaw1, tsaw)
  saw2:k = tablei:k(isaw2, tsaw)
  saw3:k = tablei:k(isaw3, tsaw)
  saw4:k = tablei:k(isaw4, tsaw)
  saw5:k = tablei:k(isaw5, tsaw)
  saw6:k = tablei:k(isaw6, tsaw)
  saw7:k = tablei:k(isaw7, tsaw)
  saw8:k = tablei:k(isaw8, tsaw)
  saw9:k = tablei:k(isaw9, tsaw)
  saw10:k = tablei:k(isaw10, tsaw)
  saw11:k = tablei:k(isaw11, tsaw)
  saw12:k = tablei:k(isaw12, tsaw)
  saw13:k = tablei:k(isaw13, tsaw)
  saw14:k = tablei:k(isaw14, tsaw)
  saw15:k = tablei:k(isaw15, tsaw)
  saw16:k = tablei:k(isaw16, tsaw)
  saw17:k = tablei:k(isaw17, tsaw)
  saw18:k = tablei:k(isaw18, tsaw)
  saw19:k = tablei:k(isaw19, tsaw)
  saw20:k = tablei:k(isaw20, tsaw)
  saw21:k = tablei:k(isaw21, tsaw)
  saw22:k = tablei:k(isaw22, tsaw)
  saw23:k = tablei:k(isaw23, tsaw)
  saw24:k = tablei:k(isaw24, tsaw)

  // END of spectral amplitude weight

  // freq continued
  mult1:k = 200 * 4
  mult2:k = 200 * 1.1
  mult3:k = mult2 * 1.1
  mult4:k = mult3 * 1.1
  mult5:k = mult4 * 1.1
  mult6:k = mult5 * 1.1
  mult7:k = mult6 * 1.1
  mult8:k = mult7 * 1.1
  mult9:k = mult8 * 1.1
  mult10:k = mult9 * 1.1
  mult11:k = mult10 * 1.1
  mult12:k = mult11 * 1.1
  mult13:k = mult12 * 1.1
  mult14:k = mult13 * 1.1
  mult15:k = mult14 * 1.1
  mult16:k = mult15 * 1.1
  mult17:k = mult16 * 1.1
  mult18:k = mult17 * 1.1
  mult19:k = mult18 * 1.1
  mult20:k = mult19 * 1.1
  mult21:k = mult20 * 1.1
  mult22:k = mult21 * 1.1
  mult23:k = mult22 * 1.1
  mult24:k = mult23 * 1.1

  // freq variation with HFO
  rf1:a = randh:a(mult1 * factor * 0.1, 150, 2)
  rf2:a = randomh:a(-mult2 * factor * 0.5, mult2 * factor, 150, 3)
  rf3:a = randomh:a(-mult3 * factor * 0.5, mult3 * factor, 150, 3)
  rf4:a = randomh:a(-mult4 * factor * 0.5, mult4 * factor, 150, 3)
  rf5:a = randomh:a(-mult5 * factor * 0.5, mult5 * factor, 150, 3)
  rf6:a = randomh:a(-mult6 * factor * 0.5, mult6 * factor, 150, 3)
  rf7:a = randomh:a(-mult7 * factor * 0.5, mult7 * factor, 150, 3)
  rf8:a = randomh:a(-mult8 * factor * 0.5, mult8 * factor, 150, 3)
  rf9:a = randomh:a(-mult9 * factor * 0.5, mult9 * factor, 150, 3)
  rf10:a = randomh:a(-mult10 * factor * 0.5, mult10 * factor, 150, 3)
  rf11:a = randomh:a(-mult11 * factor * 0.5, mult11 * factor, 150, 3)
  rf12:a = randomh:a(-mult12 * factor * 0.5, mult12 * factor, 150, 3)
  rf13:a = randomh:a(-mult13 * factor * 0.5, mult13 * factor, 150, 3)
  rf14:a = randomh:a(-mult14 * factor * 0.5, mult14 * factor, 150, 3)
  rf15:a = randomh:a(-mult15 * factor * 0.5, mult15 * factor, 150, 3)
  rf16:a = randomh:a(-mult16 * factor * 0.5, mult16 * factor, 150, 3)
  rf17:a = randomh:a(-mult17 * factor * 0.5, mult17 * factor, 150, 3)
  rf18:a = randomh:a(-mult18 * factor * 0.5, mult18 * factor, 150, 3)
  rf19:a = randomh:a(-mult19 * factor * 0.5, mult19 * factor, 150, 3)
  rf20:a = randomh:a(-mult20 * factor * 0.5, mult20 * factor, 150, 3)
  rf21:a = randomh:a(-mult21 * factor * 0.5, mult21 * factor, 150, 3)
  rf22:a = randomh:a(-mult22 * factor * 0.5, mult22 * factor, 150, 3)
  rf23:a = randomh:a(-mult23 * factor * 0.5, mult23 * factor, 150, 3)
  rf24:a = randomh:a(-mult24 * factor * 0.5, mult24 * factor, 150, 3)

  // calculate random amplitude for each oscillator
  ra1:k = jitter(krand * 0.6, 4, 4.15)
  ra2:k = jitter(krand, 4, 4.15)
  ra3:k = jitter(krand, 4, 4.15)
  ra4:k = jitter(krand, 4, 4.15)
  ra5:k = jitter(krand, 4, 4.15)
  ra6:k = jitter(krand, 4, 4.15)
  ra7:k = jitter(krand, 4, 4.15)
  ra8:k = jitter(krand, 4, 4.15)
  ra9:k = jitter(krand, 4, 4.15)
  ra10:k = jitter(krand, 4, 4.15)
  ra11:k = jitter(krand, 4, 4.15)
  ra12:k = jitter(krand, 4, 4.15)
  ra13:k = jitter(krand, 4, 4.15)
  ra14:k = jitter(krand, 4, 4.15)
  ra15:k = jitter(krand, 4, 4.15)
  ra16:k = jitter(krand, 4, 4.15)
  ra17:k = jitter(krand, 4, 4.15)
  ra18:k = jitter(krand, 4, 4.15)
  ra19:k = jitter(krand, 4, 4.15)
  ra20:k = jitter(krand, 4, 4.15)
  ra21:k = jitter(krand, 4, 4.15)
  ra22:k = jitter(krand, 4, 4.15)
  ra23:k = jitter(krand, 4, 4.15)
  ra24:k = jitter(krand, 4, 4.15)

  // total amp
  ka1:k = (amp + ra1)
  ka2:k = (amp1 + ra2) * saw2 * part
  ka3:k = (amp1 + ra3) * saw3 * part
  ka4:k = (amp1 + ra4) * saw4 * part
  ka5:k = (amp1 + ra5) * saw5 * part
  ka6:k = (amp1 + ra6) * saw6 * part
  ka7:k = (amp1 + ra7) * saw7 * part
  ka8:k = (amp1 + ra8) * saw8 * part
  ka9:k = (amp1 + ra9) * saw9 * part
  a10:k = (amp1 + ra10) * saw10 * part
  a11:k = (amp1 + ra11) * saw11 * part
  a12:k = (amp1 + ra12) * saw12 * part
  a13:k = (amp1 + ra13) * saw13 * part
  a14:k = (amp1 + ra14) * saw14 * part
  a15:k = (amp1 + ra15) * saw15 * part
  a16:k = (amp1 + ra16) * saw16 * part
  a17:k = (amp1 + ra17) * saw17 * part
  a18:k = (amp1 + ra18) * saw18 * part
  a19:k = (amp1 + ra19) * saw19 * part
  a20:k = (amp1 + ra20) * saw20 * part
  a21:k = (amp1 + ra21) * saw21 * part
  a22:k = (amp1 + ra22) * saw22 * part
  a23:k = (amp1 + ra23) * saw23 * part
  a24:k = (amp1 + ra24) * saw24 * part

  sig1:a = oscili:a(ka1, mult1 + rf1, 2)
  ahp:a, alp:a, gsig1@global:a, abr:a statevar sig1, filt, filt * 0.0009, 4

  sig2:a = gbuzz(ka2, mult2 + rf2, 5, 4, kbuzz + rbuzz1a, 1)
  sig3:a = gbuzz(ka3, mult3 + rf3, 5, 4, kbuzz + rbuzz1a, 1)
  sig4:a = gbuzz(ka4, mult4 + rf4, 5, 4, kbuzz + rbuzz1a, 1)
  sig5:a = gbuzz(ka5, mult5 + rf5, 5, 4, kbuzz + rbuzz1a, 1)
  sig6:a = gbuzz(ka6, mult6 + rf6, 5, 4, kbuzz + rbuzz1a, 1)
  sig7:a = gbuzz(ka7, mult7 + rf7, 5, 4, kbuzz + rbuzz1a, 1)
  sig8:a = gbuzz(ka8, mult8 + rf8, 5, 4, kbuzz + rbuzz1a, 1)
  sig9:a = gbuzz(ka9, mult9 + rf9, 5, 4, kbuzz + rbuzz1a, 1)
  sig10:a = gbuzz(a10, mult10 + rf10, 5, 4, kbuzz + rbuzz1a, 1)
  sig11:a = gbuzz(a11, mult11 + rf11, 5, 4, kbuzz + rbuzz1a, 1)
  sig12:a = gbuzz(a12, mult12 + rf12, 5, 4, kbuzz + rbuzz1a, 1)
  sig13:a = gbuzz(a13, mult13 + rf13, 5, 4, kbuzz + rbuzz1a, 1)
  sig14:a = gbuzz(a14, mult14 + rf14, 5, 4, kbuzz + rbuzz1a, 1)
  sig15:a = gbuzz(a15, mult15 + rf15, 5, 4, kbuzz + rbuzz1a, 1)
  sig16:a = gbuzz(a16, mult16 + rf16, 5, 4, kbuzz + rbuzz1a, 1)
  sig17:a = gbuzz(a17, mult17 + rf17, 5, 4, kbuzz + rbuzz1a, 1)
  sig18:a = gbuzz(a18, mult18 + rf18, 5, 4, kbuzz + rbuzz1a, 1)
  sig19:a = gbuzz(a19, mult19 + rf19, 5, 4, kbuzz + rbuzz1a, 1)
  sig20:a = gbuzz(a20, mult20 + rf20, 5, 4, kbuzz + rbuzz1a, 1)
  sig21:a = gbuzz(a21, mult21 + rf21, 5, 4, kbuzz + rbuzz1a, 1)
  sig22:a = gbuzz(a22, mult22 + rf22, 5, 4, kbuzz + rbuzz1a, 1)
  sig23:a = gbuzz(a23, mult23 + rf23, 5, 4, kbuzz + rbuzz1a, 1)
  sig24:a = gbuzz(a24, mult24 + rf24, 5, 4, kbuzz + rbuzz1a, 1)

  sum1:a = sum:a(sig3, sig5, sig7, sig9, sig11, sig13, sig15, sig17, sig19, sig21, sig23)
  sum2:a = sum:a(sig2, sig4, sig6, sig8, sig10, sig12, sig14, sig16, sig18, sig20, sig22, sig24)

  gsig1 = gsig1 * 20
  gaL@global:a = sum1 * 30
  gaR@global:a = sum2 * 30

endin

instr 2

  if 1 == 0 then
  // no pan
  outs ((gsig1 + gaL) * 3) / 32768, ((gsig1 + gaR) * 3) / 32768

  else
  // random pan
  kpan:k = portk(gpan, gport)
  kL:k = rspline:k(0, kpan * 0.8, 0.35, 0.5)
  kR:k = rspline:k(0, kpan * 0.8, 0.35, 0.5)

  aL:a, aR:a pan2 gaL, kL
  aL2:a, aR2:a pan2 gaR, 1 - kR

  outs ((gsig1 + aL + aL2) * 3) / 32768, ((gsig1 + aR + aR2) * 3) / 32768
  endif

endin
</CsInstruments>
<CsScore>
i 1 0 120
i 2 0 120
</CsScore>
</CsoundSynthesizer>
