<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crash-2-modern.csd: Metal
// Step 2 of 3: Build screeching tires and a car crash. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.595, "skid"
chnset 22, "cc_skid"
chnset 0.7, "squeal"
chnset 23, "cc_squeal"
chnset 0.459, "grip"
chnset 24, "cc_grip"
chnset 0.35, "mass"
chnset 25, "cc_mass"
chnset 0.7, "crunch"
chnset 26, "cc_crunch"
chnset 1, "learn"                                    // 1 = not learning

gaL@global:a init 0                                  // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                 // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                         // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 2 + 0.5)
skid:i = chnget:i("skid")
gskid@global:k init 0.3 * 16.6667^skid
squeal:i = chnget:i("squeal")
gsqueal@global:k init squeal
grip:i = chnget:i("grip")
ggrip@global:k init 500 * 3.6^grip
mass:i = chnget:i("mass")
gmass@global:k init 0.5 + mass * 2
icrunch:i = chnget:i("crunch")
gcrunch@global:k init icrunch

// one controller: a knob on the screen and a midi cc share one channel
opcode Control(Sname:S, inum:i):k
  Scc:S = sprintf("cc_%s", Sname)
  kcc:k = chnget:k(Scc)        // the cc number of this control
  learn:k = chnget:k("learn")
  if gnewcc == 1 then
  if learn == inum then        // MIDI learn: this control is waiting
  kcc = gkcc
  chnset kcc, Scc
  chnset k(1), "learn"
  endif
  if gkcc == kcc then
  chnset gccval / 127, Sname
  endif
  endif
  val:k = chnget:k(Sname)
  isv:i = chnget:i(Sname)
  val = portk(val, 0.03, isv)  // no steps when you turn it
  xout val
endop

// tires. p4 level, p5 pitch
instr 10
  kx:k = line:k(0, p3, 1)
  slow:k = 1 - 0.45 * kx * kx                        // the car gets slower
  k1:k = jspline:k(0.035, 4, 14)
  k2:k = jspline:k(0.05, 3, 11)
  kf:k = p5 * slow * (1 + k1)
  a1:a = vco2(0.5, kf, 4, 0.3)
  a2:a = vco2(0.45, kf * 1.127 * (1 + k2), 4, 0.35)  // four tires, four pitches
  a3:a = vco2(0.35, kf * 0.914 * (1 - k2), 4, 0.3)
  noi:a = rand:a(1, 2)
  asq:a = (a1 + a2 + a3) * (1 + noi * 0.35)
  asq = butterbp(asq, kf * 1.6, kf * 2.2)
  rub:a = butterbp(noi, 1400 * slow, 1600)
  env:a = linseg:a(0, 0.05, 1, p3 - 0.13, 0.8, 0.08, 0)
  aout:a = (asq * gsqueal * 0.9 + rub * (1.1 - gsqueal) * 0.7) * env * p4
  gaL = gaL + aout * 0.8
  gaR = gaR + aout
endin

// metal. p4 level, p5 weight
instr 11
  clk:a = linseg:a(0, 0.001, 1, 0.006, 0, 1, 0)
  noi:a = rand:a(1, 2)
  den:k = expon:k(900, p3, 6)
  acr:a = dust2:a(1, den)                            // it folds: many small hits, then fewer
  aex:a = clk * (1 + noi) + acr * gcrunch * 0.8
  a1:a = mode(aex, 71 / p5, 9)
  a2:a = mode(aex, 187 / p5, 16)
  a3:a = mode(aex, 311 / p5, 25)
  a4:a = mode(aex, 548 / p5, 35)
  a5:a = mode(aex, 893 / p5, 45)
  a6:a = mode(aex, 1467 / p5, 50)
  a7:a = mode(aex, 2310 / p5, 60)
  met:a = (a1 * 0.5 + a2 * 0.8 + a3 + a4 * 1.3 + a5 * 1.5 + a6 * 2 + a7 * 2.3) * 0.012
  env:a = expon:a(1, p3, 0.003)
  kcf:k = expon:k(7000, p3 * 0.4, 300)
  bng:a = butterlp(noi * env, kcf)
  thud:a = poscil:a(env, 48 / p5^0.5)
  aout:a = tanh((met * 1.6 + bng * 1.1 + thud * 0.9) * 2) * p4
  gaL = gaL + aout
  gaR = gaR + aout * 0.85
endin

instr 1                                              // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                               // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                 // two semitones up or down
  isz:i = i(gmass) * 261.626 / icps
  if i(gact) == 0 || i(gact) == 2 then
  event_i "i", 10, 0, i(gskid), amp, i(ggrip)
  endif
  hit:i = (i(gact) == 2 ? i(gskid) - 0.03 : 0)
  if i(gact) > 0 then
  event_i "i", 11, hit, 1.6, amp, isz
  endif
endin

instr 90                                             // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 2 + 0.5)
  skid:k = Control("skid", 4)
  gskid = 0.3 * 16.6667^skid
  squeal:k = Control("squeal", 5)
  gsqueal = squeal
  grip:k = Control("grip", 6)
  ggrip = 500 * 3.6^grip
  mass:k = Control("mass", 7)
  gmass = 0.5 + mass * 2
  kcrunch:k = Control("crunch", 8)
  gcrunch = kcrunch
endin

instr 95                                             // the output for all notes together
  outs tanh(gaL * gvolume * gvolume * 2), tanh(gaR * gvolume * gvolume * 2) // tanh keeps a full chord from clipping
  gaL = 0
  gaR = 0
endin

</CsInstruments>
<CsScore>
// THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
