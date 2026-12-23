<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// rustle-3-modern.csd: Close to your ear
// Step 3 of 3: Build rustling and crackling. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.25, "mat"
chnset 21, "cc_mat"
chnset 0.6, "move"
chnset 22, "cc_move"
chnset 0.578, "speed"
chnset 23, "cc_speed"
chnset 0.6, "crisp"
chnset 24, "cc_crisp"
chnset 0.5, "stiff"
chnset 25, "cc_stiff"
chnset 0, "kind"
chnset 26, "cc_kind"
chnset 0.438, "rel"
chnset 27, "cc_rel"
chnset 0.15, "dist"
chnset 28, "cc_dist"
chnset 0.2, "room"
chnset 14, "cc_room"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
mat:i = chnget:i("mat")
gkmat@global:k init int(mat * 4 + 0.5)
move:i = chnget:i("move")
gmove@global:k init move
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 26.6667^speed
crisp:i = chnget:i("crisp")
gcrisp@global:k init crisp
stiff:i = chnget:i("stiff")
gstiff@global:k init stiff
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 100^rel
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// five materials: friction, crackles in a second, their pitch, and their width
gimat@global:i = ftgen(20, 0, 64, -2,
  1, 8, 1200, 1500, 0, 0, 0, 0, 0.35, 90, 2600, 3000, 0, 0, 0, 0,
  0.12, 170, 5200, 5000, 0, 0, 0, 0, 0.25, 60, 4300, 3800, 0, 0, 0, 0,
  0.4, 14, 420, 380, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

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

// the hand: how fast does it move now?
opcode Hand():k
  if gkind == 0 then      // nervous: short movements with stops
  k1:k = randomi:k(-1, 1, gspeed * 2, 3)
  k2:k = randomi:k(0, 1, gspeed * 0.7, 3)
  kv:k = abs(k1) * (k2 > 0.35 ? 1 : 0.05)
  elseif gkind == 1 then  // a slow rub, forward and back
  kv = poscil:k(1, gspeed * 0.5)
  kv = abs(kv)
  else                     // crumple: many short attacks
  kv = randomh:k(0, 1, gspeed * 4, 3)
  kv = kv * kv
  endif
  kout:k = portk(kv * gmove * 1.4, 0.02)
  xout kout
endop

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
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  kv:k = Hand()
  kfr:k = table:k(gkmat * 8, 20)
  kcr:k = table:k(gkmat * 8 + 1, 20)
  kcf:k = table:k(gkmat * 8 + 2, 20)
  kwd:k = table:k(gkmat * 8 + 3, 20)
  kcf = kcf * kcps / 261.626
  noi:a = rand:a(1, 2)
  rub:a = butterbp(noi, 900 + 3500 * kv, 2500)
  snp:a = dust2:a(1, kcr * kv * (0.2 + gcrisp * 1.6) + 0.001)
  big:a = dust2:a(1, kcr * 0.06 * kv * gstiff + 0.001) // now and then a large fold snaps
  a1:a = butterbp(snp, kcf, kwd)
  a2:a = reson(big, kcf * 0.35, kcf * 0.12, 1)
  aout:a = rub * kv * kfr * 0.9 + a1 * 2.2 * (0.3 + gcrisp) + a2 * 4 * gstiff
  kv2:k = Hand()
  sn2:a = dust2:a(1, kcr * kv2 * (0.2 + gcrisp * 1.6) + 0.001)
  no2:a = rand:a(1, 2)
  ru2:a = butterbp(no2, 900 + 3500 * kv2, 2500)
  a3:a = butterbp(sn2, kcf * 0.92, kwd)
  ou2:a = ru2 * kv2 * kfr * 0.9 + a3 * 2.2 * (0.3 + gcrisp)
  env:k = madsr:k(0.02, 0.1, 1, i(grel))
  gaL = gaL + (aout + ou2 * 0.25) * env * amp
  gaR = gaR + (ou2 + aout * 0.25) * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  mat:k = Control("mat", 3)
  gkmat = int(mat * 4 + 0.5)
  move:k = Control("move", 4)
  gmove = move
  speed:k = Control("speed", 5)
  gspeed = 0.3 * 26.6667^speed
  crisp:k = Control("crisp", 6)
  gcrisp = crisp
  stiff:k = Control("stiff", 7)
  gstiff = stiff
  kind:k = Control("kind", 8)
  gkind = int(kind * 2 + 0.5)
  rel:k = Control("rel", 9)
  grel = 0.02 * 100^rel
  dist:k = Control("dist", 10)
  gdist = dist
  room:k = Control("room", 11)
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
