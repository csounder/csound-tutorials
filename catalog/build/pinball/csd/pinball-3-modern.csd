<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// pinball-3-modern.csd: It plays itself
// Step 3 of 3: Build a pinball machine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "game"
chnset 21, "cc_game"
chnset 0.465, "speed"
chnset 22, "cc_speed"
chnset 0, "year"
chnset 23, "cc_year"
chnset 0.8, "bump"
chnset 24, "cc_bump"
chnset 0.6, "bell"
chnset 25, "cc_bell"
chnset 0.4, "roll"
chnset 26, "cc_roll"
chnset 0.5, "score"
chnset 27, "cc_score"
chnset 0.2, "crowd"
chnset 28, "cc_crowd"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"        // 1 = not learning

gaL@global:a init 0      // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0     // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1             // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
game:i = chnget:i("game")
ggame@global:k init int(game * 1 + 0.5)
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 13.3333^speed
year:i = chnget:i("year")
gyear@global:k init int(year * 1 + 0.5)
bump:i = chnget:i("bump")
gbump@global:k init bump
bell:i = chnget:i("bell")
gbell@global:k init bell
roll:i = chnget:i("roll")
groll@global:k init roll
score:i = chnget:i("score")
gscore@global:k init score
crowd:i = chnget:i("crowd")
gcrowd@global:k init crowd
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

// a coil pulls: bumper or flipper. p4 level, p5 size, p6 place
instr 10
  acl:a = linseg:a(0, 0.0005, 1, 0.003, 0, 0.012, 0, 0.0005, 0.6, 0.002, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aen:a = expon:a(1, 0.09, 0.001)
  ath:a = poscil:a(aen, 95 / p5)
  a1:a = mode(acl, 230 / p5, 12)
  a2:a = mode(acl, 610 / p5, 18)
  a3:a = mode(acl, 1750 / p5, 22)
  aout:a = (ath * 0.6 + (a1 + a2 + a3) * 0.02 + acl * noi * 0.4) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a bell or a chip. p4 level, p5 frequency, p6 place
instr 11
  if i(gyear) == 0 then
  acl:a = mpulse(1, 0)
  a1:a = mode(acl, p5, 420)
  a2:a = mode(acl, p5 * 2.76, 500)
  aout:a = (a1 + a2 * 0.7) * p5 / sr * 5
  else
  kst:k = int(line:k(0, 1, 1) * 22)
  kfr:k = p5 * (kst % 3 == 0 ? 1 : (kst % 3 == 1 ? 1.26 : 1.5))
  a1 = vco2(0.5, kfr, 10)
  aen:a = expon:a(1, p3, 0.01)
  aout = a1 * aen
  endif
  en2:a = linseg:a(1, p3 - 0.03, 1, 0.03, 0)
  aout = aout * en2 * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the score wheels turn. p4 level, p5 how many
instr 12
  ktk:k = metro(13)
  kn:k init 0
  if ktk == 1 && kn < p5 then
  kn = kn + 1
  event "i", 10, 0, 0.1, p4 * 0.35, 0.45, 0.5
  event "i", 11, 0.01, 0.25, p4 * 0.4, (kn % 2 == 0 ? 1568 : 1319), 0.5
  endif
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

instr 1                  // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()   // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5)
  key:i = note % 12
  if key < 3 then        // c: bumper
  event_i "i", 10, 0, 0.3, amp * i(gbump), 1, 0.3
  event_i "i", 11, 0.012, 0.7, amp * i(gbell), 1050, 0.35
  elseif key < 5 then    // d#, e: flipper
  event_i "i", 10, 0, 0.3, amp * 0.8, 1.7, 0.5
  elseif key < 9 then    // f to g#: bells
  event_i "i", 11, 0, 0.9, amp * i(gbell), 784 * semitone(key * 2 - 10), 0.6
  else                   // a to b: score
  event_i "i", 12, 0, 1.2, amp * i(gscore), 8
  endif
  kwt:k init 0.4
  hot:k init 0
  kpl:k init 0.5
  kwt = kwt - ksmps / sr * gspeed
  if ggame == 1 && kwt <= 0 then
  kd:k = random:k(0, 1)
  kq:k = random:k(0, 1)
  if hot > 0 then        // the ball is between the bumpers
  hot = hot - 1
  kpl = 1 - kpl + (kq - 0.5) * 0.2
  event "i", 10, 0, 0.3, amp * gbump * (0.7 + kq * 0.3), 0.9 + kq * 0.2, limit(kpl, 0.1, 0.9)
  event "i", 11, 0.012, 0.5, amp * gbell * 0.8, (kpl > 0.5 ? 1050 : 1250), limit(kpl, 0.1, 0.9)
  kwt = 0.09 + kq * 0.16
  elseif kd < 0.3 then   // a flipper saves it
  event "i", 10, 0, 0.3, amp * 0.8, 1.7, (kq < 0.5 ? 0.35 : 0.65)
  kwt = 0.35 + kq * 0.8
  elseif kd < 0.62 then
  hot = 2 + int(kq * 8)
  kwt = 0.2
  elseif kd < 0.85 then  // a target
  event "i", 11, 0, 0.9, amp * gbell, 784 * semitone(int(kq * 6) * 2), kq
  kwt = 0.3 + kq * 0.5
  else
  event "i", 12, 0, 1.4, amp * gscore, 5 + int(kq * 12)
  kwt = 0.9
  endif
  endif
  noi:a = rand:a(1, 2)
  kro:k = jspline:k(0.5, 0.4, 2)
  arl:a = butterbp(noi, 500 + 350 * kro, 350) // steel on wood
  ar2:a = butterlp(noi, 130)
  arl = (arl + ar2 * 1.5) * (0.5 + kro) * groll * 0.35 * ggame
  amb:a = pinker()
  amb = butterbp(amb, 600, 700)
  env:k = linsegr:k(0, 0.2, 1, 1, 1, 0.2, 0)
  gaL = gaL + (arl + amb * gcrowd * 0.35) * env * amp * (1 - kro * 0.4)
  gaR = gaR + (arl + amb * gcrowd * 0.35) * env * amp * (1 + kro * 0.4)
endin

instr 90                 // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  game:k = Control("game", 3)
  ggame = int(game * 1 + 0.5)
  speed:k = Control("speed", 4)
  gspeed = 0.3 * 13.3333^speed
  year:k = Control("year", 5)
  gyear = int(year * 1 + 0.5)
  bump:k = Control("bump", 6)
  gbump = bump
  bell:k = Control("bell", 7)
  gbell = bell
  roll:k = Control("roll", 8)
  groll = roll
  score:k = Control("score", 9)
  gscore = score
  crowd:k = Control("crowd", 10)
  gcrowd = crowd
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                 // the output for all notes together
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
