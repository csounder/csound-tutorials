<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-second-sleep-modern.csd: Second Sleep
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTblSz@global:i = 1048576

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

// "Fibonacci" wave (Mt. Meru A)
gFn2@global:i = ftgen(2, 0, gTblSz, 9, 1, 1, 0, 2, 0.5, 0, 3, 0.3333, 0, 5, 0.2, 0, 8, 0.125, 0, 13, 0.0769, 0, 21, 0.0476, 0, 34, 0.0294, 0, 55, 0.0182, 0, 89, 0.0112, 0, 144, 0.0069, 0)

g_bluemix_18_0@global:a init 0
g_bluemix_18_1@global:a init 0
g_bluemix_19_0@global:a init 0
g_bluemix_19_1@global:a init 0
g_bluemix_20_0@global:a init 0
g_bluemix_20_1@global:a init 0
g_bluesub_SubChannel1_0@global:a init 0
g_bluesub_SubChannel1_1@global:a init 0
g_bluesub_SubChannel2_0@global:a init 0
g_bluesub_SubChannel2_1@global:a init 0
g_bluesub_SubChannel3_0@global:a init 0
g_bluesub_SubChannel3_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

// git_sqr ftgen 0, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1
// git_sqr ftgen 0, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1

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
opcode blueEffect0(in1:a, in2:a):(a, a)

  krms1:k = rms(in1)
  arms1:a = upsamp(krms1)

  out1:a init 0
  out2:a init 0

  if 1 == 0 then
  out1 = compress(in1, in1, 0, 48, 60, 1.5, 0.0100000007, 0.0800000057, 0.05)
  else
  out1 = compress(in1, arms1, 0, 48, 60, 1.5, 0.0100000007, 0.0800000057, 0.05)
  endif

  krms2:k = rms(in2)
  arms2:a = upsamp(krms2)

  if 1 == 0 then
  out2 = compress(in2, in2, 0, 48, 60, 1.5, 0.0100000007, 0.0800000057, 0.05)
  else
  out2 = compress(in2, arms2, 0, 48, 60, 1.5, 0.0100000007, 0.0800000057, 0.05)
  endif

  out1 = out1
  out2 = out2

  // aout1 compress ain1, ain2,
  xout out1, out2

endop
opcode blueEffect1(in1:a, in2:a):(a, a)

  out1:a, out2:a reverbsc in1, in2, 0.85, 8000.0

  out1 = (in1 * 0.66999966) + (out1 * (1 - 0.66999966))
  out2 = (in2 * 0.66999966) + (out2 * (1 - 0.66999966))

  xout out1, out2

endop
opcode blueEffect2(in1:a, in2:a):(a, a)

  out1:a = butterlp(in1, sr / 2)
  out2:a = butterlp(in2, sr / 2)

  xout out1, out2

endop

instr 18                                      // Modified ResonantRhythm
  ifreq:i = p4
  bpm:i = p5
  subdiv:i = p6
  ipan:i = p7
  // optional
  vol:i = p8
  detune:k = p9
  bright:k = p10
  res:k = p11
  hpfreq:k = p12
  // setup
  amp:i = 0.2
  // defaults
  ifreq = (p4 >= 20) ? ifreq : cpspch(ifreq)
  vol = (vol == 0) ? 0.9 : vol
  detune = (detune == 0) ? 0.015 : detune
  bright = (bright == 0) ? 6.3619614 : bright
  res = (res == 0) ? 0.33750337 : res
  hpfreq = (hpfreq == 0) ? 720.0 : hpfreq
  // calculate iamp
  amp = amp * vol
  // seed
  // seed 0
  // iseed random 0, 1
  // envelope
  ampenv:a = linsegr:a(0, 0.40059987, 1, 1.75, 0)
  // sqr random
  sqrfreq:k = bpm * subdiv / 240
  kfreq:k = randi:k(0.5, sqrfreq, 0.1, 0.1)
  kfreq = (kfreq + 0.5) * bright
  // oscillators
  det:i = 0.015
  var:i = 0.005
  det2:i = 2 * det
  det3:i = 3 * (det + var)
  det4:i = 4 * (det + (var * 2))
  osc1:a = vco2(amp, ifreq, 2, 0.15215088)
  osc2:a = vco2(amp, ifreq + det, 2, 0.15215088)
  osc3:a = vco2(amp, ifreq + det2, 2, 0.15215088)
  osc4:a = vco2(amp, ifreq + det3, 2, 0.15215088)
  osc5:a = vco2(amp, ifreq + det4, 2, 0.15215088)
  osc6:a = vco2(amp, ifreq - det, 2, 0.15215088)
  osc7:a = vco2(amp, ifreq - det2, 2, 0.15215088)
  osc8:a = vco2(amp, ifreq - det3, 2, 0.15215088)
  osc9:a = vco2(amp, ifreq - det4, 2, 0.15215088)
  // mix
  aout:a = (osc1 + osc2 + osc3 + osc4 + osc5 + osc6 + osc7 + osc8 + osc8) * ampenv
  // filter
  aout = moogvcf2(aout, kfreq * ifreq, res)
  aout = atone(aout, hpfreq)
  // output
  outl:a, outr:a yipan ipan, aout
  g_bluemix_18_0 = g_bluemix_18_0 + outl
  g_bluemix_18_1 = g_bluemix_18_1 + outr

endin

instr 19                                      // Risset harmonic arpeggio
  dur:i = p3                                  // duration
  amp:i = p4 / 225000                         // amplitude
  ifn:i = p5                                  // function table number (waveform)
  freq:i = p6 * (p7 / p8)                     // pitch (base * (n/m))
  ipan:i = p10                                // 1.0 = left <-> 0.0 = right
  rise:i = p11
  fall:i = p12
  if (p9 < 0) then
  off:i = ((p8 * 2) / p7) * abs(p9)           // offset inversely proportional to ratio
  else
  off = p9                                    // oscillator offset for arpeggio
  endif
  off1:i = off
  off2:i = 2 * off
  off3:i = 3 * off
  off4:i = 4 * off
  ke:k = linen:k(amp, rise, dur, fall)        // simple envelope
  a1:a = poscil3:a(ke, freq, ifn, -1)
  a2:a = poscil3:a(ke, freq + off1, ifn, -1)  // nine oscillators with the same ae
  a3:a = poscil3:a(ke, freq + off2, ifn, -1)  // and waveform, but slightly different
  a4:a = poscil3:a(ke, freq + off3, ifn, -1)  // frequencies create harmonic arpeggio
  a5:a = poscil3:a(ke, freq + off4, ifn, -1)
  a6:a = poscil3:a(ke, freq - off1, ifn, -1)
  a7:a = poscil3:a(ke, freq - off2, ifn, -1)
  a8:a = poscil3:a(ke, freq - off3, ifn, -1)
  a9:a = poscil3:a(ke, freq - off4, ifn, -1)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9)
  // compress it
  comp1:i = 0.5
  comp2:i = 0.763
  rtime:i = 0.1
  ftime:i = 0.1
  sig = dam(sig, ke, comp1, comp2, rtime, ftime)
  al:a, ar:a yipan ipan, sig
  g_bluemix_19_0 = g_bluemix_19_0 + al
  g_bluemix_19_1 = g_bluemix_19_1 + ar
  // gaL =  gaL + al
  // gaR = gaR + ar

endin

instr 20                                      // Modified ResonantRhythm
  ifreq:i = p4
  bpm:i = p5
  subdiv:i = p6
  ipan:i = p7
  // optional
  vol:i = p8
  detune:k = p9
  bright:k = p10
  res:k = p11
  hpfreq:k = p12
  // setup
  amp:i = 0.2
  // defaults
  ifreq = (p4 >= 20) ? ifreq : cpspch(ifreq)
  vol = (vol == 0) ? 0.9 : vol
  detune = (detune == 0) ? 0.015 : detune
  bright = (bright == 0) ? 6.3619614 : bright
  res = (res == 0) ? 0.33750337 : res
  hpfreq = (hpfreq == 0) ? 720.0 : hpfreq
  // calculate iamp
  amp = amp * vol
  // seed
  // seed 0
  // iseed random 0, 1
  // envelope
  ampenv:a = linsegr:a(0, 0.40059987, 1, 0.5004998, 0)
  // sqr random
  sqrfreq:k = bpm * subdiv / 240
  kfreq:k = randi:k(0.5, sqrfreq, 0.1, 0.1)
  kfreq = (kfreq + 0.5) * bright
  // oscillators
  det:i = 0.015
  var:i = 0.005
  det2:i = 2 * det
  det3:i = 3 * (det + var)
  det4:i = 4 * (det + (var * 2))
  osc1:a = vco2(amp, ifreq, 2, 0.15215088)
  osc2:a = vco2(amp, ifreq + det, 2, 0.15215088)
  osc3:a = vco2(amp, ifreq + det2, 2, 0.15215088)
  osc4:a = vco2(amp, ifreq + det3, 2, 0.15215088)
  osc5:a = vco2(amp, ifreq + det4, 2, 0.15215088)
  osc6:a = vco2(amp, ifreq - det, 2, 0.15215088)
  osc7:a = vco2(amp, ifreq - det2, 2, 0.15215088)
  osc8:a = vco2(amp, ifreq - det3, 2, 0.15215088)
  osc9:a = vco2(amp, ifreq - det4, 2, 0.15215088)
  // mix
  aout:a = (osc1 + osc2 + osc3 + osc4 + osc5 + osc6 + osc7 + osc8 + osc8) * ampenv
  // filter
  aout = moogvcf2(aout, kfreq * ifreq, res)
  aout = atone(aout, hpfreq)
  // output
  outl:a, outr:a yipan ipan, aout
  g_bluemix_20_0 = g_bluemix_20_0 + outl
  g_bluemix_20_1 = g_bluemix_20_1 + outr

endin

instr 21                                      // Blue Mixer Instrument
  g_bluemix_18_0, g_bluemix_18_1 blueEffect0 g_bluemix_18_0, g_bluemix_18_1
  g_bluesub_SubChannel1_0 = sum:a(g_bluesub_SubChannel1_0, g_bluemix_18_0)
  g_bluesub_SubChannel1_1 = sum:a(g_bluesub_SubChannel1_1, g_bluemix_18_1)
  g_bluemix_19_0 = g_bluemix_19_0 * 0.7079457641
  g_bluemix_19_1 = g_bluemix_19_1 * 0.7079457641
  g_bluesub_SubChannel2_0 = sum:a(g_bluesub_SubChannel2_0, g_bluemix_19_0)
  g_bluesub_SubChannel2_1 = sum:a(g_bluesub_SubChannel2_1, g_bluemix_19_1)
  g_bluesub_SubChannel3_0 = sum:a(g_bluesub_SubChannel3_0, g_bluemix_20_0)
  g_bluesub_SubChannel3_1 = sum:a(g_bluesub_SubChannel3_1, g_bluemix_20_1)
  g_bluesub_SubChannel1_0 = g_bluesub_SubChannel1_0 * 1.2589254379
  g_bluesub_SubChannel1_1 = g_bluesub_SubChannel1_1 * 1.2589254379
  g_bluesub_SubChannel1_0, g_bluesub_SubChannel1_1 blueEffect1 g_bluesub_SubChannel1_0, g_bluesub_SubChannel1_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluesub_SubChannel1_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluesub_SubChannel1_1)
  g_bluesub_SubChannel2_0, g_bluesub_SubChannel2_1 blueEffect1 g_bluesub_SubChannel2_0, g_bluesub_SubChannel2_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluesub_SubChannel2_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluesub_SubChannel2_1)
  g_bluesub_SubChannel3_0, g_bluesub_SubChannel3_1 blueEffect1 g_bluesub_SubChannel3_0, g_bluesub_SubChannel3_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluesub_SubChannel3_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluesub_SubChannel3_1)
  g_bluesub_Master_0, g_bluesub_Master_1 blueEffect2 g_bluesub_Master_0, g_bluesub_Master_1
  g_bluesub_Master_0 = g_bluesub_Master_0 * 2.3713736534
  g_bluesub_Master_1 = g_bluesub_Master_1 * 2.3713736534
  outc g_bluesub_Master_0, g_bluesub_Master_1
  g_bluemix_18_0 = 0
  g_bluemix_18_1 = 0
  g_bluemix_19_0 = 0
  g_bluemix_19_1 = 0
  g_bluemix_20_0 = 0
  g_bluemix_20_1 = 0
  g_bluesub_SubChannel1_0 = 0
  g_bluesub_SubChannel1_1 = 0
  g_bluesub_SubChannel2_0 = 0
  g_bluesub_SubChannel2_1 = 0
  g_bluesub_SubChannel3_0 = 0
  g_bluesub_SubChannel3_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 20

i 20 0.0       155.8095245            240      30         8   0    0.2
i 20 0.0       155.8095245            120      15         8   0    0.6
i 20 0.0       155.8095245            60       7.5        8   0    0.6
i 19 0.0       155.8095245            1400     2          240 1    1   0.013 0  3 3
i 19 0.0       155.8095245            1400     2          120 1    1   0.014 0  3 3
i 19 0.0       155.8095245            1400     2          60  1    1   0.015 0  3 3
i 19 3.0       148.2380981            1400     2          240 65   64  0.010 1  3 3
i 19 3.0       148.2380981            1400     2          120 57   32  0.012 -1 3 3
i 19 3.0       148.2380981            1400     2          120 43   32  0.011 0  3 3
i 18 8.761905  41.5238113403 135      16.875     16  0.8  1.0
i 18 56.38095  41.5238113403 138.75   17.34375   8   0.8  0.9
i 18 103.61905 41.9047622681 135      16.875     16  0.8  1.0
i 18 9.142858  41.1428565979 141.5625 17.6953125 16  0.6  1.0
i 18 56.761906 41.1428565979 157.5    19.6875    8   0.6  0.9
i 18 104.0     41.5238113403 141.5625 17.6953125 16  0.6  1.0
i 18 9.523809  40.7619056702 180      22.5       16  -0.6 1.0
i 18 57.142857 40.7619056702 183.75   22.96875   8   -0.6 0.9
i 18 104.38095 41.1428565979 180      22.5       16  -0.6 1.0
i 18 9.904762  40.3809509277 187.5    23.4375    16  -0.8 1.0
i 18 57.52381  40.3809509277 210      26.25      8   -0.8 0.9
i 18 104.7619  40.7619056702 187.5    23.4375    16  -0.8 1.0
i 21 0         157.8095245
e
</CsScore>
</CsoundSynthesizer>
