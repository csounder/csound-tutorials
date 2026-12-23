<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crash-3-modern.csd: Everything
// Step 3 of 3: Build screeching tires and a car crash. Modern (Csound 7) style.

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
chnset 0.6, "glass"
chnset 27, "cc_glass"
chnset 0.6, "hub"
chnset 28, "cc_hub"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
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
glass:i = chnget:i("glass")
gglass@global:k init glass
hub:i = chnget:i("hub")
ghub@global:k init hub
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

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
  slow:k = 1 - 0.45 * kx * kx         // the car gets slower
  k1:k = jspline:k(0.035, 4, 14)
  k2:k = jspline:k(0.05, 3, 11)
  kf:k = p5 * slow * (1 + k1)
  a1:a = vco2(0.5, kf, 4, 0.3)
  a2:a = vco2(0.45, kf * 1.127 * (1 + k2), 4, 0.35) // four tires, four pitches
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
  acr:a = dust2:a(1, den)             // it folds: many small hits, then fewer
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

// one piece of glass. p4 level, p5 pitch, p6 place
instr 12
  clk:a = mpulse(1, 0)
  a1:a = mode(clk, p5, p5 * p3 * 0.6)
  a2:a = mode(clk, p5 * 1.63, p5 * p3 * 0.6)
  a3:a = mode(clk, p5 * 2.41, p5 * p3 * 0.5)
  env:a = expon:a(1, p3, 0.001)
  aout:a = (a1 + a2 * 0.8 + a3 * 0.6) * p5 / sr * 5 * env * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the wheel cover: it rolls faster and faster until it lies down. p4 level
instr 13
  kx:k = line:k(0, p3, 1)
  krt:k = 3.5 + 22 * kx^4
  apl:a = mpulse(1, 1 / krt)
  aex:a = follow2(apl, 0.0005, 0.004)
  a1:a = mode(aex, 620, 55)
  a2:a = mode(aex, 1130, 70)
  a3:a = mode(aex, 1890, 80)
  env:a = linseg:a(0.4, p3 * 0.8, 1, p3 * 0.2, 0)
  aout:a = (a1 + a2 * 1.3 + a3 * 1.5) * 0.02 * env * p4
  gaL = gaL + aout * 0.5
  gaR = gaR + aout
endin

// far away means softer, darker, and more echo than sound
opcode Place(aL:a, aR:a):(a,a)
  kcf:k = 18000 * (0.06^gdist)
  adL:a = butterlp(aL, kcf)
  adR:a = butterlp(aR, kcf)
  lev:k = 1 - gdist * 0.75
  arL:a, arR:a reverbsc aL, aR, 0.7 + groom * 0.24, 9000 - gdist * 5000
  aoL:a = adL * lev + arL * groom * (0.4 + gdist * 0.6)
  aoR:a = adR * lev + arR * groom * (0.4 + gdist * 0.6)
  xout aoL, aoR
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  isz:i = i(gmass) * 261.626 / icps
  if i(gact) == 0 || i(gact) == 2 then
  event_i "i", 10, 0, i(gskid), amp, i(ggrip)
  endif
  hit:i = (i(gact) == 2 ? i(gskid) + 0.05 : 0)
  if i(gact) > 0 then
  event_i "i", 11, hit, 1.6, amp, isz
  num:i = int(i(gglass) * 60)
  ik:i = 0
  while ik < num do
  iw:i = random:i(0, 1)
  ifq:i = random:i(2200, 9500)
  ilv:i = random:i(0.1, 0.6)
  ipn:i = random:i(0, 1)
  ild:i = random:i(0.06, 0.4)
  event_i "i", 12, hit + 0.02 + iw * iw * 1.6, ild, amp * ilv * i(gglass), ifq, ipn
  ik = ik + 1
  od
  if i(ghub) > 0.03 then
  event_i "i", 13, hit + 0.9, 3.4, i(ghub) * amp * 0.8
  endif
  endif
endin

instr 90                              // reads the MIDI controllers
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
  glass:k = Control("glass", 9)
  gglass = glass
  hub:k = Control("hub", 10)
  ghub = hub
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Place aL, aR
  outs tanh(aL), tanh(aR)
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
