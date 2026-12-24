<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-geo-scan-modern.csd: Scanned Geometry
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

turnon 33

ga1@global:a init 0
ga2@global:a init 0

gsin@global:i = ftgen(1, 0, 16384, 10, 1)

gi21@global:i = ftgen(21, 0, 128, 10, 1)              // Initial Condition/State
gi22@global:i = ftgen(22, 0, 128, -7, 0.5, 128, 1)    // Initial Masses
gi23@global:i = ftgen(23, 0, 16384, -23, "3pierceTorus-128x8") // Spring matrix
gi24@global:i = ftgen(24, 0, 128, -7, 0, 64, 0.3, 64, 0) // Centering Force
gi25@global:i = ftgen(25, 0, 128, -7, 0.5, 128, 0.1)  // Damping
gi26@global:i = ftgen(26, 0, 128, -7, 0.1, 128, 0.3)  // Initial Velocity
gi27@global:i = ftgen(27, 0, 128, -7, 0, 128, 128)    // Trajectory

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(999, 0, 32, -2, 13, 3, 261.625565, 61, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

gi2@global:i = sfload("sf_GMbank.sf2")
// sfilist  gi2 ; un-comment: to print out all patches in console
// sfplist  gi2
sfpassign 0, gi2
instr 1999                                            // the end
  event_i "e", 0, 75
endin

instr 2                                               // note triggering instrument

  frq:i = cpstuni(p4, gpierce)
  amp:i = 17000 * p5 / 127
  igain:i = 2 * p5 / 127
  ifm:i = p4
  iveloc:i = 0.8 * p5 / 127
  vel:i = p5

  L25:a, R25:a subinstr 25, frq, amp                  // call sound generating instrument as a sub-instrument
  L26:a, R26:a subinstr 26, frq, igain, vel           // call sound generating
  L27:a, R27:a subinstr 27, frq, amp, ifm, iveloc

  outs (L25 + L26 + L27 + L25) / 32768, (R25 + R26 + R27 + R26) / 32768

endin

instr 8                                               // note triggering instrument

  frq:i = cpstuni(p4, gpierce)
  igain:i = 2 * p5 / 127
  amp:i = 20000 * p5 / 127
  vel:i = p5

  L21:a, R21:a subinstr 21, frq, igain, vel           // call sound generating
  L22:a, R22:a subinstr 22, frq, igain, vel           // call sound generating
  L23:a, R23:a subinstr 23, frq, igain, vel           // call sound generating
  L24:a, R24:a subinstr 24, frq, igain, vel           // call sound generating

  outs (L21 + L22 + L23 + L21 + L22 + L24) / 32768, (R21 + R22 + R23 + R21 + R22 + R24) / 32768

endin

instr 21
  freq:i = p4
  iamp:i = p5
  vel:i = p6

  pres:i = 0                                          // set total number of presets contained in file as maximum value
  pres = 86                                           // controller 8, 0 to 127

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(1, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, 45, 0 // int(ipres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 28000)

  L21:a = sig * sqrt(kpan)
  R21:a = sig * sqrt(1 - kpan)
  outch 17, L21 / 32768, 18, R21 / 32768              // send audio back to instr 8
  vincr ga1, L21 * 0.24
  vincr ga2, R21 * 0.24

endin

instr 22
  freq:i = p4
  iamp:i = p5
  vel:i = p6

  pres:i = 0                                          // set total number of presets contained in file as maximum value
  pres = 86                                           // controller 8, 0 to 127

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(1, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, 108, 0 // int(ipres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 28000)

  L22:a = sig * sqrt(kpan)
  R22:a = sig * sqrt(1 - kpan)
  outch 19, L22 / 32768, 20, R22 / 32768              // send audio back to instr 8
  vincr ga1, L22 * 0.24
  vincr ga2, R22 * 0.24

endin

instr 23
  freq:i = p4
  iamp:i = p5
  vel:i = p6

  pres:i = 0                                          // set total number of presets contained in file as maximum value
  pres = 86                                           // controller 8, 0 to 127

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(1, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, 28, 0 // int(ipres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 28000)

  L23:a = sig * sqrt(kpan)
  R23:a = sig * sqrt(1 - kpan)
  outch 21, L23 / 32768, 22, R23 / 32768              // send audio back to instr 8
  vincr ga1, L23 * 0.24
  vincr ga2, R23 * 0.24

endin

instr 24
  freq:i = p4
  iamp:i = p5
  vel:i = p6

  pres:i = 0                                          // set total number of presets contained in file as maximum value
  pres = 86                                           // controller 8, 0 to 127

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(1, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, 12, 0 // int(ipres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 28000)

  L24:a = sig * sqrt(kpan)
  R24:a = sig * sqrt(1 - kpan)
  outch 23, L24 / 32768, 24, R24 / 32768              // send audio back to instr 8
  vincr ga1, L24 * 0.24
  vincr ga2, R24 * 0.24

endin

instr 25

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  idx:k = 7.09449                                     // controller 8, 1 to 10
  idx = port(idx, 0.2)

  cps:i = p4
  amp:i = p5

  gate:k = mxadsr:k(0.002, 0.02, 0.69, 0.82)

  kc1:k = 8
  kc2:k = 3
  vdepth:k = 0.005
  vrate:k = 6
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 1
  vfn:i = 1

  sig:a = fmwurlie(amp, cps, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)

  sig = sig * vol * gate

  sig = clip(sig, 1, 28000)
  L25:a = sig * sqrt(kpan)
  R25:a = sig * sqrt(1 - kpan)

  outch 25, L25 / 32768, 26, R25 / 32768              // send audio back to instr 8

  vincr ga1, L25 * 0.34
  vincr ga2, R25 * 0.34
endin

instr 26
  freq:i = p4
  iamp:i = p5
  vel:i = p6

  pres:i = 0                                          // set total number of presets contained in file as maximum value
  pres = 86                                           // controller 8, 0 to 127

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(1, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, 10, 0 // int(ipres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 28000)

  L26:a = sig * sqrt(kpan)
  R26:a = sig * sqrt(1 - kpan)
  outch 27, L26 / 32768, 27, R26 / 32768              // send audio back to instr 8
  vincr ga1, L26 * 0.24
  vincr ga2, R26 * 0.24

endin

instr 27

  vol:k = 0.708661                                    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                                   // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  pch:i = p4
  ifm:i = p6
  iveloc:i = p7
  gate:k = linenr:k(iveloc, 0, 2, 0.01)

  ia:i = 1
  sqa:i = sqrt(ia)

  goto r1

  if ifm > 60 && ifm < 66 igoto r1
  if ifm > 66 && ifm < 72 igoto r2
  if ifm > 72 && ifm < 78 igoto r3
  if ifm > 78 && ifm < 84 igoto r4
  if ifm > 54 && ifm < 60 igoto r5
  if ifm > 48 && ifm < 54 igoto r6
  if ifm > 84 && ifm < 96 igoto r7

r1:
  fmt1:i = 175
  ia1:i = 0.40
  i1:i = 0.1
  fmt2:i = 350
  ia2:i = 0.800
  i2:i = 0.5
  fmt3:i = 2800
  ia3:i = 0.150
  i3:i = 1.6
  igoto numcrunch
r2:
  fmt1 = 262
  ia1 = 0.400
  i1 = 0.1
  fmt2 = 524
  ia2 = 0.800
  i2 = 0.1
  fmt3 = 2700
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r3:
  fmt1 = 392
  ia1 = 0.800
  i1 = 0.1
  fmt2 = 784
  ia2 = 0.400
  i2 = 0.1
  fmt3 = 2500
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r4:
  fmt1 = 523
  ia1 = 0.800
  i1 = 0.1
  fmt2 = 950
  ia2 = 0.200
  i2 = 0.1
  fmt3 = 2450
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r5:
  fmt1 = 784
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 1568
  ia2 = 0.100
  i2 = 0.0
  fmt3 = 2400
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r6:
  fmt1 = 1046
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 2092
  ia2 = 0.100
  i2 = 0.0
  fmt3 = 2350
  ia3 = 0.100
  i3 = 1.5
  igoto numcrunch
r7:
  fmt1 = 1568
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 3136
  ia2 = 0.000
  i2 = 0.0
  fmt3 = 4500
  ia3 = 0.100
  i3 = 1.0
numcrunch:
  inj:i = fmt1 / pch
  fc1:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))
  inj = fmt2 / pch
  fc2:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))
  inj = fmt3 / pch
  fc3:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))
  itf:i = 6.28
  amp:i = 17000
  am:a = oscil:a(1, itf * pch, 1)
  a1:a = oscil:a(amp * ia1, itf * fc1 + pch * am * i1, 1)
  a2:a = oscil:a(amp * ia2, itf * fc2 + pch * am * i2, 1)
  a3:a = oscil:a(amp * ia3, itf * fc3 + pch * am * i3, 1)
  a1 = a1 * sqa
  a2 = a2 * ia * sqa
  a3 = a3 * ia * ia
  sig:a = (a1 + a2 + a3) * gate * vol
  sig = buthp(sig, 500)

  sig = clip(sig, 1, 28000)
  L27:a = sig * sqrt(kpan)
  R27:a = sig * sqrt(1 - kpan)

  outch 29, L27 / 32768, 30, R27 / 32768

  vincr ga1, L27 * 0.44
  vincr ga2, R27 * 0.44
endin

instr 33
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs (aL + aR) / 32768, (aR + aL) / 32768
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 75  // stops after 75 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 8 8.8  0.66 48 100
i 8 9.4  0.66 55 80
i 8 10   0.66 60 90
i 8 10.6 0.66 63 85
i 8 11.2 0.66 67 95
i 8 11.8 0.66 72 110
i 8 12.4 0.66 70 90
i 8 13   1.32 67 80
i 8 14.2 3    48 85
i 8 14.2 3    60 85
i 8 14.2 3    63 85
i 8 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
