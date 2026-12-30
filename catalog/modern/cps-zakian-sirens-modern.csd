<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-zakian-sirens-modern.csd: Marching to the Sirens of War
// Lee Zakian. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 16, 0, 3, 0, 2, 0, 1, 0, .5)
Tab2@global:i = ftgen(2, 0, 1024, 10, 16, 8, 4, 8, 2, 4, 1, 8)
Tab3@global:i = ftgen(3, 0, 1024, 10, 14, 7, 6, 5, 4, 3, 2, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .06)
Tab5@global:i = ftgen(5, 0, 8193, -9, 1, 2, 0)
Tab6@global:i = ftgen(6, 0, 8193, -9, 2, 0.260, 0, 3, 0.118, 0)
Tab7@global:i = ftgen(7, 0, 8193, -9, 4, 0.085, 0, 5, 0.017, 0, 6, 0.014, 0)
Tab8@global:i = ftgen(8, 0, 8193, -9, 2, 0.090, 0, 3, 0.078, 0)
Tab9@global:i = ftgen(9, 0, 8193, -9, 4, 0.010, 0, 5, 0.013, 0)
Tab10@global:i = ftgen(10, 0, 8193, -9, 2, 0.029, 0, 3, 0.011, 0)
Tab19@global:i = ftgen(19, 0, 4096, 10, 1)
Tab20@global:i = ftgen(20, 0, 4096, 10, 1, 3)
Tab21@global:i = ftgen(21, 0, 4096, 5, 1024, 512, 1)
Tab22@global:i = ftgen(22, 0, 4096, 10, 2, 0, 0, 1, 0, 0, 0, 1)
Tab23@global:i = ftgen(23, 0, 4096, 10, 2, 0, 0, 0, 1, 1, 1, 1)
Tab24@global:i = ftgen(24, 0, 4096, 10, 4, 0, 3, 0, 2, 0, 1, 0)
Tab25@global:i = ftgen(25, 0, 1024, 10, 1)
Tab26@global:i = ftgen(26, 0, 257, -7, .2, 257, .6)
Tab27@global:i = ftgen(27, 0, 257, -7, .1, 257, .5)
Tab28@global:i = ftgen(28, 0, 257, -7, .05, 257, .1)
Tab31@global:i = ftgen(31, 0, 513, -7, 1000, 128, 2000, 128, 3000, 128, 4500, 129, 6000)  // FLUTES
Tab32@global:i = ftgen(32, 0, 513, -7, 200, 128, 500, 128, 1000, 128, 1750, 129, 2500)  // BASS
Tab29@global:i = ftgen(29, 0, 129, -7, .9, 129, .5)
Tab30@global:i = ftgen(30, 0, 129, -7, .07, 32, .1, 32, .15, 32, .25, 33, .45)
Tab33@global:i = ftgen(33, 0, 4, -2, 300, 1000, 2500, 5000)
Tab34@global:i = ftgen(34, 0, 4, -2, 300, 1000, 2500, 5000)
Tab35@global:i = ftgen(35, 0, 4, -2, 50, 200, 800, 2000)

zakinit 20, 20
instr 1999                               // the end
  event_i "e", 0, 172
endin

instr 1
  // ||||||||||  Gliss 1
  // Pitch/Amplitude
  glis:k = expseg:k(220, p3 / 5, 440, p3 / 5, 880, p3 / 5, 110, p3 / 5, 440, p3 / 5, 220)
  amp:k = linseg:k(100, p3 / 5, 200, p3 / 5, 500, p3 / 5, 200, p3 / 5, 100, p3 / 5, 50)
  k1:k = linen:k(amp, p10, p3, p11)      // attack release envelope
  k2:k = expon:k(p8, p3, p9)             // harmonic envelope

  // Reverb
  rvbtime:i = p4
  wet:i = p5
  dry:i = 1 - p5
  hfroll:i = p6                          // low pass filter: high frequency rolloff
  hfdiff:i = p7                          // high frequency diffusion
  iout:i = 1                             // Mixer channel, with Gliss 2

  a1:a = oscili:a(k1, (k2 + 1) * glis, 1) // table 1
  revL:a = nreverb((a1 * 1.5) * wet, p4, p7)
  aout:a = tone(revL, p6)

  // Pan
  kpan:k = linseg:k(1, p3 / 5, 0.7, p3 / 5, 0.3, p3 / 5, 0, p3 / 5, 0.3, p3 / 5, 0.9)
  panL:k = kpan
  panR:k = 1 - kpan
  zawm aout * (panL + panR), iout
endin

instr 2
  // ||||||||||  Gliss 2
  // Pitch/Amplitude
  glis2:k = expseg:k(110, p3 / 9, 440, p3 / 9, 220, p3 / 9, 880, p3 / 9, 220, p3 / 9, 440, p3 / 9, 110, p3 / 9, 220, p3 / 9, 440, p3 / 9, 55)
  amp:k = linseg:k(100, p3 / 5, 200, p3 / 5, 500, p3 / 5, 200, p3 / 5, 100, p3 / 5, 50)
  k1:k = linen:k(amp, p10, p3, p11)      // attack release envelope
  k2:k = expon:k(p8, p3, p9)             // harmonic envelope

  // Reverb
  rvbtime:i = p4
  wet:i = p5
  dry:i = 1 - p5
  hfroll:i = p6                          // low pass filter: high frequency rolloff
  hfdiff:i = p7                          // high frequency diffusion
  iout:i = 2                             // Mixer channel, with Gliss 1

  a2:a = oscili:a(k1, (k2 + 1) * glis2, 2) // table 2
  revR:a = nreverb((a2 * 1.5) * wet, p4, p7)
  aout:a = tone(revR, p6)

  // Pan
  kpan:k = linseg:k(0, p3 / 5, 0.2, p3 / 5, 0.6, p3 / 5, 1, p3 / 5, 0.5, p3 / 5, 0.2)
  panL:k = kpan
  panR:k = 1 - kpan
  zawm aout * (panL + panR), iout
endin

instr 3
  // ||||||||||  Gliss 3
  // Pitch/Amplitude
  glis3:k = linseg:k(50, p3 / 4, 200, p3 / 4, 100, p3 / 4, 300, p3 / 4, 50)
  glis4:k = linseg:k(60, p3 / 6, 300, p3 / 6, 500, p3 / 6, 700, p3 / 6, 300, p3 / 6, 100, p3 / 6, 60)
  amp:k = linseg:k(500, p3 / 3, 200, p3 / 3, 500, p3 / 3, 100)
  k1:k = linen:k(amp, p10, p3, p11)      // attack release envelope
  k2:k = expon:k(p8, p3, p9)             // harmonic envelope

  // Reverb
  rvbtime:i = p4
  wet:i = p5
  dry:i = 1 - p5
  hfroll:i = p6                          // low pass filter: high frequency rolloff
  hfdiff:i = p7                          // high frequency diffusion
  iout:i = 3                             // to Mixer channel

  a1:a = oscili:a(k1, (k2 + 1) * glis3, 1, 3) // table 3
  a2:a = oscili:a(k1, (k2 + 1) * glis4, 1, 4) // table 4
  rev1:a = nreverb((a1 * 1.5) * wet, p4, p7)
  rev2:a = nreverb((a2 * 1.5) * wet, p4, p7)
  out1:a = tone(rev1, p6)
  out2:a = tone(rev2, p6)
  zawm out1 + out2, iout
endin

instr 4
  // ||||||||||  Flute 1  Range of Flute  B3-D7 (7.11-11.02)
  // Range of Piece  D4-C6 (8.02-10.00)
  dur:i = abs(p3)                        // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.003 : 0.5)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                            // tied note starts at amp ramp
  // variable tables
  atkfn:i = 26                           // attack
  decfn:i = 28                           // decay
  cutfn:i = 31                           // high partials trim
  brthfn:i = 29                          // breath
  vdfn:i = 30                            // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(10.00)
  maxat:i = octpch(8.02)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  att = (p3 < 0.4 ? (p3 * 0.1) : att)
  // decay
  octdc:i = octpch(p5)
  mndc:i = octpch(10.00)
  mxdc:i = octpch(8.02)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  dec = (p3 < 0.4 ? (p3 * 0.1) : dec)
  // peak/swell
  iout:i = 4                             // to EQ Instr 92
  rise:i = dur * p8                      // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                              // tied note phase
  i2:i = -1                              // vibrato phase
  dclk:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick envelope
  // amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, dur - 0.7, iamp, dec, iamp)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato
expr:
  rise = (p8 > 0 ? rise : att)
  fall:i = dur - rise
  p7 = ((p7 + p4) > 0 ? p7 : -p4)
  slur:a = linseg:a(0, rise, p7, fall, 0) // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(8.02)
  maxvd:i = octpch(10.00)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 2.5, p9, 25, 0.25) // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(8.02)
  mxbr:i = octpch(10.00)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.5, 0.2, 0.9, p3 - 0.16, 0.5, 0.02, 0)
  env2:k = linseg:k(0, 0.001, 0.1, p3 - 0.002, 0.1, 0.001, 0)
  flow:a = pinkish(env1 * (p7 * 0.02))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(8.02)
  imax:i = octpch(10.00)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr 92
play:                                    // waveform tables
  flu1:a = oscil3:a((amp + slur), pch, 5, i1)
  flu2:a = oscil3:a((amp + slur), pch, 6, i1)
  flu3:a = oscil3:a((amp + slur), pch, 7, i1)
  flu4:a = oscil3:a((amp + slur), pch, 8, i1)
  flu5:a = oscil3:a((amp + slur), pch, 9, i1)
  flu6:a = oscil3:a((amp + slur), pch, 10, i1)
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1)
  zawm (sig * 2.5) + asum * env2 * dclk, iout

endin

instr 5
  // ||||||||||  Flute 2  Range of Flute  B3-D7 (7.11-11.02)
  // Range of Piece  ????
  dur:i = abs(p3)                        // absolute duration value
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = (p6=0 ? 0.003 : 0.5)
  // portamento:glissando from P6 pitch, minimal pitch ramp when P6=0
  iamp:i = p4                            // tied note starts at amp ramp
  // variable tables
  atkfn:i = 26                           // attack
  decfn:i = 28                           // decay
  cutfn:i = 31                           // high partials trim
  brthfn:i = 29                          // breath
  vdfn:i = 30                            // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(10.00)
  maxat:i = octpch(8.02)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  att = (p3 < 0.4 ? (p3 * 0.1) : att)
  // decay
  octdc:i = octpch(p5)
  mndc:i = octpch(10.00)
  mxdc:i = octpch(8.02)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  dec = (p3 < 0.4 ? (p3 * 0.1) : dec)
  // peak/swell
  iout:i = 5                             // to EQ Instr 92
  rise:i = dur * p8                      // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                              // tied note phase
  i2:i = -1                              // vibrato phase
  dclk:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick envelope
  // amplitude ramp
  amp:a = linseg:a(iamp, att, iamp, dur - 0.7, iamp, dec, iamp)
  // pitch
pitch:
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // expression
  // rise/fall, vibrato
expr:
  rise = (p8 > 0 ? rise : att)
  fall:i = dur - rise
  p7 = ((p7 + p4) > 0 ? p7 : -p4)
  slur:a = linseg:a(0, rise, p7, fall, 0) // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(8.02)
  maxvd:i = octpch(10.00)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:a = oscili:a(vibd * 2.5, p9, 25, 0.25) // vibrato depth, speed, table, phase
  vib = vib + 0.5
  // breath
  octbr:i = octpch(p5)
  mnbr:i = octpch(8.02)
  mxbr:i = octpch(10.00)
  rngbr:i = mnbr - mxbr
  ndxbr:i = (octbr - mnbr) / rngbr
  brth:i = tablei:i(ndxbr, brthfn, 1)
  env1:k = linseg:k(0, 0.06, 0.5, 0.2, 0.9, p3 - 0.16, 0.5, 0.02, 0)
  env2:k = linseg:k(0, 0.001, 0.1, p3 - 0.002, 0.1, 0.001, 0)
  flow:a = pinkish(env1 * (p7 * 0.02))
  asum:a = (brth + flow + env1) * vib
  slur = (slur * vib) + asum
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(8.02)
  imax:i = octpch(10.00)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr 92
play:                                    // waveform tables
  flu1:a = oscil3:a((amp + slur), pch, 5, i1)
  flu2:a = oscil3:a((amp + slur), pch, 6, i1)
  flu3:a = oscil3:a((amp + slur), pch, 7, i1)
  flu4:a = oscil3:a((amp + slur), pch, 8, i1)
  flu5:a = oscil3:a((amp + slur), pch, 9, i1)
  flu6:a = oscil3:a((amp + slur), pch, 10, i1)
  sig:a = butterlp((flu1 + flu2 + flu3 + flu4 + flu5 + flu6), cut, 1)
  zawm (sig * 2.5) + asum * env2 * dclk, iout
endin

instr 6
  // ||||||||||  Bass   Total Range  G1-E4 (5.07-9.04)
  // Range of Piece  G2-A3 (6.07-7.09)

  dur:i = abs(p3)                        // absolute duration value
  ipch:i = cpspch(p5)
  kpch:k = ipch
  iamp:i = p4                            // tied note starts at amp ramp
  // variable tables
  atkfn:i = 26                           // attack
  decfn:i = 28                           // decay
  cutfn:i = 32                           // high partials trim
  vdfn:i = 30                            // vibrato depth
  // attack
  octat:i = octpch(p5)
  minat:i = octpch(7.09)
  maxat:i = octpch(6.07)
  rngat:i = minat - maxat
  ndxat:i = (octat - minat) / rngat
  att:i = tablei:i(ndxat, atkfn, 1)
  // decay
  octdc:i = octpch(p5)
  mndc:i = octpch(6.07)
  mxdc:i = octpch(7.09)
  rngdc:i = mndc - mxdc
  ndxd:i = dur
  ndxdc:i = ndxd + (octdc - mndc) / rngdc
  dec:i = tablei:i(ndxdc, decfn, 1)
  // peak/swell
  iout:i = 6                             // to EQ Instr 95
  rise:i = dur * p7                      // 0.1 = decresendo, 0.9 = crescendo, 0.5 = peak in middle
  i1:i = -1                              // tied note phase
  i2:i = -1                              // vibrato phase
  dclk:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick envelope
  // amplitude ramp
  kamp:k = linseg:k(iamp, att, iamp, dur - 0.6, iamp, dec, iamp)
  // expression
  // rise/fall, vibrato
expr:
  rise = (p7 > 0 ? rise : att)
  fall:i = dur - rise
  p6 = ((p6 + p4) > 0 ? p6 : -p4)
  slur:k = linseg:k(0, rise, p6, fall, 0) // make vibrato
  // vibrato depth
  octvd:i = octpch(p5)
  minvd:i = octpch(6.07)
  maxvd:i = octpch(7.09)
  rngvd:i = minvd - maxvd
  ndxvd:i = (octvd - minvd) / rngvd
  vibd:i = tablei:i(ndxvd, vdfn, 1)
  vib:k = oscili:k(vibd * 3.5, p8, 25, 0.25) // vibrato depth, speed, table, phase
  vib = vib + 0.5
  slur = slur * vib
  // high partial trim
  oct:i = octpch(p5)
  imin:i = octpch(6.07)
  imax:i = octpch(7.09)
  range:i = imin - imax
  ndex:i = (oct - imin) / range
  cut:i = tablei:i(ndex, cutfn, 1)
  // play
  // output to EQ instr
play:                                    // waveform tables
  bs1:a = pluck(kamp + slur, kpch, ipch, 19, 3, 0)
  bs2:a = pluck(kamp + slur, kpch, ipch, 20, 3, 0)
  bs3:a = pluck(kamp + slur, kpch, ipch, 21, 3, 0)
  bs4:a = pluck(kamp + slur, kpch, ipch, 22, 3, 0)
  bs5:a = pluck(kamp + slur, kpch, ipch, 23, 3, 0)
  bs6:a = pluck(kamp + slur, kpch, ipch, 24, 3, 0)
  sig:a = butterlp((bs1 + bs2 + bs3 + bs4 + bs5 + bs6), cut, 1) // add tables, trim high partials
  zawm (sig * 1.5) * dclk, iout
endin

instr 92
  // ||||||||||  EQ 1  Flute 1
  lg1:i = p4                             // low gain1
  lg2:i = p5                             // low gain2
  img:i = p6                             // mid gain
  hg1:i = p7                             // high gain1
  hg2:i = p8                             // high gain2

  iin:i = p9
  iout:i = p10                           // to Reverb Instr 97 Left

  lc1:i = table:i(0, 33)
  lc2:i = table:i(1, 33)
  hc1:i = table:i(2, 33)
  hc2:i = table:i(3, 33)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)           // low cut 1
  lsig2:a = butterlp(sig, lc2)           // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)  // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4) // mid cut
  hsig1:a = butterhp(sig, hc1)           // high cut 1
  hsig2:a = butterhp(sig, hc2)           // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 93
  // ||||||||||  EQ 2  Flute 2
  lg1:i = p4                             // low gain1
  lg2:i = p5                             // low gain2
  img:i = p6                             // mid gain
  hg1:i = p7                             // high gain1
  hg2:i = p8                             // high gain2

  iin:i = p9
  iout:i = p10                           // to Reverb Instr 97 Right

  lc1:i = table:i(0, 34)
  lc2:i = table:i(1, 34)
  hc1:i = table:i(2, 34)
  hc2:i = table:i(3, 34)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)           // low cut 1
  lsig2:a = butterlp(sig, lc2)           // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)  // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4) // mid cut
  hsig1:a = butterhp(sig, hc1)           // high cut 1
  hsig2:a = butterhp(sig, hc2)           // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 94
  // ||||||||||  EQ 4  Bass

  lg1:i = p4                             // low gain1
  lg2:i = p5                             // low gain2
  img:i = p6                             // mid gain
  hg1:i = p7                             // high gain1
  hg2:i = p8                             // high gain2

  iin:i = p9
  iout:i = p10                           // to Reverb Instr 98 Right

  lc1:i = table:i(0, 35)
  lc2:i = table:i(1, 35)
  hc1:i = table:i(2, 35)
  hc2:i = table:i(3, 35)

  sig:a = zar(iin)
  lsig1:a = butterlp(sig, lc1)           // low cut 1
  lsig2:a = butterlp(sig, lc2)           // low cut 2
  temp:a = butterhp(sig, lg2 - lc2 / 4)  // mid range temp
  msig:a = butterlp(temp, hg1 + hc1 / 4) // mid cut
  hsig1:a = butterhp(sig, hc1)           // high cut 1
  hsig2:a = butterhp(sig, hc2)           // high cut 2

  // mac opcode multiplies & accumulates signals
  aout:a = mac(lg1, lsig1, lg2, lsig2, img, msig, hg1, hsig1, hg2, hsig2)
  zawm aout, iout
endin

instr 97
  // ||||||||||  REVERB 1 Flute 1 Left
  // Flute 2 Right
  inL:i = p4
  inR:i = p5
  ioutL:i = p6                           // to Mixer Instr 100 Channel 3
  ioutR:i = p7                           // to Mixer Instr 100 Channel 4

  rvbtimeL:i = p8
  rvbtimeR:i = p9
  wetL:i = p10
  dryL:i = 1 - p10
  wetR:i = p11
  dryR:i = 1 - p11
  hfrollL:i = p12                        // low pass filter: high frequency rolloff
  hfrollR:i = p13
  hfdiffL:i = p14                        // high frequency diffusion
  hfdiffR:i = p15
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope

  sigL:a = zar(inL)                      // Flute 1
  sigR:a = zar(inR)                      // Flute 2

  outrevL:a = nreverb(sigL * wetL, p8, p14)
  outrevR:a = nreverb(sigR * wetR, p9, p15)
  aoutL:a = tone(outrevL, p12)
  aoutR:a = tone(outrevR, p13)
  zawm (aoutL + (sigL * dryL)) * dclk, ioutL
  zawm (aoutR + (sigR * dryR)) * dclk, ioutR
endin

instr 98
  // ||||||||||  REVERB 2 Bass
  iin:i = p4
  iout:i = p5                            // to Mixer Instr 100 Channel 6
  rvbtime:i = p6
  wet:i = p7
  dry:i = 1 - p7
  hfroll:i = p8                          // low pass filter: high frequency rolloff
  hfdiff:i = p9                          // high frequency diffusion
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope
  sig:a = zar(iin)                       // Bass
  outrev:a = nreverb(sig * wet, p6, p9)
  aout:a = tone(outrev, p8)
  zawm (aout + (sig * dry)) * dclk, iout
endin

instr 100
  // |||||||||| MIXER  6 in, 2 out

  // |||||||||| Gliss Instruments
  // channel 1
  a1:a = zar(p4)                         // IN Gliss 1 |
  gLR1:i = p5                            // gain |
  // channel 2
  a2:a = zar(p6)                         // IN Gliss 2 |
  gLR2:i = p7                            // gain |
  // channel 3
  a3:a = zar(p8)                         // IN Gliss 3 |
  gLR3:i = p9                            // gain |

  // |||||||||| 2 Part Canon
  // channel 4
  a4:a = zar(p10)                        // IN Flute 1 |
  gL4:i = p11 * p12                      // gain |
  gR4:i = p11 * (1 - p12)                // PAN 1=left, 0=right |
  // channel 5
  a5:a = zar(p13)                        // IN Flute 2 |
  gL5:i = p14 * p15                      // gain |
  gR5:i = p14 * (1 - p15)                // PAN 1=left, 0=right |

  // |||||||||| Bass
  // channel 6
  a6:a = zar(p16)                        // IN Bass |
  gL6:i = p17 * p18                      // gain |
  gR6:i = p17 * (1 - p18)                // PAN 1=left, 0=right |

  // mac opcode multiplies & accumulates signals
  outL:a = mac(gLR1, a1, gLR2, a2, gLR3, a3, gL4, a4, gL5, a5, gL6, a6)
  outR:a = mac(gLR1, a1, gLR2, a2, gLR3, a3, gR4, a4, gR5, a5, gR6, a6)
  outs (outL / 4312)*0.422, (outR / 4312)*0.422
  zacl 0, 20                             // clear audio channels 0 to 20
endin
</CsInstruments>
<CsScore>
i 1999 0 172  // stops after 172 seconds

// INSTRUMENT 1
// ||||||||||Gliss 1

// INSTRUMENT 2
// ||||||||||Gliss 2

// INSTRUMENT 3
// ||||||||||Gliss 3

// INSTRUMENTS 4 & 5
// ||||||||||Flute Tables

// INSTRUMENT 6
// ||||||||||Bass Tables

// VIBRATO
// Start Size GEN

// VARIABLE TABLES

// ++++ATTACK - Flutes
// Start Size GEN High Table Low
//     Pitch  Size Pitch (shorter time for high pitch)

// ++++ATTACK - Bass
// Start Size GEN High Table Low
//     Pitch  Size Pitch
// ++++DECAY - Flutes, Bass
// Start Size GEN High Table Low
//     Pitch  Size Pitch
// ++++HIGH PARTIALS TRIM
//  Start Size GEN Low Table       High
//     Pitch Segment      Pitch
// ++++BREATH NOISE - Flutes
// Start Size GEN Low Table High
// Pitch Size Pitch
// ++++VIBRATO DEPTH - Flutes, Bass
//  Start Table GEN Low Table       High
//   Size  Pitch Segment      Pitch

// TEMPO = 100, Ritard at end
t 0 100 159 100 161 76 161.75 25 163 17 164 10

// |||||||||| 3 Glissando Instruments

//Instr Start Dur   Rtime Wet Roll Diff harm1 harm2 att rel
i 1     0     63    0.5   .4  2000 .5   1     4     .1  4
i 1     .25   12.75 2.5   .5  2000 .5   4     1     .5  2
i 1     3     160    0.5   .4  2000 .5   1     4     .1  4
i 1     5.25  27.75 2.5   .5  2000 .5   4     1     .5  2
i 1     38    54    0.5   .3  2000 .5   1     4     .1  5
i 1     75.75 27.25 1.5   .4  2000 .3   4     1     .5  4
i 1     143   9     0.5   .3  2000 .5   1     4     .1  5
i 1     61    79.25 1.0   .4  2000 .3   4     1     .5  4

i 2 1   162 0.5 .4 2000 .5 1 4 .1 4
i 2 2   16 .   .5 2000 .5 4 1 .5 2
i 2 34  19 .   .4 2000 .5 1 4 .1 4
i 2 60  23 .   .5 2000 .5 4 1 .5 2
i 2 80  43 .   .3 2000 .5 1 4 .1 5
i 2 115 7  .   .5 2000 .3 4 1 .5 4
i 2 123 19 .   .3 2000 .5 1 4 .1 5
i 2 143 9  .   .5 2000 .3 4 1 .5 4

i 3 3  36 2.5 .5 2000 .5 1 3 .3 5
i 3 7  136 1.5 .3 2000 .5 3 1 .3 3
i 3 83 40 1.0 .5 2000 .5 1 3 .3 5
i 3 87 36 0.5 .3 2000 .5 3 1 .3 3

// |||||||||| INSTR 4 Flute 1
// p1 p2 p3 p4 p5 p6 p7 p8 p9
// Instr    Start Dur Amp Pitch Pitch Amp Peak Vibrato
// From Swell Time Speed
i 4 0.52   0.41  50 9.09  0   2000 .35 0.5
i 4 1.03   0.48  50 9.09  0   <    .   .
i 4 1.52   0.42  50 9.07  0   <    .   .
i 4 2.04   0.15  50 9.09  0   <    .   .
i 4 2.31   0.41  50 9.04  0   <    .   .
i 4 2.81   0.15  50 9.00  0   <    .   .
i 4 3.08   0.41  50 9.02  0   <    .   .
i 4 3.58   0.75  50 9.03  pp5 <    .7  2.5
i 4 4.60   -0.23 20 8.09  0   <    .5  0.5
i 4 +      -0.15 20 9.00  0   <    .   .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      -0.23 20 9.00  0   <    .   .
i 4 +      0.42  50 8.09  0   <    .35 .
i 4 6.13   0.50  50 9.00  0   <    .   .
i 4 6.64   0.42  50 8.09  0   <    .   .
i 4 7.17   0.41  50 8.07  0   <    .   .
i 4 7.68   0.41  50 8.09  0   <    .   .
i 4 8.70   0.41  50 9.00  0   <    .   .
i 4 9.20   0.50  50 9.00  0   <    .   .
i 4 9.72   0.41  50 9.02  0   <    .   .
i 4 10.23  -0.16 20 9.00  0   <    .5  .
i 4 +      -0.23 20 8.04  0   <    .   .
i 4 +      -0.23 20 8.07  0   <    .   .
i 4 +      0.15  50 8.09  0   <    .   .
i 4 11.25  0.42  50 8.07  0   <    .35 .
i 4 11.78  1.25  50 8.11  pp5 3375 .7  .
i 4 14.32  0.50  50 8.07  0   <    .35 .
i 4 14.84  0.41  50 8.04  0   <    .   .
i 4 15.35  0.42  50 8.02  0   <    .   .
i 4 15.86  0.42  50 8.04  0   <    .   .
i 4 17.40  0.49  50 9.04  0   <    .   .
i 4 17.91  0.42  50 8.11  0   <    .   .
i 4 18.42  0.75  50 8.09  0   <    .   2.5
i 4 19.45  0.41  50 8.11  0   <    .   0.5
i 4 19.96  1.26  50 8.07  0   <    .   3.0
i 4 22.52  0.75  50 8.04  0   <    .   2.5
i 4 23.54  0.42  50 8.11  0   <    .   0.5
i 4 24.07  0.41  50 8.09  0   <    .   .
i 4 25.07  -0.24 20 9.09  0   <    .5  .
i 4 +      0.15  50 9.07  0   <    .35 .
i 4 25.6   -0.23 20 9.09  0   <    .5  .
i 4 +      -0.23 20 10.00 0   <    .   .
i 4 +      -0.23 20 9.11  0   <    .   .
i 4 +      0.16  50 9.09  0   <    .35 .
i 4 26.62  -0.23 20 9.04  0   <    .5  .
i 4 +      -0.15 20 9.09  0   <    .   .
i 4 +      0.42  50 9.11  0   <    .35 .
i 4 27.65  0.41  50 9.02  0   <    .   .
i 4 28.16  0.57  50 9.03  pp5 <    .7  .
i 4 28.93  0.41  50 9.02  0   <    .35 .
i 4 29.44  0.15  50 9.00  0   <    .   .
i 4 29.69  0.41  50 8.11  0   <    .   .
i 4 30.20  0.41  50 8.09  0   <    .   .
i 4 30.72  0.41  50 8.11  0   <    .   .
i 4 31.24  0.74  50 8.07  0   <    .   2.5
i 4 32.26  0.41  50 8.09  0   <    .   0.5
i 4 33.28  -0.23 20 9.00  0   <    .5  .
i 4 +      0.15  50 8.11  0   <    .35 .
i 4 33.78  -0.24 20 9.00  0   <    .5  .
i 4 +      -0.23 20 9.04  0   <    .   .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      0.15  50 9.00  0   <    .35 .
i 4 34.80  0.42  50 9.09  0   <    .   .
i 4 35.33  0.74  50 9.07  0   <    .   2.5
i 4 36.36  1.25  50 9.11  pp5 <    .7  3.0
i 4 38.90  0.50  50 9.07  0   <    .35 0.5
i 4 39.42  0.41  50 9.04  0   <    .   .
i 4 39.94  0.41  50 9.02  0   <    .   .
i 4 40.43  0.42  50 9.04  0   <    .   .
i 4 41.46  0.42  50 9.09  0   <    .   .
i 4 41.97  0.50  50 9.09  0   <    .   .
i 4 42.48  0.42  50 9.07  0   <    .   .
i 4 43.00  0.15  50 9.09  0   <    .   .
i 4 43.25  0.42  50 9.04  0   <    .   .
i 4 43.77  0.15  50 9.00  0   <    .   .
i 4 44.03  0.41  50 8.11  0   <    .   .
i 4 44.55  0.57  50 8.07  0   <    .   .
i 4 45.32  -0.23 20 9.07  0   <    .5  .
i 4 +      -0.23 20 9.05  0   <    .   .
i 4 +      0.14  50 9.04  0   <    .35 .
i 4 46.07  0.42  50 9.02  0   2025 .   .
i 4 46.6   0.41  50 9.00  0   <    .   .
i 4 47.10  0.41  50 9.02  0   <    .   .
i 4 47.62  0.74  50 8.11  0   <    .   2.5
i 4 48.64  0.41  50 9.00  0   <    .   0.5
i 4 49.66  0.75  50 9.04  0   <    .   2.5
i 4 50.67  0.75  50 9.02  0   <    .   .
i 4 51.71  0.75  50 9.00  0   <    .   .
i 4 52.72  -0.24 20 8.11  0   <    .5  0.5
i 4 +      0.15  50 9.00  0   <    .35 .
i 4 53.24  1.26  50 9.02  0   <    .   3.0
i 4 54.79  -0.23 20 8.09  0   <    .5  0.5
i 4 +      0.16  50 9.00  0   <    .35 .
i 4 55.29  -0.23 20 9.04  0   <    .5  .
i 4 +      0.16  50 9.09  0   <    .35 .
i 4 55.79  0.75  50 9.07  0   <    .   2.5
i 4 56.82  0.42  50 9.09  pp5 <    .7  0.5
i 4 57.86  0.41  50 9.09  0   <    .35 .
i 4 58.37  0.48  50 9.09  0   <    .   .
i 4 58.88  0.41  50 9.07  0   <    .   .
i 4 59.38  0.16  50 9.09  0   <    .   .
i 4 59.64  0.41  50 9.04  0   <    .   .
i 4 60.16  0.15  50 9.00  0   <    .   .
i 4 60.42  -0.23 20 9.02  0   <    .5  .
i 4 +      -0.23 20 9.03  0   <    .   .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      0.14  50 9.00  0   <    .35 .
i 4 61.44  0.41  50 9.02  0   <    .   .
i 4 61.95  0.41  50 8.11  0   <    .   .
i 4 62.45  1.27  50 8.07  0   <    .   3.0
i 4 64.00  0.74  50 9.02  pp5 <    .7  2.5
i 4 65.03  0.41  50 9.04  0   <    .35 0.5
i 4 65.54  -0.23 20 9.09  0   <    .5  .
i 4 +      -0.24 20 9.11  0   <    .   .
i 4 +      -0.23 20 10.00 0   <    .   .
i 4 +      0.15  50 9.11  0   <    .35 .
i 4 66.56  0.41  50 9.09  0   <    .   .
i 4 67.08  0.74  50 9.07  0   <    .   2.5
i 4 68.08  0.75  50 9.04  0   <    .   .
i 4 69.12  0.41  50 9.03  0   <    .   0.5
i 4 69.64  0.74  50 8.11  pp5 <    .7  2.5
i 4 71.67  0.50  50 8.07  0   <    .35 0.5
i 4 72.19  0.41  50 8.04  0   <    .   .
i 4 72.69  0.42  50 8.02  0   <    .   .
i 4 73.21  0.41  50 8.04  0   <    .   .
i 4 74.24  0.41  50 9.09  0   6750 .   .
i 4 74.76  0.48  50 9.09  0   <    .   .
i 4 75.25  0.42  50 9.07  0   <    .   .
i 4 75.78  0.14  50 9.09  0   <    .   .
i 4 76.03  0.41  50 9.04  0   <    .   .
i 4 76.55  0.14  50 9.00  0   <    .   .
i 4 76.80  0.41  50 9.02  pp5 <    .7  .
i 4 77.32  0.74  50 9.03  0   <    .35 2.5
i 4 78.32  -0.24 20 8.09  0   <    .5  0.5
i 4 +      -0.15 20 9.00  0   <    .   .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      -0.24 20 9.00  0   <    .   .
i 4 +      0.41  50 8.09  0   <    .35 .
i 4 79.86  0.50  50 9.00  0   <    .   0.5
i 4 80.39  0.41  50 8.09  0   <    .   .
i 4 80.90  0.41  50 8.07  0   <    .   .
i 4 81.39  0.42  50 8.09  0   <    .   .
i 4 82.42  0.42  50 9.00  0   <    .   .
i 4 82.93  0.50  50 9.00  0   <    .   0.5
i 4 83.46  0.41  50 9.02  0   <    .   .
i 4 83.95  -0.16 20 9.00  0   <    .5  .
i 4 +      -0.23 20 8.04  0   <    .   .
i 4 +      -0.23 20 8.07  0   <    .   .
i 4 +      0.14  50 8.09  0   <    .35 .
i 4 84.99  0.41  50 8.07  0   <    .   .
i 4 85.51  1.25  50 8.11  pp5 <    .7  3.0
i 4 88.06  0.49  50 8.07  0   <    .35 0.5
i 4 88.56  0.42  50 8.04  0   <    .   .
i 4 89.08  0.41  50 8.02  0   <    .   .
i 4 89.60  0.41  50 8.04  0   <    .   .
i 4 91.12  0.50  50 9.04  0   <    .   .
i 4 91.63  0.42  50 8.11  0   <    .   .
i 4 92.15  0.75  50 8.09  0   <    .   2.5
i 4 93.17  0.42  50 8.11  0   <    .   0.5
i 4 93.70  1.25  50 8.07  pp5 <    .7  3.0
i 4 96.24  0.75  50 8.04  0   <    .35 2.5
i 4 97.28  0.41  50 8.11  0   <    .   0.5
i 4 97.8   0.41  50 8.09  0   <    .   .
i 4 98.80  -0.24 20 9.09  0   <    .5  .
i 4 +      0.14  50 9.07  0   <    .35 .
i 4 99.31  -0.24 20 9.09  0   <    .5  .
i 4 +      -0.23 20 10.00 0   <    .   .
i 4 +      -0.24 20 9.11  0   <    .   .
i 4 +      0.16  50 9.09  0   <    .35 .
i 4 100.34 -0.24 20 9.04  0   <    .5  .
i 4 100.59 -0.16 20 9.09  0   <    .   .
i 4 +      0.41  50 9.11  0   <    .35 .
i 4 101.38 0.41  50 9.02  0   <    .   .
i 4 101.89 0.57  50 9.03  pp5 <    .7  .
i 4 102.66 0.41  50 9.02  0   <    .35 .
i 4 103.16 0.15  50 9.00  0   <    .   .
i 4 103.41 0.42  50 8.11  0   <    .   .
i 4 103.92 0.42  50 8.09  0   <    .   .
i 4 104.43 0.42  50 8.11  0   <    .   .
i 4 104.96 0.75  50 8.07  0   <    .   2.5
i 4 105.98 0.41  50 8.09  0   <    .   0.5
i 4 106.99 -0.24 20 9.00  0   <    .5  .
i 4 +      0.14  50 8.11  0   <    .35 .
i 4 107.52 -0.23 20 9.00  0   <    .5  .
i 4 +      -0.23 20 9.04  0   <    .   .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      0.15  50 9.00  0   <    .35 .
i 4 108.55 0.41  50 9.09  0   <    .   .
i 4 109.06 0.74  50 9.07  0   <    .   2.5
i 4 110.08 1.25  50 9.11  pp5 <    .7  3.0
i 4 112.64 0.48  50 9.07  0   <    .35 0.5
i 4 113.16 0.41  50 9.04  0   <    .   .
i 4 113.65 0.42  50 9.02  0   <    .   .
i 4 114.17 0.41  50 9.04  0   <    .   .
i 4 115.19 0.42  50 9.09  0   <    .   .
i 4 115.70 0.50  50 9.09  0   <    .   .
i 4 116.23 0.41  50 9.07  0   <    .   .
i 4 116.74 0.14  50 9.09  0   <    .   .
i 4 117    0.41  50 9.04  0   <    .   .
i 4 117.49 0.16  50 9.00  0   <    .   .
i 4 117.76 0.41  50 8.11  0   <    .   .
i 4 118.28 0.57  50 8.07  0   <    .   .
i 4 119.04 -0.23 20 9.07  0   <    .5  .
i 4 +      -0.23 20 9.05  0   <    .5  .
i 4 +      0.16  50 9.04  0   <    .35 .
i 4 119.81 0.41  50 9.02  0   <    .   .
i 4 120.32 0.41  50 9.00  0   <    .   .
i 4 120.83 0.41  50 9.02  0   <    .   .
i 4 121.35 0.74  50 8.11  0   <    .   2.5
i 4 122.37 0.41  50 9.00  0   <    .   0.5
i 4 123.39 0.75  50 9.04  0   <    .   2.5
i 4 124.42 0.74  50 9.02  0   <    .   .
i 4 125.44 0.75  50 9.00  0   <    .   .
i 4 126.45 -0.24 20 8.11  0   <    .5  0.5
i 4 +      0.16  50 9.00  0   <    .35 .
i 4 126.97 1.26  50 9.02  0   <    .   3.0
i 4 128.50 -0.24 20 8.09  0   <    .5  0.5
i 4 +      0.14  50 9.00  0   <    .35 .
i 4 129.02 -0.23 20 9.04  0   <    .5  .
i 4 +      0.16  50 9.09  0   <    .35 .
i 4 129.54 0.74  50 9.07  0   <    .   2.5
i 4 130.56 0.41  50 9.09  pp5 <    .7  0.5
i 4 131.57 0.42  50 9.09  0   <    .35 .
i 4 132.10 0.48  50 9.09  0   <    .   .
i 4 132.59 0.42  50 9.07  0   <    .   .
i 4 133.12 0.15  50 9.09  0   <    .   .
i 4 133.38 0.41  50 9.04  0   <    .   .
i 4 133.89 0.14  50 9.00  0   <    .   .
i 4 134.13 -0.24 20 9.02  0   <    .5  .
i 4 +      -0.23 20 9.03  0   <    .   .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      0.14  50 9.00  0   <    .35 .
i 4 135.16 0.41  50 9.02  0   <    .   .
i 4 135.67 0.42  50 8.11  0   <    .   .
i 4 136.2  1.25  50 8.07  0   <    .   3.0
i 4 137.72 0.75  50 9.02  0   <    .   2.5
i 4 138.75 0.41  50 9.04  0   <    .   0.5
i 4 139.26 -0.23 20 9.09  0   <    .5  .
i 4 +      -0.23 20 9.11  0   <    .   .
i 4 +      -0.23 20 10.00 0   <    .   .
i 4 +      0.16  50 9.11  0   <    .35 .
i 4 140.27 0.42  50 9.09  0   <    .   .
i 4 140.80 0.74  50 9.07  0   <    .   2.5
i 4 141.81 0.75  50 9.04  0   <    .   .
i 4 142.85 0.41  50 9.03  0   <    .   0.5
i 4 143.36 1.51  50 8.11  0   <    .   3.0
i 4 145.41 0.48  50 8.07  0   <    .   0.5
i 4 145.92 0.41  50 8.04  0   <    .   .
i 4 146.43 0.41  50 8.02  0   <    .   .
i 4 146.93 0.42  50 8.04  0   <    .   .
i 4 147.96 0.41  50 9.09  0   <    .   .
i 4 148.48 0.49  50 9.09  0   <    .   .
i 4 148.99 0.41  50 9.07  0   <    .   .
i 4 149.50 0.15  50 9.09  0   <    .   .
i 4 149.75 0.42  50 9.04  0   <    .   .
i 4 150.28 0.14  50 9.00  0   <    .   .
i 4 150.51 0.42  50 9.02  0   <    .   .
i 4 151.03 0.75  50 9.03  pp5 <    .7  2.5
i 4 152.05 -0.24 20 8.09  0   <    .35 0.5
i 4 +      -0.14 20 9.00  0   <    .5  .
i 4 +      -0.23 20 9.02  0   <    .   .
i 4 +      -0.23 20 9.00  0   <    .   .
i 4 +      0.41  50 8.09  0   <    .35 .
i 4 153.60 0.48  50 9.00  0   <    .   .
i 4 154.11 0.41  50 8.09  0   <    .   .
i 4 154.63 0.41  50 8.07  0   <    .   .
i 4 155.14 0.41  50 8.09  0   <    .   .
i 4 156.15 0.42  50 9.00  0   <    .   .
i 4 156.67 0.49  50 9.00  0   <    .   .
i 4 157.17 0.42  50 9.02  0   <    .   .
i 4 157.68 -0.16 20 9.00  0   <    .5  .
i 4 +      -0.23 20 8.04  0   <    .   .
i 4 +      -0.23 20 8.07  0   <    .   .
i 4 +      0.14  50 8.09  0   <    .35 .
i 4 158.72 0.41  50 8.07  0   <    .   .
i 4 159.24 1.25  50 8.11  pp5 1350 .7  3.0
i 4 161.78 -0.50 20 8.07  0   2700 .5  4.0
i 4 +      -0.41 20 8.04  pp5 2025 .7  4.5
i 4 +      -0.42 20 8.02  0   2025 .4  5.0
i 4 +      0.41  20 8.04  0   675  .1  6.0

// |||||||||| INSTR 5 Flute 2
// p1 p2 p3 p4 p5 p6 p7 p8 p9
// Instr    Start Dur Amp Pitch Pitch Amp Peak Vibrato
// From Swell Time Speed
i 5 8.704  0.41  50 9.09  0   2000 .35 0.5
i 5 9.216  0.49  50 9.09  0   <    .   .
i 5 9.719  0.42  50 9.07  0   <    .   .
i 5 10.24  0.14  50 9.09  0   <    .   .
i 5 10.48  0.42  50 9.04  0   <    .   .
i 5 10.99  0.16  50 9.00  0   <    .   .
i 5 11.26  0.41  50 9.02  0   <    .   .
i 5 11.77  0.75  50 9.03  pp5 <    .7  2.5
i 5 12.79  -0.24 20 8.09  0   <    .5  0.5
i 5 +      -0.16 20 9.00  0   <    .   .
i 5 +      -0.24 20 9.02  0   <    .   .
i 5 +      -0.23 20 9.00  0   <    .   .
i 5 +      0.41  50 8.09  0   <    .35 .
i 5 14.33  0.49  50 9.00  0   <    .   .
i 5 14.85  0.41  50 8.09  0   <    .   .
i 5 15.36  0.41  50 8.07  0   <    .   .
i 5 15.88  0.41  50 8.09  0   <    .   .
i 5 16.89  0.41  50 9.00  0   <    .   .
i 5 17.41  0.48  50 9.00  0   <    .   .
i 5 17.92  0.41  50 9.02  0   <    .   .
i 5 18.42  -0.16 20 9.00  0   <    .5  .
i 5 +      -0.23 20 8.04  0   <    .   .
i 5 +      -0.23 20 8.07  0   <    .   .
i 5 +      0.15  50 8.09  0   <    .35 .
i 5 19.46  0.41  50 8.07  0   <    .   .
i 5 19.95  1.27  50 8.11  pp5 3375 .7  .
i 5 22.53  0.48  50 8.07  0   <    .35 .
i 5 23.04  0.41  50 8.04  0   <    .   .
i 5 23.55  0.41  50 8.02  0   <    .   .
i 5 24.06  0.41  50 8.04  0   <    .   .
i 5 25.60  0.48  50 9.04  0   <    .   .
i 5 26.10  0.42  50 8.11  0   <    .   .
i 5 26.61  0.75  50 8.09  0   <    .   2.5
i 5 27.63  0.42  50 8.11  0   <    .   0.5
i 5 28.16  1.26  50 8.07  0   <    .   3.0
i 5 30.72  0.74  50 8.04  0   <    .   2.5
i 5 31.75  0.41  50 8.11  0   <    .   0.5
i 5 32.26  0.41  50 8.09  0   <    .   .
i 5 33.28  -0.23 20 9.09  0   <    .5  .
i 5 +      0.15  50 9.07  0   <    .35 .
i 5 33.79  -0.23 20 9.09  0   <    .5  .
i 5 +      -0.23 20 10.00 0   <    .   .
i 5 +      -0.24 20 9.11  0   <    .   .
i 5 +      0.15  50 9.09  0   <    .35 .
i 5 34.81  -0.23 20 9.04  0   <    .5  .
i 5 +      -0.15 20 9.09  0   <    .   .
i 5 +      0.41  50 9.09  0   <    .35 .
i 5 35.84  0.41  50 9.02  0   <    .   .
i 5 36.36  0.57  50 9.03  pp5 <    .7  .
i 5 37.12  0.41  50 9.02  0   <    .35 .
i 5 37.62  0.16  50 9.00  0   <    .   .
i 5 37.87  0.42  50 8.11  0   <    .   .
i 5 38.39  0.42  50 8.09  0   <    .   .
i 5 38.92  0.41  50 8.11  0   <    .   .
i 5 39.43  0.74  50 8.07  0   <    .   2.5
i 5 40.44  0.41  50 8.09  0   <    .   0.5
i 5 41.47  -0.23 20 9.00  0   <    .5  .
i 5 +      0.16  50 8.11  0   <    .35 .
i 5 41.99  -0.23 20 9.00  0   <    .5  .
i 5 +      -0.24 20 9.04  0   <    .   .
i 5 +      -0.23 20 9.02  0   <    .   .
i 5 +      0.15  50 9.00  0   <    .35 .
i 5 43.00  0.41  50 9.09  0   <    .   .
i 5 43.52  0.74  50 9.07  0   <    .   2.5
i 5 44.53  1.27  50 9.11  pp5 <    .7  3.0
i 5 47.09  0.50  50 9.07  0   <    .35 0.5
i 5 47.60  0.42  50 9.04  0   <    .   .
i 5 48.11  0.42  50 9.02  0   <    .   .
i 5 48.64  0.41  50 9.04  0   <    .   .
i 5 49.65  0.42  50 9.09  0   <    .   .
i 5 50.18  0.48  50 9.09  0   <    .   .
i 5 50.67  0.42  50 9.07  0   <    .   .
i 5 51.2   0.15  50 9.09  0   <    .   .
i 5 51.44  0.42  50 9.04  0   <    .   .
i 5 51.97  0.14  50 9.00  0   <    .   .
i 5 52.23  0.41  50 8.11  0   <    .   .
i 5 52.72  0.58  50 8.07  0   <    .   .
i 5 53.51  -0.23 20 9.07  0   <    .5  .
i 5 +      -0.23 20 9.05  0   <    .   .
i 5 +      0.15  50 9.04  0   <    .35 .
i 5 54.27  0.41  50 9.02  0   2025 .   .
i 5 54.77  0.42  50 9.00  0   <    .   .
i 5 55.29  0.41  50 9.02  0   <    .   .
i 5 55.79  0.75  50 8.11  0   <    .   2.5
i 5 56.84  0.41  50 9.00  0   <    .   0.5
i 5 57.85  0.75  50 9.04  0   <    .   2.5
i 5 58.88  0.74  50 9.02  0   <    .   .
i 5 59.91  0.74  50 9.00  0   <    .   .
i 5 60.92  -0.23 20 8.11  0   <    .5  0.5
i 5 +      0.14  50 9.00  0   <    .35 .
i 5 61.44  1.25  50 9.02  0   <    .   3.0
i 5 62.97  -0.23 20 8.09  0   <    .5  0.5
i 5 +      0.15  50 9.00  0   <    .35 .
i 5 63.47  -0.24 20 9.04  0   <    .5  .
i 5 +      0.14  50 9.09  0   <    .35 .
i 5 63.99  0.75  50 9.07  0   <    .   2.5
i 5 65.01  0.42  50 9.09  0   <    .   0.5
i 5 66.05  0.41  50 9.09  0   <    .   .
i 5 66.55  0.50  50 9.09  0   <    .   .
i 5 67.06  0.42  50 9.07  0   <    .   .
i 5 67.58  0.15  50 9.09  0   <    .   .
i 5 67.83  0.42  50 9.04  0   <    .   .
i 5 68.35  0.15  50 9.00  0   <    .   .
i 5 68.60  -0.23 20 9.02  0   <    .5  .
i 5 +      -0.23 20 9.03  0   <    .   .
i 5 +      -0.23 20 9.02  0   <    .   .
i 5 +      0.15  50 9.00  0   <    .35 .
i 5 69.63  0.41  50 9.02  0   <    .   .
i 5 70.15  0.41  50 8.11  0   <    .   .
i 5 70.66  1.25  50 8.07  0   <    .   3.0
i 5 72.19  0.75  50 9.02  0   <    .   2.5
i 5 73.22  0.41  50 9.04  0   <    .   0.5
i 5 73.72  -0.23 20 9.09  0   <    .5  .
i 5 +      -0.23 20 9.11  0   <    .   .
i 5 +      -0.23 20 10.00 0   <    .   .
i 5 +      0.15  50 9.11  0   <    .35 .
i 5 74.74  0.42  50 9.09  0   <    .   .
i 5 75.25  0.75  50 9.07  0   <    .   2.5
i 5 76.27  0.75  50 9.04  0   <    .   .
i 5 77.31  0.41  50 9.03  0   <    .   0.5
i 5 77.82  0.75  50 8.11  0   <    .   2.5
i 5 79.86  0.50  50 8.07  0   <    .   0.5
i 5 80.37  0.42  50 8.04  0   <    .   .
i 5 80.89  0.41  50 8.02  0   <    .   .
i 5 81.41  0.41  50 8.04  0   <    .   .
i 5 82.44  0.41  50 9.09  0   <    .   .
i 5 82.94  0.49  50 9.09  0   6750 .   .
i 5 83.46  0.41  50 9.07  0   <    .   .
i 5 83.96  0.15  50 9.09  0   <    .   .
i 5 84.23  0.41  50 9.04  0   <    .   .
i 5 84.74  0.14  50 9.00  0   <    .   .
i 5 84.99  0.41  50 9.02  0   <    .   .
i 5 85.50  0.75  50 9.03  pp5 <    .7  2.5
i 5 86.51  -0.24 20 8.09  0   <    .5  0.5
i 5 +      -0.14 20 9.00  0   <    .   .
i 5 +      -0.23 20 9.02  0   <    .   .
i 5 +      -0.23 20 9.00  0   <    .   .
i 5 +      0.41  50 8.09  0   <    .35 .
i 5 88.06  0.49  50 9.00  0   <    .   .
i 5 88.58  0.41  50 8.09  0   <    .   .
i 5 89.09  0.41  50 8.07  0   <    .   .
i 5 89.6   0.41  50 8.09  0   <    .   .
i 5 90.61  0.42  50 9.00  0   <    .   .
i 5 91.12  0.50  50 9.02  0   <    .   .
i 5 91.64  0.41  50 9.02  0   <    .   .
i 5 92.15  -0.16 20 9.00  0   <    .5  .
i 5 +      -0.23 20 8.04  0   <    .   .
i 5 +      -0.23 20 8.07  0   <    .   .
i 5 +      0.14  50 8.09  0   <    .35 .
i 5 93.17  0.42  50 8.07  0   <    .   .
i 5 93.70  1.25  50 8.11  pp5 <    .7  3.0
i 5 96.25  0.49  50 8.07  0   <    .35 0.5
i 5 96.77  0.41  50 8.04  0   <    .   .
i 5 97.27  0.42  50 8.02  0   <    .   .
i 5 97.79  0.41  50 8.04  0   <    .   .
i 5 99.33  0.48  50 9.04  0   <    .   .
i 5 99.84  0.41  50 8.11  0   <    .   .
i 5 100.36 0.74  50 8.09  0   <    .   2.5
i 5 101.36 0.42  50 8.11  0   <    .   0.5
i 5 101.89 1.25  50 8.07  pp5 <    .7  .
i 5 104.45 0.74  50 8.04  0   <    .35 2.5
i 5 105.48 0.41  50 8.11  0   <    .   0.5
i 5 105.99 0.41  50 8.09  0   <    .   .
i 5 107.01 -0.23 20 9.09  0   <    .5  .
i 5 +      0.15  50 9.07  0   <    .35 .
i 5 107.51 -0.24 20 9.09  0   <    .5  .
i 5 +      -0.23 20 10.00 0   <    .   .
i 5 +      -0.24 20 9.11  0   <    .   .
i 5 +      0.16  50 9.09  0   <    .35 .
i 5 108.55 -0.23 20 9.04  0   <    .   .
i 5 +      -0.14 20 9.09  0   <    .5  .
i 5 +      0.42  50 9.11  0   <    .35 .
i 5 109.57 0.41  50 9.02  0   <    .   .
i 5 110.08 0.58  50 9.03  pp5 <    .7  .
i 5 110.83 0.42  50 9.02  0   <    .35 .
i 5 111.36 0.14  50 9.00  0   <    .   .
i 5 111.62 0.41  50 8.11  0   <    .   .
i 5 112.11 0.42  50 8.09  0   <    .   .
i 5 112.63 0.42  50 8.11  0   <    .   .
i 5 113.15 0.75  50 8.07  0   <    .   2.5
i 5 114.17 0.41  50 8.09  0   <    .   0.5
i 5 115.20 -0.23 20 9.00  0   <    .5  .
i 5 +      0.16  50 8.11  0   <    .35 .
i 5 115.72 -0.23 20 9.00  0   <    .   .
i 5 +      -0.23 20 9.04  0   <    .5  .
i 5 +      -0.24 20 9.02  0   <    .   .
i 5 +      0.15  50 9.00  0   <    .35 .
i 5 116.74 0.41  50 9.09  0   <    .   .
i 5 117.23 0.75  50 9.07  0   <    .   2.5
i 5 118.26 1.27  50 9.11  pp5 <    .7  3.0
i 5 120.82 0.50  50 9.07  0   <    .35 0.5
i 5 121.35 0.41  50 9.04  0   <    .   .
i 5 121.86 0.41  50 9.02  0   <    .   .
i 5 122.36 0.41  50 9.04  0   <    .   .
i 5 123.39 0.41  50 9.09  0   <    .   .
i 5 123.91 0.48  50 9.09  0   <    .   .
i 5 124.40 0.42  50 9.07  0   <    .   .
i 5 124.92 0.15  50 9.09  0   <    .   .
i 5 125.17 0.42  50 9.04  0   <    .   .
i 5 125.68 0.16  50 9.00  0   <    .   .
i 5 125.96 0.41  50 8.11  0   <    .   .
i 5 126.45 0.58  50 8.07  0   <    .   .
i 5 127.22 -0.24 20 9.07  0   <    .5  .
i 5 +      -0.23 20 9.05  0   <    .   .
i 5 +      0.16  50 9.04  0   <    .35 .
i 5 127.99 0.42  50 9.02  0   <    .   .
i 5 128.50 0.42  50 9.00  0   <    .   .
i 5 129.02 0.41  50 9.02  0   <    .   .
i 5 129.53 0.75  50 8.11  0   <    .   2.5
i 5 130.56 0.41  50 9.00  0   <    .   0.5
i 5 131.58 0.75  50 9.04  0   <    .   2.5
i 5 132.60 0.75  50 9.02  0   <    .   .
i 5 133.62 0.75  50 9.00  0   <    .   .
i 5 134.65 -0.23 20 8.11  0   <    .5  0.5
i 5 +      0.14  50 9.00  0   <    .35 .
i 5 135.16 1.26  50 9.02  0   <    .   3.0
i 5 136.70 -0.23 20 8.09  0   <    .5  0.5
i 5 +      0.14  50 9.00  0   <    .35 .
i 5 137.21 -0.23 20 9.04  0   <    .5  .
i 5 +      0.15  50 9.09  0   <    .35 .
i 5 137.71 0.75  50 9.07  0   <    .   2.5
i 5 138.75 0.41  50 9.09  pp5 <    .7  0.5
i 5 139.77 0.41  50 9.09  0   <    .35 .
i 5 140.29 0.48  50 9.09  0   <    .   .
i 5 140.8  0.41  50 9.07  0   <    .   .
i 5 141.30 0.16  50 9.09  0   <    .   .
i 5 141.56 0.41  50 9.04  0   <    .   .
i 5 142.08 0.14  50 9.00  0   <    .   .
i 5 142.34 -0.23 20 9.02  0   <    .5  .
i 5 +      -0.23 20 9.03  0   <    .   .
i 5 +      -0.23 20 9.02  0   <    .   .
i 5 +      0.16  50 9.00  0   <    .35 .
i 5 143.36 0.41  50 9.02  0   <    .   .
i 5 143.87 0.41  50 8.11  0   <    .   .
i 5 144.39 1.25  50 8.07  0   <    .   3.0
i 5 145.92 0.74  50 9.02  0   <    .   2.5
i 5 146.95 0.41  50 9.04  0   <    .   0.5
i 5 147.46 -0.23 20 9.09  0   <    .5  .
i 5 +      -0.23 20 9.11  0   <    .   .
i 5 +      -0.23 20 10.00 0   <    .   .
i 5 +      0.15  50 9.11  0   <    .35 .
i 5 148.48 0.41  50 9.09  0   <    .   .
i 5 148.98 0.75  50 9.07  0   <    .   2.5
i 5 150.01 0.75  50 9.04  0   <    .   .
i 5 151.04 0.41  50 9.03  0   <    .   0.5
i 5 151.55 1.51  50 8.11  0   <    .   3.0
i 5 153.59 0.50  50 8.07  0   <    .   0.5
i 5 154.10 0.42  50 8.04  0   <    .   .
i 5 154.62 0.41  50 8.02  0   <    .   .
i 5 155.14 0.41  50 8.04  0   <    .   .
i 5 156.15 0.42  50 9.09  0   <    .   .
i 5 156.66 0.50  50 9.09  0   <    .   .
i 5 157.18 0.41  50 9.07  0   <    .   .
i 5 157.70 0.14  50 9.09  0   <    .   .
i 5 157.96 0.41  50 9.04  0   <    .   .
i 5 158.45 0.16  50 9.00  0   <    .   .
i 5 158.71 0.42  50 9.02  0   <    .   .
i 5 159.22 0.75  50 9.03  pp5 <    .7  2.5
i 5 160.25 -0.23 20 8.09  0   <    .   0.5
i 5 +      -0.16 20 9.00  0   <    .5  .
i 5 +      -0.23 20 9.02  0   <    .   .
i 5 +      -0.23 20 9.00  0   <    .   .
i 5 +      0.42  50 8.09  0   1350 .35 .
i 5 161.8  0.48  50 9.00  0   2700 .   4.0
i 5 +      -0.41 20 8.09  pp5 2025 .7  4.5
i 5 +      -0.41 20 8.07  0   2025 .5  5.0
i 5 +      0.42  20 8.09  0   675  .1  6.0

// |||||||||| INSTR 6 Bass
// p1 p2 p3 p4 p5 p6 p7 p8
// Instr    Start Dur Amp Pitch Amp Peak Vibrato
// Swell Time Speed
i 6 32.76  0.75 480 7.09 6500 .3 0.5
i 6 32.76  .    .   6.09 .    .  .
i 6 33.78  .    .   7.09 .    .  .
i 6 33.8   .    .   6.09 .    .  .
i 6 34.81  .    .   7.09 .    .  .
i 6 34.81  .    .   6.09 .    .  .
i 6 35.84  0.41 .   7.09 .    .  .
i 6 35.84  0.41 .   6.09 .    .  .
i 6 36.36  1.25 .   7.07 .    .  .
i 6 36.36  .    .   6.07 .    .  .
i 6 37.87  0.75 .   7.07 .    .  .
i 6 37.89  .    .   6.07 .    .  .
i 6 38.91  .    .   7.07 .    .  .
i 6 38.92  .    .   6.07 .    .  .
i 6 39.92  0.41 .   7.07 .    .  .
i 6 39.92  .    .   6.07 .    .  .
i 6 40.43  1.25 .   7.09 .    .  .
i 6 40.44  .    .   6.09 .    .  .
i 6 41.97  0.75 .   7.09 .    .  .
i 6 41.97  .    .   6.09 .    .  .
i 6 43.00  .    .   7.09 .    .  .
i 6 43.01  .    .   6.09 .    .  .
i 6 44.02  0.41 .   7.09 .    .  .
i 6 44.02  0.41 .   6.09 .    .  .
i 6 44.53  1.25 .   7.07 .    .  .
i 6 44.54  .    .   6.07 .    .  .
i 6 46.08  0.75 .   7.07 .    .  .
i 6 46.08  .    .   6.07 .    .  .
i 6 47.10  .    .   7.07 .    .  .
i 6 47.10  .    .   6.07 .    .  .
i 6 48.11  0.41 .   7.07 .    .  .
i 6 48.12  .    .   6.07 .    .  .
i 6 48.64  1.25 .   7.09 .    .  .
i 6 48.64  .    .   6.09 .    .  .
i 6 50.16  0.75 .   7.09 .    .  .
i 6 50.17  .    .   6.09 .    .  .
i 6 51.20  .    .   7.09 .    .  .
i 6 51.20  .    .   6.09 .    .  .
i 6 52.21  0.41 .   7.09 .    .  .
i 6 52.22  0.41 .   6.09 .    .  .
i 6 52.74  1.25 .   7.07 .    .  .
i 6 52.74  .    .   6.07 .    .  .
i 6 54.28  0.75 .   7.07 .    .  .
i 6 54.28  .    .   6.07 .    .  .
i 6 55.28  .    .   7.07 .    .  .
i 6 55.29  .    .   6.07 .    .  .
i 6 56.31  0.41 .   7.07 .    .  .
i 6 56.32  .    .   6.07 .    .  .
i 6 56.82  1.25 .   7.09 .    .  .
i 6 56.84  .    .   6.09 .    .  .
i 6 58.37  0.75 .   7.09 .    .  .
i 6 58.37  .    .   6.09 .    .  .
i 6 59.4   .    .   7.09 .    .  .
i 6 59.4   .    .   6.09 .    .  .
i 6 60.41  0.41 .   7.09 .    .  .
i 6 60.41  0.41 .   6.09 .    .  .
i 6 60.91  1.25 .   7.07 .    .  .
i 6 60.91  .    .   6.07 .    .  .
i 6 62.45  0.75 .   7.07 .    .  .
i 6 62.47  .    .   6.07 .    .  .
i 6 63.47  .    .   7.07 .    .  .
i 6 63.48  .    .   6.07 .    .  .
i 6 64.50  0.41 .   7.07 .    .  .
i 6 64.52  .    .   6.07 .    .  .
i 6 65.01  1.25 .   7.09 .    .  .
i 6 65.03  .    .   6.09 .    .  .
i 6 66.55  0.75 .   7.09 .    .  .
i 6 66.55  .    .   6.09 .    .  .
i 6 67.58  .    .   7.09 .    .  .
i 6 67.59  .    .   6.09 .    .  .
i 6 68.61  0.41 .   7.09 .    .  .
i 6 68.61  0.41 .   6.09 .    .  .
i 6 69.11  1.25 .   7.07 .    .  .
i 6 69.12  .    .   6.07 .    .  .
i 6 70.65  0.75 .   7.07 .    .  .
i 6 70.66  .    .   6.07 .    .  .
i 6 71.68  .    .   7.07 .    .  .
i 6 71.68  .    .   6.07 .    .  .
i 6 72.69  0.41 .   7.07 .    .  .
i 6 72.71  .    .   6.07 .    .  .
i 6 73.21  1.25 .   7.09 .    .  .
i 6 73.21  .    .   6.09 .    .  .
i 6 74.75  0.75 .   7.09 .    .  .
i 6 74.76  .    .   6.09 .    .  .
i 6 75.77  .    .   7.09 .    .  .
i 6 75.77  .    .   6.09 .    .  .
i 6 76.79  0.41 .   7.09 .    .  .
i 6 76.79  0.41 .   6.09 .    .  .
i 6 77.31  1.25 .   7.07 .    .  .
i 6 77.32  .    .   6.07 .    .  .
i 6 78.84  0.75 .   7.07 .    .  .
i 6 78.85  .    .   6.07 .    .  .
i 6 79.87  .    .   7.07 .    .  .
i 6 79.88  .    .   6.07 .    .  .
i 6 80.88  0.41 .   7.07 .    .  .
i 6 80.89  .    .   6.07 .    .  .
i 6 81.39  1.25 .   7.09 .    .  .
i 6 81.40  .    .   6.09 .    .  .
i 6 82.94  0.75 .   7.09 .    .  .
i 6 82.95  .    .   6.09 .    .  .
i 6 83.95  .    .   7.09 .    .  .
i 6 83.97  .    .   6.09 .    .  .
i 6 84.98  0.41 .   7.09 .    .  .
i 6 85.00  0.41 .   6.09 .    .  .
i 6 85.49  1.25 .   7.07 .    .  .
i 6 85.51  .    .   6.07 .    .  .
i 6 87.03  0.75 .   7.07 .    .  .
i 6 87.04  .    .   6.07 .    .  .
i 6 88.07  0.75 .   7.07 .    .  .
i 6 88.07  .    .   6.07 .    .  .
i 6 89.07  0.41 .   7.07 .    .  .
i 6 89.09  .    .   6.07 .    .  .
i 6 89.6   1.25 .   7.09 .    .  .
i 6 89.60  .    .   6.09 .    .  .
i 6 91.12  0.75 .   7.09 .    .  .
i 6 91.12  .    .   6.09 .    .  .
i 6 92.16  .    .   7.09 .    .  .
i 6 92.16  .    .   6.09 .    .  .
i 6 93.17  0.41 .   7.09 .    .  .
i 6 93.18  0.41 .   6.09 .    .  .
i 6 93.69  1.25 .   7.07 .    .  .
i 6 93.70  .    .   6.07 .    .  .
i 6 95.22  0.75 .   7.07 .    .  .
i 6 95.23  .    .   6.07 .    .  .
i 6 96.26  .    .   7.07 .    .  .
i 6 96.26  .    .   6.07 .    .  .
i 6 97.28  0.41 .   7.07 .    .  .
i 6 97.28  .    .   6.07 .    .  .
i 6 97.78  1.25 .   7.09 .    .  .
i 6 97.79  .    .   6.09 .    .  .
i 6 99.31  0.75 .   7.09 .    .  .
i 6 99.33  .    .   6.09 .    .  .
i 6 100.35 .    .   7.09 .    .  .
i 6 100.35 .    .   6.09 .    .  .
i 6 101.36 0.41 .   7.09 .    .  .
i 6 101.37 0.41 .   6.09 .    .  .
i 6 101.89 1.25 .   7.07 .    .  .
i 6 101.89 .    .   6.07 .    .  .
i 6 103.42 0.75 .   7.07 .    .  .
i 6 103.42 .    .   6.07 .    .  .
i 6 104.44 .    .   7.07 .    .  .
i 6 104.44 .    .   6.07 .    .  .
i 6 105.46 0.41 .   7.07 .    .  .
i 6 105.48 .    .   6.07 .    .  .
i 6 105.97 1.25 .   7.09 .    .  .
i 6 105.98 .    .   6.09 .    .  .
i 6 107.51 0.75 .   7.09 .    .  .
i 6 107.52 .    .   6.09 .    .  .
i 6 108.54 .    .   7.09 .    .  .
i 6 108.55 .    .   6.09 .    .  .
i 6 109.55 0.41 .   7.09 .    .  .
i 6 109.57 0.41 .   6.09 .    .  .
i 6 110.08 1.25 .   7.07 .    .  .
i 6 110.08 .    .   6.07 .    .  .
i 6 111.61 0.75 .   7.07 .    .  .
i 6 111.62 .    .   6.07 .    .  .
i 6 112.63 .    .   7.07 .    .  .
i 6 112.64 .    .   6.07 .    .  .
i 6 113.65 0.41 .   7.07 .    .  .
i 6 113.66 .    .   6.07 .    .  .
i 6 114.16 1.25 .   7.09 .    .  .
i 6 114.17 .    .   6.09 .    .  .
i 6 115.71 0.75 .   7.09 .    .  .
i 6 115.72 .    .   6.09 .    .  .
i 6 116.72 .    .   7.09 .    .  .
i 6 116.73 .    .   6.09 .    .  .
i 6 117.75 0.41 .   7.09 .    .  .
i 6 117.76 0.41 .   6.09 .    .  .
i 6 118.26 1.25 .   7.07 .    .  .
i 6 118.28 .    .   6.07 .    .  .
i 6 119.79 0.75 .   7.07 .    .  .
i 6 119.81 .    .   6.07 .    .  .
i 6 120.82 .    .   7.07 .    .  .
i 6 120.83 .    .   6.07 .    .  .
i 6 121.84 0.41 .   7.07 .    .  .
i 6 121.86 .    .   6.07 .    .  .
i 6 122.37 1.25 .   7.09 .    .  .
i 6 122.37 .    .   6.09 .    .  .
i 6 123.90 0.75 .   7.09 .    .  .
i 6 123.91 .    .   6.09 .    .  .
i 6 124.91 .    .   7.09 .    .  .
i 6 124.91 .    .   6.09 .    .  .
i 6 125.94 0.41 .   7.09 .    .  .
i 6 125.94 0.41 .   6.09 .    .  .
i 6 126.47 1.25 .   7.07 .    .  .
i 6 126.47 .    .   6.07 .    .  .
i 6 127.99 0.75 .   7.07 .    .  .
i 6 127.99 .    .   6.07 .    .  .
i 6 129.01 .    .   7.07 .    .  .
i 6 129.02 .    .   6.07 .    .  .
i 6 130.03 0.41 .   7.07 .    .  .
i 6 130.04 .    .   6.07 .    .  .
i 6 130.56 1.25 .   7.09 .    .  .
i 6 130.56 .    .   6.09 .    .  .
i 6 132.08 0.75 .   7.09 .    .  .
i 6 132.09 .    .   6.09 .    .  .
i 6 133.11 .    .   7.09 .    .  .
i 6 133.12 .    .   6.09 .    .  .
i 6 134.13 0.41 .   7.09 .    .  .
i 6 134.15 0.41 .   6.09 .    .  .
i 6 134.64 1.25 .   7.07 .    .  .
i 6 134.65 .    .   6.07 .    .  .
i 6 136.19 0.75 .   7.07 .    .  .
i 6 136.19 .    .   6.07 .    .  .
i 6 137.20 .    .   7.07 .    .  .
i 6 137.21 .    .   6.07 .    .  .
i 6 138.24 0.41 .   7.07 .    .  .
i 6 138.24 .    .   6.07 .    .  .
i 6 138.76 1.25 .   7.09 .    .  .
i 6 138.76 .    .   6.09 .    .  .
i 6 140.27 0.75 .   7.09 .    .  .
i 6 140.28 .    .   6.09 .    .  .
i 6 141.30 .    .   7.09 .    .  .
i 6 141.32 .    .   6.09 .    .  .
i 6 142.33 0.41 .   7.09 .    .  .
i 6 142.34 0.41 .   6.09 .    .  .
i 6 142.83 1.25 .   7.07 .    .  .
i 6 142.84 .    .   6.07 .    .  .
i 6 144.37 0.75 .   7.07 .    .  .
i 6 144.38 .    .   6.07 .    .  .
i 6 145.39 .    .   7.07 .    .  .
i 6 145.41 .    .   6.07 .    .  .
i 6 146.42 0.41 .   7.07 .    .  .
i 6 146.44 .    .   6.07 .    .  .
i 6 146.93 .    .   7.09 .    .  .
i 6 146.95 .    .   6.09 .    .  .

// 5 BAND EQ INSTRUMENTS

// INSTRUMENT 92
// Flute 1  Lcut1 Lcut2  Hcut1 Hcut2

// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT
//p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
i 92 0  165 .1 .2 .2 .4 .1 4  7

// INSTRUMENT 93
// Flute 2  Lcut1 Lcut2  Hcut1 Hcut2

// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT
//p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
i 93 0  165 .2 .3 .2 .5 .1 5  8

// INSTRUMENT 94
// Bass   Lcut1 Lcut2  Hcut1 Hcut2

// Instr Sta Dur     Lgain1 Lgain2 Mgain Hgain1 Hgain2 IN OUT
//p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
i 94 0  165 .2 .2 .3 .2 .1 6  9

// REVERB INSTRUMENTS

// INSTRUMENT 97
// REVERB 1  FL 1  FL 2 FL 1 FL 2
// instr sta dur inL inR outL outR rvbL rvbR wetL wetR rollL rollR diffL diffR
//p1 p2 p3 p4 p5 p6 p7 p8  p9  p10 p11 p12  p13  p14 p15
i 97 0  165 7  8  10 11 0.4 0.4 .2  .2  2000 2000 .8  .8

// INSTRUMENT 98
// REVERB 2  Bass  Bass
// instr sta dur in out rvb wet roll diff
//p1 p2 p3 p4 p5 p6  p7 p8   p9
i 98 0  165 9  12 1.0 .3 1200 .5

// 6 CHANNEL MIXER

// INSTRUMENT 100
// 6 CHANNEL Gliss 1      Gliss 2       Gliss 3               Flute 1              Flute 2      Bass
// Mixer |ch 1 |ch 2 |ch 3 |ch 4 |ch 5 |ch 6
// In/Gain/Pan i      g  i      g  i        g    i        g        p      i        g        p      i        g        p
// P1    p2  p3 p4   p5  p6   p7  p8     p9 p10   p11   p12  p13   p14   p15 p16   p17   p18
// ins   sta dur
i 100 0 165 1 .09 2 .09 3 .1 10 .8 .35 11 .8 .65 12 .5 .4
</CsScore>
</CsoundSynthesizer>
