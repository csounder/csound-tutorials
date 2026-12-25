<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-tuning-in-modern.csd: Tuning In 01
// Kari Väkevä. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // (sine for tremolo)
Tab2@global:i = ftgen(2, 0, 32768, 20, 5, 1)  // (blackman-harris for loc rotate)

// TuningIn__01.orc
// By Kari Vakeva, 2002 (c)

zakinit 33, 1

// The instr 1 - SUBTRACTIVE SYNTHESIS
// There is a random number generator (rand) which send output to
// multiple resonators (reson). Envelopes and bandwidth are also
// randomized to color the sound.
// Output is sent to a sound output device instr 99 via zak system
// (zawm instruction).
instr 1
  ia1:i = p4                                   // amplitude at start
  ia2:i = p5                                   // end
  if1:i = p6                                   // frequency
  if2:i = p7
  fdr:i = p8                                   // frequency difference (of "partials")
  sc1:i = p9                                   // amplitude scaling ( -"- )
  sc2:i = p10
  bw1:i = p11                                  // bandwidth
  bw2:i = p12
  bwvar1:i = p13                               // BW variability
  bwvar2:i = p14
  bassdr:i = p15                               // starting partial (from imagined bass)
  ba1:i = p16                                  // base amplification
  ba2:i = p17
  prs:i = p18                                  // presence (direct signal out amps)
  ach:i = p19                                  // output ch no. (start)
  bch:i = (p19 + 1)

  kbw:k = expseg:k(100, p3 * 0.1, bw1, p3 * 0.8, bw2, p3 * 0.1, 100)
  kf1:k = expseg:k(if1, p3, if2)
  kf2:k = kf1 + (1 * fdr * kf1)
  kf3:k = kf1 + (2 * fdr * kf1)
  kf4:k = kf1 + (3 * fdr * kf1)
  kf5:k = kf1 + (4 * fdr * kf1)
  kf6:k = kf1 + (5 * fdr * kf1)
  kf7:k = kf1 + (6 * fdr * kf1)
  kf8:k = kf1 + (7 * fdr * kf1)
  kf9:k = kf1 + (8 * fdr * kf1)
  f10:k = kf1 + (9 * fdr * kf1)
  f11:k = kf1 + (10 * fdr * kf1)
  f12:k = kf1 + (11 * fdr * kf1)
  f13:k = kf1 + (12 * fdr * kf1)
  f14:k = kf1 + (13 * fdr * kf1)
  f15:k = kf1 + (14 * fdr * kf1)
  f16:k = kf1 + (15 * fdr * kf1)
  f17:k = kf1 + (16 * fdr * kf1)
  f18:k = kf1 + (17 * fdr * kf1)
  f19:k = kf1 + (18 * fdr * kf1)
  f20:k = kf1 + (19 * fdr * kf1)
  f21:k = kf1 + (20 * fdr * kf1)
  f22:k = kf1 + (21 * fdr * kf1)
  f23:k = kf1 + (22 * fdr * kf1)
  f24:k = kf1 + (23 * fdr * kf1)
  f25:k = kf1 + (24 * fdr * kf1)
  f26:k = kf1 + (25 * fdr * kf1)
  f27:k = kf1 + (26 * fdr * kf1)
  f28:k = kf1 + (27 * fdr * kf1)
  f29:k = kf1 + (28 * fdr * kf1)
  f30:k = kf1 + (29 * fdr * kf1)
  a1_:k = linseg:k(0, p3 * 0.2, ia1, p3 * 0.5, ia2, p3 * 0.3, 0)
  kae:k = expseg:k(0.1, p3 * 0.1, 1, p3 * 0.8, 1, p3 * 0.1, 0.1)
  ka1:k = a1_ * kae
  ksc:k = expseg:k(sc1, p3, sc2)
  ka2:k = (ka1 / 2) * (2 * ksc / (1 + ksc) + (ksc / (abs(2 - ksc) + 1)))
  ka3:k = (ka1 / 3) * (2 * ksc / (1 + ksc) + (ksc / (abs(3 - ksc) + 1)))
  ka4:k = (ka1 / 4) * (2 * ksc / (1 + ksc) + (ksc / (abs(4 - ksc) + 1)))
  ka5:k = (ka1 / 5) * (2 * ksc / (1 + ksc) + (ksc / (abs(5 - ksc) + 1)))
  ka6:k = (ka1 / 6) * (2 * ksc / (1 + ksc) + (ksc / (abs(6 - ksc) + 1)))
  ka7:k = (ka1 / 7) * (2 * ksc / (1 + ksc) + (ksc / (abs(7 - ksc) + 1)))
  ka8:k = (ka1 / 8) * (2 * ksc / (1 + ksc) + (ksc / (abs(8 - ksc) + 1)))
  ka9:k = (ka1 / 9) * (2 * ksc / (1 + ksc) + (ksc / (abs(9 - ksc) + 1)))
  ka10:k = (ka1 / 10) * (2 * ksc / (1 + ksc) + (ksc / (abs(10 - ksc) + 1)))
  ka11:k = (ka1 / 11) * (2 * ksc / (1 + ksc) + (ksc / (abs(11 - ksc) + 1)))
  ka12:k = (ka1 / 12) * (2 * ksc / (1 + ksc) + (ksc / (abs(12 - ksc) + 1)))
  ka13:k = (ka1 / 13) * (2 * ksc / (1 + ksc) + (ksc / (abs(13 - ksc) + 1)))
  ka14:k = (ka1 / 14) * (2 * ksc / (1 + ksc) + (ksc / (abs(14 - ksc) + 1)))
  ka15:k = (ka1 / 15) * (2 * ksc / (1 + ksc) + (ksc / (abs(15 - ksc) + 1)))
  ka16:k = (ka1 / 16) * (2 * ksc / (1 + ksc) + (ksc / (abs(16 - ksc) + 1)))
  ka17:k = (ka1 / 17) * (2 * ksc / (1 + ksc) + (ksc / (abs(17 - ksc) + 1)))
  ka18:k = (ka1 / 18) * (2 * ksc / (1 + ksc) + (ksc / (abs(18 - ksc) + 1)))
  ka19:k = (ka1 / 19) * (2 * ksc / (1 + ksc) + (ksc / (abs(19 - ksc) + 1)))
  ka20:k = (ka1 / 20) * (2 * ksc / (1 + ksc) + (ksc / (abs(20 - ksc) + 1)))
  ka21:k = (ka1 / 21) * (2 * ksc / (1 + ksc) + (ksc / (abs(21 - ksc) + 1)))
  ka22:k = (ka1 / 22) * (2 * ksc / (1 + ksc) + (ksc / (abs(22 - ksc) + 1)))
  ka23:k = (ka1 / 23) * (2 * ksc / (1 + ksc) + (ksc / (abs(23 - ksc) + 1)))
  ka24:k = (ka1 / 24) * (2 * ksc / (1 + ksc) + (ksc / (abs(24 - ksc) + 1)))
  ka25:k = (ka1 / 25) * (2 * ksc / (1 + ksc) + (ksc / (abs(25 - ksc) + 1)))
  ka26:k = (ka1 / 26) * (2 * ksc / (1 + ksc) + (ksc / (abs(26 - ksc) + 1)))
  ka27:k = (ka1 / 27) * (2 * ksc / (1 + ksc) + (ksc / (abs(27 - ksc) + 1)))
  ka28:k = (ka1 / 28) * (2 * ksc / (1 + ksc) + (ksc / (abs(28 - ksc) + 1)))
  ka29:k = (ka1 / 29) * (2 * ksc / (1 + ksc) + (ksc / (abs(29 - ksc) + 1)))
  ka30:k = (ka1 / 30) * (2 * ksc / (1 + ksc) + (ksc / (abs(30 - ksc) + 1)))
  var:k = expseg:k(bwvar1, p3, bwvar2)
  kr1:k = randi:k(var, 79.0, 0.5, 1)
  kr2:k = randi:k(var, 18.1, 0.5, 1)
  kr3:k = randi:k(var, 27.2, 0.5, 1)
  kr4:k = randi:k(var, 36.3, 0.5, 1)
  kr5:k = randi:k(var, 45.4, 0.5, 1)
  kr6:k = randi:k(var, 54.5, 0.5, 1)
  kr7:k = randi:k(var, 63.6, 0.5, 1)
  kr8:k = randi:k(var, 72.7, 0.5, 1)
  kr9:k = randi:k(var, 81.8, 0.5, 1)
  r10:k = randi:k(var, 90.9, 0.5, 1)
  r11:k = randi:k(var, 19.0, 0.5, 1)
  r12:k = randi:k(var, 28.1, 0.5, 1)
  r13:k = randi:k(var, 37.2, 0.5, 1)
  r14:k = randi:k(var, 46.3, 0.5, 1)
  r15:k = randi:k(var, 55.4, 0.5, 1)
  r16:k = randi:k(var, 64.5, 0.5, 1)
  r17:k = randi:k(var, 73.6, 0.5, 1)
  r18:k = randi:k(var, 82.7, 0.5, 1)
  r19:k = randi:k(var, 91.8, 0.5, 1)
  r20:k = randi:k(var, 89.9, 0.5, 1)
  r21:k = randi:k(var, 55.0, 0.5, 1)
  r22:k = randi:k(var, 34.1, 0.5, 1)
  r23:k = randi:k(var, 21.2, 0.5, 1)
  r24:k = randi:k(var, 13.3, 0.5, 1)
  r25:k = randi:k(var, 8.4, 0.5, 1)
  r26:k = randi:k(var, 5.5, 0.5, 1)
  r27:k = randi:k(var, 3.6, 0.5, 1)
  r28:k = randi:k(var, 2.7, 0.5, 1)
  r29:k = randi:k(var, 1.8, 0.5, 1)
  r30:k = randi:k(var, 0.9, 0.5, 1)

  a0:a = rand:a(32000, 0.5, 1)
  a1:a = reson(a0 * ka1, kf1, (kbw + abs(kr1)), 1)
  a2:a = reson(a0 * ka2, kf2, (kbw + abs(kr2)), 1)
  a3:a = reson(a0 * ka3, kf3, (kbw + abs(kr3)), 1)
  a4:a = reson(a0 * ka4, kf4, (kbw + abs(kr4)), 1)
  a5:a = reson(a0 * ka5, kf5, (kbw + abs(kr5)), 1)
  a6:a = reson(a0 * ka6, kf6, (kbw + abs(kr6)), 1)
  a7:a = reson(a0 * ka7, kf7, (kbw + abs(kr7)), 1)
  a8:a = reson(a0 * ka8, kf8, (kbw + abs(kr8)), 1)
  a9:a = reson(a0 * ka9, kf9, (kbw + abs(kr9)), 1)
  a10:a = reson(a0 * ka10, f10, (kbw + abs(r10)), 1)
  a11:a = reson(a0 * ka11, f11, (kbw + abs(r11)), 1)
  a12:a = reson(a0 * ka12, f12, (kbw + abs(r12)), 1)
  a13:a = reson(a0 * ka13, f13, (kbw + abs(r13)), 1)
  a14:a = reson(a0 * ka14, f14, (kbw + abs(r14)), 1)
  a15:a = reson(a0 * ka15, f15, (kbw + abs(r15)), 1)
  a16:a = reson(a0 * ka16, f16, (kbw + abs(r16)), 1)
  a17:a = reson(a0 * ka17, f17, (kbw + abs(r17)), 1)
  a18:a = reson(a0 * ka18, f18, (kbw + abs(r18)), 1)
  a19:a = reson(a0 * ka19, f19, (kbw + abs(r19)), 1)
  a20:a = reson(a0 * ka20, f20, (kbw + abs(r20)), 1)
  a21:a = reson(a0 * ka21, f21, (kbw + abs(r21)), 1)
  a22:a = reson(a0 * ka22, f22, (kbw + abs(r22)), 1)
  a23:a = reson(a0 * ka23, f23, (kbw + abs(r23)), 1)
  a24:a = reson(a0 * ka24, f24, (kbw + abs(r24)), 1)
  a25:a = reson(a0 * ka25, f25, (kbw + abs(r25)), 1)
  a26:a = reson(a0 * ka26, f26, (kbw + abs(r26)), 1)
  a27:a = reson(a0 * ka27, f27, (kbw + abs(r27)), 1)
  a28:a = reson(a0 * ka28, f28, (kbw + abs(r28)), 1)
  a29:a = reson(a0 * ka29, f29, (kbw + abs(r29)), 1)
  a30:a = reson(a0 * ka30, f30, (kbw + abs(r30)), 1)
  aSum:a = dcblock((a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11 + a12 + a13 + a14 + a15 + a16 + a17 + a18 + a19 + a20 + a21 + a22 + a23 + a24 + a25 + a26 + a27 + a28 + a29 + a30))

  kba:k = expseg:k(ba1, p3, ba2)
  a101:a = reson(aSum, (kf1 * bassdr), (1 + kbw / 9.5), 1)
  a102:a = reson(aSum, (kf1 * bassdr + 1 * fdr * kf1), (1 + kbw / 11), 1)
  a103:a = reson(aSum, (kf1 * bassdr + 2 * fdr * kf1), (1 + kbw / 13), 1)
  a104:a = reson(aSum, (kf1 * bassdr + 3 * fdr * kf1), (1 + kbw / 16), 1)
  a105:a = reson(aSum, (kf1 * bassdr + 4 * fdr * kf1), (1 + kbw / 21), 1)

  ke:k = linseg:k(0, 0.005, 5.0, (p3 - 0.02), 5.0, 0.015, 0) // (just to prevent possible "clicks")

  kte:k = (0.065 + ka1 / (7.3 + ka1))          // (add some tremolo)
  toff:k = (1.01 - kte)
  rtr:k = randi:k(3.14, 0.9, 0.5, 1)
  tr_:k = oscil:k(kte, (4200 / (600 + kf1) + rtr), 1)
  ktr:k = (toff + tr_)
  trb:k = (toff - tr_)

  aout:a = dcblock((aSum * ktr + (a101 + a102 + a103 + a104 + a105) * kba * trb) * ke)

  zawm (aout * prs), ach                       // direct (presence) output channel
  zawm aout, bch                               // background (reverb) output

endin

// The instr 99 - REVERBERATOR/SPATIALIZER
// Receives input from instr 1 (zar instruction) (32 fixed channels).
// Reverberates the sound (delay and nreverb instructions).
// HRTF spatializes the sound (hrtfstat instruction; also phasor
// and table instructions used to rotate the sound slightly
// NOTE: the inherent rotate feature of hrtfer is not used
// because of clicks experienced on its performance [like reported
// by Cheng and Wakefield in Computer Music Journal, 2001/4]).
// Finally the sound is sent out to a file (outs instructions).
instr 99

  src1:a = zar(1)                              // ******* the foreground section ***********
  src2:a = zar(2)
  src3:a = zar(3)
  src4:a = zar(4)
  src5:a = zar(5)
  src6:a = zar(6)
  src7:a = zar(7)
  src8:a = zar(8)
  src9:a = zar(9)
  src10:a = zar(10)
  src11:a = zar(11)
  src12:a = zar(12)
  src13:a = zar(13)
  src14:a = zar(14)
  src15:a = zar(15)
  src16:a = zar(16)

  ph1f:k = expseg:k(0.005, 0.6 * p3, 0.05, 0.4 * p3, 0.001)
  ph3f:k = expseg:k(0.004, 0.62 * p3, 0.047, 0.38 * p3, 0.002)
  ph5f:k = expseg:k(0.006, 0.64 * p3, 0.047, 0.36 * p3, 0.001)
  ph7f:k = expseg:k(0.003, 0.66 * p3, 0.042, 0.34 * p3, 0.002)
  ph9f:k = expseg:k(0.007, 0.68 * p3, 0.04, 0.32 * p3, 0.001)
  ph11f:k = expseg:k(0.002, 0.7 * p3, 0.038, 0.3 * p3, 0.002)
  ph13f:k = expseg:k(0.008, 0.72 * p3, 0.036, 0.28 * p3, 0.003)
  ph15f:k = expseg:k(0.001, 0.74 * p3, 0.034, 0.26 * p3, 0.001)
  ph1:k = phasor:k(ph1f, 0.7)
  ph3:k = phasor:k(ph3f, 0.6)
  ph5:k = phasor:k(ph5f, 0.5)
  ph7:k = phasor:k(ph7f, 0.4)
  ph9:k = phasor:k(ph9f, 0.3)
  ph11:k = phasor:k(ph11f, 0.2)
  ph13:k = phasor:k(ph13f, 0.1)
  ph15:k = phasor:k(ph15f)
  m1a:k = table:k(ph1, 2, 1)                   // (use normalized indexing into f2)
  m1b:k = table:k((ph1 + 0.33), 2, 1, 0, 1)    // (zero offset, wrap mode)
  m1c:k = table:k((ph1 + 0.67), 2, 1, 0, 1)
  m3a:k = table:k(ph3, 2, 1)
  m3b:k = table:k((ph3 + 0.33), 2, 1, 0, 1)
  m3c:k = table:k((ph3 + 0.67), 2, 1, 0, 1)
  m5a:k = table:k(ph5, 2, 1)
  m5b:k = table:k((ph5 + 0.33), 2, 1, 0, 1)
  m5c:k = table:k((ph5 + 0.67), 2, 1, 0, 1)
  m7a:k = table:k(ph7, 2, 1)
  m7b:k = table:k((ph7 + 0.33), 2, 1, 0, 1)
  m7c:k = table:k((ph7 + 0.67), 2, 1, 0, 1)
  m9a:k = table:k(ph9, 2, 1)
  m9b:k = table:k((ph9 + 0.33), 2, 1, 0, 1)
  m9c:k = table:k((ph9 + 0.67), 2, 1, 0, 1)
  m11a:k = table:k(ph11, 2, 1)
  m11b:k = table:k((ph11 + 0.33), 2, 1, 0, 1)
  m11c:k = table:k((ph11 + 0.67), 2, 1, 0, 1)
  m13a:k = table:k(ph13, 2, 1)
  m13b:k = table:k((ph13 + 0.33), 2, 1, 0, 1)
  m13c:k = table:k((ph13 + 0.67), 2, 1, 0, 1)
  m15a:k = table:k(ph15, 2, 1)
  m15b:k = table:k((ph15 + 0.33), 2, 1, 0, 1)
  m15c:k = table:k((ph15 + 0.67), 2, 1, 0, 1)

  ah1:a = (src1 * m1a + src3 * m3c + src7 * m7b + src9 * m9a + src11 * m11c + src15 * m15b)
  ah2:a = (src1 * m1b + src3 * m3a + src5 * m5c + src9 * m9b + src11 * m11a + src13 * m13c)
  ah3:a = (src3 * m3b + src5 * m5a + src7 * m7c + src11 * m11b + src13 * m13a + src15 * m15c)
  ah4:a = (src1 * m1c + src5 * m5b + src7 * m7a + src9 * m9c + src13 * m13b + src15 * m15a)

  a10:a = (src2 * m1b + src4 * m3a + src6 * m5c + src10 * m9b + src12 * m11a + src14 * m13c + 0.6 * (src2 * m1a + src4 * m3c + src8 * m7b + src10 * m9a + src12 * m11c + src16 * m15b) + 0.4 * (src2 * m1c + src6 * m5b + src8 * m7a + src10 * m9c + src14 * m13b + src16 * m15a))
  a20:a = (src4 * m3b + src6 * m5a + src8 * m7c + src12 * m11b + src14 * m13a + src16 * m15c + 0.4 * (src2 * m1a + src4 * m3c + src8 * m7b + src10 * m9a + src12 * m11c + src16 * m15b) + 0.6 * (src2 * m1c + src6 * m5b + src8 * m7a + src10 * m9c + src14 * m13b + src16 * m15a))
  a11:a = delay(a10, 0.008)
  a21:a = delay(a20, 0.007)
  a12:a = nreverb((a10 * 0.5), 2.0, 0.8)
  a22:a = nreverb((a20 * 0.5), 2.0, 0.8)
  outs ((a11 + a12) * 0.7209) / 51200, ((a21 + a22)) / 51200 // (output fore/middleground reverb)

  src17:a = zar(17)                            // ******* the (backmost) background section ***********
  src18:a = zar(18)
  src19:a = zar(19)
  src20:a = zar(20)
  src21:a = zar(21)
  src22:a = zar(22)
  src23:a = zar(23)
  src24:a = zar(24)
  src25:a = zar(25)
  src26:a = zar(26)
  src27:a = zar(27)
  src28:a = zar(28)
  src29:a = zar(29)
  src30:a = zar(30)
  src31:a = zar(31)
  src32:a = zar(32)

  ph17f:k = linseg:k(0.05, p3, -0.015)
  ph19f:k = linseg:k(0.045, p3, -0.02)
  ph21f:k = linseg:k(0.04, p3, -0.025)
  ph23f:k = linseg:k(0.035, p3, -0.03)
  ph25f:k = linseg:k(0.03, p3, -0.035)
  ph27f:k = linseg:k(0.025, p3, -0.04)
  ph29f:k = linseg:k(0.02, p3, -0.045)
  ph31f:k = linseg:k(0.015, p3, -0.05)
  ph17:k = phasor:k(ph17f)
  ph19:k = phasor:k(ph19f, 0.1)
  ph21:k = phasor:k(ph21f, 0.2)
  ph23:k = phasor:k(ph23f, 0.3)
  ph25:k = phasor:k(ph25f, 0.4)
  ph27:k = phasor:k(ph27f, 0.5)
  ph29:k = phasor:k(ph29f, 0.6)
  ph31:k = phasor:k(ph31f, 0.7)
  m17a:k = table:k(ph17, 2, 1)                 // (use normalized indexing into f2)
  m17b:k = table:k((ph17 + 0.33), 2, 1, 0, 1)  // (zero offset, wrap mode)
  m17c:k = table:k((ph17 + 0.67), 2, 1, 0, 1)
  m19a:k = table:k(ph19, 2, 1)
  m19b:k = table:k((ph19 + 0.33), 2, 1, 0, 1)
  m19c:k = table:k((ph19 + 0.67), 2, 1, 0, 1)
  m21a:k = table:k(ph21, 2, 1)
  m21b:k = table:k((ph21 + 0.33), 2, 1, 0, 1)
  m21c:k = table:k((ph21 + 0.67), 2, 1, 0, 1)
  m23a:k = table:k(ph23, 2, 1)
  m23b:k = table:k((ph23 + 0.33), 2, 1, 0, 1)
  m23c:k = table:k((ph23 + 0.67), 2, 1, 0, 1)
  m25a:k = table:k(ph25, 2, 1)
  m25b:k = table:k((ph25 + 0.33), 2, 1, 0, 1)
  m25c:k = table:k((ph25 + 0.67), 2, 1, 0, 1)
  m27a:k = table:k(ph27, 2, 1)
  m27b:k = table:k((ph27 + 0.33), 2, 1, 0, 1)
  m27c:k = table:k((ph27 + 0.67), 2, 1, 0, 1)
  m29a:k = table:k(ph29, 2, 1)
  m29b:k = table:k((ph29 + 0.33), 2, 1, 0, 1)
  m29c:k = table:k((ph29 + 0.67), 2, 1, 0, 1)
  m31a:k = table:k(ph31, 2, 1)
  m31b:k = table:k((ph31 + 0.33), 2, 1, 0, 1)
  m31c:k = table:k((ph31 + 0.67), 2, 1, 0, 1)

  ah5:a = (src17 * m17a + src19 * m19c + src23 * m23b + src25 * m25a + src27 * m27c + src31 * m31b)
  ah6:a = (src17 * m17b + src19 * m19a + src21 * m21c + src25 * m25b + src27 * m27a + src29 * m29c)
  ah7:a = (src19 * m19b + src21 * m21a + src23 * m23c + src27 * m27b + src29 * m29a + src31 * m31c)
  ah8:a = (src17 * m17c + src21 * m21b + src23 * m23a + src25 * m25c + src29 * m29b + src31 * m31a)

  left:a, right:a hrtfstat ah1 + ah5, -170, -20, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  leftscale:a = left * 0.3 * 0.7209
  rightscale:a = right * 0.2
  outs leftscale / 51200, rightscale / 51200   // (output combined hrtf)

  left, right hrtfstat ah2 + ah6, -50, -30, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  leftscale = left * 0.5 * 0.7209
  rightscale = right * 0.05
  outs leftscale / 51200, rightscale / 51200

  left, right hrtfstat ah3 + ah7, 70, -10, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  leftscale = left * 0.2 * 0.7209
  rightscale = right * 0.12
  outs leftscale / 51200, rightscale / 51200

  left, right hrtfstat ah4 + ah8, 60, 45, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  leftscale = left * 0.2 * 0.7209
  rightscale = right * 0.2
  outs leftscale / 51200, rightscale / 51200

  kbe:k = expseg:k(0.05, (0.2 * p3), 1.1, (0.2 * p3), 0.15, (0.3 * p3), 0.1, (0.2 * p3), 1.8, (0.1 * p3), 0.03)
  a30:a = (src18 * m17b + src20 * m19a + src22 * m21c + src26 * m25b + src28 * m27a + src30 * m29c + 0.6 * (src18 * m17a + src20 * m19c + src24 * m23b + src26 * m25a + src28 * m27c + src32 * m31b) + 0.4 * (src18 * m17c + src22 * m21b + src24 * m23a + src26 * m25c + src30 * m29b + src32 * m31a)) * kbe
  a40:a = (src20 * m19b + src22 * m21a + src24 * m23c + src28 * m27b + src30 * m29a + src32 * m31c + 0.4 * (src18 * m17a + src20 * m19c + src24 * m23b + src26 * m25a + src28 * m27c + src32 * m31b) + 0.6 * (src18 * m17c + src22 * m21b + src24 * m23a + src26 * m25c + src30 * m29b + src32 * m31a)) * kbe
  a31:a = delay((a30 * 0.8), 0.015)
  a41:a = delay((a40 * 0.8), 0.016)
  a32:a = nreverb((a30 * 1.2), 4.0, 0.95)
  a42:a = nreverb((a40 * 1.2), 4.0, 0.95)
  outs ((a31 + a32) * 0.7209) / 51200, ((a41 + a42)) / 51200 // (output backmost reverb)

  zacl 1, 32
endin
</CsInstruments>
<CsScore>
// TuningIn__01.sco
// By Kari Vakeva, 2002 (c)

// (bass ) (hrtf )
// P1 p2   p3  p4   p5    p6                  p7                  p8      p9     p10      p11  p12   p13    p14    p15 p16 p17 p18 p19
//             a1   a2    f1                  f2                  fdr     asc1   asc2     bw1  bw2   bwvar1 bwvar2 bdr ba1 ba2 prs ch

i 1 16.4 11.6 1.19 .09 477.667638 477.667638 0.035714 1.0 13.6 16.0 3 38 12 0.178571 64 .1 .2 9

i 1 20 9 .5 .3 836.261591 836.261591 0.045455 0.3 3.6 4.0 9 38 12 0.136364 1 .1 .05 13

i 1 10.4 5.6 .5 .3 1167.238927 1167.238927 0.055556 10.0 0.1 16.0 13 58 12 0.166667 16 .1 .1 5

i 1 38.8 3.2 .3 .1 1548.756283 1548.756283 0.071429 1.0 3.6 256 17 98 12 0.071429 1 .1 .3 13

i 1 1 5 .2 .1 1733.884585 1733.884585 0.083333 11.0 0.01 64.0 19 178 12 0.25 64 .1 .1 9

i 1 5.4 7.8 .3 .1 1887.221317 1887.221317 0.1 0.1 1.6 16.0 21 158 12 0.5 16 .1 .1 5

i 1 11.2 33   .005 .01 320         320         0.03125  1.0  0.4  0.4  9   40  109 0.125    2  4
    .01 19
i 1 22.3 23   .005 .01 354.285714  354.285714  0.032258 1.0  0.6  2.0  0.3 78  12  0.225806 2  .1
    .01 25
i 1 1.8  36   .04  .01 354.285714  354.285714  0.032258 31.0 0.6  2.0  0.3 88  120 0.193548 2  16
    .01 27
i 1 31.1 8.9  .005 .01 391.836735  391.836735  0.033333 1.0  31.6 4.0  0.3 108 128 0.133333 2  32
    .01 31
i 1 32.7 7.3  .04  .02 391.836735  391.836735  0.033333 1.0  1.6  4.0  0.3 98  127 0.1      2  .1
    .01 17
i 1 18.1 21.9 .01  .04 698.468488  698.468488  0.041667 1.0  31.6 16.0 7   258 22  0.125    2  4
    .01 21
i 1 23.6 16.4 .03  .01 1078.074843 1078.074843 0.052632 1.0  0.6  8.0  12  148 52  0.210526 2  .1
    .01 19
i 1 15.4 30   .04  .01 1259.876937 1259.876937 0.058824 1.0  2.6  32.0 14  368 112 0.235294 62 .1
    .01 31
i 1 19   21   .02  .02 1643.578096 1643.578096 0.076923 1.0  2.6  128  18  188 32  0.153846 12 .1
    .01 23
i 1 31.8 9    .01  .03 1816.450518 1816.450518 0.090909 31.0 0.6  32.0 20  568 92  0.363636 2  4
    .01 19
i 1 6.3  2    .02  .01 1931.70975  1931.70975  0.166667 1.0  1.5  16.6 9.2 206 44  .7       2  8
    .01 17
i 1 37.2 2    .03  .01 1839.723571 1839.723571 0.2      1.0  0.5  32.6 9.2 556 74  .4       2  .1
    .01 23

i 99 0 36

e
</CsScore>
</CsoundSynthesizer>
