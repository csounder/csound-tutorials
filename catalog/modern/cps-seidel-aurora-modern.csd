<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-aurora-modern.csd: Aurora
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1101@global:i = ftgen(1101, 0, 4097, -9, 1, 1.0, 0)
Tab1102@global:i = ftgen(1102, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // LP Filter Cutoff Lookup table
Tab1103@global:i = ftgen(1103, 0, 64, -2, 11, 12, 13, 52.476, 14, 15, 16, 18.006, 17, 18, 19, 11.274, 20, 21, 22, 6.955, 23, 24, 25, 2.260, 26, 27, 10, 1.171, 28, 29, 10, 1.106, 30, 10, 10, 1.019)
Tab1104@global:i = ftgen(1104, 0, 2048, -17, 0, 0, 85, 1, 114, 2, 153, 3, 204, 4, 272, 5, 364, 6, 486, 7)
Tab1110@global:i = ftgen(1110, 0, 5, -9, 1, 0.0, 0)
Tab1111@global:i = ftgen(1111, 0, 4097, -9, 2, 6.236, 0, 3, 12.827, 0)
Tab1112@global:i = ftgen(1112, 0, 4097, -9, 4, 21.591, 0, 5, 11.401, 0, 6, 3.570, 0, 7, 2.833, 0)
Tab1113@global:i = ftgen(1113, 0, 4097, -9, 8, 3.070, 0, 9, 1.053, 0, 10, 0.773, 0, 11, 1.349, 0, 12, 0.819, 0, 13, 0.369, 0, 14, 0.362, 0, 15, 0.165, 0, 16, 0.124, 0, 18, 0.026, 0, 19, 0.042, 0)
Tab1114@global:i = ftgen(1114, 0, 4097, -9, 2, 3.236, 0, 3, 6.827, 0)
Tab1115@global:i = ftgen(1115, 0, 4097, -9, 4, 5.591, 0, 5, 2.401, 0, 6, 1.870, 0, 7, 0.733, 0)
Tab1116@global:i = ftgen(1116, 0, 4097, -9, 8, 0.970, 0, 9, 0.553, 0, 10, 0.373, 0, 11, 0.549, 0, 12, 0.319, 0, 13, 0.119, 0, 14, 0.092, 0, 15, 0.045, 0, 16, 0.034, 0)
Tab1117@global:i = ftgen(1117, 0, 4097, -9, 2, 5.019, 0, 3, 4.281, 0)
Tab1118@global:i = ftgen(1118, 0, 4097, -9, 4, 2.091, 0, 5, 1.001, 0, 6, 0.670, 0, 7, 0.233, 0)
Tab1119@global:i = ftgen(1119, 0, 4097, -9, 8, 0.200, 0, 9, 0.103, 0, 10, 0.073, 0, 11, 0.089, 0, 12, 0.059, 0, 13, 0.029, 0)
Tab1120@global:i = ftgen(1120, 0, 4097, -9, 2, 4.712, 0, 3, 1.847, 0)
Tab1121@global:i = ftgen(1121, 0, 4097, -9, 4, 0.591, 0, 5, 0.401, 0, 6, 0.270, 0, 7, 0.113, 0)
Tab1122@global:i = ftgen(1122, 0, 4097, -9, 8, 0.060, 0, 9, 0.053, 0, 10, 0.023, 0)
Tab1123@global:i = ftgen(1123, 0, 4097, -9, 2, 1.512, 0, 3, 0.247, 0)
Tab1124@global:i = ftgen(1124, 0, 4097, -9, 4, 0.121, 0, 5, 0.101, 0, 6, 0.030, 0, 7, 0.053, 0)
Tab1125@global:i = ftgen(1125, 0, 4097, -9, 8, 0.030, 0)
Tab1126@global:i = ftgen(1126, 0, 4097, -9, 2, 0.412, 0, 3, 0.087, 0)
Tab1127@global:i = ftgen(1127, 0, 4097, -9, 4, 0.071, 0, 5, 0.021, 0)
Tab1128@global:i = ftgen(1128, 0, 4097, -9, 2, 0.309, 0, 3, 0.067, 0)
Tab1129@global:i = ftgen(1129, 0, 4097, -9, 4, 0.031, 0)
Tab1130@global:i = ftgen(1130, 0, 4097, -9, 2, 0.161, 0, 3, 0.047, 0)

gTblSz@global:i = 1048576

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

// "Fibonacci" wave (Mt. Meru A)
gFn2@global:i = ftgen(2, 0, gTblSz, 9, 1, 1, 0, 2, 0.5, 0, 3, 0.3333, 0, 5, 0.2, 0, 8, 0.125, 0, 13, 0.0769, 0, 21, 0.0476, 0, 34, 0.0294, 0, 55, 0.0182, 0, 89, 0.0112, 0, 144, 0.0069, 0)

g_bluemix_4_0@global:a init 0
g_bluemix_4_1@global:a init 0
g_bluemix_5_0@global:a init 0
g_bluemix_5_1@global:a init 0
g_bluemix_8_0@global:a init 0
g_bluemix_8_1@global:a init 0
g_bluemix_9_0@global:a init 0
g_bluemix_9_1@global:a init 0
g_bluemix_10_0@global:a init 0
g_bluemix_10_1@global:a init 0
g_bluemix_11_0@global:a init 0
g_bluemix_11_1@global:a init 0
g_bluesub_SubChannel1_0@global:a init 0
g_bluesub_SubChannel1_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_horn_seed@global:i = 0.5

g_sine@global:i = ftgen(0, 0, 65537, 10, 1)

opcode yipan(iSpace:i, aout:a):(a, a)

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))
  Left:a = aout * rtl
  Right:a = aout * rtr
  xout Left, Right

endop
opcode yiEnvelope, k, ioooooo

  envType:i, attack:i, decay:i, sus:i, rel:i, OldAmp:i, NewAmp:i xin

  tie:i = tival()
  dur:i = p3

  // prints "itie=%d  p3=%f\\n", itie, p3

  EndAmp:i = NewAmp / OldAmp

  if (envType == 0) then
  env:k = adsr:k(attack, decay, sus, rel)
  elseif (envType == 1) then
  env = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)
  env = logcurve(env, 1.5)
  elseif (envType == 2) then
  env = linseg:k(0, p3 - 0.1, 1, 0.1, 0)

  elseif (envType == 3) then

  if (tie == 0 && p3 < 0) then
  // this is an initial note within a group of tied notes
  env = linseg:k(0, 0.2, 1, 0.2, 1)

  elseif (p3 > 0 && tie == 1) then
  // this is an end note out of a group of tied notes
  env = linseg:k(1, p3 - 1, 1, 1, 0)

  elseif (p3 > 0 && tie == 0) then
  // this is a stand alone note
  env = adsr:k(attack, decay, sus, rel)
  else
  // this is a middle note within a group of tied notes (p3 < 0 && itie == 1)
  env = line:k(1, abs(p3), EndAmp)
  endif

  endif

  xout env

endop
opcode getFrequency(pch:i):i

  iout:i = (pch < 15 ? cpspch(pch) : pch)

  xout iout

endop
opcode panner(iSpace:i, aout:a):(a, a)

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))
  Left:a = aout * rtl
  Right:a = aout * rtr
  xout Left, Right

endop
opcode blueEffect0(in1:a, in2:a):(a, a)

  out1:a, out2:a reverbsc in1, in2, 0.8, 960.0

  out1 = (in1 * 0.75) + (out1 * (1 - 0.75))
  out2 = (in2 * 0.75) + (out2 * (1 - 0.75))

  xout out1, out2

endop
opcode blueEffect1(in1:a, in2:a):(a, a)

  orig:k = 0.8
  rev:k = 1.0 - orig
  feed:k = 0.1
  lp1:i = 1 / 10
  lp2:i = 1 / 23
  lp3:i = 1 / 41
  roll:k = 3000

  junk:a = alpass(in1, 1.7, 0.1)
  left:a = alpass(junk, 1.01, 0.07)
  junk = alpass(in2, 1.5, 0.2)
  right:a = alpass(junk, 1.33, 0.05)
  del1:k = randi:k(0.01, 1, 0.666)
  del1 = del1 + 0.1
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + feed * left
  delayw left

  del2:k = randi:k(0.01, 0.95, 0.777)
  del2 = del2 + 0.1
  ddl2:a delayr 0.3
  feed2:a = deltapi(del2)
  feed2 = feed2 + feed * right
  delayw right

  globin:a = (feed1 + feed2) * 0.05
  tap1:a = comb(globin, 3.3, lp1)
  tap2:a = comb(globin, 3.3, lp2)
  tap3:a = comb(globin, 3.3, lp3)
  globrev:a = alpass(tap1 + tap2 + tap3, 2.6, 0.085)
  globrev = tone(globrev, roll)

  del3:k = randi:k(0.003, 1, 0.888)
  del3 = del3 + 0.05
  ddl3:a delayr 0.2
  gr1:a = deltapi(del3)
  delayw globrev

  del4:k = randi:k(0.003, 1, 0.999)
  del4 = del4 + 0.05
  ddl4:a delayr 0.2
  gr2:a = deltapi(del4)
  delayw globrev

  revl:a = gr1 + feed1
  revr:a = gr2 + feed2
  out1:a = (in1 * orig) + (revl * rev)
  out2:a = (in2 * orig) + (revr * rev)

  xout out1, out2

endop
opcode blueEffect2(in1:a, in2:a):(a, a)

  out1:a = butterlp(in1, sr / 2)
  out2:a = butterlp(in2, sr / 2)

  xout out1, out2

endop

instr 4                        // Mode 6 - Tibetan Bowl 140mm
  // print p3
  dur:i = p3 * 3
  xtratim dur
  // p3 = p3 * 3
  // idur = p3
  // print idur
  pch:i = getFrequency(p4)
  amp:i = ampdb(p5)
  iSpace:i = p7
  iQ:i = 2000.0
  maxdel:i = 1 / pch
  // insert sound generation code here
  nummodes:i = 1 + 1 + 1 + 1 + 1 + 0
  // old code
  // aexc  mpulse  inummodes, 0
  // new code
  freq11:i = 80
  Q11:i = 8
  freq12:i = 180
  Q12:i = 3
  shock:a = mpulse(1, 0)
  exc1:a = mode(shock, freq11, Q11)
  exc1 = exc1 * amp
  exc2:a = mode(shock, freq12, Q12)
  exc2 = exc2 * amp
  exc:a = (exc1 + exc2) / 2
  // "Contact" condition : when aexc reaches 0, the excitator loses
  // contact with the resonator, and stops "pushing it"
  exc = limit:a(exc, 0, amp / nummodes)
  // end of new code
  aout:a = a(0)
  if (1 == 1) then
  out0:a = mode(exc * 1.0, pch * 1.0, iQ * 1.0)
  aout = sum:a(aout, out0)
  endif
  if (1 == 1) then
  out1:a = mode(exc * 1.0, pch * 2.76515, iQ * 0.361644)
  aout = sum:a(aout, out1)
  endif
  if (1 == 1) then
  out2:a = mode(exc * 1.0, pch * 5.12121, iQ * 0.19526635)
  aout = sum:a(aout, out2)
  endif
  if (1 == 1) then
  out3:a = mode(exc * 1.0, pch * 7.80681, iQ * 0.12809329)
  aout = sum:a(aout, out3)
  endif
  if (1 == 1) then
  out4:a = mode(exc * 1.0, pch * 10.78409, iQ * 0.09272919)
  aout = sum:a(aout, out4)
  endif
  if (0 == 1) then
  out5:a = mode(exc * 1.0, pch * 1.0, iQ * 1.0)
  aout = sum:a(aout, out5)
  endif
  // aout = aout * iamp
  env:k = linen:k(amp, 0, dur, 0.2)
  aout = aout * env
  // end sound generation code
  Left:a, Right:a panner iSpace, aout
  g_bluemix_4_0 = g_bluemix_4_0 + Left
  g_bluemix_4_1 = g_bluemix_4_1 + Right

endin

instr 5                        // oscillator
  dur:i = p3                   // duration
  amp:i = ampdb(p4)            // amplitude
  ifn:i = p5                   // function table number
  freq:i = p6
  ipan:i = p7                  // -1 to 1
  rise:i = p8
  fall:i = p9
  env:k = linen:k(amp, rise, dur, fall)
  sig:a = poscil3:a(env, freq, ifn)
  aout:a = dcblock(sig)
  Left:a, Right:a yipan ipan, aout
  g_bluemix_5_0 = g_bluemix_5_0 + Left
  g_bluemix_5_1 = g_bluemix_5_1 + Right

endin

instr 8                        // Mode 6 - Tibetan Bowl 180mm
  p3 = p3 * 2
  dur:i = p3
  pch:i = getFrequency(p4)
  amp:i = ampdb(p5)
  iSpace:i = p7
  iQ:i = 2000.0
  maxdel:i = 1 / pch
  // insert sound generation code here
  nummodes:i = 1 + 1 + 1 + 1 + 1 + 1 + 1
  // old code
  // aexc  mpulse  inummodes, 0
  // new code
  freq11:i = 80
  Q11:i = 8
  freq12:i = 180
  Q12:i = 3
  shock:a = mpulse(1, 0)
  exc1:a = mode(shock, freq11, Q11)
  exc1 = exc1 * amp
  exc2:a = mode(shock, freq12, Q12)
  exc2 = exc2 * amp
  exc:a = (exc1 + exc2) / 2
  // "Contact" condition : when aexc reaches 0, the excitator loses
  // contact with the resonator, and stops "pushing it"
  exc = limit:a(exc, 0, amp / nummodes)
  // end of new code
  aout:a = a(0)
  if (1 == 1) then
  out0:a = mode(exc * 1.0, pch * 1.0, iQ * 1.0)
  aout = sum:a(aout, out0)
  endif
  if (1 == 1) then
  out1:a = mode(exc * 1.0, pch * 2.77828, iQ * 0.35993493)
  aout = sum:a(aout, out1)
  endif
  if (1 == 1) then
  out2:a = mode(exc * 1.0, pch * 5.18099, iQ * 0.19301331)
  aout = sum:a(aout, out2)
  endif
  if (1 == 1) then
  out3:a = mode(exc * 1.0, pch * 8.16289, iQ * 0.122505635)
  aout = sum:a(aout, out3)
  endif
  if (1 == 1) then
  out4:a = mode(exc * 1.0, pch * 11.66063, iQ * 0.085758656)
  aout = sum:a(aout, out4)
  endif
  if (1 == 1) then
  out5:a = mode(exc * 1.0, pch * 15.63801, iQ * 0.063946754)
  aout = sum:a(aout, out5)
  endif
  if (1 == 1) then
  out6:a = mode(exc * 1.0, pch * 19.99, iQ * 0.050025012)
  aout = sum:a(aout, out6)
  endif
  // aout = aout * iamp
  env:k = linen:k(amp, 0, dur, 0.2)
  aout = aout * env
  // end sound generation code
  Left:a, Right:a panner iSpace, aout
  g_bluemix_8_0 = g_bluemix_8_0 + Left
  g_bluemix_8_1 = g_bluemix_8_1 + Right

endin

instr 9                        // Mode 6 - Tibetan Bowl 152mm
  p3 = p3 * 2
  dur:i = p3
  pch:i = getFrequency(p4)
  amp:i = ampdb(p5)
  iSpace:i = p7
  iQ:i = 2000.0
  maxdel:i = 1 / pch
  // insert sound generation code here
  nummodes:i = 1 + 1 + 1 + 1 + 1 + 1 + 1
  // old code
  // aexc  mpulse  inummodes, 0
  // new code
  freq11:i = 80
  Q11:i = 8
  freq12:i = 180
  Q12:i = 3
  shock:a = mpulse(1, 0)
  exc1:a = mode(shock, freq11, Q11)
  exc1 = exc1 * amp
  exc2:a = mode(shock, freq12, Q12)
  exc2 = exc2 * amp
  exc:a = (exc1 + exc2) / 2
  // "Contact" condition : when aexc reaches 0, the excitator loses
  // contact with the resonator, and stops "pushing it"
  exc = limit:a(exc, 0, amp / nummodes)
  // end of new code
  aout:a = a(0)
  if (1 == 1) then
  out0:a = mode(exc * 1.0, pch * 1.0, iQ * 1.0)
  aout = sum:a(aout, out0)
  endif
  if (1 == 1) then
  out1:a = mode(exc * 1.0, pch * 2.66242, iQ * 0.37559813)
  aout = sum:a(aout, out1)
  endif
  if (1 == 1) then
  out2:a = mode(exc * 1.0, pch * 4.83757, iQ * 0.20671536)
  aout = sum:a(aout, out2)
  endif
  if (1 == 1) then
  out3:a = mode(exc * 1.0, pch * 7.51592, iQ * 0.1330509)
  aout = sum:a(aout, out3)
  endif
  if (1 == 1) then
  out4:a = mode(exc * 1.0, pch * 10.64012, iQ * 0.0939839)
  aout = sum:a(aout, out4)
  endif
  if (1 == 1) then
  out5:a = mode(exc * 1.0, pch * 14.21019, iQ * 0.07037204)
  aout = sum:a(aout, out5)
  endif
  if (1 == 1) then
  out6:a = mode(exc * 1.0, pch * 18.14027, iQ * 0.05512597)
  aout = sum:a(aout, out6)
  endif
  // aout = aout * iamp
  env:k = linen:k(amp, 0, dur, 0.2)
  aout = aout * env
  // end sound generation code
  Left:a, Right:a panner iSpace, aout
  g_bluemix_9_0 = g_bluemix_9_0 + Left
  g_bluemix_9_1 = g_bluemix_9_1 + Right

endin

instr 10                       // French Horn (Horner and Ayers) - subinstrument version
  pch:i = getFrequency(p4)
  pch2:i = getFrequency(p5)

  pchline:k = line:k(pch, p3, pch2)

  amp:i = p6
  iSpace:i = p7
  envType:i = p8

  env:k = yiEnvelope(envType, 0.15, 0.1, 0.95, 0.2)

  // insert sound generating code here

  fcut:i = 2560                // LP filter cutoff frequency

  env2:k = env * env           // wavetable envelopes
  env3:k = env2 * env
  env4:k = env3 * env

  range:i = tablei:i(pch, 1104)
  iwt1:i = g_sine              // wavetable numbers
  iwt2:i = table:i((range * 4), 1103)
  iwt3:i = table:i((range * 4) + 1, 1103)
  iwt4:i = table:i((range * 4) + 2, 1103)
  norm:i = table:i((range * 4) + 3, 1103) // normalization factor

  iiwt1:i = iwt1
  iiwt2:i = iwt2 + 1100
  iiwt3:i = iwt3 + 1100
  iiwt4:i = iwt4 + 1100

  phase:i = g_horn_seed        // same phase for all tables
  gseed@global:i = frac(g_horn_seed * 105.947)

  awt1:a = oscil:a(env, pchline, iiwt1, phase) // wavetable lookup
  awt2:a = oscil:a(env2, pchline, iiwt2, phase)
  awt3:a = oscil:a(env3, pchline, iiwt3, phase)
  awt4:a = oscil:a(env4, pchline, iiwt4, phase)
  aout:a = (awt1 + awt2 + awt3 + awt4) * amp / norm

  filt:a = tone(aout, fcut)    // LP filter...
  sig:a = balance(filt, aout)  // ... to control brightness

  aport:a = oscil:a(1, p3 / 10, g_sine)
  aport = (aport * 0.02) + 1
  aout = sig * aport

  outs aout / 32768, aout / 32768

endin

instr 11                       // combination tone horns
  dur:i = abs(p3)              // duration
  amp:i = ampdb(p4)            // amplitude
  ifn:i = p5                   // function table number (waveform)
  pch1:i = p6                  // primary pitch (as a frequency)
  mmm:i = p7                   // numerator of dyad
  nnn:i = p8                   // denominator of dyad
  ipan:i = p9                  // 1.0 = left <-> 0.0 = right
  flag:i = p10                 // 1 => use periodicity pitch, 0 => don't use it
  rise:i = p11
  fall:i = p12
  env:i = p13
  pch2:i = pch1 * (mmm / nnn)  // secondary pitch (primary * ratio)
  idiff:i = pch2 - pch1        // difference tone
  idiff2:i = (2 * pch2) - pch1 // 2nd order difference tone
  idiff3:i = (3 * pch2) - (2 * pch1) // 3rd order difference tone
  iper:i = pch1 / nnn          // periodicity pitch, shifted up one 8ve
  isum:i = pch1 + pch2         // summation tone
  isum2:i = (2 * pch1) + pch2  // 2nd order summation tone
  horn:i = 10
  sig1:a = subinstr(horn, pch1, pch1, amp, 0, env)
  sig2:a = subinstr(horn, pch2, pch2, amp, 0, env)
  adiff:a = subinstr(horn, idiff, idiff, amp, 0, env)
  adiff2:a = subinstr(horn, idiff2, idiff2, amp, 0, env)
  adiff3:a = subinstr(horn, idiff3, idiff3, amp, 0, env)
  aper:a = subinstr(horn, iper, iper, amp, 0, env)
  asum:a = subinstr(horn, isum, isum, amp, 0, env)
  asum2:a = subinstr(horn, isum2, isum2, amp, 0, env)
  if (flag == 0) then
  goto NO_PERIODICITY_PITCH
  endif
  sig:a = sum:a(sig1, sig2, adiff, adiff2, adiff3, asum, asum2, aper)
  goto OUT
NO_PERIODICITY_PITCH:
  sig = sum:a(sig1, sig2, adiff, adiff2, adiff3, asum, asum2)
OUT:
  aout:a = dcblock(sig)
  al:a, ar:a yipan ipan, aout
  g_bluemix_11_0 = g_bluemix_11_0 + al
  g_bluemix_11_1 = g_bluemix_11_1 + ar

endin

instr 12                       // Blue Mixer Instrument
  g_bluesub_SubChannel1_0 = sum:a(g_bluesub_SubChannel1_0, g_bluemix_4_0)
  g_bluesub_SubChannel1_1 = sum:a(g_bluesub_SubChannel1_1, g_bluemix_4_1)
  g_bluesub_SubChannel1_0 = sum:a(g_bluesub_SubChannel1_0, g_bluemix_9_0)
  g_bluesub_SubChannel1_1 = sum:a(g_bluesub_SubChannel1_1, g_bluemix_9_1)
  g_bluesub_SubChannel1_0 = sum:a(g_bluesub_SubChannel1_0, g_bluemix_11_0)
  g_bluesub_SubChannel1_1 = sum:a(g_bluesub_SubChannel1_1, g_bluemix_11_1)
  g_bluemix_5_0 = g_bluemix_5_0 * 0.5623413324
  g_bluemix_5_1 = g_bluemix_5_1 * 0.5623413324
  g_bluemix_5_0, g_bluemix_5_1 blueEffect0 g_bluemix_5_0, g_bluemix_5_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_5_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_5_1)
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_8_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_8_1)
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_10_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_10_1)
  g_bluesub_SubChannel1_0 = g_bluesub_SubChannel1_0 * 0.9549925923
  g_bluesub_SubChannel1_1 = g_bluesub_SubChannel1_1 * 0.9549925923
  g_bluesub_SubChannel1_0, g_bluesub_SubChannel1_1 blueEffect1 g_bluesub_SubChannel1_0, g_bluesub_SubChannel1_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluesub_SubChannel1_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluesub_SubChannel1_1)
  g_bluesub_Master_0, g_bluesub_Master_1 blueEffect2 g_bluesub_Master_0, g_bluesub_Master_1
  g_bluesub_Master_0 = g_bluesub_Master_0 * 2.81838274
  g_bluesub_Master_1 = g_bluesub_Master_1 * 2.81838274
  outc g_bluesub_Master_0 / 32768, g_bluesub_Master_1 / 32768
  g_bluemix_4_0 = 0
  g_bluemix_4_1 = 0
  g_bluemix_5_0 = 0
  g_bluemix_5_1 = 0
  g_bluemix_8_0 = 0
  g_bluemix_8_1 = 0
  g_bluemix_9_0 = 0
  g_bluemix_9_1 = 0
  g_bluemix_10_0 = 0
  g_bluemix_10_1 = 0
  g_bluemix_11_0 = 0
  g_bluemix_11_1 = 0
  g_bluesub_SubChannel1_0 = 0
  g_bluesub_SubChannel1_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 45

// Horner and Ayers French Horn tables

i 5  0.0       10           62      2  120.0   -0.7        2 3
i 5  0.0       10           62      2  121.875 0.7         2 3
i 5  3.0       7            58      2  161.25  -0.8        2 3
i 5  3.0       7            58      2  213.75  0.8         2 3
i 5  10.0      10           62      2  120.0   -0.7        2 3
i 5  10.0      10           62      2  121.875 0.7         2 3
i 5  13.0      7            58      2  161.25  -0.8        2 3
i 5  13.0      7            58      2  213.75  0.8         2 3
i 5  20.0      10           62      2  120.0   -0.7        2 3
i 5  20.0      10           62      2  121.875 0.7         2 3
i 5  23.0      7            58      2  161.25  -0.8        2 3
i 5  23.0      7            58      2  213.75  0.8         2 3
i 5  30.0      10           62      2  120.0   -0.7        2 3
i 5  30.0      10           62      2  121.875 0.7         2 3
i 5  33.0      7            58      2  161.25  -0.8        2 3
i 5  33.0      7            58      2  213.75  0.8         2 3
i 5  40.0      10           62      2  120.0   -0.7        2 3
i 5  40.0      10           62      2  121.875 0.7         2 3
i 5  43.0      7            58      2  161.25  -0.8        2 3
i 5  43.0      7            58      2  213.75  0.8         2 3
i 5  50.0      10           62      2  120.0   -0.7        2 3
i 5  50.0      10           62      2  121.875 0.7         2 3
i 5  53.0      7            58      2  161.25  -0.8        2 3
i 5  53.0      7            58      2  213.75  0.8         2 3
i 5  60.0      10           62      2  120.0   -0.7        2 3
i 5  60.0      10           62      2  121.875 0.7         2 3
i 5  63.0      7            58      2  161.25  -0.8        2 3
i 5  63.0      7            58      2  213.75  0.8         2 3
i 5  70.0      10           62      2  120.0   -0.7        2 3
i 5  70.0      10           62      2  121.875 0.7         2 3
i 5  73.0      7            58      2  161.25  -0.8        2 3
i 5  73.0      7            58      2  213.75  0.8         2 3
i 5  80.0      10           62      2  120.0   -0.7        2 3
i 5  80.0      10           62      2  121.875 0.7         2 3
i 5  83.0      7            58      2  161.25  -0.8        2 3
i 5  83.0      7            58      2  213.75  0.8         2 3
i 5  90.0      10           62      2  120.0   -0.7        2 3
i 5  90.0      10           62      2  121.875 0.7         2 3
i 5  93.0      7            58      2  161.25  -0.8        2 3
i 5  93.0      7            58      2  213.75  0.8         2 3
i 5  100.0     10           62      2  120.0   -0.7        2 3
i 5  100.0     10           62      2  121.875 0.7         2 3
i 5  103.0     7            58      2  161.25  -0.8        2 3
i 5  103.0     7            58      2  213.75  0.8         2 3
i 5  110.0     10           62      2  120.0   -0.7        2 3
i 5  110.0     10           62      2  121.875 0.7         2 3
i 5  113.0     7            58      2  161.25  -0.8        2 3
i 5  113.0     7            58      2  213.75  0.8         2 3
i 5  120.0     10           62      2  120.0   -0.7        2 3
i 5  120.0     10           62      2  121.875 0.7         2 3
i 5  123.0     7            58      2  161.25  -0.8        2 3
i 5  123.0     7            58      2  213.75  0.8         2 3
i 11 5.0       10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 15.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 25.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 35.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 45.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 55.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 65.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 75.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 85.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 95.0      10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 105.0     10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 115.0     10           58      1  240     1.324717957 1 0 1 3 3 1
i 11 125.0     10           58      1  240     1.324717957 1 0 1 3 3 1
i 9  28.0      2.1578948498 240.0   29 0       0.5
i 9  28.0      2.1578948498 270.0   29 0       0.5
i 9  30.157894 2.1578948498 270.0   29 0       0.5
i 9  30.157894 2.1578948498 283.125 29 0       0.5
i 9  32.31579  2.1578948498 360.0   29 0       0.5
i 9  32.31579  2.1578948498 283.125 29 0       0.5
i 9  34.473686 2.1578948498 375.0   29 0       0.5
i 9  34.473686 2.1578948498 360.0   29 0       0.5
i 9  36.63158  2.1578948498 283.125 29 0       0.5
i 9  36.63158  2.1578948498 375.0   29 0       0.5
i 9  38.789474 2.1578948498 270.0   29 0       0.5
i 9  38.789474 2.1578948498 360.0   29 0       0.5
i 9  40.94737  2.1578948498 283.125 29 0       0.5
i 9  43.105263 2.1578948498 240.0   29 0       0.5
i 9  40.94737  2.1578948498 240.0   29 0       0.5
i 9  43.105263 2.1578948498 360.0   29 0       0.5
i 9  45.26316  2.1578948498 270.0   29 0       0.5
i 9  45.26316  2.1578948498 375.0   29 0       0.5
i 9  47.42105  2.1578948498 375.0   29 0       0.5
i 9  47.42105  2.1578948498 240.0   29 0       0.5
i 9  49.57895  2.1578948498 360.0   29 0       0.5
i 9  49.57895  2.1578948498 240.0   29 0       0.5
i 9  51.736843 2.1578948498 375.0   29 0       0.5
i 9  51.736843 2.1578948498 270.0   29 0       0.5
i 9  53.894737 2.1578948498 375.0   29 0       0.5
i 9  53.894737 2.1578948498 283.125 29 0       0.5
i 9  56.052635 2.1578948498 270.0   29 0       0.5
i 9  56.052635 2.1578948498 360.0   29 0       0.5
i 9  58.210526 2.1578948498 283.125 29 0       0.5
i 9  58.210526 2.1578948498 240.0   29 0       0.5
i 9  60.368423 2.1578948498 270.0   29 0       0.5
i 9  60.368423 2.1578948498 240.0   29 0       0.5
i 9  62.526318 2.1578948498 283.125 29 0       0.5
i 9  62.526318 2.1578948498 270.0   29 0       0.5
i 9  64.68421  2.1578948498 360.0   29 0       0.5
i 9  64.68421  2.1578948498 283.125 29 0       0.5
i 9  66.8421   2.1578948498 375.0   29 0       0.5
i 9  66.8421   2.1578948498 360.0   29 0       0.5
i 9  107.8421  2.1578948498 240.0   29 0       0.5
i 9  107.8421  2.1578948498 270.0   29 0       0.5
i 9  105.68421 2.1578948498 270.0   29 0       0.5
i 9  105.68421 2.1578948498 283.125 29 0       0.5
i 9  103.52632 2.1578948498 360.0   29 0       0.5
i 9  103.52632 2.1578948498 283.125 29 0       0.5
i 9  101.36842 2.1578948498 375.0   29 0       0.5
i 9  101.36842 2.1578948498 360.0   29 0       0.5
i 9  99.210526 2.1578948498 283.125 29 0       0.5
i 9  99.210526 2.1578948498 375.0   29 0       0.5
i 9  97.052635 2.1578948498 270.0   29 0       0.5
i 9  97.052635 2.1578948498 360.0   29 0       0.5
i 9  94.89474  2.1578948498 283.125 29 0       0.5
i 9  94.89474  2.1578948498 240.0   29 0       0.5
i 9  92.73685  2.1578948498 240.0   29 0       0.5
i 9  92.73685  2.1578948498 360.0   29 0       0.5
i 9  90.57895  2.1578948498 270.0   29 0       0.5
i 9  90.57895  2.1578948498 375.0   29 0       0.5
i 9  88.42105  2.1578948498 375.0   29 0       0.5
i 9  88.42105  2.1578948498 240.0   29 0       0.5
i 9  86.26316  2.1578948498 360.0   29 0       0.5
i 9  86.26316  2.1578948498 240.0   29 0       0.5
i 9  84.10526  2.1578948498 375.0   29 0       0.5
i 9  84.10526  2.1578948498 270.0   29 0       0.5
i 9  81.94737  2.1578948498 375.0   29 0       0.5
i 9  81.94737  2.1578948498 283.125 29 0       0.5
i 9  79.789474 2.1578948498 270.0   29 0       0.5
i 9  79.789474 2.1578948498 360.0   29 0       0.5
i 9  77.63158  2.1578948498 283.125 29 0       0.5
i 9  77.63158  2.1578948498 240.0   29 0       0.5
i 9  75.47369  2.1578948498 270.0   29 0       0.5
i 9  75.47369  2.1578948498 240.0   29 0       0.5
i 9  73.31579  2.1578948498 283.125 29 0       0.5
i 9  73.31579  2.1578948498 270.0   29 0       0.5
i 9  71.1579   2.1578948498 360.0   29 0       0.5
i 9  71.1579   2.1578948498 283.125 29 0       0.5
i 9  69.0      2.1578948498 375.0   29 0       0.5
i 9  69.0      2.1578948498 360.0   29 0       0.5
i 4  28.0      2            480.0   32 0       -0.5
i 4  28.0      2            540.0   32 0       -0.5
i 4  30.0      2            540.0   32 0       -0.5
i 4  30.0      2            566.25  32 0       -0.5
i 4  32.0      2            566.25  32 0       -0.5
i 4  32.0      2            645.0   32 0       -0.5
i 4  34.0      2            645.0   32 0       -0.5
i 4  34.0      2            720.0   32 0       -0.5
i 4  36.0      2            750.0   32 0       -0.5
i 4  36.0      2            720.0   32 0       -0.5
i 4  38.0      2            855.0   32 0       -0.5
i 4  38.0      2            750.0   32 0       -0.5
i 4  40.0      2            855.0   32 0       -0.5
i 4  40.0      2            720.0   32 0       -0.5
i 4  42.0      2            750.0   32 0       -0.5
i 4  42.0      2            645.0   32 0       -0.5
i 4  44.0      2            566.25  32 0       -0.5
i 4  44.0      2            720.0   32 0       -0.5
i 4  46.0      2            540.0   32 0       -0.5
i 4  46.0      2            645.0   32 0       -0.5
i 4  48.0      2            480.0   32 0       -0.5
i 4  48.0      2            566.25  32 0       -0.5
i 4  50.0      2            645.0   32 0       -0.5
i 4  50.0      2            480.0   32 0       -0.5
i 4  52.0      2            720.0   32 0       -0.5
i 4  52.0      2            540.0   32 0       -0.5
i 4  54.0      2            750.0   32 0       -0.5
i 4  54.0      2            566.25  32 0       -0.5
i 4  56.0      2            645.0   32 0       -0.5
i 4  56.0      2            855.0   32 0       -0.5
i 4  58.0      2            566.25  32 0       -0.5
i 4  58.0      2            855.0   32 0       -0.5
i 4  60.0      2            750.0   32 0       -0.5
i 4  60.0      2            540.0   32 0       -0.5
i 4  62.0      2            720.0   32 0       -0.5
i 4  62.0      2            480.0   32 0       -0.5
i 4  64.0      2            480.0   32 0       -0.5
i 4  64.0      2            750.0   32 0       -0.5
i 4  66.0      2            855.0   32 0       -0.5
i 4  66.0      2            540.0   32 0       -0.5
i 4  68.0      2            855.0   32 0       -0.5
i 4  68.0      2            480.0   32 0       -0.5
i 4  70.0      2            750.0   32 0       -0.5
i 4  70.0      2            480.0   32 0       -0.5
i 4  72.0      2            855.0   32 0       -0.5
i 4  72.0      2            540.0   32 0       -0.5
i 4  74.0      2            855.0   32 0       -0.5
i 4  74.0      2            566.25  32 0       -0.5
i 4  76.0      2            750.0   32 0       -0.5
i 4  76.0      2            540.0   32 0       -0.5
i 4  78.0      2            720.0   32 0       -0.5
i 4  78.0      2            480.0   32 0       -0.5
i 4  80.0      2            645.0   32 0       -0.5
i 4  80.0      2            480.0   32 0       -0.5
i 4  82.0      2            540.0   32 0       -0.5
i 4  82.0      2            720.0   32 0       -0.5
i 4  84.0      2            566.25  32 0       -0.5
i 4  84.0      2            750.0   32 0       -0.5
i 4  86.0      2            645.0   32 0       -0.5
i 4  86.0      2            855.0   32 0       -0.5
i 4  88.0      2            855.0   32 0       -0.5
i 4  88.0      2            720.0   32 0       -0.5
i 4  90.0      2            750.0   32 0       -0.5
i 4  90.0      2            645.0   32 0       -0.5
i 4  92.0      2            720.0   32 0       -0.5
i 4  92.0      2            566.25  32 0       -0.5
i 4  94.0      2            645.0   32 0       -0.5
i 4  94.0      2            540.0   32 0       -0.5
i 4  96.0      2            566.25  32 0       -0.5
i 4  96.0      2            480.0   32 0       -0.5
i 4  98.0      2            540.0   32 0       -0.5
i 4  98.0      2            480.0   32 0       -0.5
i 4  100.0     2            540.0   32 0       -0.5
i 4  100.0     2            566.25  32 0       -0.5
i 4  102.0     2            566.25  32 0       -0.5
i 4  102.0     2            645.0   32 0       -0.5
i 4  104.0     2            645.0   32 0       -0.5
i 4  104.0     2            720.0   32 0       -0.5
i 4  106.0     2            750.0   32 0       -0.5
i 4  106.0     2            720.0   32 0       -0.5
i 4  108.0     2            855.0   32 0       -0.5
i 4  108.0     2            750.0   32 0       -0.5
i 12 0         138
e
</CsScore>
</CsoundSynthesizer>
