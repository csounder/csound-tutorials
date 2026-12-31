<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-hunkins-gloria-cycle-modern.csd: Gloria Cycle (4b)
// Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)
Tab2@global:i = ftgen(2, 0, 1025, 16, 0, 1024, 3, 1)
Tab3@global:i = ftgen(3, 0, 1025, 16, 0, 1024, -1, 1)
Tab4@global:i = ftgen(4, 0, 1025, 16, 0, 1024, 2, 1)
Tab5@global:i = ftgen(5, 0, 1025, 16, 0, 1024, 1, 1)
Tab6@global:i = ftgen(6, 0, 512, -16, .5, 128, 0, 0)

seed 0

instr 1

  freq:i = 600
  iport:i = 0.05
  port2:i = 4 * 1
  randf:i = 2.5
  randf2:i = randf + 0.15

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
  mult:k = unirand:k(1)
  len3:k = random:k(5 * 1, 8 * 1)
  next3 = next3 + len3
  endif
  mult = tlineto(mult, port2, trig3)

  wait4:i = random:i(5 * 1, 20 * 1)
  next4:k init 0 + 10 + wait4
  trig4:k = trigger(time, next4, 0)
  if trig4 == 1 then
  isaw:k = unirand:k(1)
  len4:k = random:k(5 * 1, 8 * 1)
  next4 = next4 + len4
  endif
  isaw = tlineto(isaw, port2, trig4)

  wait5:i = random:i(5 * 1, 20 * 1)
  next5:k init 0 + 10 + wait5
  trig5:k = trigger(time, next5, 0)
  if trig5 == 1 then
  kbuzz:k = unirand:k(1)
  len5:k = random:k(5 * 1, 8 * 1)
  next5 = next5 + len5
  endif
  kbuzz = tlineto(kbuzz, port2, trig5)

  wait6:i = random:i(5 * 1, 20 * 1)
  next6:k init 0 + 10 + wait6
  trig6:k = trigger(time, next6, 0)
  if trig6 == 1 then
  rfamp:k = unirand:k(1)
  len6:k = random:k(5 * 1, 8 * 1)
  next6 = next6 + len6
  endif
  rfamp = tlineto(rfamp, port2, trig6)

  wait7:i = random:i(5 * 1, 20 * 1)
  next7:k init 0 + 10 + wait7
  trig7:k = trigger(time, next7, 0)
  if trig7 == 1 then
  ffac:k = unirand:k(1)
  len7:k = random:k(5 * 1, 8 * 1)
  next7 = next7 + len7
  endif
  ffac = tlineto(ffac, port2, trig7)

  wait8:i = random:i(5 * 1, 20 * 1)
  next8:k init 0 + 10 + wait4
  trig8:k = trigger(time, next8, 0)
  if trig8 == 1 then
  dist:k = unirand:k(1)
  len8:k = random:k(5 * 1, 8 * 1)
  next8 = next8 + len8
  endif
  dist = tlineto(dist, port2, trig8)

  // overall amp
  amp = tab:k(amp, 3, 1)
  amp = amp * 32
  amp = port(amp, iport)

  // rand amp per osc
  krand = krand * (amp * 0.2)

  // freq expansion factor
  mult = tab:k(mult, 2, 1)
  mult = 1.33 + (mult * 0.005)
  mult = port(mult, iport)

  // spectral amplitude weight
  isaw = 4 + (isaw * 9)
  isaw = port(isaw, iport)

  // gbuzz shape
  kbuzz = kbuzz * 0.98
  kbuzz = port(kbuzz, iport)
  amp = amp + (amp * kbuzz * 0.5)

  // amp factor rand HFO
  rfamp = tab:k(rfamp, 4, 1)
  rfamp = rfamp * (freq * 0.035)
  rfamp = port(rfamp, iport)
  rfamp2:k = rfamp * 1.2

  // freq contraction factor
  ffac = tab:k(ffac, 2, 1)
  ffac = ffac * (freq * 0.013)
  ffac = port(ffac, iport)

  // distortion
  dist = tab:k(dist, 5, 1)

  // spectral amplitude weight
  tsaw:i = 6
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

  // end of spectral amplitude weight

  // calculate random amplitude for each oscillator
  ra2:k = jitter(krand, randf, randf2)
  ra3:k = jitter(krand, randf, randf2)
  ra4:k = jitter(krand, randf, randf2)
  ra5:k = jitter(krand, randf, randf2)
  ra6:k = jitter(krand, randf, randf2)
  ra7:k = jitter(krand, randf, randf2)
  ra8:k = jitter(krand, randf, randf2)
  ra9:k = jitter(krand, randf, randf2)
  ra10:k = jitter(krand, randf, randf2)
  ra11:k = jitter(krand, randf, randf2)
  ra12:k = jitter(krand, randf, randf2)
  ra13:k = jitter(krand, randf, randf2)
  ra14:k = jitter(krand, randf, randf2)

  // tremolo
  trem:k = jspline:k(amp * 0.115, 0.5, 1)

  // total amp
  ka1:k = (amp + trem) * saw1
  ka2:k = (amp + ra2 + trem) * saw2
  ka3:k = (amp + ra3 + trem) * saw3
  ka4:k = (amp + ra4 + trem) * saw4
  ka5:k = (amp + ra5 + trem) * saw5
  ka6:k = (amp + ra6 + trem) * saw6
  ka7:k = (amp + ra7 + trem) * saw7
  ka8:k = (amp + ra8 + trem) * saw8
  ka9:k = (amp + ra9 + trem) * saw9
  a10:k = (amp + ra10 + trem) * saw10
  a11:k = (amp + ra11 + trem) * saw11
  a12:k = (amp + ra12 + trem) * saw12
  a13:k = (amp + ra13 + trem) * saw13
  a14:k = (amp + ra14 + trem) * saw14

  // freq continued
  mult1:k = freq + ffac
  mult2:k = (mult1 * mult) + rfamp
  mult3:k = mult2 * mult * 0.98
  mult4:k = mult3 * mult * 0.96
  mult5:k = mult4 * mult * 0.94
  mult6:k = mult5 * mult * 0.92
  mult7:k = mult6 * mult * 0.9
  mult8:k = mult7 * mult * 0.88
  mult9:k = mult8 * mult * 0.86
  mult10:k = mult9 * mult * 0.84
  mult11:k = mult10 * mult * 0.82
  mult12:k = mult11 * mult * 0.8
  mult13:k = mult12 * mult * 0.78
  mult14:k = mult13 * mult * 0.76

  // freq variation with HFO
  rf2:k = rnd31:k(rfamp, -10)
  rf3:k = rnd31:k(rfamp * 1.25, -10)
  rf4:k = rnd31:k(rfamp * 1.5, -10)
  rf5:k = rnd31:k(rfamp * 1.75, -10)
  rf6:k = rnd31:k(rfamp * 2, -10)
  rf7:k = rnd31:k(rfamp * 2.25, -10)
  rf8:k = rnd31:k(rfamp * 2.5, -10)
  rf9:k = rnd31:k(rfamp * 2.75, -10)
  rf10:k = rnd31:k(rfamp * 3, -10)
  rf11:k = rnd31:k(rfamp * 3.25, -10)
  rf12:k = rnd31:k(rfamp * 3.5, -10)
  rf13:k = rnd31:k(rfamp * 3.75, -10)
  rf14:k = rnd31:k(rfamp * 4, -10)

  sig1:a = gbuzz(ka1, mult1, 3, 1, kbuzz, 1)
  sig2:a = gbuzz(ka2, mult2 + rf2 - rfamp2, 3, 1, kbuzz, 1)
  sig3:a = gbuzz(ka3, mult3 + rf3 - rfamp2, 3, 1, kbuzz, 1)
  sig4:a = gbuzz(ka4, mult4 + rf4 - rfamp2, 3, 1, kbuzz, 1)
  sig5:a = gbuzz(ka5, mult5 + rf5 - rfamp2, 3, 1, kbuzz, 1)
  sig6:a = gbuzz(ka6, mult6 + rf6 - rfamp2, 3, 1, kbuzz, 1)
  sig7:a = gbuzz(ka7, mult7 + rf7 - rfamp2, 3, 1, kbuzz, 1)
  sig8:a = gbuzz(ka8, mult8 + rf8 - rfamp2, 3, 1, kbuzz, 1)
  sig9:a = gbuzz(ka9, mult9 + rf9 - rfamp2, 3, 1, kbuzz, 1)
  sig10:a = gbuzz(a10, mult10 + rf10 - rfamp2, 3, 1, kbuzz, 1)
  sig11:a = gbuzz(a11, mult11 + rf11 - rfamp2, 3, 1, kbuzz, 1)
  sig12:a = gbuzz(a12, mult12 + rf12 - rfamp2, 3, 1, kbuzz, 1)
  sig13:a = gbuzz(a13, mult13 + rf13 - rfamp2, 3, 1, kbuzz, 1)
  sig14:a = gbuzz(a14, mult14 + rf14 - rfamp2, 3, 1, kbuzz, 1)

  asum:a = sum:a(sig1 * 0.25, sig2 * 0.15, sig3 * 0.6, sig4 * 0.7, sig5 * 0.7, sig6, sig7, sig8, sig9, sig10, sig11, sig12, sig13, sig14)

  sum2:a = sum:a(sig8, sig9, sig10, sig11, sig12, sig13, sig14)

  aout:a = distort1(sum2, 3, 0.18, 1.3, 0)
  aout = aout * dist

  outs (((asum + aout) * amp * 1.75) / 13107)*0.624, (((asum + aout) * amp * 1.75) / 13107)*0.624

endin  // --------------------------------------------------------------------------------------------------------------------------------------------
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
