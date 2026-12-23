<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// fight-3-modern.csd: The brawl
// Step 3 of 3: Build a fist fight. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.6, "hard"
chnset 22, "cc_hard"
chnset 0.5, "swing"
chnset 23, "cc_swing"
chnset 0.3, "bone"
chnset 24, "cc_bone"
chnset 0.333, "who"
chnset 25, "cc_who"
chnset 0.5, "pain"
chnset 26, "cc_pain"
chnset 0, "kind"
chnset 27, "cc_kind"
chnset 0.574, "pace"
chnset 28, "cc_pace"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"               // 1 = not learning

gaL@global:a init 0             // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0            // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                    // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 4 + 0.5)
hard:i = chnget:i("hard")
ghard@global:k init hard
swing:i = chnget:i("swing")
gswing@global:k init swing
bone:i = chnget:i("bone")
gbone@global:k init bone
who:i = chnget:i("who")
gwho@global:k init int(who * 3 + 0.5)
pain:i = chnget:i("pain")
gpain@global:k init pain
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
pace:i = chnget:i("pace")
gpace@global:k init 0.4 * 10^pace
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

// the hit. p4 level, p5 weight, p6 place, p7 kind
instr 10
  noi:a = rand:a(1, 2)
  acl:a = linseg:a(0, 0.0005, 1, 0.003, 0, 1, 0)
  kf:k = expon:k((p7 == 2 ? 260 : 150) / p5, 0.07, (p7 == 2 ? 170 : 52) / p5)
  aen:a = expon:a(1, (p7 == 1 ? 0.2 : 0.11) * p5, 0.001)
  abd:a = poscil:a(aen, kf)     // the body
  asm:a = expon:a(1, 0.045 * p5, 0.001)
  ame:a = butterbp(noi * asm, (p7 == 2 ? 1700 : 650) / p5, 900) // the leather
  adu:a = expon:a(1, 0.07, 0.001)
  abn:a = dust2:a(1, 260)       // the cabbage
  abn = abn * adu
  abn = butterbp(abn, 1500, 1600)
  aout:a = (abd * (p7 == 2 ? 0.3 : 1) + ame * 1.8 + acl * noi * (0.3 + ghard) + abn * gbone * 3) * p4
  aout = tanh(aout * (1.2 + ghard * 2))
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the swing before it. p4 level, p5 weight, p6 place
instr 11
  kx:k = line:k(0, p3, 1)
  ks:k = kx * kx * (1 - kx) * 6.7
  noi:a = rand:a(1, 2)
  aout:a = butterbp(noi, (300 + 1100 * ks) / p5, 450)
  aout = aout * ks * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a voice. p4 level, p5 who, p6 place, p7 grunt 0, groan 1, shout 2
instr 12
  ifr:i = (p5 == 1 ? 118 : (p5 == 2 ? 215 : 68))
  iln:i = (p5 == 1 ? 1 : (p5 == 2 ? 0.85 : 1.3))
  ivr:i = random:i(0.9, 1.12)
  ist:i = (p7 == 0 ? 1.35 : (p7 == 1 ? 1.1 : 1.5))
  ien:i = (p7 == 0 ? 0.75 : (p7 == 1 ? 0.7 : 1.1))
  kf:k = expon:k(ifr * ist * ivr, p3, ifr * ien)
  kj:k = jspline:k(0.04 + 0.1 * gpain, 8, 30)
  kf = kf * (1 + kj)
  abz:a = vco2(1, kf, 2, 0.28)  // the cords slam together
  noi:a = rand:a(1, 2)
  kbr:k = linseg:k(0.9, p3 * 0.25, 0.2, p3 * 0.75, 0.8)
  asr:a = abz * (1 - kbr * 0.5) + noi * kbr * 0.5
  ko:k = linseg:k(0.2, p3 * 0.25, 1, p3 * 0.75, (p7 == 2 ? 1 : 0.1))
  kf1:k = (420 + 330 * ko) / iln
  kf2:k = (950 + 300 * ko) / iln
  a1:a = reson(asr, kf1, 110, 1)
  a2:a = reson(asr, kf2, 140, 1)
  a3:a = reson(asr, 2500 / iln, 260, 1)
  aen:a = linseg:a(0, 0.015, 1, p3 * 0.35, 0.7, p3 * 0.65 - 0.015, 0)
  aou:a = (a1 * 1.2 + a2 + a3 * 0.45) * aen
  aout:a = tanh(aou * (1.5 + gpain * 3)) * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// he falls. p4 level, p5 weight
instr 13
  event_i "i", 10, 0, 0.6, p4, p5 * 1.7, 0.5, 1
  event_i "i", 10, 0.11, 0.5, p4 * 0.6, p5 * 1.3, 0.42, 0
  event_i "i", 10, 0.2, 0.4, p4 * 0.35, p5, 0.6, 0
  turnoff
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

instr 1                         // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()          // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  isz:i = 261.626 / icps
  iac:i = i(gact)
  if iac < 3 then
  event_i "i", 11, 0, 0.17, amp * i(gswing), isz, 0.35
  event_i "i", 10, 0.13, 0.5, amp, isz, 0.5, iac
  elseif iac == 3 then
  event_i "i", 13, 0.05, 0.1, amp, isz
  endif
  if iac < 4 then
  if i(gwho) > 0 then
  ivl:i = (i(gkind) == 0 ? 0.18 + 0.14 * i(gpain) : (i(gkind) == 1 ? 0.7 + i(gpain) * 0.7 : 0.5))
  event_i "i", 12, 0.17, ivl, amp * (0.35 + i(gpain) * 0.5), i(gwho), 0.55, i(gkind)
  endif
  endif
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gact == 4 && wait <= 0 then
  kd:k = random:k(0, 1)
  kw:k = random:k(0.8, 1.25)
  kp:k = random:k(0.2, 0.8)
  kv:k = random:k(0.6, 1)
  event "i", 11, 0, 0.17, amp * gswing * kv, kw, kp
  if kd > 0.2 then              // it lands
  kt:k = random:k(0, 2.6)
  event "i", 10, 0.13, 0.5, amp * kv, kw, kp, int(kt)
  if kd > 0.45 && gwho > 0 then
  kl:k = random:k(0.14, 0.35)
  event "i", 12, 0.18, kl * (kd > 0.85 ? 2.5 : 1), amp * (0.3 + gpain * 0.4) * kv, gwho, kp, (kd > 0.85 ? 1 : 0)
  endif
  if kd > 0.93 then
  event "i", 13, 0.5, 0.1, amp, kw
  endif
  endif
  kr1:k = random:k(0.4, 1.7)
  wait = kr1 / gpace
  endif
endin

instr 90                        // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 4 + 0.5)
  hard:k = Control("hard", 4)
  ghard = hard
  swing:k = Control("swing", 5)
  gswing = swing
  bone:k = Control("bone", 6)
  gbone = bone
  who:k = Control("who", 7)
  gwho = int(who * 3 + 0.5)
  pain:k = Control("pain", 8)
  gpain = pain
  kind:k = Control("kind", 9)
  gkind = int(kind * 2 + 0.5)
  pace:k = Control("pace", 10)
  gpace = 0.4 * 10^pace
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                        // the output for all notes together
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
