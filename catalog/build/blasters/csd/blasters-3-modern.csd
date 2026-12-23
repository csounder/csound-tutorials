<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// blasters-3-modern.csd: The battle
// Step 3 of 3: Build lasers, laser cannons and light sabers. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "act"
chnset 21, "cc_act"
chnset 0.398, "size"
chnset 22, "cc_size"
chnset 0.5, "zap"
chnset 23, "cc_zap"
chnset 0.507, "time"
chnset 24, "cc_time"
chnset 0.6, "hum"
chnset 25, "cc_hum"
chnset 0.5, "swing"
chnset 26, "cc_swing"
chnset 0.3, "clash"
chnset 27, "cc_clash"
chnset 0.598, "pace"
chnset 28, "cc_pace"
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
gact@global:k init int(act * 3 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 10^size
zap:i = chnget:i("zap")
gzap@global:k init 1 + zap * 6
time:i = chnget:i("time")
gtime@global:k init 0.05 * 30^time
hum:i = chnget:i("hum")
ghum@global:k init hum
swing:i = chnget:i("swing")
gswing@global:k init swing
clash:i = chnget:i("clash")
gclash@global:k init clash
pace:i = chnget:i("pace")
gpace@global:k init 0.5 * 20^pace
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

// a laser. p4 level, p5 size, p6 place, p7 pitch
instr 10
  iln:i = p3 - 0.25
  kx:k = linseg:k(0, iln, 1, 1, 1)
  itp:i = 5200 * p7 / p5^0.5
  kf:k = itp * powoftwo(-gzap * kx^0.45) // high tones run faster along a wire, so they arrive first
  kf = limit:k(kf, 25, 15000)
  a1:a = poscil:a(1, kf)
  a2:a = vco2(0.35, kf * 1.5)
  a3:a = poscil:a(0.4, kf * 0.5)
  aen:a = expon:a(1, iln, 0.01)
  acl:a = linseg:a(0, 0.0004, 1, 0.003, 0, 1, 0)
  noi:a = rand:a(1, 2)
  ast:a = linseg:a(0, 0.001, 0.4, 0.02, 0, 1, 0)
  abd:a = expon:a(1, iln * 1.4, 0.001)
  kbf:k = expon:k(180 / p5, iln, 38 / p5)
  asb:a = poscil:a(abd, kbf)
  ans:a = butterlp(noi * abd, 2600 / p5)
  ihv:i = (p5 > 1.6 ? 1 : (p5 - 0.4) * 0.5)
  aout:a = tanh(((a1 + a2 + a3) * aen * 0.6 + ast * noi + (asb * 1.3 + ans * 0.9) * ihv) * 1.7)
  aeo:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  aout = aout * aeo * p4 * 0.8
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a light saber: it hums, and the movement is a doppler effect
opcode Saber(krel:k, kmove:k):(a,a)
  kf:k = 92 * krel / gsize^0.5
  kj:k = jspline:k(0.006, 2, 7)
  kdp:k = 1 + kmove * 0.32  // it comes closer, and the pitch goes up
  a1:a = vco2(0.4, kf * (1 + kj) * kdp)
  a2:a = vco2(0.4, kf * 1.012 * (1 - kj) * kdp)
  a3:a = vco2(0.25, kf * 2.02 * kdp, 2, 0.2)
  abz:a = poscil:a(0.5, 60 * 1.5)
  asm:a = (a1 + a2 + a3) * (1 + abz * 0.35)
  kcf:k = 420 + 2600 * abs(kmove)
  alo:a = moogladder(asm, kcf, 0.45)
  noi:a = rand:a(1, 2)
  aai:a = butterbp(noi, 900 + 2200 * abs(kmove), 900)
  aout:a = alo * (0.55 + abs(kmove) * 1.1) * (0.3 + ghum) + aai * abs(kmove) * 0.4
  kpn:k = 0.5 + 0.45 * kmove
  aoL:a = aout * sqrt(1 - kpn)
  aoR:a = aout * sqrt(kpn)
  xout aoL, aoR
endop

// it is switched on, or off. p4 level, p5 1 = on
instr 11
  kf:k = expseg:k((p5 == 1 ? 90 : 1900), p3, (p5 == 1 ? 1900 : 80))
  a1:a = vco2(0.4, kf)
  a2:a = vco2(0.3, kf * 1.34)
  noi:a = rand:a(1, 2)
  an:a = butterbp(noi, kf * 2.5, kf * 2)
  aen:a = linseg:a(0, 0.01, 1, p3 * 0.4, 0.7, p3 * 0.6 - 0.01, 0)
  aout:a = tanh((a1 + a2 + an * 1.4) * 1.6) * aen * p4 * 0.5
  gaL = gaL + aout
  gaR = gaR + aout
endin

// two of them meet. p4 level, p5 size, p6 place
instr 12
  noi:a = rand:a(1, 2)
  aen:a = expon:a(1, p3, 0.003)
  kg:k = randomh:k(0.15, 1, 70, 3)
  acr:a = dust2:a(1, 900)
  a1:a = vco2(0.5, 118)
  aout:a = tanh((noi * kg + acr * 2 + a1 * kg) * aen * 2.2)
  aou:a = butterbp(aout, 2300, 3200)
  aout = (aou * 1.3 + aout * 0.35) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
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
  if i(gact) < 2 then
  event_i "i", 10, 0, i(gtime) * i(gsize)^0.6 * (i(gact) == 1 ? 2.2 : 1) + 0.25, amp, i(gsize) * (i(gact) == 1 ? 2.6 : 1), 0.5, icps / 261.626
  elseif i(gact) == 2 then
  event_i "i", 11, 0, 0.45, amp, 1
  endif
  ksw:k init 0
  kdr:k init 1
  kwt:k init 0.7
  kwt = kwt - ksmps / sr
  if gact == 2 && kwt <= 0 then
  kdr = -kdr
  ksw = 1
  kr1:k = random:k(0.35, 1.3)
  kwt = kr1 * (1.7 - gswing * 1.2)
  kcl:k = random:k(0, 1)
  if kcl < gclash then
  event "i", 12, 0.12, 0.45, amp * 0.9, 1, 0.5 + kdr * 0.2
  endif
  endif
  ksw = ksw * (0.02^(ksmps / sr * 3.2))
  kto:k = portk(kdr * gswing, 0.13)
  kmv:k = limit(kto * 0.35 + kdr * ksw * gswing * 1.1, -1, 1)
  kmv = portk(kmv, 0.05)
  asL:a, asR:a Saber kcps / 261.626, kmv
  kis:k = (gact == 2 ? 1 : 0)
  env:k = linsegr:k(0, 0.3, 1, 1, 1, 0.3, 0)
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gact == 3 && wait <= 0 then
  kp:k = random:k(0, 1)
  kz:k = random:k(0, 1)
  kv:k = random:k(0.25, 1)
  kt:k = random:k(0.75, 1.4)
  event "i", 10, 0, gtime * (kz > 0.85 ? 2.4 : 1) + 0.25, amp * kv * 0.8, (kz > 0.85 ? 3 : 0.7 + kz * 0.6), kp, kt * kcps / 261.626 * (kp < 0.5 ? 1 : 0.72)
  ku:k = random:k(0.02, 1)
  wait = -log(ku) / gpace
  endif
  gaL = gaL + asL * kis * env * amp
  gaR = gaR + asR * kis * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 3 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.4 * 10^size
  zap:k = Control("zap", 5)
  gzap = 1 + zap * 6
  time:k = Control("time", 6)
  gtime = 0.05 * 30^time
  hum:k = Control("hum", 7)
  ghum = hum
  swing:k = Control("swing", 8)
  gswing = swing
  clash:k = Control("clash", 9)
  gclash = clash
  pace:k = Control("pace", 10)
  gpace = 0.5 * 20^pace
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
