<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-zakian-meditation-modern.csd: Transversal Meditation
// Lee Zakian. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, 2, 0)  // fundamental
Tab27@global:i = ftgen(27, 0, 8193, -9, 2, 0.260, 0, 3, 0.118, 0)
Tab28@global:i = ftgen(28, 0, 8193, -9, 4, 0.085, 0, 5, 0.017, 0, 6, 0.014, 0)
Tab29@global:i = ftgen(29, 0, 8193, -9, 2, 0.090, 0, 3, 0.078, 0)
Tab30@global:i = ftgen(30, 0, 8193, -9, 4, 0.010, 0, 5, 0.013, 0)
Tab31@global:i = ftgen(31, 0, 8193, -9, 2, 0.029, 0, 3, 0.011, 0)
Tab17@global:i = ftgen(17, 0, 16385, -9, 1, 2, 0)  // fundamental
Tab18@global:i = ftgen(18, 0, 16385, -9, 2, 0.151, 0, 3, 0.234, 0)
Tab19@global:i = ftgen(19, 0, 16385, -9, 4, 0.145, 0, 5, 0.039, 0, 6, 0.022, 0, 7, 0.014, 0)
Tab20@global:i = ftgen(20, 0, 16385, -9, 8, 0.012, 0, 9, 0.022, 0)
Tab21@global:i = ftgen(21, 0, 16385, -9, 2, 0.078, 0, 3, 0.159, 0)
Tab22@global:i = ftgen(22, 0, 16385, -9, 4, 0.039, 0, 5, 0.028, 0)
Tab23@global:i = ftgen(23, 0, 16385, -9, 2, 0.040, 0, 3, 0.079, 0)
Tab24@global:i = ftgen(24, 0, 16385, -9, 4, 0.020, 0, 5, 0.012, 0)
Tab25@global:i = ftgen(25, 0, 16385, -9, 2, 0.030, 0, 3, 0.015, 0)
Tab26@global:i = ftgen(26, 0, 16385, -9, 2, 0.019, 0, 3, 0.009, 0)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1)
Tab6@global:i = ftgen(6, 0, 257, -7, .2, 257, .033)
Tab7@global:i = ftgen(7, 0, 257, -7, .25, 257, .05)
Tab8@global:i = ftgen(8, 0, 513, -7, 1000, 513, 4000)
Tab9@global:i = ftgen(9, 0, 129, -7, .4, 129, .05)
Tab10@global:i = ftgen(10, 0, 129, -7, .2, 129, .5)
Tab32@global:i = ftgen(32, 0, 4096, 10, 1)  // |
Tab33@global:i = ftgen(33, 0, 4096, 10, 1)  // |
Tab11@global:i = ftgen(11, 0, 4, -2, 1000, 2000, 4000, 8000)  // |
Tab13@global:i = ftgen(13, 0, 4, -2, 300, 1000, 2500, 5000)  // |
Tab14@global:i = ftgen(14, 0, 4, -2, 250, 750, 2000, 4000)  // |
Tab15@global:i = ftgen(15, 0, 4, -2, 200, 500, 1250, 2500)  // |
Tab16@global:i = ftgen(16, 0, 4, -2, 100, 350, 1000, 1500)  // |

zakinit 30, 30
instr 1999                                      // the end
  event_i "e", 0, 208
endin

instr 1                                         // Piccolo
  // range: 9.02 - 11.11 D5 - B7
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.35)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(11.11)
  maxat:i = octpch(9.02)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  octdc:i = octpch(p5)
  mndc:i = octpch(9.02)
  mxdc:i = octpch(11.11)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 1
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.01                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.2                           // chiff set to 20% of amp ramp
  fac1:i = (p5 > 11.00 ? 2.0 : 0.05)            // balance chiff with register
  fac2:i = (p5 > 11.00 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp * 0.5, amp)
  chiff1:a = reson(anoise, 2000, 200, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 400, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(9.02)
  maxvd:i = octpch(11.11)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 3.5, p10, 5, 0.25)    // vibrato depth, speed, table, phase
  vib = vib + 0.5
  slur = slur * vib
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(9.02)
  imax:i = octpch(11.11)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  pic1:a = oscil3:a(amp + slur, pch, 17, i1)    // fundamental
  pic2:a = oscil3:a((amp * 1.5) + slur, pch, 18, i1) // partials 2, 3
  pic3:a = oscil3:a((amp * 2.5) + slur, pch, 19, i1) // partials 4, 5, 6, 7
  pic4:a = oscil3:a((amp * 3) + slur, pch, 20, i1) // partials 8, 9
  pic5:a = oscil3:a((amp * 1.5) + slur, pch, 21, i1) // partials 2, 3
  pic6:a = oscil3:a((amp * 2) + slur, pch, 22, i1) // partials 4, 5
  pic7:a = oscil3:a((amp * 1.5) + slur, pch, 23, i1) // partials 2, 3
  pic8:a = oscil3:a((amp * 2) + slur, pch, 24, i1) // partials 4, 5
  pic9:a = oscil3:a((amp * 1.5) + slur, pch, 25, i1) // partials 2, 3
  pic10:a = oscil3:a((amp * 1.5) + slur, pch, 26, i1) // partials 2, 3
  sig:a = butterlp((pic1 + pic2 + pic3 + pic4 + pic5 + pic6 + pic7 + pic8 + pic9 + pic10), cut, 1)
  zawm sig + achiff * dclk, iout
endin

instr 2                                         // Flute 1
  // range: 7.11 - 11.02 B3 - D7
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.35)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  brthfn:i = 9                                  // breath
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(11.02)
  maxat:i = octpch(7.11)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  // index = idur
  // idec tablei index, idecfn, 1

  octdc:i = octpch(p5)
  mndc:i = octpch(7.11)
  mxdc:i = octpch(11.02)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 2
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.05                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.1                           // chiff set to 10% of amp ramp
  fac1:i = (p5 > 8.06 ? 3.0 : 0.05)             // balance chiff with register
  fac2:i = (p5 > 8.06 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato, breath
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(7.11)
  maxvd:i = octpch(11.02)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 2.5, p10, 5, 0.25)    // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(7.11)
  mxbr:i = octpch(11.02)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.9, 0.2, 0.9, p3 - 0.16, 0.9, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  flow:a = pinkish(env1 * (p4 / 40))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(7.11)
  imax:i = octpch(11.02)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  flu1:a = oscil3:a(amp + slur, pch, 1, i1)     // fundamental
  flu2:a = oscil3:a((amp * 1.5) + slur, pch, 27, i1) // partials 2, 3
  flu3:a = oscil3:a((amp * 2.5) + slur, pch, 28, i1) // partials 4, 5, 6
  flu4:a = oscil3:a((amp * 1.5) + slur, pch, 29, i1) // partials 2, 3
  flu5:a = oscil3:a((amp * 2) + slur, pch, 30, i1) // partials 4, 5
  flu6:a = oscil3:a((amp * 1.5) + slur, pch, 31, i1) // partials 2, 3
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1) // add tables, trim high partials
  zawm sig + asum + achiff * env2 * dclk, iout
endin

instr 3                                         // Flute 2
  // range: 7.11 - 11.02 B3 - D7
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.35)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  brthfn:i = 9                                  // breath
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(11.02)
  maxat:i = octpch(7.11)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  // index = idur/8
  // idec tablei index, idecfn, 1

  octdc:i = octpch(p5)
  mndc:i = octpch(7.11)
  mxdc:i = octpch(11.02)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 3
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.05                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.1                           // chiff set to 10% of amp ramp
  fac1:i = (p5 > 8.06 ? 3.0 : 0.05)             // balance chiff with register
  fac2:i = (p5 > 8.06 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato, breath
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(7.11)
  maxvd:i = octpch(11.02)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 2.5, p10, 5, 0.25)    // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(7.11)
  mxbr:i = octpch(11.02)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.9, 0.2, 0.9, p3 - 0.16, 0.9, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  flow:a = pinkish(env1 * (p4 / 40))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(7.11)
  imax:i = octpch(11.02)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  flu1:a = oscil3:a(amp + slur, pch, 1, i1)     // fundamental
  flu2:a = oscil3:a((amp * 1.5) + slur, pch, 27, i1) // partials 2, 3
  flu3:a = oscil3:a((amp * 2.5) + slur, pch, 28, i1) // partials 4, 5, 6
  flu4:a = oscil3:a((amp * 1.5) + slur, pch, 29, i1) // partials 2, 3
  flu5:a = oscil3:a((amp * 2) + slur, pch, 30, i1) // partials 4, 5
  flu6:a = oscil3:a((amp * 1.5) + slur, pch, 31, i1) // partials 2, 3
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1) // add tables, trim high partials
  zawm sig + asum + achiff * env2 * dclk, iout
endin

instr 4                                         // Alto Flute
  // range: 7.05 - 10.05 F3 - F6
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.3)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  brthfn:i = 9                                  // breath
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(10.05)
  maxat:i = octpch(7.05)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  // index = idur/8
  // idec tablei index, idecfn, 1

  octdc:i = octpch(p5)
  mndc:i = octpch(7.05)
  mxdc:i = octpch(10.05)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 4
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.05                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.05                          // chiff set to 5% of amp ramp
  fac1:i = (p5 > 8.06 ? 3.0 : 0.05)             // balance chiff with register
  fac2:i = (p5 > 8.06 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato, breath
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(7.05)
  maxvd:i = octpch(10.05)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 2, p10 * 2, 5, 0.25)  // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(7.05)
  mxbr:i = octpch(10.05)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.9, 0.2, 0.9, p3 - 0.16, 0.9, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  flow:a = pinkish(env1 * (p4 / 25))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(7.05)
  imax:i = octpch(10.05)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  flu1:a = oscil3:a(amp + slur, pch, 1, i1)     // fundamental
  flu2:a = oscil3:a((amp * 1.5) + slur, pch, 27, i1) // partials 2, 3
  flu3:a = oscil3:a((amp * 2.5) + slur, pch, 28, i1) // partials 4, 5, 6
  flu4:a = oscil3:a((amp * 1.5) + slur, pch, 29, i1) // partials 2, 3
  flu5:a = oscil3:a((amp * 2) + slur, pch, 30, i1) // partials 4, 5
  flu6:a = oscil3:a((amp * 1.5) + slur, pch, 31, i1) // partials 2, 3
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1) // add tables, trim high partials
  zawm sig + asum + achiff * env2 * dclk, iout
endin

instr 5                                         // Bass Flute
  // range: 7.00 - 10.00 C3 - C6
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.2)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  brthfn:i = 9                                  // breath
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(10.00)
  maxat:i = octpch(7.00)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  // index = idur/8
  // idec tablei index, idecfn, 1

  octdc:i = octpch(p5)
  mndc:i = octpch(7.00)
  mxdc:i = octpch(10.00)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 5
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.05                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.03                          // chiff set to 3% of amp ramp
  fac1:i = (p5 > 8.06 ? 3.0 : 0.05)             // balance chiff with register
  fac2:i = (p5 > 8.06 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato, breath
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(7.00)
  maxvd:i = octpch(10.00)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 0.7, p10, 5, 0.25)    // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(7.00)
  mxbr:i = octpch(10.00)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.9, 0.2, 0.9, p3 - 0.16, 0.9, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  flow:a = pinkish(env1 * (p4 / 25))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(7.00)
  imax:i = octpch(10.00)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  flu1:a = oscil3:a(amp + slur, pch, 1, i1)     // fundamental
  flu2:a = oscil3:a((amp * 1.5) + slur, pch, 27, i1) // partials 2, 3
  flu3:a = oscil3:a((amp * 2.5) + slur, pch, 28, i1) // partials 4, 5, 6
  flu4:a = oscil3:a((amp * 1.5) + slur, pch, 29, i1) // partials 2, 3
  flu5:a = oscil3:a((amp * 2) + slur, pch, 30, i1) // partials 4, 5
  flu6:a = oscil3:a((amp * 1.5) + slur, pch, 31, i1) // partials 2, 3
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1) // add tables, trim high partials
  zawm sig + asum + achiff * env2 * dclk, iout
endin

instr 6                                         // Contrabass Flute
  // range:  6.00 to 9.00 C2 - C5
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.1)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  brthfn:i = 9                                  // breath
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(9.00)
  maxat:i = octpch(6.00)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  // index = idur/8
  // idec tablei index, idecfn, 1

  octdc:i = octpch(p5)
  mndc:i = octpch(6.00)
  mxdc:i = octpch(9.00)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 6
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.05                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.02                          // chiff set to 2% of amp ramp
  fac1:i = (p5 > 8.06 ? 3.0 : 0.05)             // balance chiff with register
  fac2:i = (p5 > 8.06 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato, breath
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(6.00)
  maxvd:i = octpch(9.00)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 0.5, p10, 5, 0.25)    // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(6.00)
  mxbr:i = octpch(9.00)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.9, 0.2, 0.9, p3 - 0.16, 0.9, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  flow:a = pinkish(env1 * (p4 / 25))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(6.00)
  imax:i = octpch(9.00)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  flu1:a = oscil3:a(amp + slur, pch, 1, i1)     // fundamental
  flu2:a = oscil3:a((amp * 1.2) + slur, pch, 27, i1) // partials 2, 3
  flu3:a = oscil3:a((amp * 1.7) + slur, pch, 28, i1) // partials 4, 5, 6
  flu4:a = oscil3:a((amp * 1.2) + slur, pch, 29, i1) // partials 2, 3
  flu5:a = oscil3:a((amp * 1.5) + slur, pch, 30, i1) // partials 4, 5
  flu6:a = oscil3:a((amp * 1.2) + slur, pch, 31, i1) // partials 2, 3
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1) // add tables, trim high partials
  zawm sig + asum + achiff * env2 * dclk, iout
endin

instr 7                                         // Flute 1 Octave Harmony
  // range: 7.11 - 11.02 B3 - D7
  dur:i = abs(p3)                               // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.005 : 0.35)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                                   // tied note starts at amp ramp
  // variable tables
  atkfn:i = 6                                   // attack
  decfn:i = 7                                   // decay
  cutfn:i = 8                                   // high partials trim
  brthfn:i = 9                                  // breath
  vdfn:i = 10                                   // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(11.02)
  maxat:i = octpch(7.11)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  // index = idur
  // idec tablei index, idecfn, 1

  octdc:i = octpch(p5)
  mndc:i = octpch(7.11)
  mxdc:i = octpch(11.02)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 7
  rise:i = dur * p9                             // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                                     // tied note phase
  i2:i = -1                                     // vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  // tied notes
  ir:i = tival()                                // tied note conditional init block
  tigoto tie
  i1 = 0                                        // reset phase for 1st note
  i2 = 0.25                                     // vibrato phase offset
  iamp = 0                                      // set start amp
  att = 0.05                                    // attack for 1st note of tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp                  // adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  adjust = dur - 0.01                           // ensure ilen != 0 for linseg)
  iport = 0.002                                 // smoother portamento on tied notes
  // amplitude ramp
  // chiff, low pass filters
doamp:
  len:i = dur - adjust                          // create amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, len, iamp, dec, iamp)
  if ir == 1 goto pitch                         // no chiff on tied notes
  ichiff:i = p8 * 0.1                           // chiff set to 10% of amp ramp
  fac1:i = (p5 > 8.06 ? 3.0 : 0.05)             // balance chiff with register
  fac2:i = (p5 > 8.06 ? 0.1 : 0.02)
  ramp:a = linseg:a(0, 0.05, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1)     // fixed hi freq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 30, 0, 1)  // pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato, breath
expr:
  rise = (p9 > 0 ? rise : att)
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0 ? p8 : -p4)
  slur:a = linseg:a(0, rise, p8, fall, 0)       // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(7.11)
  maxvd:i = octpch(11.02)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 2.5, p10, 5, 0.25)    // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(7.11)
  mxbr:i = octpch(11.02)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.9, 0.2, 0.9, p3 - 0.16, 0.9, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  flow:a = pinkish(env1 * (p4 / 40))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(7.11)
  imax:i = octpch(11.02)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                           // waveform tables
  flu1:a = oscil3:a(amp + slur, pch, 1, i1)     // fundamental
  flu2:a = oscil3:a((amp * 1.5) + slur, pch, 27, i1) // partials 2, 3
  flu3:a = oscil3:a((amp * 2.5) + slur, pch, 28, i1) // partials 4, 5, 6
  flu4:a = oscil3:a((amp * 1.5) + slur, pch, 29, i1) // partials 2, 3
  flu5:a = oscil3:a((amp * 2) + slur, pch, 30, i1) // partials 4, 5
  flu6:a = oscil3:a((amp * 1.5) + slur, pch, 31, i1) // partials 2, 3
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1) // add tables, trim high partials
  zawm sig + asum + achiff * env2 * dclk, iout
endin

instr 78                                        // CHORUS, alto flute

  dlyml:i = 20                                  // delay in milliseconds
  iinch:i = p4
  ioutch:i = p5
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0)
  sig:a = zar(iinch)
  k1:k = oscili:k(dlyml / 10, 1, 32)
  ar1:a = vdelay3(sig, dlyml / 5 + k1, 900)     // delayed sound 1
  k2:k = oscili:k(dlyml / 10, 0.995, 32)
  ar2:a = vdelay3(sig, dlyml / 5 + k2, 700)     // delayed sound 2
  k3:k = oscili:k(dlyml / 10, 1.05, 32)
  ar3:a = vdelay3(sig, dlyml / 5 + k3, 700)     // delayed sound 3
  k4:k = oscili:k(dlyml / 10, 1, 32)
  ar4:a = vdelay3(sig, dlyml / 5 + k4, 900)     // delayed sound 4
  aout:a = ar1 + ar2 + ar3 + ar4
  zawm aout / 2 * dclk, ioutch
endin

instr 79                                        // FLANGER, bass flute

  dlyml:i = 35                                  // delay in milliseconds
  infl:i = p4
  outfl:i = p5
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope
  sig:a = zar(infl)
  k1:k = oscili:k(dlyml, 0.2, 33)               // delay time modulated by sine wave
  ar:a = vdelay3(sig, dlyml + k1, 1000)         // variable delay
  ar1:a = delay(sig, dlyml / 1000)              // fixed delay
  aout:a = ar + ar1                             // delay+variable
  zawm aout * dclk, outfl
endin

instr 90                                        // EQ 1 Piccolo

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10

  lc1:i = table:i(0, 11)
  lc2:i = table:i(1, 11)
  hc1:i = table:i(2, 11)
  hc2:i = table:i(3, 11)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 91                                        // EQ 2 Flute 1

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10

  lc1:i = table:i(0, 12)
  lc2:i = table:i(1, 12)
  hc1:i = table:i(2, 12)
  hc2:i = table:i(3, 12)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 92                                        // EQ 3 Flute 2

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10                                  // out to reverb L

  lc1:i = table:i(0, 13)
  lc2:i = table:i(1, 13)
  hc1:i = table:i(2, 13)
  hc2:i = table:i(3, 13)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 93                                        // EQ 4 Alto Flute

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10

  lc1:i = table:i(0, 14)
  lc2:i = table:i(1, 14)
  hc1:i = table:i(2, 14)
  hc2:i = table:i(3, 14)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 94                                        // EQ 5 Bass Flute

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10

  lc1:i = table:i(0, 15)
  lc2:i = table:i(1, 15)
  hc1:i = table:i(2, 15)
  hc2:i = table:i(3, 15)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 95                                        // EQ 6 Contrabass Flute

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10

  lc1:i = table:i(0, 16)
  lc2:i = table:i(1, 16)
  hc1:i = table:i(2, 16)
  hc2:i = table:i(3, 16)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 96                                        // EQ 7 Flute 1 Octave Harmony

  lg1:i = p4                                    // low gain1
  lg2:i = p5                                    // low gain2
  img:i = p6                                    // mid gain
  hg1:i = p7                                    // high gain1
  hg2:i = p8                                    // high gain2

  iin:i = p9
  iout:i = p10

  lc1:i = table:i(0, 12)
  lc2:i = table:i(1, 12)
  hc1:i = table:i(2, 12)
  hc2:i = table:i(3, 12)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)                  // low cut 1
  lsig2:a = butterlp(sig, lc2)                  // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)         // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4)        // mid cut
  hsig1:a = butterhp(sig, hc1)                  // high cut 1
  hsig2:a = butterhp(sig, hc2)                  // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 97                                        // REVERB 1 L=piccolo, R=flute 1

  inL:i = p4
  inR:i = p5
  ioutL:i = p6
  ioutR:i = p7
  rvbtimeL:i = p8
  rvbtimeR:i = p9
  wetL:i = p10
  dryL:i = 1 - p10
  wetR:i = p11
  dryR:i = 1 - p11
  hfrollL:i = p12                               // low pass filter: high frequency rolloff
  hfrollR:i = p13
  hfdiffL:i = p14                               // high frequency diffusion
  hfdiffR:i = p15
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope

  sigL:a = zar(inL)                             // piccolo
  sigR:a = zar(inR)                             // flute 1

  outrevL:a = nreverb(sigL * wetL, p8, p14)
  outrevR:a = nreverb(sigR * wetR, p9, p15)
  aoutL:a = tone(outrevL, p12)
  aoutR:a = tone(outrevR, p13)
  zawm (aoutL + (sigL * dryL)) * dclk, ioutL    // to MIXER CHANNEL 1
  zawm (aoutR + (sigR * dryR)) * dclk, ioutR    // to MIXER CHANNEL 2
endin

instr 98                                        // REVERB 2 L=flute 2, R=alto

  inL:i = p4
  inR:i = p5
  ioutL:i = p6
  ioutR:i = p7
  rvbtimeL:i = p8
  rvbtimeR:i = p9
  wetL:i = p10
  dryL:i = 1 - p10
  wetR:i = p11
  dryR:i = 1 - p11
  hfrollL:i = p12                               // low pass filter: high frequency rolloff
  hfrollR:i = p13
  hfdiffL:i = p14                               // high frequency diffusion
  hfdiffR:i = p15
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope

  sigL:a = zar(inL)                             // flute 2
  sigR:a = zar(inR)                             // alto

  outrevL:a = nreverb(sigL * wetL, p8, p14)
  outrevR:a = nreverb(sigR * wetR, p9, p15)
  aoutL:a = tone(outrevL, p12)
  aoutR:a = tone(outrevR, p13)
  zawm (aoutL + (sigL * dryL)) * dclk, ioutL    // to MIXER CHANNEL 3
  zawm (aoutR + (sigR * dryR)) * dclk, ioutR    // to MIXER CHANNEL 4
endin

instr 99                                        // REVERB 3 L=bass, R=contrabass

  inL:i = p4
  inR:i = p5
  ioutL:i = p6
  ioutR:i = p7
  rvbtimeL:i = p8
  rvbtimeR:i = p9
  wetL:i = p10
  dryL:i = 1 - p10
  wetR:i = p11
  dryR:i = 1 - p11
  hfrollL:i = p12                               // low pass filter: high frequency rolloff
  hfrollR:i = p13
  hfdiffL:i = p14                               // high frequency diffusion
  hfdiffR:i = p15
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope

  sigL:a = zar(inL)                             // bass
  sigR:a = zar(inR)                             // contrabass

  outrevL:a = nreverb(sigL * wetL, p8, p14)
  outrevR:a = nreverb(sigR * wetR, p9, p15)
  aoutL:a = tone(outrevL, p12)
  aoutR:a = tone(outrevR, p13)
  zawm (aoutL + (sigL * dryL)) * dclk, ioutL    // to MIXER CHANNEL 5
  zawm (aoutR + (sigR * dryR)) * dclk, ioutR    // to MIXER CHANNEL 6
endin

instr 100                                       // REVERB 4 Flute Harmony

  iin:i = p4
  iout:i = p5
  rvbtime:i = p6
  wet:i = p7
  dry:i = 1 - p7
  hfroll:i = p8                                 // low pass filter: high frequency rolloff
  hfdiff:i = p9                                 // high frequency diffusion
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope

  sig:a = zar(iin)

  outrev:a = nreverb(sig * wet, p6, p9)
  aout:a = tone(outrev, p8)
  zawm (aout + (sig * dry)) * dclk, iout        // to MIXER CHANNEL 7
endin

instr 101                                       // MIXER: 7 in 2 out

  // channel 1 ================================= ;|
  a1:a = zar(p4)                                // IN piccolo ;|
  gL1:i = p5 * p6                               // gain ;|
  gR1:i = p5 * (1 - p6)                         // PAN 1=left, 0=right ;|
  // channel 2 ================================= ;|
  a2:a = zar(p7)                                // IN flute 1 ;|
  gL2:i = p8 * p9                               // gain ;|
  gR2:i = p8 * (1 - p9)                         // PAN 1=left, 0=right ;|
  // channel 3 ================================= ;|
  a3:a = zar(p10)                               // IN flute 2 ;|
  gL3:i = p11 * p12                             // gain ;|
  gR3:i = p11 * (1 - p12)                       // PAN 1=left, 0=right ;|
  // channel 4 ================================= ;|
  a4:a = zar(p13)                               // IN alto ;|
  gL4:i = p14 * p15                             // gain ;|
  gR4:i = p14 * (1 - p15)                       // PAN 1=left, 0=right ;|
  // channel 5 ================================= ;|
  a5:a = zar(p16)                               // IN bass ;|
  gL5:i = p17 * p18                             // gain ;|
  gR5:i = p17 * (1 - p18)                       // PAN 1=left, 0=right ;|
  // channel 6 ================================= ;|
  a6:a = zar(p19)                               // IN contrabass ;|
  gL6:i = p20 * p21                             // gain ;|
  gR6:i = p20 * (1 - p21)                       // PAN 1=left, 0=right ;|
  // channel 7 ================================= ;|
  a7:a = zar(p22)                               // IN Flute 1 Octave Harmony ;|
  gL7:i = p23 * p24                             // gain ;|
  gR7:i = p23 * (1 - p24)                       // PAN 1=left, 0=right ;|

  // mac opcode multiplies & accumulates signals
  outL:a = mac(gL1, a1, gL2, a2, gL3, a3, gL4, a4, gL5, a5, gL6, a6, gL7, a7)
  outR:a = mac(gR1, a1, gR2, a2, gR3, a3, gR4, a4, gR5, a5, gR6, a6, gR7, a7)
  outs outL / 32768, outR / 32768
  zacl 0, 30                                    // clear audio channels 0 to 30
endin
</CsInstruments>
<CsScore>
i 1999 0 208  // stops after 208 seconds

// FLUTE TABLES flute 1&2/alto/bass/contrabass

// PICCOLO TABLES

// VIBRATO
// Start Size GEN

// VARIABLE TABLES

// ATTACK
// Start Size GEN High/Low pitch

// DECAY
// Start Size GEN Duration, Low/High pitch

// HIGH PARTIALS TRIM
// Start Size GEN Low/High pitch

// BREATH NOISE
// Start Size GEN Low/High pitch

// VIBRATO DEPTH
// Start Size GEN Low/High pitch

// TEMPO

// bpm= 40 accel. 42-100 a tempo  accel. 42-100  rit. to 40
t 0 40 86 42 98 100 98 40 184 42 191 100 194 40

// Spaces between score lines indicate rests
// Spaces between score lines for measure numbers do not

// PICCOLO
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Start  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time Speed (3.0-5.25)

i 1 4.608 -0.256 200 9.10  0   np4 6000  .5 3.25
i 1 +     0.256  200 9.11  0   0   8000  .5 3.25
i 1 +     -1.536 200 10.01 0   np4 12000 .6 4.25
i 1 +     0.512  200 10.06 pp5 0   15000 .7 3.5
i 1 +     -0.768 200 10.08 0   np4 18000 .8 3.75
i 1 +     -0.128 200 10.06 0   np4 12000 .3 3.0
i 1 +     -0.128 200 10.05 0   np4 12000 .3 3.0
i 1 +     0.256  200 10.06 0   0   12000 .5 3.25
i 1 +     -0.256 200 10.01 0   np4 13000 .5 3.25
i 1 +     -0.256 200 10.03 0   np4 14000 .5 3.25
i 1 +     0.256  200 10.05 0   0   15000 .5 3.25
i 1 +     -0.256 200 10.06 0   np4 16000 .5 3.25
i 1 +     -0.256 200 10.01 0   np4 17000 .5 3.25
i 1 +     -0.256 200 10.06 0   np4 18000 .5 3.25
i 1 +     0.256  200 10.11 0   0   18000 .5 3.25
i 1 +     -2.048 200 10.10 0   np4 19000 .8 5.0
i 1 +     3.072  200 10.09 pp5 0   15000 .1 5.25
i 1 +     -1.024 200 10.10 0   np4 19000 .8 4.0
// |||||=MEASURE 5
i 1 + 3.072  200 10.09 pp5 0   15000 .1 5.25
i 1 + -1.024 200 10.09 0   np4 19000 .8 4.0
i 1 + 3.072  200 10.08 pp5 0   15000 .1 5.25

i 1 25.344 -0.256 200 10.09 0   np4 12000 .7  3.25
i 1 +      0.512  200 10.08 pp5 0   10000 .15 3.5

i 1 26.368 -0.256 200 10.03 0   np4 12000 .7  3.25
i 1 +      1.024  200 10.04 pp5 0   10000 .15 4.0

i 1 29.44 -0.256 200 10.08 0   np4 12000 .7  3.25
i 1 +     0.512  200 10.07 pp5 0   10000 .15 3.5

i 1 30.464 -0.256 200 10.02 0   np4 12000 .7 3.25
i 1 +      1.024  200 10.03 pp5 0   10000 15 4.0

i 1 32.768 1.024 200 9.10 11.10 0 15000 .5 4.0

i 1 34.048 -0.256 200 10.08 0 np4 11000 .5 3.25
i 1 +      -0.256 200 10.07 0 np4 12000 .5 3.25
i 1 +      0.256  200 11.00 0 0   13000 .5 3.25
i 1 +      1.024  200 10.10 0 0   14000 .5 4.0

i 1 37.632 -0.256 200 10.07 0   np4 12000 .7  3.25
i 1 +      0.512  200 10.06 pp5 0   10000 .15 3.5

i 1 38.656 -0.256 200 10.01 0   np4 12000 .7  3.25
i 1 +      1.024  200 10.02 pp5 0   10000 .15 4.0

// ||||=|MEASURE 11
i 1 40.96 1.024 200 9.09 11.09 0 15000 .5 4.0

i 1 42.24 -0.256 200 10.07 0 np4 11000 .5 3.25
i 1 +     -0.256 200 10.06 0 np4 12000 .5 3.25
i 1 +     0.256  200 10.11 0 0   13000 .5 3.25
i 1 +     1.024  200 10.09 0 0   14000 .5 4.0

i 1 45.056 1.024 200 9.08 11.08 0 15000 .5 4.0

i 1 46.336 -0.256 200 10.06 0 np4 11000 .5 3.25
i 1 +      -0.256 200 10.05 0 np4 12000 .5 3.25
i 1 +      0.256  200 10.10 0 0   13000 .5 3.25
i 1 +      1.024  200 10.08 0 0   14000 .5 4.0

i 1 49.152 0.512  200 9.08  0   0   10000 .5 3.5
i 1 +      1.024  200 10.01 pp5 0   11000 .7 4.0
i 1 +      -0.256 200 10.05 0   np4 12000 .5 3.25
i 1 +      0.256  200 10.06 0   0   13000 .5 3.25
i 1 +      0.512  200 10.08 0   0   14000 .5 3.5
i 1 +      -0.512 200 11.01 0   np4 15000 .5 3.5
i 1 +      0.512  200 11.00 pp5 0   16000 .3 3.5
i 1 +      1.024  200 11.05 0   0   17000 .2 4.0
i 1 +      1.024  200 11.04 0   0   18000 .2 4.0

i 1 57.856 -0.256 200 10.04 0 np4 10000 .5 3.25
i 1 +      0.256  200 10.05 0 0   11000 .5 3.25
i 1 +      0.768  200 10.07 0 0   12000 .5 3.75
i 1 +      -0.256 200 11.00 0 np4 14000 .5 3.25
i 1 +      -0.256 200 10.11 0 np4 13000 .5 3.25
i 1 +      0.256  200 10.09 0 0   12000 .5 3.25
i 1 +      1.536  200 10.07 0 0   11000 .5 4.25

i 1 71.168 -0.256 200 10.02 0   np4 6000  .5 3.25
i 1 +      0.256  200 10.03 0   0   8000  .5 3.25
i 1 +      -1.536 200 10.05 0   np4 12000 .6 4.25
i 1 +      0.512  200 10.10 pp5 0   15000 .7 3.5
// |||||=MEASURE 19
i 1 + -0.768 200 11.00 0   np4 18000 .8 3.75
i 1 + -0.128 200 10.10 0   np4 12000 .3 3.0
i 1 + -0.128 200 10.09 0   np4 12000 .3 3.0
i 1 + 0.256  200 10.10 0   0   12000 .5 3.25
i 1 + -0.256 200 10.05 0   np4 13000 .5 3.25
i 1 + -0.256 200 10.07 0   np4 14000 .5 3.25
i 1 + 0.256  200 10.09 0   0   15000 .5 3.25
i 1 + -0.256 200 10.10 0   np4 16000 .5 3.25
i 1 + -0.256 200 10.05 0   np4 17000 .5 3.25
i 1 + -0.256 200 10.10 0   np4 18000 .5 3.25
i 1 + 0.256  200 11.03 0   0   18000 .5 3.25
i 1 + 1.024  200 11.02 pp5 0   19000 .2 4.0

i 1 79.36 -0.256 200 10.01 0   np4 6000  .5 3.25
i 1 +     0.256  200 10.02 0   0   8000  .5 3.25
i 1 +     -1.536 200 10.04 0   np4 12000 .6 4.25
i 1 +     0.512  200 10.09 pp5 0   15000 .7 3.5
i 1 +     -0.768 200 10.11 0   np4 18000 .8 3.75
i 1 +     -0.128 200 10.09 0   np4 12000 .3 3.0
i 1 +     -0.128 200 10.08 0   np4 12000 .3 3.0
i 1 +     0.256  200 10.09 0   0   12000 .5 3.25
i 1 +     -0.256 200 10.04 0   np4 13000 .5 3.25
i 1 +     -0.256 200 10.06 0   np4 14000 .5 3.25
i 1 +     0.256  200 10.08 0   0   15000 .5 3.25
i 1 +     -0.256 200 10.09 0   np4 16000 .5 3.25
i 1 +     -0.256 200 10.04 0   np4 17000 .5 3.25
i 1 +     -0.256 200 10.09 0   np4 18000 .5 3.25
i 1 +     0.256  200 11.02 0   0   18000 .5 3.25
i 1 +     1.024  200 11.01 0   0   19000 .2 4.0

i 1 99.84 -0.256 200 9.11  0 np4 14000 .5 3.25
i 1 +     0.256  200 10.00 0 0   12000 .5 3.25
i 1 +     1.024  200 10.02 0 0   10000 .5 4.0

i 1 102.912 -0.256 200 9.10  0   np4 6000  .5 3.25
i 1 +       0.256  200 9.11  0   0   8000  .5 3.25
i 1 +       -1.536 200 10.01 0   np4 12000 .6 4.25
i 1 +       0.512  200 10.06 pp5 0   15000 .7 3.5
i 1 +       -0.768 200 10.08 0   np4 18000 .8 3.75
i 1 +       -0.128 200 10.06 0   np4 12000 .3 3.0
i 1 +       -0.128 200 10.05 0   np4 12000 .3 3.0
// |||||=MEASURE 27
i 1 + 0.256  200 10.06 0   0   12000 .5 3.25
i 1 + -0.256 200 10.01 0   np4 13000 .5 3.25
i 1 + -0.256 200 10.03 0   np4 14000 .5 3.25
i 1 + 0.256  200 10.05 0   0   15000 .5 3.25
i 1 + -0.256 200 10.06 0   np4 16000 .5 3.25
i 1 + -0.256 200 10.01 0   np4 17000 .5 3.25
i 1 + -0.256 200 10.06 0   np4 18000 .5 3.25
i 1 + 0.256  200 10.11 0   0   18000 .5 3.25
i 1 + -2.048 200 10.10 0   np4 19000 .8 5.0
i 1 + 3.072  200 10.09 pp5 0   15000 .1 5.25
i 1 + -1.024 200 10.10 0   np4 19000 .8 4.0
i 1 + 3.072  200 10.09 pp5 0   15000 .1 5.25
i 1 + -1.024 200 10.09 0   np4 19000 .8 4.0
i 1 + 3.072  200 10.08 pp5 0   15000 .1 5.25

i 1 123.648 -0.256 200 10.09 0   np4 12000 .7  3.25
i 1 +       0.512  200 10.08 pp5 0   10000 .15 3.5

i 1 124.672 -0.256 200 10.03 0   np4 12000 .7  3.25
i 1 +       1.024  200 10.04 pp5 0   10000 .15 4.0

i 1 127.744 -0.256 200 10.08 0   np4 12000 .7  3.25
i 1 +       0.512  200 10.07 pp5 0   10000 .15 3.5

i 1 128.768 -0.256 200 10.02 0   np4 12000 .7 3.25
i 1 +       1.024  200 10.03 pp5 0   10000 15 4.0

// |||||=MEASURE 33
i 1 131.072 1.024 200 9.10 11.10 0 15000 .5 4.0

i 1 132.352 -0.256 200 10.08 0 np4 11000 .5 3.25
i 1 +       -0.256 200 10.07 0 np4 12000 .5 3.25
i 1 +       0.256  200 11.00 0 0   13000 .5 3.25
i 1 +       1.024  200 10.10 0 0   14000 .5 4.0

i 1 135.936 -0.256 200 10.07 0   np4 12000 .7  3.25
i 1 +       0.512  200 10.06 pp5 0   10000 .15 3.5

i 1 136.96 -0.256 200 10.01 0   np4 12000 .7  3.25
i 1 +      1.024  200 10.02 pp5 0   10000 .15 4.0

i 1 139.264 1.024 200 9.09 11.09 0 15000 .5 4.0

i 1 140.544 -0.256 200 10.07 0 np4 11000 .5 3.25
i 1 +       -0.256 200 10.06 0 np4 12000 .5 3.25
i 1 +       0.256  200 10.11 0 0   13000 .5 3.25
i 1 +       1.024  200 10.09 0 0   14000 .5 4.00

i 1 143.36 1.024 200 9.08 11.08 0 15000 .5 4.0

i 1 144.64 -0.256 200 10.06 0 np4 11000 .5 3.25
i 1 +      -0.256 200 10.05 0 np4 12000 .5 3.25
i 1 +      0.256  200 10.10 0 0   13000 .5 3.25
i 1 +      1.024  200 10.08 0 0   14000 .5 4.0

// |||||=MEASURE 37
i 1 147.456 0.512  200 9.08  0   0   10000 .5 3.5
i 1 +       1.024  200 10.01 pp5 0   11000 .7 4.0
i 1 +       -0.256 200 10.05 0   np4 12000 .5 3.25
i 1 +       0.256  200 10.06 0   0   13000 .5 3.25
i 1 +       0.512  200 10.08 0   0   14000 .5 3.5
i 1 +       -0.512 200 11.01 0   np4 15000 .5 3.5
i 1 +       0.512  200 11.00 pp5 0   16000 .3 3.5
i 1 +       1.024  200 11.05 0   0   17000 .2 4.0
i 1 +       1.024  200 11.04 0   0   18000 .2 4.0

i 1 156.16 -0.256 200 10.04 0 np4 10000 .5 3.25
i 1 +      0.256  200 10.05 0 0   11000 .5 3.25
i 1 +      0.768  200 10.07 0 0   12000 .5 3.75
i 1 +      -0.256 200 11.00 0 np4 14000 .5 3.25
i 1 +      -0.256 200 10.11 0 np4 13000 .5 3.25
i 1 +      0.256  200 10.09 0 0   12000 .5 3.25
i 1 +      1.536  200 10.07 0 0   11000 .5 4.25

i 1 171.52 -0.256 200 10.02 0 np4 17000 .3 3.25
i 1 +      0.256  200 10.03 0 0   16000 .3 3.25
// |||||=MEASURE 43
i 1 + 0.512  200 10.05 0 0   15000 .5 3.5
i 1 + -0.256 200 10.02 0 np4 14000 .3 3.25
i 1 + 0.256  200 10.03 0 0   13000 .3 3.25
i 1 + 0.512  200 10.05 0 0   12000 .5 3.5
i 1 + -0.256 200 10.02 0 np4 11000 .3 3.25
i 1 + 0.256  200 10.03 0 0   10000 .3 3.25
i 1 + 1.024  200 10.05 0 0   9000  .5 4.0

i 1 177.664 -0.256 200 10.01 0   np4 6000  .5 3.25
i 1 +       0.256  200 10.02 0   0   8000  .5 3.25
i 1 +       -1.536 200 10.04 0   np4 12000 .6 4.25
i 1 +       0.512  200 10.09 pp5 0   15000 .7 3.5
// |||||=MEASURE 45
i 1 + -0.768 200 10.11 0 np4 18000 .8 3.75
i 1 + -0.128 200 10.09 0 np4 12000 .3 3.0
i 1 + -0.128 200 10.08 0 np4 12000 .3 3.0
i 1 + 0.256  200 10.09 0 0   12000 .5 3.25
i 1 + -0.256 200 10.04 0 np4 13000 .5 3.25
i 1 + -0.256 200 10.06 0 np4 14000 .5 3.25
i 1 + 0.256  200 10.08 0 0   15000 .5 3.25
i 1 + -0.256 200 10.09 0 np4 16000 .5 3.25
i 1 + -0.256 200 10.04 0 np4 17000 .5 3.25
i 1 + -0.256 200 10.09 0 np4 18000 .5 3.25
i 1 + 0.256  200 11.02 0 0   18000 .5 3.25
i 1 + 1.024  200 11.01 0 0   19000 .2 4.0

i 1 184.832 -0.512 200 10.01 0   np4 6000  .7  3.5
i 1 +       0.512  200 10.00 pp5 0   7000  .15 3.5
i 1 +       -0.512 200 10.02 0   np4 8000  .7  3.5
i 1 +       0.512  200 10.01 pp5 0   9000  .15 3.5
i 1 +       -0.512 200 10.03 0   np4 10000 .7  3.5
i 1 +       0.512  200 10.02 pp5 0   11000 .15 3.5
i 1 +       -0.512 200 10.04 0   np4 12000 .7  3.5
i 1 +       0.512  200 10.03 pp5 0   13000 .15 3.5
i 1 +       -0.512 200 10.05 0   np4 14000 .7  3.5
i 1 +       0.512  200 10.04 pp5 0   15000 .15 3.5
i 1 +       -0.512 200 10.06 0   np4 15500 .7  3.5
i 1 +       0.512  200 10.05 pp5 0   16000 .15 3.5
i 1 +       -0.512 200 10.07 0   np4 16500 .7  3.5
i 1 +       0.512  200 10.06 pp5 0   17000 .15 3.5
i 1 +       -0.512 200 10.08 0   np4 17500 .7  3.5
i 1 +       0.512  200 10.07 pp5 0   18000 .15 3.5
i 1 +       -0.512 200 10.09 0   np4 18500 .7  3.5
i 1 +       0.512  200 10.08 pp5 0   18600 .15 3.5
i 1 +       -0.512 200 10.10 0   np4 18700 .7  3.5
i 1 +       0.512  200 10.09 pp5 0   18800 .15 3.5
i 1 +       -0.512 200 10.11 0   np4 18900 .7  3.5
i 1 +       0.512  200 10.10 pp5 0   19000 .15 3.5
i 1 +       -0.512 200 11.00 0   np4 19100 .7  3.5
i 1 +       3.072  200 10.11 pp5 0   19200 .15 5.25

// FLUTE 1
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Start  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time Speed (3.00-5.25)

i 2 3.072 -1.024 300 9.11 0   np4 19000 .8 4.0
i 2 +     3.072  300 9.10 pp5 0   15000 .1 5.25
i 2 +     -1.024 300 9.11 0   np4 19000 .8 4.0
i 2 +     3.072  300 9.10 pp5 0   15000 .1 5.25

i 2 12.8 -0.256 300 8.09 0   np4 6000  .5 3.25
i 2 +    0.256  300 8.10 0   0   8000  .5 3.25
i 2 +    -1.536 300 9.00 0   np4 12000 .6 4.25
i 2 +    0.512  300 9.05 pp5 0   15000 .7 3.5
i 2 +    -0.768 300 9.07 0   np4 18000 .8 3.75
i 2 +    -0.128 300 9.05 0   np4 12000 .3 3.0
i 2 +    -0.128 300 9.04 0   np4 12000 .3 3.0
// |||||=MEASURE 5
i 2 + 0.256  300 9.05  0   0   13000 .5 3.25
i 2 + -0.256 300 9.00  0   np4 14000 .5 3.25
i 2 + -0.256 300 9.02  0   np4 15000 .5 3.25
i 2 + 0.256  300 9.04  0   0   16000 .5 3.25
i 2 + -0.256 300 9.05  0   np4 17000 .5 3.25
i 2 + -0.256 300 9.00  0   np4 18000 .5 3.25
i 2 + -0.256 300 9.05  0   np4 18500 .5 3.25
i 2 + 0.256  300 9.10  0   0   18700 .5 3.25
i 2 + 0.512  300 9.09  0   0   18900 .5 3.5
i 2 + -0.512 300 10.02 0   np4 19100 .5 3.5
i 2 + 0.512  300 10.01 pp5 0   19100 .3 3.5
i 2 + 0.768  300 10.06 0   0   19100 .5 3.75
i 2 + 0.256  300 10.04 0   0   19000 .5 3.25
i 2 + 0.256  300 9.11  0   0   18800 .5 3.25
i 2 + -0.256 300 10.04 0   np4 18600 .5 3.25
i 2 + 0.256  300 10.03 pp5 0   18400 .3 3.25
i 2 + -0.256 300 10.08 0   np4 18200 .5 3.25
i 2 + 0.256  300 10.06 0   0   18000 .5 3.25
i 2 + 0.512  300 10.04 0   0   17000 .5 3.5
i 2 + 0.256  300 10.03 0   0   16000 .5 3.25
i 2 + 0.256  300 10.01 0   0   15500 .5 3.25
i 2 + 0.512  300 9.11  0   0   15400 .5 3.5
i 2 + 0.256  300 9.09  0   0   15300 .5 3.25
i 2 + 0.256  300 9.08  0   0   15200 .5 3.25
i 2 + 0.256  300 9.06  0   0   15100 .5 3.25
i 2 + 0.256  300 9.04  0   0   14900 .5 3.25
i 2 + -0.256 300 8.11  0   np4 14800 .5 3.25
i 2 + -0.256 300 9.01  0   np4 14700 .5 3.25
i 2 + 0.256  300 9.03  0   0   14600 .5 3.25
i 2 + 0.256  300 9.04  0   0   14500 .5 3.25
i 2 + -0.256 300 8.11  0   np4 14400 .5 3.25
i 2 + -0.256 300 9.04  0   np4 14300 .5 3.25
i 2 + 0.256  300 9.09  0   0   14200 .5 3.25
i 2 + 1.024  300 9.08  0   0   14100 .2 4.0

i 2 28.672 -0.256 300 9.07  0 np4 15000 .5 3.25
i 2 +      0.256  300 9.08  0 0   15000 .5 3.25
i 2 +      0.512  300 9.10  0 0   15000 .5 3.5
i 2 +      0.512  300 10.03 0 0   15000 .5 3.5
i 2 +      1.024  300 9.10  0 0   15000 .5 4.0
i 2 +      -0.256 300 9.07  0 np4 15000 .5 3.25
i 2 +      0.256  300 9.08  0 0   15000 .5 3.25
i 2 +      0.512  300 9.10  0 0   15000 .5 3.5
i 2 +      0.512  300 10.03 0 0   15000 .5 3.5

i 2 33.024 -0.256 300 10.03 0 np4 15000 .5 3.25
i 2 +      -0.256 300 10.02 0 np4 14000 .5 3.25
i 2 +      -0.256 300 10.00 0 np4 13000 .5 3.25
i 2 +      -0.256 300 9.10  0 np4 12000 .5 3.25
i 2 +      -0.256 300 9.08  0 np4 11000 .5 3.25
i 2 +      -0.256 300 9.07  0 np4 10000 .5 3.25
i 2 +      0.256  300 9.05  0 0   9000  .5 3.25
i 2 +      1.024  300 9.03  0 0   8000  .5 4.0

// |||||=MEASURE 10
i 2 36.864 -0.256 300 9.06  0 np4 15000 .5 3.25
i 2 +      0.256  300 9.07  0 0   15000 .5 3.25
i 2 +      0.512  300 9.09  0 0   15000 .5 3.5
i 2 +      0.512  300 10.02 0 0   15000 .5 3.5
i 2 +      1.024  300 9.09  0 0   15000 .5 4.0
i 2 +      -0.256 300 9.06  0 np4 15000 .5 3.25
i 2 +      0.256  300 9.07  0 0   15000 .5 3.25
i 2 +      0.512  300 9.09  0 0   15000 .5 3.5
i 2 +      0.512  300 10.02 0 0   15000 .5 3.5

i 2 41.216 -0.256 300 10.02 0 np4 15000 .5 3.25
i 2 +      -0.256 300 10.01 0 np4 14000 .5 3.25
i 2 +      -0.256 300 9.11  0 np4 13000 .5 3.25
i 2 +      -0.256 300 9.09  0 np4 12000 .5 3.25
i 2 +      -0.256 300 9.07  0 np4 11000 .5 3.25
i 2 +      -0.256 300 9.06  0 np4 10000 .5 3.25
i 2 +      0.256  300 9.04  0 0   9000  .5 3.25
i 2 +      1.024  300 9.02  0 0   8000  .5 4.0

i 2 45.312 -0.256 300 10.01 0 np4 15000 .5 3.25
i 2 +      -0.256 300 10.00 0 np4 14000 .5 3.25
i 2 +      -0.256 300 9.10  0 np4 13000 .5 3.25
i 2 +      -0.256 300 9.08  0 np4 12000 .5 3.25
i 2 +      -0.256 300 9.06  0 np4 11000 .5 3.25
i 2 +      -0.256 300 9.05  0 np4 10000 .5 3.25
i 2 +      0.256  300 9.03  0 0   9000  .5 3.25
i 2 +      1.024  300 9.01  0 0   8000  .5 4.0

i 2 49.152 -0.256 300 10.05 0 np4 15000 .5 3.25
i 2 +      0.256  300 10.06 0 0   15000 .5 3.25
i 2 +      0.512  300 10.08 0 0   15000 .5 3.5
i 2 +      0.512  300 10.05 0 0   15000 .5 3.5
i 2 +      1.024  300 10.01 0 0   15000 .3 4.0

i 2 53.248 0.512  300 9.04  8.04 0   17000 .5 3.5
i 2 +      -0.512 300 9.09  0    np4 11000 .7 3.5
i 2 +      0.512  300 9.07  pp5  0   12000 .2 3.5
i 2 +      -0.512 300 10.00 0    np4 13000 .7 3.5
i 2 +      0.512  300 9.11  pp5  0   14000 .2 3.5
i 2 +      -0.512 300 10.04 0    np4 15000 .7 3.5
i 2 +      1.024  300 10.02 pp5  0   16000 .2 4.0
// |||||=MEASURE 15
i 2 + -0.256 300 9.04  0 np4 10000 .5 3.25
i 2 + 0.256  300 9.05  0 0   11000 .5 3.25
i 2 + 0.768  300 9.07  0 0   12000 .5 3.75
i 2 + -0.256 300 10.00 0 np4 13000 .5 3.25
i 2 + -0.256 300 9.11  0 np4 12000 .5 3.25
i 2 + 0.256  300 9.09  0 0   11000 .5 3.25
i 2 + 1.024  300 9.07  0 0   10000 .5 4.0

i 2 61.952 -0.256 300 9.03  0   np4 6000  .5 3.25
i 2 +      0.256  300 9.04  0   0   8000  .5 3.25
i 2 +      -1.536 300 9.06  0   np4 12000 .6 4.25
i 2 +      0.512  300 9.11  pp5 0   15000 .7 3.5
i 2 +      -0.768 300 10.01 0   np4 18000 .8 3.75
i 2 +      -0.128 300 9.11  0   np4 12000 .3 3.0
i 2 +      -0.128 300 9.10  0   np4 12000 .3 3.0
i 2 +      0.256  300 9.11  0   0   12000 .5 3.25
i 2 +      -0.256 300 9.06  0   np4 13000 .5 3.25
i 2 +      -0.256 300 9.08  0   np4 14000 .5 3.25
i 2 +      0.256  300 9.10  0   0   15000 .5 3.25
i 2 +      -0.256 300 9.11  0   np4 16000 .5 3.25
i 2 +      -0.256 300 9.06  0   np4 17000 .5 3.25
i 2 +      -0.256 300 9.11  0   np4 18000 .5 3.25
i 2 +      0.256  300 10.04 0   0   18000 .5 3.25
i 2 +      1.024  300 10.03 0   0   19000 .2 4.0

i 2 76.8 -1.024 300 9.02 0 np4 19000 .8 4.0
// |||||=MEASURE 20
i 2 + 3.072  300 9.01 pp5 0   15000 .1 5.25
i 2 + -1.024 300 9.02 0   np4 19000 .8 4.0
i 2 + 3.072  300 9.01 pp5 0   15000 .1 5.25

i 2 86.528 -0.512 300 9.01  0   np4 8000  .7 3.5
i 2 +      0.512  300 9.00  pp5 0   6000  .2 3.5
i 2 +      -0.512 300 9.02  0   np4 9000  .7 3.5
i 2 +      0.512  300 9.01  pp5 0   7000  .2 3.5
i 2 +      -0.512 300 9.03  0   np4 10000 .7 3.5
i 2 +      0.512  300 9.02  pp5 0   8000  .2 3.5
i 2 +      -0.512 300 9.04  0   np4 11000 .7 3.5
i 2 +      0.512  300 9.03  pp5 0   9000  .2 3.5
i 2 +      -0.512 300 9.05  0   np4 12000 .7 3.5
i 2 +      0.512  300 9.04  pp5 0   10000 .2 3.5
i 2 +      -0.512 300 9.06  0   np4 13000 .7 3.5
i 2 +      0.512  300 9.05  pp5 0   11000 .2 3.5
i 2 +      -0.512 300 9.07  0   np4 14000 .7 3.5
i 2 +      0.512  300 9.06  pp5 0   12000 .2 3.5
i 2 +      -0.512 300 9.08  0   np4 15000 .7 3.5
i 2 +      0.512  300 9.07  pp5 0   13000 .2 3.5
i 2 +      -0.512 300 9.09  0   np4 16000 .7 3.5
i 2 +      0.512  300 9.08  pp5 0   14000 .2 3.5
i 2 +      -0.512 300 9.10  0   np4 16500 .7 3.5
i 2 +      0.512  300 9.09  pp5 0   15100 .2 3.5
i 2 +      -0.512 300 9.11  0   np4 17500 .7 3.5
i 2 +      0.512  300 9.10  pp5 0   16500 .2 3.5
i 2 +      -0.512 300 10.00 0   np4 18000 .7 3.5
// |||||=MEASURE 25
i 2 + 3.072 300 9.11 pp5 0 17000 .2 5.25

i 2 111.104 -0.256 300 8.09  0   np4 6000  .5 3.25
i 2 +       0.256  300 8.10  0   0   8000  .5 3.25
i 2 +       -1.536 300 9.00  0   np4 12000 .6 4.25
i 2 +       0.512  300 9.05  pp5 0   15000 .7 3.5
i 2 +       -0.768 300 9.07  0   np4 18000 .8 3.75
i 2 +       -0.128 300 9.05  0   np4 12000 .3 3.0
i 2 +       -0.128 300 9.04  0   np4 12000 .5 3.0
i 2 +       0.256  300 9.05  0   0   12000 .5 3.25
i 2 +       -0.256 300 9.00  0   np4 13000 .5 3.25
i 2 +       -0.256 300 9.02  0   np4 14000 .5 3.25
i 2 +       0.256  300 9.04  0   0   15000 .5 3.25
i 2 +       -0.256 300 9.05  0   np4 16000 .5 3.25
i 2 +       -0.256 300 9.00  0   np4 17000 .5 3.25
i 2 +       -0.256 300 9.05  0   np4 18000 .5 3.25
i 2 +       0.256  300 9.10  0   0   18500 .5 3.25
i 2 +       0.512  300 9.09  0   0   18900 .5 3.5
i 2 +       -0.512 300 10.02 0   np4 19100 .5 3.5
i 2 +       0.512  300 10.01 pp5 0   19100 .3 3.5
i 2 +       0.768  300 10.06 0   0   19100 .5 3.75
i 2 +       0.256  300 10.04 0   0   19000 .5 3.25
i 2 +       0.256  300 9.11  0   0   18800 .5 3.25
i 2 +       -0.256 300 10.04 0   np4 18600 .5 3.25
i 2 +       0.256  300 10.03 pp5 0   18400 .3 3.25
i 2 +       -0.256 300 10.08 0   np4 18200 .5 3.25
i 2 +       0.256  300 10.06 0   0   18000 .5 3.25
i 2 +       0.512  300 10.04 0   0   17000 .5 3.5
i 2 +       0.256  300 10.03 0   0   16000 .5 3.25
i 2 +       0.256  300 10.01 0   0   15500 .5 3.25
i 2 +       0.512  300 9.11  0   0   15400 .5 3.5
i 2 +       0.256  300 9.09  0   0   15300 .5 3.25
i 2 +       0.256  300 9.08  0   0   15200 .5 3.25
i 2 +       0.256  300 9.06  0   0   15100 .5 3.25
// |||||=MEASURE 31
i 2 + 0.256  300 9.04 0 0   14900 .5 3.25
i 2 + -0.256 300 8.11 0 np4 14800 .5 3.25
i 2 + -0.256 300 9.01 0 np4 14700 .5 3.25
i 2 + 0.256  300 9.03 0 0   14600 .5 3.25
i 2 + 0.256  300 9.04 0 0   14500 .5 3.25
i 2 + -0.256 300 8.11 0 np4 14400 .5 3.25
i 2 + -0.256 300 9.04 0 np4 14300 .5 3.25
i 2 + 0.256  300 9.09 0 0   14200 .5 3.25
i 2 + 1.024  300 9.08 0 0   14100 .2 4.0

i 2 126.976 -0.256 300 9.07  0 np4 15000 .5 3.25
i 2 +       0.256  300 9.08  0 0   15000 .5 3.25
i 2 +       0.512  300 9.10  0 0   15000 .5 3.5
i 2 +       0.512  300 10.03 0 0   15000 .5 3.5
i 2 +       1.024  300 9.10  0 0   15000 .5 4.0
i 2 +       -0.256 300 9.07  0 np4 15000 .5 3.25
i 2 +       0.256  300 9.08  0 0   15000 .5 3.25
i 2 +       0.512  300 9.10  0 0   15000 .5 3.5
i 2 +       0.512  300 10.03 0 0   15000 .5 3.5

i 2 131.328 -0.256 300 10.03 0 np4 15000 .5 3.25
i 2 +       -0.256 300 10.02 0 np4 14000 .5 3.25
i 2 +       -0.256 300 10.00 0 np4 13000 .5 3.25
i 2 +       -0.256 300 9.10  0 np4 12000 .5 3.25
i 2 +       -0.256 300 9.08  0 np4 11000 .5 3.25
i 2 +       -0.256 300 9.07  0 np4 10000 .5 3.25
i 2 +       0.256  300 9.05  0 0   9000  .5 3.25
i 2 +       1.024  300 9.03  0 0   8000  .5 4.0

// |||||=MEASURE 34
i 2 135.168 -0.256 300 9.06  0 np4 15000 .5 3.25
i 2 +       0.256  300 9.07  0 0   15000 .5 3.25
i 2 +       0.512  300 9.09  0 0   15000 .5 3.5
i 2 +       0.512  300 10.02 0 0   15000 .5 3.5
i 2 +       1.024  300 9.09  0 0   15000 .5 4.0
i 2 +       -0.256 300 9.06  0 np4 15000 .5 3.25
i 2 +       0.256  300 9.07  0 0   15000 .5 3.25
i 2 +       0.512  300 9.09  0 0   15000 .5 3.5
i 2 +       0.512  300 10.02 0 0   15000 .5 3.5

i 2 139.52 -0.256 300 10.02 0 np4 15000 .5 3.25
i 2 +      -0.256 300 10.01 0 np4 14000 .5 3.25
i 2 +      -0.256 300 9.11  0 np4 13000 .5 3.25
i 2 +      -0.256 300 9.09  0 np4 12000 .5 3.25
i 2 +      -0.256 300 9.07  0 np4 11000 .5 3.25
i 2 +      -0.256 300 9.06  0 np4 10000 .5 3.25
i 2 +      0.256  300 9.04  0 0   9000  .5 3.25
i 2 +      1.024  300 9.02  0 0   8000  .5 4.0

i 2 143.616 -0.256 300 10.01 0 np4 15000 .5 3.25
i 2 +       -0.256 300 10.00 0 np4 14000 .5 3.25
i 2 +       -0.256 300 9.10  0 np4 13000 .5 3.25
i 2 +       -0.256 300 9.08  0 np4 12000 .5 3.25
i 2 +       -0.256 300 9.06  0 np4 11000 .5 3.25
i 2 +       -0.256 300 9.05  0 np4 10000 .5 3.25
i 2 +       0.256  300 9.03  0 0   9000  .5 3.25
i 2 +       1.024  300 9.01  0 0   8000  .5 4.0

i 2 147.456 -0.256 300 10.05 0 np4 15000 .5 3.25
i 2 +       0.256  300 10.06 0 0   15000 .5 3.25
i 2 +       0.512  300 10.08 0 0   15000 .5 3.5
i 2 +       0.512  300 10.05 0 0   15000 .5 3.5
i 2 +       1.024  300 10.01 0 0   15000 .3 4.0

i 2 151.552 0.512  300 9.04  8.04 0   17000 .5 3.5
i 2 +       -0.512 300 9.09  0    np4 11000 .7 3.5
i 2 +       0.512  300 9.07  pp5  0   12000 .2 3.5
i 2 +       -0.512 300 10.00 0    np4 13000 .7 3.5
i 2 +       0.512  300 9.11  pp5  0   14000 .2 3.5
i 2 +       -0.512 300 10.04 0    np4 15000 .7 3.5
i 2 +       1.024  300 10.02 pp5  0   16000 .2 4.0
// |||||=MEASURE 39
i 2 + -0.256 300 9.04  0 np4 10000 .5 3.25
i 2 + 0.256  300 9.05  0 0   11000 .5 3.25
i 2 + 0.768  300 9.07  0 0   12000 .5 3.75
i 2 + -0.256 300 10.00 0 np4 13000 .5 3.25
i 2 + -0.256 300 9.11  0 np4 12000 .5 3.25
i 2 + 0.256  300 9.09  0 0   11000 .5 3.25
i 2 + 1.024  300 9.07  0 0   10000 .5 4.0

i 2 160.256 -0.256 300 9.03  0   np4 6000  .5 3.25
i 2 +       0.256  300 9.04  0   0   8000  .5 3.25
i 2 +       -1.536 300 9.06  0   np4 12000 .6 4.25
i 2 +       0.512  300 9.11  pp5 0   15000 .7 3.5
i 2 +       -0.768 300 10.01 0   np4 18000 .8 3.75
i 2 +       -0.128 300 9.11  0   np4 12000 .3 3.0
i 2 +       -0.128 300 9.10  0   np4 12000 .3 3.0
i 2 +       0.256  300 9.11  0   0   12000 .5 3.25
i 2 +       -0.256 300 9.06  0   np4 13000 .5 3.25
i 2 +       -0.256 300 9.08  0   np4 14000 .5 3.25
i 2 +       0.256  300 9.10  0   0   15000 .5 3.25
i 2 +       -0.256 300 9.11  0   np4 16000 .5 3.25
i 2 +       -0.256 300 9.06  0   np4 17000 .5 3.25
i 2 +       -0.256 300 9.11  0   np4 18000 .5 3.25
i 2 +       0.256  300 10.04 0   0   18000 .5 3.25
i 2 +       1.024  300 10.03 0   0   19000 .2 4.0

i 2 169.472 -0.256 300 9.02 0   np4 6000  .5 3.25
i 2 +       0.256  300 9.03 0   0   8000  .5 3.25
i 2 +       -1.536 300 9.05 0   np4 12000 .6 4.25
i 2 +       0.512  300 9.10 pp5 0   15000 .7 3.5
// |||||=MEASURE 43
i 2 + -0.768 300 10.00 0 np4 18000 .8 3.75
i 2 + -0.128 300 9.10  0 np4 12000 .3 3.0
i 2 + -0.128 300 9.09  0 np4 12000 .3 3.0
i 2 + 0.256  300 9.10  0 0   12000 .5 3.25
i 2 + -0.256 300 9.05  0 np4 13000 .5 3.25
i 2 + -0.256 300 9.07  0 np4 14000 .5 3.25
i 2 + 0.256  300 9.09  0 0   15000 .5 3.25
i 2 + -0.256 300 9.10  0 np4 16000 .5 3.25
i 2 + -0.256 300 9.05  0 np4 17000 .5 3.25
i 2 + -0.256 300 9.10  0 np4 18000 .5 3.25
i 2 + 0.256  300 10.03 0 0   18000 .5 3.25
i 2 + 1.024  300 10.02 0 0   19000 .2 4.0

i 2 176.64 -0.256 300 9.01 0 np4 17000 .5 3.25
i 2 +      0.256  300 9.02 0 0   16000 .5 3.25
i 2 +      0.512  300 9.04 0 0   15000 .5 3.5
i 2 +      -0.256 300 9.01 0 np4 14000 .5 3.25
i 2 +      0.256  300 9.02 0 0   13000 .5 3.25
i 2 +      0.512  300 9.04 0 0   12000 .5 3.5
i 2 +      -0.256 300 9.01 0 np4 11000 .5 3.25
i 2 +      0.256  300 9.02 0 0   10000 .5 3.25
i 2 +      1.024  300 9.04 0 0   9000  .2 4.0

i 2 184.32 -1.024 300 9.08  7.08 np4 15000 .5 4.0
i 2 +      -1.024 300 9.09  pp5  np4 10000 .5 4.0
i 2 +      -1.024 300 9.10  pp5  np4 11000 .5 4.0
i 2 +      -1.024 300 9.11  pp5  np4 12000 .5 4.0
i 2 +      -1.024 300 10.00 pp5  np4 13000 .5 4.0
i 2 +      -1.024 300 10.01 pp5  np4 14000 .5 4.0
i 2 +      -1.024 300 10.02 pp5  np4 15000 .5 4.0
i 2 +      1.024  300 10.03 0    0   16000 .5 4.0
i 2 +      -1.024 300 10.04 pp5  np4 17000 .3 4.0
i 2 +      -1.024 300 10.05 pp5  np4 18000 .5 4.0
i 2 +      1.024  300 10.06 pp5  0   19000 .5 4.0
i 2 +      4.096  300 10.07 0    0   19000 .2 5.25

// FLUTE 2
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Start  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time Speed (3.00-5.25)

i 3 3.072 4.096  300 9.06 0   0   15000 .5 5.25
i 3 +     -1.024 300 9.05 0   np4 19000 .8 4.0
i 3 +     3.072  300 9.06 pp5 0   15000 .1 5.25
i 3 +     4.096  300 9.05 0   0   15000 .5 5.25
i 3 +     -1.024 300 9.04 0   np4 19000 .8 4.0
i 3 +     3.072  300 9.05 pp5 0   15000 .1 5.25
i 3 +     4.096  300 9.04 0   0   15000 .5 5.25
i 3 +     -1.024 300 9.03 0   np4 19000 .8 4.0
i 3 +     3.072  300 9.04 pp5 0   15000 .1 5.25

i 3 28.672 -0.256 300 9.03  0   np4 15000 .5 3.25
i 3 +      0.256  300 9.05  0   0   15000 .5 3.25
i 3 +      0.512  300 9.07  0   0   15000 .5 3.5
i 3 +      0.512  300 9.10  0   0   15000 .5 3.5
i 3 +      1.024  300 9.07  0   0   15000 .5 4.0
i 3 +      -0.256 300 9.03  0   np4 15000 .5 3.25
i 3 +      0.512  300 9.05  0   0   15000 .5 3.5
i 3 +      -0.256 300 9.08  0   np4 15000 .5 3.25
i 3 +      -0.256 300 9.07  0   np4 15000 .5 3.25
i 3 +      0.256  300 9.05  0   0   15000 .5 3.25
i 3 +      0.512  300 9.03  0   0   15000 .5 3.5
i 3 +      -0.512 300 9.08  0   np4 16000 .7 3.5
i 3 +      0.512  300 9.07  pp5 0   13000 .2 3.5
i 3 +      -0.512 300 10.00 0   np4 16000 .7 3.5
i 3 +      0.512  300 9.10  pp5 0   13000 .2 3.5
i 3 +      -0.512 300 10.03 0   np4 16000 .7 3.5
i 3 +      1.024  300 10.02 pp5 0   15000 .2 4.0
// |||||=MEASURE 10
i 3 + -0.256 300 9.02  0   np4 15000 .5 3.25
i 3 + 0.256  300 9.04  0   0   15000 .5 3.25
i 3 + 0.512  300 9.06  0   0   15000 .5 3.5
i 3 + 0.512  300 9.09  0   0   15000 .5 3.5
i 3 + 1.024  300 9.06  0   0   15000 .5 4.0
i 3 + -0.256 300 9.02  0   np4 15000 .5 3.25
i 3 + 0.512  300 9.04  0   0   15000 .5 3.5
i 3 + -0.256 300 9.07  0   np4 15000 .5 3.25
i 3 + -0.256 300 9.06  0   np4 15000 .5 3.25
i 3 + 0.256  300 9.04  0   0   15000 .5 3.25
i 3 + 0.512  300 9.02  0   0   15000 .5 3.5
i 3 + -0.512 300 9.07  0   np4 16000 .7 3.5
i 3 + 0.512  300 9.06  pp5 0   13000 .2 3.5
i 3 + -0.512 300 9.11  0   np4 16000 .7 3.5
i 3 + 0.512  300 9.09  pp5 0   13000 .2 3.5
i 3 + -0.512 300 10.02 0   np4 16000 .7 3.5
i 3 + 1.024  300 10.01 pp5 0   13000 .2 4.0
i 3 + 0.512  300 9.01  0   0   15000 .5 3.5
i 3 + -0.512 300 9.06  0   np4 16000 .7 3.5
i 3 + 0.512  300 9.05  pp5 0   13000 .2 3.5
i 3 + -0.512 300 9.10  0   np4 16000 .7 3.5
i 3 + 0.512  300 9.08  pp5 0   13000 .2 3.5
i 3 + -0.512 300 10.01 0   np4 16000 .7 3.5
i 3 + 1.024  300 10.00 pp5 0   13000 .2 4.0
i 3 + -0.256 300 10.01 0   np4 15000 .5 3.25
i 3 + 0.256  300 10.03 0   0   15000 .5 3.25
i 3 + 0.512  300 10.05 0   0   15000 .5 3.5
i 3 + 0.512  300 10.01 0   0   15000 .5 3.5
i 3 + 1.024  300 9.08  0   0   15000 .3 4.0

i 3 52.224 -1.024 300 9.05 0   np4 16000 .8 4.0
i 3 +      3.072  300 9.04 pp5 0   13000 .1 5.25
i 3 +      -1.024 300 9.05 0   np4 16000 .8 4.0
// |||||=MEASURE 15
i 3 + 3.072  300 9.04 pp5 0   13000 .1 5.25
i 3 + -1.024 300 9.04 0   np4 16000 .8 4.0
i 3 + 3.072  300 9.03 pp5 0   13000 .1 5.25
i 3 + -1.024 300 9.04 0   np4 16000 .8 4.0
i 3 + 3.072  300 9.03 pp5 0   13000 .1 5.25
i 3 + -1.024 300 9.03 0   np4 16000 .8 4.0
i 3 + 3.072  300 9.02 pp5 0   13000 .1 5.25
i 3 + -1.024 300 9.03 0   np4 16000 .8 4.0
i 3 + 3.072  300 9.02 pp5 0   13000 .1 5.25
i 3 + 4.096  300 8.09 0   0   11000 .5 4.5
i 3 + -1.024 300 8.08 0   np4 16000 .8 4.0
i 3 + 3.072  300 8.09 pp5 0   13000 .1 5.25

// |||||=MEASURE 22
i 3 86.016 -1.024 300 9.08  10.08 np4 16000 .75 4.0
i 3 +      1.024  300 9.03  pp5   0   13000 .25 4.0
i 3 +      -1.024 300 9.09  10.09 np4 16000 .75 4.0
i 3 +      1.024  300 9.05  pp5   0   13000 .25 4.0
i 3 +      -1.024 300 9.11  10.11 np4 16000 .75 4.0
i 3 +      1.024  300 9.07  pp5   0   13000 .25 4.0
i 3 +      -1.024 300 10.01 11.01 np4 16000 .75 4.0
i 3 +      1.024  300 9.09  pp5   0   13000 .25 4.0
i 3 +      -1.024 300 10.02 11.02 np4 16000 .75 4.0
i 3 +      1.024  300 9.11  pp5   0   13000 .25 4.0
i 3 +      1.024  300 10.05 0     0   15000 .5  4.0
i 3 +      -1.024 300 10.06 11.06 np4 13000 .7  4.0
i 3 +      3.072  300 10.07 pp5   0   15000 .2  5.25

i 3 103.936 -0.256 300 8.10 0   np4 6000  .5 3.25
i 3 +       0.256  300 8.11 0   0   8000  .5 3.25
i 3 +       -1.536 300 9.01 0   np4 12000 .6 4.25
i 3 +       0.512  300 9.06 pp5 0   15000 .7 3.5
i 3 +       -0.768 300 9.08 0   np4 18000 .8 3.75
i 3 +       -0.128 300 9.06 0   np4 12000 .3 3.0
i 3 +       -0.128 300 9.05 0   np4 12000 .3 3.0
i 3 +       0.256  300 9.06 0   0   12000 .5 3.25
i 3 +       -0.256 300 9.01 0   np4 13000 .5 3.25
i 3 +       -0.256 300 9.03 0   np4 14000 .5 3.25
i 3 +       0.256  300 9.05 0   0   15000 .5 3.25
i 3 +       1.024  300 9.06 0   0   15000 .2 4.0

i 3 112.128 -0.256 300 8.09 0   np4 6000  .5 3.25
i 3 +       0.256  300 8.10 0   0   8000  .5 3.25
i 3 +       -1.536 300 9.00 0   np4 12000 .6 4.25
i 3 +       0.512  300 9.05 pp5 0   15000 .7 3.5
// |||||=MEASURE 29
i 3 + -0.768 300 9.07 0 np4 18000 .8 3.75
i 3 + -0.128 300 9.05 0 np4 12000 .3 3.0
i 3 + -0.128 300 9.04 0 np4 12000 .3 3.0
i 3 + 0.256  300 9.05 0 0   12000 .5 3.25
i 3 + -0.256 300 9.00 0 np4 13000 .5 3.25
i 3 + -0.256 300 9.02 0 np4 14000 .5 3.25
i 3 + 0.256  300 9.04 0 0   15000 .5 3.25
i 3 + -0.256 300 9.05 0 np4 16000 .5 3.25
i 3 + -0.256 300 9.00 0 np4 17000 .5 3.25
i 3 + -0.256 300 9.05 0 np4 18000 .3 3.25
i 3 + 0.256  300 9.10 0 0   18000 .5 3.25
i 3 + 0.512  300 9.09 0 0   19000 .2 3.5

i 3 138.24 -1.024 300 9.01 0   np4 16000 .7 4.0
i 3 +      3.072  300 9.02 pp5 0   13000 .2 5.25
i 3 +      4.096  300 9.01 0   0   15000 .5 5.25
i 3 +      -1.024 300 9.00 0   np4 16000 .7 4.0
// |||||=MEASURE 37
i 3 + 3.072  300 9.01 pp5 0   13000 .2 5.25
i 3 + -1.024 300 8.05 0   np4 8000  .7 4.0
i 3 + 3.072  300 8.04 pp5 0   5000  .2 5.25
i 3 + -1.024 300 8.05 0   np4 8000  .7 4.0
i 3 + 3.072  300 8.04 pp5 0   5000  .2 5.25
i 3 + -1.024 300 8.04 0   np4 8000  .7 4.0
i 3 + 3.072  300 8.03 pp5 0   5000  .2 5.25
i 3 + -1.024 300 8.04 0   np4 8000  .7 4.0
i 3 + 3.072  300 8.03 pp5 0   5000  .2 5.25
i 3 + -1.024 300 8.03 0   np4 8000  .7 4.0
i 3 + 3.072  300 8.02 pp5 0   5000  .2 5.25
i 3 + -1.024 300 8.03 0   np4 8000  .7 4.0
i 3 + 3.072  300 8.02 pp5 0   5000  .2 5.25

i 3 178.688 -0.256 300 9.01  0 np4 6000  .5 3.25
i 3 +       0.256  300 9.02  0 0   8000  .5 3.25
i 3 +       -1.536 300 9.04  0 np4 12000 .6 4.25
i 3 +       0.512  300 9.09  0 0   15000 .7 3.5
i 3 +       -0.768 300 9.11  0 np4 12000 .8 3.75
i 3 +       -0.128 300 9.09  0 np4 12000 .3 3.0
i 3 +       -0.128 300 9.08  0 np4 12000 .3 3.0
i 3 +       0.256  300 9.09  0 0   13000 .5 3.25
i 3 +       -0.256 300 9.04  0 np4 14000 .5 3.25
i 3 +       -0.256 300 9.06  0 np4 15000 .5 3.25
i 3 +       0.256  300 9.08  0 0   16000 .5 3.25
i 3 +       -0.256 300 9.08  0 np4 17000 .5 3.25
i 3 +       -0.256 300 9.03  0 np4 18000 .5 3.25
i 3 +       -0.256 300 9.08  0 np4 18000 .5 3.25
i 3 +       0.256  300 10.01 0 0   19000 .2 3.25
// |||||=MEASURE 46
i 3 + 1.024 300 10.00 0 0 15000 .5 4.0

i 3 187.392 -1.024 300 8.01 10.01 np4 6500 .7 4.0
i 3 +       3.072  300 8.00 pp5   0   3000 .2 5.25
i 3 +       -1.024 300 8.00 9.00  np4 5500 .7 4.0
i 3 +       3.072  300 7.11 pp5   0   2500 .2 5.25
i 3 +       -1.024 300 8.00 0     np4 3000 .7 4.0
i 3 +       3.072  300 7.11 pp5   0   1750 .2 5.25

// ALTO FLUTE
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Sta  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time Speed (2.0-4.0)

i 4 2.048 5.12 150 8.06 0 0 8000 .5 4.0

i 4 8.192 -1.024 150 9.01 10.01 np4 9000 .6 3.0
i 4 +     2.048  150 9.06 pp5   0   6000 .3 3.5
i 4 +     2.048  150 9.05 0     0   8000 .5 3.5
i 4 +     2.048  150 9.05 0     0   8000 .5 3.5

i 4 17.408 2.048 150 9.05 0 0 8000 .5 3.5

i 4 21.504 2.048  150 9.04 0 0   8000 .5 3.5
i 4 +      -1.024 150 9.09 0 np4 9000 .6 3.0
// |||||=MEASURE 7
i 4 + 3.072  150 9.08 pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.08 0   np4 9000 .6 3.0
i 4 + 3.072  150 9.07 pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.08 0   np4 9000 .6 3.0
i 4 + 3.072  150 9.07 pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.07 0   np4 9000 .6 3.0
i 4 + 3.072  150 9.06 pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.07 0   np4 9000 .6 3.0
i 4 + 3.072  150 9.06 pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.06 0   np4 9000 .6 3.0
i 4 + 3.072  150 9.05 pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.06 0   np4 9000 .6 3.0
i 4 + 3.072  150 9.05 pp5 0   6000 .3 4.0
i 4 + 4.096  150 9.00 0   0   8000 .5 4.0
i 4 + -1.024 150 8.11 0   np4 9000 .6 3.0
// |||||=MEASURE 15
i 4 + 3.072  150 9.00 pp5 0   6000 .3 4.0
i 4 + 4.096  150 8.11 0   0   8000 .5 4.0
i 4 + -1.024 150 8.10 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.11 pp5 0   6000 .3 4.0
i 4 + 4.096  150 8.10 0   0   8000 .5 4.0
i 4 + -1.024 150 8.09 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.10 pp5 0   6000 .3 4.0

i 4 78.336 -0.256 150 9.01 0   np4 3000 .5 2.0
i 4 +      0.256  150 9.02 0   0   4000 .5 2.0
i 4 +      -1.536 150 9.04 0   np4 6000 .6 3.25
i 4 +      0.512  150 9.09 pp5 0   7500 .7 2.5
i 4 +      -0.768 150 9.11 0   np4 9000 .8 2.75
i 4 +      -0.128 150 9.09 0   np4 6000 .3 2.0
i 4 +      -0.128 150 9.08 0   np4 6000 .3 2.0
// |||||=MEASURE 21
i 4 + 0.256  150 9.09  0   0   6000 .5 2.0
i 4 + -0.256 150 9.04  0   np4 6500 .5 2.0
i 4 + -0.256 150 9.06  0   np4 7000 .5 2.0
i 4 + 0.256  150 9.08  0   0   7500 .5 2.0
i 4 + -0.256 150 9.09  0   np4 8000 .5 2.0
i 4 + -0.256 150 9.04  0   np4 8500 .5 2.0
i 4 + -0.256 150 9.09  0   np4 9000 .5 2.0
i 4 + 0.256  150 10.02 0   0   9000 .5 2.0
i 4 + 1.024  150 10.01 0   0   9500 .2 3.0
i 4 + -1.024 150 9.01  pp5 np4 9000 .6 3.0
i 4 + 3.072  150 9.00  pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.01  0   np4 9000 .6 3.0
i 4 + 3.072  150 9.00  pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.00  0   np4 9000 .6 3.0
i 4 + 3.072  150 8.11  pp5 0   6000 .3 4.0
i 4 + -1.024 150 9.00  0   np4 9000 .6 3.0
i 4 + 3.072  150 8.11  pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.11  0   np4 9000 .6 3.0
i 4 + 3.072  150 8.10  pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.11  0   np4 9000 .6 3.0
// |||||=MEASURE 27
i 4 + 3.072  150 8.10 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.10 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.09 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.10 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.09 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.09 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.08 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.09 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.08 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.08 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.07 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.08 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.07 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.07 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.06 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.07 0   np4 9000 .6 3.0
// |||||=MEASURE 35
i 4 + 3.072  150 8.06 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.06 0   np4 9000 .6 3.0
i 4 + 3.072  150 8.05 pp5 0   6000 .3 4.0
i 4 + -1.024 150 8.06 0   np4 9000 .6 3.0
i 4 + 2.048  150 8.05 pp5 0   6000 .3 3.5

i 4 150.528 4.096  150 8.00 0   0   4000 .5 4.0
i 4 +       -1.024 150 7.11 0   np4 5000 .6 3.0
i 4 +       3.072  150 8.00 pp5 0   4000 .3 4.0
i 4 +       4.096  150 7.11 0   0   4000 .5 4.0
i 4 +       -1.024 150 7.10 0   np4 5000 .6 3.0
i 4 +       3.072  150 7.11 pp5 0   4000 .3 4.0
i 4 +       4.096  150 7.10 0   0   4000 .5 4.0
i 4 +       -1.024 150 7.09 0   np4 4000 .6 3.0
i 4 +       3.072  150 7.10 pp5 0   3000 .3 4.0
i 4 +       4.096  150 7.09 0   0   4000 .5 4.0
i 4 +       -1.024 150 7.08 0   np4 4000 .6 3.0
// |||||=MEASURE 45
i 4 + 3.072  150 7.09 pp5 0   3000 .3 4.0
i 4 + 4.096  150 7.08 0   0   4000 .5 4.0
i 4 + -1.024 150 7.07 0   np4 4000 .6 3.0
i 4 + 3.072  150 7.08 pp5 0   3000 .3 4.0
i 4 + 4.096  150 7.07 0   0   3000 .5 4.0
i 4 + -1.024 150 7.06 0   np4 2000 .6 3.0
i 4 + 3.072  150 7.07 pp5 0   1500 .3 4.0

// BASS FLUTE
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Start  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time (3.0 - 4.5)

i 5 1.024 6.144 125 7.01 0 0 7000 .5 4.5

i 5 8.192 -1.024 125 7.06 8.06 np4 8000 .6 4.5
i 5 +     2.048  125 8.01 pp5  0   4000 .3 3.75
i 5 +     2.048  125 8.00 0    0   7000 .5 3.75
i 5 +     2.048  125 8.00 0    0   7000 .5 3.75

i 5 17.408 2.048 125 8.00 0 0 7000 .5 3.75

i 5 21.504 2.048 125 7.11 0 0 7000 .5 3.75

i 5 27.648 4.096  125 8.03 0   0   7000 .5 4.5
i 5 +      -1.024 125 8.02 0   np4 8000 .6 3.0
i 5 +      3.072  125 8.03 pp5 0   4000 .3 4.5
i 5 +      4.096  125 8.02 0   0   7000 .5 4.5
i 5 +      -1.024 125 8.01 0   np4 8000 .6 3.0
// |||||=MEASURE 11
i 5 + 3.072  125 8.02 pp5 0   4000 .3 4.5
i 5 + 4.096  125 8.01 0   0   7000 .5 4.5
i 5 + -1.024 125 8.00 0   np4 8000 .6 3.5
i 5 + 3.072  125 8.01 pp5 0   4000 .3 4.5

i 5 57.856 1.024  125 7.07 0   0   6000  .5  3.0
i 5 +      1.024  125 8.00 0   0   7000  .5  3.0
i 5 +      0.512  125 8.04 0   0   8000  .5  3.0
i 5 +      -1.024 125 8.07 0   np4 9000  .75 3.0
i 5 +      1.024  125 8.06 pp5 0   10000 .2  3.0

i 5 70.144 -0.256 125 7.02 0   np4 6000  .5 3.0
i 5 +      0.256  125 7.03 0   0   7000  .5 3.0
i 5 +      -1.536 125 7.05 0   np4 8000  .6 3.75
i 5 +      0.512  125 7.10 pp5 0   10000 .7 3.0
i 5 +      -0.768 125 8.00 0   np4 11000 .8 3.0
i 5 +      -0.128 125 7.10 0   np4 9000  .3 3.0
i 5 +      -0.128 125 7.09 0   np4 9000  .3 3.0
// |||||=MEASURE 19
i 5 + 0.256  125 7.10 0 0   9000  .5 3.0
i 5 + -0.256 125 7.05 0 np4 9200  .5 3.0
i 5 + -0.256 125 7.07 0 np4 9400  .5 3.0
i 5 + 0.256  125 7.09 0 0   9600  .5 3.0
i 5 + -0.256 125 7.10 0 np4 9800  .5 3.0
i 5 + -0.256 125 7.05 0 np4 10000 .5 3.0
i 5 + -0.256 125 7.10 0 np4 10200 .5 3.0
i 5 + 0.256  125 8.03 0 0   10400 .5 3.0
i 5 + 1.024  125 8.02 0 0   10600 .2 3.0

i 5 84.992 4.096  125 7.08 0   0   7000 .5 4.5
i 5 +      -1.024 125 7.07 0   np4 8000 .6 3.0
i 5 +      3.072  125 7.08 pp5 0   4000 .3 4.5
i 5 +      4.096  125 7.07 0   0   7000 .5 4.5
i 5 +      -1.024 125 7.06 0   np4 8000 .6 2.0
i 5 +      3.072  125 7.07 pp5 0   4000 .3 4.5
i 5 +      4.096  125 8.06 0   0   7000 .5 4.5
i 5 +      -1.024 125 8.05 0   np4 8000 .6 3.0
i 5 +      3.072  125 8.06 pp5 0   4000 .6 4.5
i 5 +      4.096  125 8.05 0   0   7000 .5 4.5
i 5 +      -1.024 125 8.04 0   np4 8000 .6 3.0
// |||||=MEASURE 29
i 5 + 3.072  125 8.05 pp5 0   4000 .3 4.5
i 5 + 4.096  125 8.04 0   0   7000 .5 4.5
i 5 + -1.024 125 8.03 0   np4 8000 .6 3.0
i 5 + 2.048  125 8.04 pp5 0   4000 .3 4.5

i 5 125.952 4.096  125 8.03 0   0   7000 .5 3.0
i 5 +       -1.024 125 8.02 0   np4 8000 .6 3.0
i 5 +       3.072  125 8.03 pp5 0   4000 .3 3.0
i 5 +       4.096  125 8.02 0   0   8000 .5 4.5

i 5 139.264 0.512  125 7.02 8.02 0   6000  .5 2.0
i 5 +       -0.512 125 7.07 0    np4 8000  .6 3.0
i 5 +       0.512  125 7.06 pp5  0   6000  .3 3.0
i 5 +       -0.512 125 7.11 0    np4 9000  .6 3.0
i 5 +       0.512  125 7.09 pp5  0   7000  .3 3.0
i 5 +       -0.512 125 8.02 0    np4 10000 .6 3.0
i 5 +       1.024  125 8.01 pp5  0   8000  .2 3.0
// |||||=MEASURE 36
i 5 + 0.512  125 7.01 0   0   6000  .5 3.0
i 5 + -0.512 125 7.06 0   np4 8000  .6 3.0
i 5 + 0.512  125 7.05 pp5 0   6000  .3 3.0
i 5 + -0.512 125 7.10 0   np4 9000  .6 3.0
i 5 + 0.512  125 7.08 pp5 0   7000  .3 3.0
i 5 + -0.512 125 8.01 0   np4 10000 .6 3.0
i 5 + 1.024  125 8.00 pp5 0   8000  .3 3.0
i 5 + 0.512  125 7.08 0   0   5000  .5 3.0
i 5 + 1.024  125 8.01 0   0   7000  .5 3.0
i 5 + -0.512 125 8.06 0   np4 9000  .6 3.0
i 5 + 0.512  125 8.05 pp5 0   7000  .3 3.0
i 5 + -0.512 125 8.10 0   np4 10000 .6 3.0
i 5 + 0.512  125 8.09 pp5 0   8000  .3 3.0
i 5 + 1.024  125 9.02 0   0   11000 .5 3.0
i 5 + 1.024  125 9.00 0   0   9000  .2 3.0

i 5 156.16 1.024  125 7.07 0   0   5000  .5  3.0
i 5 +      1.024  125 8.00 0   0   7000  .5  3.0
i 5 +      0.512  125 8.04 0   0   9000  .5  3.0
i 5 +      -1.024 125 8.07 0   np4 10000 .6  3.0
i 5 +      1.024  125 8.06 pp5 0   8000  .25 3.0

i 5 161.28 -0.256 125 7.03 0   np4 6000  .5 3.0
i 5 +      0.256  125 7.04 0   0   7000  .5 3.0
i 5 +      -1.536 125 7.06 0   np4 8000  .6 3.75
i 5 +      0.512  125 7.11 pp5 0   10000 .7 3.0
i 5 +      -0.768 125 8.01 0   np4 11000 .8 3.0
i 5 +      -0.128 125 7.11 0   np4 9000  .3 3.0
i 5 +      -0.128 125 7.10 0   np4 9000  .3 3.0
i 5 +      0.256  125 7.11 0   0   9000  .5 3.0
i 5 +      -0.256 125 7.06 0   np4 10000 .5 3.0
i 5 +      -0.256 125 7.08 0   np4 10500 .5 3.0
i 5 +      0.256  125 7.10 0   0   11000 .5 3.0
i 5 +      -0.256 125 7.11 0   np4 11500 .5 3.0
i 5 +      -0.256 125 7.06 0   np4 12000 .5 3.0
i 5 +      -0.256 125 7.11 0   np4 12500 .5 3.0
i 5 +      0.256  125 8.04 0   0   12500 .5 3.0
i 5 +      1.024  125 8.03 0   0   13000 .2 3.0

i 5 168.448 -0.256 125 7.02 0   np4 6000  .5 2.0
i 5 +       0.256  125 7.03 0   0   7000  .5 3.0
i 5 +       -1.536 125 7.05 0   np4 8000  .6 3.75
i 5 +       0.512  125 7.10 pp5 0   10000 .7 3.0
i 5 +       -0.768 125 8.00 0   np4 11000 .8 3.0
i 5 +       -0.128 125 7.10 0   np4 9000  .3 3.0
i 5 +       -0.128 125 7.09 0   np4 9000  .3 3.0
i 5 +       0.256  125 7.10 0   0   9000  .5 3.0
i 5 +       -0.256 125 7.05 0   np4 10000 .5 3.0
i 5 +       -0.256 125 7.07 0   np4 10500 .5 3.0
i 5 +       0.256  125 7.09 0   0   11000 .5 3.0
i 5 +       -0.256 125 7.10 0   np4 11500 .5 3.0
i 5 +       -0.256 125 7.05 0   np4 12000 .5 3.0
i 5 +       -0.256 125 7.10 0   np4 12500 .5 3.0
i 5 +       0.256  125 8.03 0   0   12500 .5 3.0
i 5 +       -2.048 125 8.02 0   np4 6000  .6 4.5
// |||||=MEASURE 44
i 5 + 3.072  125 8.01 pp5 0   3000 .3 4.5
i 5 + -1.024 125 8.02 0   np4 6000 .6 3.0
i 5 + 3.072  125 8.01 pp5 0   3000 .3 4.5
i 5 + -1.024 125 8.01 0   np4 6000 .6 3.0
i 5 + 3.072  125 8.00 pp5 0   3000 .3 4.5
i 5 + -1.024 125 8.01 0   np4 5000 .6 3.0
i 5 + 3.072  125 8.00 pp5 0   2500 .3 4.5
i 5 + -1.024 125 8.00 0   np4 4000 .6 3.0
i 5 + 3.072  125 7.11 pp5 0   2000 .3 4.5
i 5 + -1.024 125 8.00 0   np4 3500 .6 3.0
i 5 + 3.072  125 7.11 pp5 0   1000 .2 4.5

// CONTRABASS FLUTE
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Sta  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time (2.5 - 4.0)

i 6 0 4.608  100 6.06 0 0   5000 .2 4.0
i 6 + 0.512  100 7.01 0 0   5000 .5 2.5
i 6 + 1.024  100 7.06 0 0   5000 .5 3.0
i 6 + 2.048  100 7.01 0 0   5000 .5 4.0
i 6 + -0.512 100 6.06 0 np4 5000 .5 2.5
i 6 + -0.512 100 6.10 0 np4 5000 .5 2.5
i 6 + -0.512 100 7.01 0 np4 5000 .5 2.5
i 6 + 1.536  100 7.06 0 0   5000 .5 3.5
i 6 + 0.512  100 7.05 0 0   5000 .5 2.5
i 6 + 1.024  100 7.00 0 0   5000 .5 3.0
i 6 + -0.256 100 7.05 0 np4 5000 .3 2.5
i 6 + 0.256  100 7.07 0 0   5000 .5 2.5
i 6 + 1.024  100 7.09 0 0   5000 .5 3.0
i 6 + 2.048  100 7.00 0 0   5000 .2 4.0
// |||||=MEASURE 5
i 6 + -0.512 100 6.05 0 np4 7000 .5 2.5
i 6 + -0.512 100 6.09 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.00 0 np4 7000 .5 2.5
i 6 + 1.536  100 7.05 0 0   7000 .2 3.5
i 6 + 1.536  100 7.04 0 0   7000 .5 3.5
i 6 + 0.512  100 7.08 0 0   7000 .5 2.5
i 6 + 1.024  100 7.11 0 0   7000 .5 3.0
i 6 + 1.536  100 6.11 0 0   7000 .2 3.5
i 6 + 0.512  100 6.11 0 0   7000 .5 2.5
i 6 + -0.512 100 7.04 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.08 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.11 0 np4 7000 .5 2.5
i 6 + 1.536  100 8.04 0 0   7000 .5 3.5
i 6 + 0.512  100 8.03 0 0   7000 .5 2.5
i 6 + 1.024  100 7.10 0 0   7000 .5 3.0
i 6 + 0.512  100 8.03 0 0   7000 .5 2.5
i 6 + 1.024  100 7.07 0 0   7000 .5 3.0
i 6 + 1.536  100 7.10 0 0   7000 .2 3.5
i 6 + 0.512  100 7.10 0 0   7000 .5 2.5
i 6 + -0.512 100 7.03 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.07 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.10 0 np4 7000 .5 2.5
i 6 + 1.536  100 8.03 0 0   7000 .2 3.5
i 6 + 0.512  100 8.02 0 0   7000 .5 2.5
i 6 + 1.024  100 7.09 0 0   7000 .5 3.0
i 6 + 0.512  100 8.02 0 0   7000 .5 2.5
i 6 + 1.024  100 7.06 0 0   7000 .5 3.0
i 6 + 1.536  100 7.09 0 0   7000 .5 3.5
i 6 + 0.512  100 7.09 0 0   7000 .5 2.5
// |||||=MEASURE 11
i 6 + -0.512 100 7.02 0 np4 8000 .5 2.5
i 6 + -0.512 100 7.06 0 np4 8000 .5 2.5
i 6 + -0.512 100 7.09 0 np4 8000 .5 2.5
i 6 + 1.536  100 8.02 0 0   8000 .5 3.5
i 6 + 0.512  100 8.01 0 0   8000 .5 2.5
i 6 + 1.024  100 7.08 0 0   8000 .5 3.0
i 6 + 0.512  100 8.01 0 0   8000 .5 2.5
i 6 + 1.024  100 7.05 0 0   8000 .5 3.0
i 6 + 1.536  100 7.08 0 0   8000 .5 3.5
i 6 + 0.512  100 7.08 0 0   8000 .5 2.5
i 6 + 1.024  100 7.01 0 0   8000 .5 3.0
i 6 + -0.256 100 7.05 0 np4 8000 .5 2.5
i 6 + 0.256  100 7.08 0 0   8000 .5 2.5
i 6 + 1.536  100 8.01 0 0   8000 .2 3.5
i 6 + 0.512  100 8.00 0 0   8000 .5 2.5
i 6 + 1.024  100 7.07 0 0   8000 .5 3.0
i 6 + 0.512  100 8.00 0 0   8000 .5 2.5
i 6 + 1.024  100 7.04 0 0   8000 .5 3.0
i 6 + 1.536  100 7.07 0 0   8000 .2 3.5
i 6 + 0.512  100 7.07 0 0   8000 .5 2.5
i 6 + 1.024  100 7.00 0 0   8000 .5 3.0
i 6 + -0.256 100 7.04 0 np4 8000 .5 2.5
i 6 + 0.256  100 7.07 0 0   8000 .5 2.5
i 6 + 1.536  100 8.00 0 0   8000 .2 3.5
i 6 + 0.512  100 7.11 0 0   8000 .5 2.5
i 6 + 1.024  100 7.06 0 0   8000 .5 3.0
i 6 + 0.512  100 7.11 0 0   8000 .5 2.5
i 6 + 1.024  100 7.03 0 0   8000 .5 3.0
i 6 + 2.048  100 7.06 0 0   8000 .2 4.0
// |||||=MEASURE 17
i 6 + -0.512 100 6.11 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.03 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.06 0   np4 9000 .5 2.5
i 6 + 1.536  100 7.11 0   0   9000 .2 3.5
i 6 + 0.512  100 7.10 0   0   9000 .5 2.5
i 6 + 1.024  100 7.05 0   0   9000 .5 3.0
i 6 + 0.512  100 7.10 0   0   9000 .5 2.5
i 6 + 1.024  100 7.02 0   0   9000 .5 3.0
i 6 + 1.792  100 7.05 0   0   9000 .5 3.5
i 6 + 0.256  100 7.05 0   0   9000 .5 2.5
i 6 + -0.512 100 6.10 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.02 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.05 0   np4 9000 .5 2.5
i 6 + 1.536  100 7.10 0   0   9000 .2 3.5
i 6 + 0.512  100 7.09 0   0   9000 .5 2.5
i 6 + 1.024  100 7.04 0   0   9000 .5 3.0
i 6 + 0.512  100 7.09 0   0   9000 .5 2.5
i 6 + 1.024  100 7.01 0   0   9000 .5 3.0
i 6 + 2.048  100 7.04 0   0   9000 .2 4.0
i 6 + -0.512 100 6.09 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.01 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.04 0   np4 9000 .5 2.5
i 6 + -0.512 100 7.09 0   np4 9000 .5 2.5
i 6 + -0.512 100 8.01 0   np4 9000 .5 2.5
i 6 + 1.024  100 8.04 0   0   9000 .5 3.0
i 6 + 2.048  100 7.08 0   0   9000 .5 4.0
i 6 + 1.536  100 7.09 pp5 0   9000 .5 3.5
i 6 + 1.536  100 7.10 pp5 0   9000 .5 3.5
i 6 + 1.024  100 7.11 pp5 0   9000 .5 3.0
i 6 + 0.512  100 8.00 pp5 0   9000 .5 2.5
i 6 + 1.024  100 8.01 pp5 0   9000 .5 3.0
i 6 + 2.048  100 8.02 pp5 0   9000 .5 4.0
i 6 + -0.512 100 8.03 pp5 np4 9000 .5 2.5
i 6 + 0.512  100 8.04 pp5 0   9000 .5 2.5
i 6 + 1.024  100 8.05 pp5 0   9000 .5 3.0
i 6 + 1.024  100 8.06 pp5 0   9000 .5 3.0
// |||||=MEASURE 25
i 6 + 0.512  100 8.07 0 0   5000 .5 2.5
i 6 + -0.256 100 7.11 0 np4 5000 .3 2.5
i 6 + 0.256  100 8.00 0 0   5000 .5 2.5
i 6 + -1.536 100 8.02 0 np4 5000 .5 3.5
i 6 + 0.512  100 7.07 0 0   5000 .5 2.5
i 6 + 2.048  100 7.06 0 0   5000 .5 4.0
i 6 + 1.024  100 7.10 0 0   5000 .5 3.0
i 6 + 2.048  100 7.01 0 0   5000 .2 4.0
i 6 + 1.536  100 6.06 0 0   5000 .2 3.5
i 6 + 1.536  100 7.06 0 0   5000 .5 3.5
i 6 + 0.512  100 7.05 0 0   5000 .5 2.5
i 6 + 1.024  100 7.00 0 0   5000 .5 3.0
i 6 + 0.512  100 7.05 0 0   5000 .5 2.5
i 6 + 1.024  100 7.09 0 0   5000 .5 3.0
i 6 + 2.048  100 7.00 0 0   5000 .2 4.0
i 6 + -0.512 100 6.05 0 np4 5000 .5 2.5
i 6 + -0.512 100 6.09 0 np4 5000 .5 2.5
i 6 + -0.512 100 7.00 0 np4 5000 .5 2.5
i 6 + 1.536  100 7.05 0 0   5000 .2 3.5
i 6 + 0.512  100 7.04 0 0   5000 .5 2.5
i 6 + 1.024  100 6.11 0 0   5000 .5 3.0
i 6 + 0.512  100 7.04 0 0   5000 .5 2.5
i 6 + 1.024  100 7.08 0 0   5000 .5 3.0
i 6 + 1.536  100 6.11 0 0   5000 .2 3.5
i 6 + 0.512  100 6.11 0 0   5000 .5 2.5
i 6 + -0.512 100 7.04 0 np4 5000 .5 2.5
i 6 + -0.512 100 7.08 0 np4 5000 .5 2.5
i 6 + -0.512 100 7.11 0 np4 5000 .5 2.5
i 6 + 1.536  100 8.04 0 0   5000 .2 3.5
i 6 + 0.512  100 8.03 0 0   5000 .5 2.5
i 6 + 1.024  100 7.10 0 0   5000 .5 3.0
i 6 + 0.512  100 8.03 0 0   5000 .5 2.5
i 6 + 1.024  100 7.07 0 0   5000 .5 3.0
i 6 + 1.536  100 7.10 0 0   5000 .2 3.5
i 6 + 0.512  100 7.10 0 0   5000 .5 2.5
// |||||=MEASURE 33
i 6 + -0.512 100 7.03 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.07 0 np4 7000 .5 2.5
i 6 + -0.512 100 7.10 0 np4 7000 .5 2.5
i 6 + 1.536  100 8.03 0 0   7000 .2 3.5
i 6 + 0.512  100 8.02 0 0   7000 .5 2.5
i 6 + 1.024  100 7.09 0 0   7000 .5 3.0
i 6 + 0.512  100 8.02 0 0   7000 .5 2.5
i 6 + 1.024  100 7.06 0 0   7000 .5 3.0
i 6 + 1.536  100 7.09 0 0   7000 .2 3.5
i 6 + 0.512  100 7.09 0 0   7000 .5 2.5
i 6 + 1.024  100 7.02 0 0   7000 .5 3.0
i 6 + -0.256 100 7.06 0 np4 7000 .5 2.5
i 6 + -0.256 100 7.09 0 np4 7000 .5 2.5
i 6 + 1.536  100 8.02 0 0   7000 .2 3.5
i 6 + 0.512  100 8.01 0 0   7000 .5 2.5
i 6 + 1.024  100 7.08 0 0   7000 .5 3.0
i 6 + 0.512  100 8.01 0 0   7000 .5 2.5
i 6 + 1.024  100 7.05 0 0   7000 .5 3.0
i 6 + 1.536  100 7.08 0 0   7000 .2 3.5
i 6 + 0.512  100 7.08 0 0   7000 .5 2.5
i 6 + 1.024  100 7.01 0 0   7000 .5 3.0
i 6 + -0.256 100 7.05 0 np4 7000 .3 2.5
i 6 + -0.256 100 7.08 0 np4 7000 .5 2.5
i 6 + 1.536  100 8.01 0 0   7000 .2 3.5
i 6 + 0.512  100 8.00 0 0   7000 .5 2.5
i 6 + 1.024  100 7.07 0 0   7000 .5 3.0
i 6 + 0.512  100 8.00 0 0   7000 .5 2.5
i 6 + 1.024  100 7.04 0 0   7000 .5 3.0
i 6 + 1.536  100 7.07 0 0   7000 .2 3.5
i 6 + 0.512  100 7.07 0 0   7000 .5 2.5
i 6 + 1.024  100 7.00 0 0   7000 .5 3.0
i 6 + -0.256 100 7.04 0 np4 7000 .5 2.5
i 6 + -0.256 100 7.07 0 np4 7000 .5 2.5
i 6 + 1.536  100 8.00 0 0   7000 .5 3.5
i 6 + 0.512  100 7.11 0 0   7000 .5 2.5
i 6 + 1.024  100 7.06 0 0   7000 .5 3.0
i 6 + 0.512  100 7.11 0 0   7000 .5 2.5
i 6 + 1.024  100 7.03 0 0   7000 .5 3.0
i 6 + 2.048  100 7.06 0 0   7000 .2 4.0
// |||||=MEASURE 41
i 6 + -0.512 100 6.11 0   np4 8000  .5 2.5
i 6 + -0.512 100 7.03 0   np4 8000  .5 2.5
i 6 + -0.512 100 7.06 0   np4 8000  .5 2.5
i 6 + 1.536  100 7.11 0   0   8000  .2 3.5
i 6 + 0.512  100 7.10 0   0   8000  .5 2.5
i 6 + 1.024  100 7.05 0   0   8000  .5 3.0
i 6 + 0.512  100 7.10 0   0   8000  .5 2.5
i 6 + 1.024  100 7.02 0   0   8000  .5 3.0
i 6 + 2.048  100 7.05 0   0   8000  .2 4.0
i 6 + -0.512 100 6.10 0   np4 8000  .5 2.5
i 6 + -0.512 100 7.02 0   np4 8000  .5 2.5
i 6 + -0.512 100 7.05 0   np4 8000  .5 2.5
i 6 + 1.536  100 7.10 0   0   8000  .2 3.5
i 6 + 0.512  100 7.09 0   0   8000  .5 2.5
i 6 + 1.024  100 7.04 0   0   8000  .5 3.0
i 6 + 0.512  100 7.09 0   0   8000  .5 2.5
i 6 + 1.024  100 7.01 0   0   8000  .5 3.0
i 6 + 2.048  100 7.04 0   0   8000  .2 2.0
i 6 + -0.512 100 6.09 0   np4 8000  .5 2.5
i 6 + -0.512 100 7.01 0   np4 8000  .5 2.5
i 6 + -0.512 100 7.04 0   np4 8000  .5 3.5
i 6 + 1.536  100 7.09 0   0   8000  .2 3.5
i 6 + 1.024  100 6.08 0   0   8000  .5 3.0
i 6 + 1.024  100 7.08 pp5 0   10000 .5 3.0
i 6 + 1.024  100 7.00 pp5 0   11000 .5 3.0
i 6 + 1.536  100 7.03 pp5 0   8000  .2 3.5
i 6 + 0.512  100 7.03 0   0   7000  .2 3.5
i 6 + 1.536  100 6.08 pp5 0   6000  .5 3.5
i 6 + 1.536  100 7.08 pp5 0   5000  .5 3.5
i 6 + 1.536  100 6.07 pp5 0   4000  .5 3.5
i 6 + 2.048  100 7.07 pp5 0   3000  .2 4.0
i 6 + -1.536 100 7.02 pp5 np4 2000  .5 3.5
i 6 + 3.072  100 6.07 pp5 0   1750  .2 4.0

// FLUTE 1 Octave Harmony
// p1 p2  p3 p4 p5 p6 p7 p8 p9 p10
// Instr    Start  Dur Amp Pitch Pitch Amp Amp Peak Vibrato
// From To Swell Time Speed (3.00-5.25)

i 7 3.072 -1.024 200 8.11 0   np4 9500 .8 4.0
i 7 +     3.072  200 8.10 pp5 0   7500 .1 5.25
i 7 +     -1.024 200 8.11 0   np4 9500 .8 4.0
i 7 +     3.072  200 8.10 pp5 0   7500 .1 5.25

i 7 33.024 -0.256 200 9.03 0 np4 7500 .5 3.25
i 7 +      -0.256 200 9.02 0 np4 7000 .5 3.25
i 7 +      -0.256 200 9.00 0 np4 6500 .5 3.25
i 7 +      -0.256 200 8.10 0 np4 6000 .5 3.25
i 7 +      -0.256 200 8.08 0 np4 5500 .5 3.25
i 7 +      -0.256 200 8.07 0 np4 5000 .5 3.25
i 7 +      0.256  200 8.05 0 0   4500 .5 3.25
i 7 +      1.024  200 8.03 0 0   4000 .5 4.0

i 7 41.216 -0.256 200 9.02 0 np4 7500 .5 3.25
i 7 +      -0.256 200 9.01 0 np4 7000 .5 3.25
i 7 +      -0.256 200 8.11 0 np4 6500 .5 3.25
i 7 +      -0.256 200 8.09 0 np4 6000 .5 3.25
i 7 +      -0.256 200 8.07 0 np4 5500 .5 3.25
i 7 +      -0.256 200 8.06 0 np4 5000 .5 3.25
i 7 +      0.256  200 8.04 0 0   4500 .5 3.25
i 7 +      1.024  200 8.02 0 0   4000 .5 4.0

i 7 45.312 -0.256 200 9.01 0 np4 7500 .5 3.25
i 7 +      -0.256 200 9.00 0 np4 7000 .5 3.25
i 7 +      -0.256 200 8.10 0 np4 6500 .5 3.25
i 7 +      -0.256 200 8.08 0 np4 6000 .5 3.25
i 7 +      -0.256 200 8.06 0 np4 6500 .5 3.25
i 7 +      -0.256 200 8.05 0 np4 5000 .5 3.25
i 7 +      0.256  200 8.03 0 0   4500 .5 3.25
i 7 +      1.024  200 8.01 0 0   4000 .5 4.0

i 7 131.328 -0.256 200 10.03 0 np4 7500 .5 3.25
i 7 +       -0.256 200 10.02 0 np4 7000 .5 3.25
i 7 +       -0.256 200 10.00 0 np4 6500 .5 3.25
i 7 +       -0.256 200 9.10  0 np4 6000 .5 3.25
i 7 +       -0.256 200 9.08  0 np4 5500 .5 3.25
i 7 +       -0.256 200 9.07  0 np4 5000 .5 3.25
i 7 +       0.256  200 9.05  0 0   4500 .5 3.25
i 7 +       1.024  200 9.03  0 0   4000 .5 4.0

i 7 139.52 -0.256 200 9.02 0 np4 7500 .5 3.25
i 7 +      -0.256 200 9.01 0 np4 7000 .5 3.25
i 7 +      -0.256 200 8.11 0 np4 6500 .5 3.25
i 7 +      -0.256 200 8.09 0 np4 6000 .5 3.25
i 7 +      -0.256 200 8.07 0 np4 5500 .5 3.25
i 7 +      -0.256 200 8.06 0 np4 5000 .5 3.25
i 7 +      0.256  200 8.04 0 0   4500 .5 3.25
i 7 +      1.024  200 8.02 0 0   4000 .5 4.0

i 7 143.616 -0.256 200 9.01 0 np4 7500 .5 3.25
i 7 +       -0.256 200 9.00 0 np4 7000 .5 3.25
i 7 +       -0.256 200 8.10 0 np4 6500 .5 3.25
i 7 +       -0.256 200 8.08 0 np4 6000 .5 3.25
i 7 +       -0.256 200 8.06 0 np4 5500 .5 3.25
i 7 +       -0.256 200 8.05 0 np4 5000 .5 3.25
i 7 +       0.256  200 8.03 0 0   4500 .5 3.25
i 7 +       1.024  200 8.01 0 0   4000 .5 4.0

i 7 147.456 -0.256 200 9.05 0 np4 7500 .5 3.25
i 7 +       0.256  200 9.06 0 0   7500 .5 3.25
i 7 +       0.512  200 9.08 0 0   7500 .5 3.5
i 7 +       0.512  200 9.05 0 0   7500 .5 3.5
i 7 +       1.024  200 9.01 0 0   7500 .3 4.0

i 7 184.32 -1.024 200 8.08 7.08 np4 7500 .5 4.0
i 7 +      -1.024 200 8.09 pp5  np4 5000 .5 4.0
i 7 +      -1.024 200 8.10 pp5  np4 5500 .5 4.0
i 7 +      -1.024 200 8.11 pp5  np4 6000 .5 4.0
i 7 +      -1.024 200 9.00 pp5  np4 6500 .5 4.0
i 7 +      -1.024 200 9.01 pp5  np4 7000 .5 4.0
i 7 +      -1.024 200 9.02 pp5  np4 7500 .5 4.0
i 7 +      1.024  200 9.03 0    0   8000 .5 4.0
i 7 +      -1.024 200 9.04 pp5  np4 8500 .3 4.0
i 7 +      -1.024 200 9.05 pp5  np4 9000 .5 4.0
i 7 +      1.024  200 9.06 pp5  0   9500 .5 4.0
i 7 +      4.096  200 9.07 0    0   9500 .2 5.25

// |||||||||||||||||signal processing|||||||||||||||||

// CHORUS, alto flute ;|
//Start Dur In Out ;|
i 78    0   202 4   24  // |

// FLANGER, bass flute ;|
//Start Dur In Out ;|
i 79    0   202 5   25  // |

// 5 BAND EQ FOR EACH INSTRUMENT

// PICCOLO Lcut1 Lcut2 Hcut1 Hcut2 ;|
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 90 0 202 .3 .2 .1 .1 .1 1 7  // |
// FLUTE  1 Lcut1 Lcut2 Hcut1 Hcut2     ;|
f 12 0 4 -2 300 1000 2500 5000  // |
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 91 0 202 .2 .4 .5 .2 .1 2 8  // |
// FLUTE  2 Lcut1 Lcut2 Hcut1 Hcut2     ;|
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 92 0 202 .2 .4 .5 .2 .1 3 9  // |
// ALTO FLUTE Lcut1 Lcut2 Hcut1  Hcut2     ;|
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 93 0 202 .2 .2 .2 .2 .1 24 10  // |
// BASS FLUTE Lcut1  Lcut2 Hcut1 Hcut2     ;|
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 94 0 202 .1 .2 .2 .2 .1 25 11  // |
// CB FLUTE Lcut1 Lcut2  Hcut1  Hcut2     ;|
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 95 0 202 .2 .2 .3 .2 .1 6 12  // |
// Fl Harmony Lcut1 Lcut2 Hcut1 Hcut2 ;|
f 12 0 4 -2 275 900 2250 4500  // |
// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT ;|
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 ;|
i 96 0 202 .25 .3 .4 .2 .1 19 20  // |
// Comment any EQ instrument line(s) to mute or solo instrument(s)

// 6 DISCREET REVERB PROCESSORS
// REVERB 1  CH 1 CH 2
// PICC FL 1
// instr sta dur inL inR outL outR rvbL rvbR wetL wetR rollL rollR diffL diffR
//p1 p2 p3 p4 p5 p6 p7 p8 p9  p10 p11 p12  p13  p14 p15
i 97 0  202 7  8  13 14 2  1.5 .2  .25 5000 3000 .3  .5

// REVERB 2  CH 3 CH 4
// FL 2 ALTO
// instr sta dur inL inR outL outR rvbL rvbR wetL wetR rollL rollR diffL diffR
//p1 p2 p3 p4 p5 p6 p7 p8  p9 p10 p11 p12  p13  p14 p15
i 98 0  202 9  10 15 16 1.5 1  .25 .2  3000 1000 .5  .7

// REVERB 3  CH 5 CH 6
// BASS C-BASS
// instr sta dur inL inR outL outR rvbL rvbR wetL wetR rollL rollR diffL diffR
//p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15
i 99 0  202 11 12 17 18 1  .5 .15 .1  750 375 .8  .9

// REVERB 4  Flute 1 Harmony
// instr sta dur in outL rvb wet roll diff
//p1  p2 p3 p4 p5 p6  p7  p8   p9
i 100 0  202 20 21 1.5 .25 3000 .5

// 7 CHANNEL MIXER
// 7 CHANNEL   piccolo             flute 1        flute 2                alto                bass                   contrabass Fl 1 harmony ;|
// Mixer |ch 1 |ch 2 |ch 3 |ch 4 |ch 5 |ch 6 ;|
// In/Gain/Pan       i      g      p        i      g     p        i        g        p  i        g       p        i        g        p       i        g        p i      g       p ;|
// P1    p2  p3   p4   p5   p6     p7   p8   p9      p10   p11   p12 p13   p14   p15   p16   p17   p18 p19   p20   p21  p22  p23  p24 ;|
// ins   sta dur                   ;|
i 101 0 202 13 .85 .7 14 .5 .3 15 .5 .7 16 .4 .3 17 .55 .5 18 .75 .5 21 .25 .7  // |
</CsScore>
</CsoundSynthesizer>
