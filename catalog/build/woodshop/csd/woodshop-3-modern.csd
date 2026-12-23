<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// woodshop-3-modern.csd: At work
// Step 3 of 3: Build an axe, a saw and a drill. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "tool"
chnset 21, "cc_tool"
chnset 0, "mat"
chnset 22, "cc_mat"
chnset 0.455, "size"
chnset 23, "cc_size"
chnset 0.6, "force"
chnset 24, "cc_force"
chnset 0.465, "speed"
chnset 25, "cc_speed"
chnset 0.5, "chips"
chnset 26, "cc_chips"
chnset 1, "work"
chnset 27, "cc_work"
chnset 0.15, "dist"
chnset 28, "cc_dist"
chnset 0.2, "room"
chnset 14, "cc_room"
chnset 1, "learn"                    // 1 = not learning

gaL@global:a init 0                  // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                 // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                         // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
tool:i = chnget:i("tool")
gtool@global:k init int(tool * 3 + 0.5)
mat:i = chnget:i("mat")
gmat@global:k init int(mat * 1 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 7.5^size
force:i = chnget:i("force")
gforce@global:k init force
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 13.3333^speed
chips:i = chnget:i("chips")
gchips@global:k init chips
work:i = chnget:i("work")
gwork@global:k init int(work * 1 + 0.5)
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

// the axe. p4 level, p5 size, p6 place
instr 10
  acl:a = linseg:a(0, 0.0004, 1, 0.0025, 0, 1, 0)
  noi:a = rand:a(1, 2)
  if i(gmat) == 0 then
  a1:a = mode(acl, 118 / p5^0.6, 9)  // the trunk
  a2:a = mode(acl, 265 / p5^0.6, 11)
  a3:a = mode(acl, 590 / p5^0.5, 12)
  a4:a = mode(acl, 1320 / p5^0.4, 12)
  arg:a = (a1 * 0.012 + a2 * 0.014 + a3 * 0.014 + a4 * 0.01) * 2
  else
  a1 = mode(acl, 890 / p5^0.6, 210)
  a2 = mode(acl, 2370 / p5^0.6, 260)
  a3 = mode(acl, 4150 / p5^0.5, 260)
  arg = (a1 + a2 + a3) * 0.035
  endif
  aen:a = expon:a(1, 0.06, 0.001)
  asp:a = expon:a(1, 0.22, 0.001)
  acr:a = dust2:a(1, 500)            // fibers tear
  acr = acr * asp
  acr = butterbp(acr, 2300, 2600)
  aout:a = (arg + acl * noi * 0.7 + noi * aen * 0.12 + acr * gchips * 2.2 * (1 - gmat)) * p4
  aout = tanh(aout * 1.5)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the hand saw. p4 level, p5 size, p6 place, p7 forward 1 or back 0
instr 11
  kx:k = line:k(0, p3, 1)
  kv:k = sin(kx * 3.14159)^0.7       // the speed of the arm
  kte:k = (60 + 170 * kv) / p5^0.3   // teeth in a second
  ate:a = mpulse(1, 1 / kte)
  aev:a = follow2(ate, 0.0003, 0.003)
  noi:a = rand:a(1, 2)
  abt:a = aev * (0.5 + noi)
  a1:a = reson(abt, 420 / p5^0.5, 200, 1)
  a2:a = reson(abt, 1250 / p5^0.4, 500, 1)
  a3:a = butterbp(noi * (0.3 + aev), 3600 + 1600 * kv, 3500)
  kws:k = jspline:k(0.04, 3, 9)
  asg:a = poscil:a(0.07, (760 + 420 * kv) / p5^0.5 * (1 + kws)) // the blade sings
  aout:a = ((a1 * 1.4 + a2 * 1.8) * (1 - gmat * 0.6) + a3 * (0.6 + gmat) + asg * (1 + gmat * 3)) * kv * (0.45 + p7 * 0.55) * p4 * 1.3
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a machine: circular saw or drill
opcode Machine(krel:k, kpress:k, khand:k):a
  kld:k = kpress * gforce          // under load it gets slower
  krp:k = (gtool == 2 ? 62 : 28) * gspeed * krel * (1 - kld * 0.3) * khand
  kj:k = jspline:k(0.02 + 0.05 * kld, 5, 20)
  km:k = krp * (1 + kj)
  a1:a = vco2(0.3, km * 9, 2, 0.3)  // the motor
  a2:a = vco2(0.25, km * 17.3)
  a3:a = poscil:a(0.2, km * 41)     // the gears
  noi:a = rand:a(1, 2)
  abi:a = phasor:a(km * (gtool == 2 ? 24 : 2))
  agt:a = (1 - abi)^3
  if gmat == 0 then
  act:a = butterbp(noi * agt, 900 + 1500 * kld, 1600)
  a4:a = reson(act, 480 / gsize^0.5, 180, 1)
  act = act * 2 + a4 * 1.2
  else                              // metal screams
  kch:k = jspline:k(0.03, 2, 8)
  as1:a = vco2(0.4, 2350 * krel * (1 + kch), 4, 0.3)
  as2:a = vco2(0.3, 3170 * krel * (1 - kch), 4, 0.3)
  act = butterhp(noi * agt, 3000)
  act = act * 1.4 + (as1 + as2) * (0.4 + agt) * 0.8
  endif
  aout:a = (a1 + a2 + a3) * khand * (1 - kld * 0.25) + act * kld * khand * 1.3
  aout = tanh(aout * 1.4) * 0.7
  xout aout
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

instr 1                              // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()               // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  isz:i = 261.626 / icps
  isz = isz * i(gsize)
  if i(gtool) == 0 then
  event_i "i", 10, 0, 0.9, amp * (0.4 + i(gforce) * 0.6), isz, 0.5
  endif
  khd:k = linsegr:k(0, 0.18, 1, 1, 1, 0.35, 0)
  kph:k = phasor:k(0.23 * gspeed^0.5)
  kpr:k = portk((kph > 0.16 && kph < 0.8 ? 1 : 0), 0.12)
  kpr = (gwork == 1 ? kpr : 1)
  amc:a = Machine((kcps / 261.626)^0.3, kpr, khd)
  kis:k = (gtool > 1 ? 1 : 0)
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gtool < 2 && wait <= 0 then
  kv:k = random:k(0.7, 1)
  kt:k = random:k(0.93, 1.08)
  kfw:k init 0
  kfw = 1 - kfw
  if gtool == 0 && gwork == 1 then
  wait = 1.5 / gspeed * kt
  event "i", 10, wait, 0.9, amp * kv * (0.4 + gforce * 0.6), isz * kt, 0.5
  elseif gtool == 1 then
  event "i", 11, 0, 0.42 / gspeed * kt, amp * kv * (kfw == 1 ? 1 : 0.8), isz, 0.5, kfw
  wait = 0.47 / gspeed * kt
  else
  wait = 0.1
  endif
  endif
  gaL = gaL + amc * kis * khd * amp
  gaR = gaR + amc * kis * khd * amp
endin

instr 90                             // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  tool:k = Control("tool", 3)
  gtool = int(tool * 3 + 0.5)
  mat:k = Control("mat", 4)
  gmat = int(mat * 1 + 0.5)
  size:k = Control("size", 5)
  gsize = 0.4 * 7.5^size
  force:k = Control("force", 6)
  gforce = force
  speed:k = Control("speed", 7)
  gspeed = 0.3 * 13.3333^speed
  chips:k = Control("chips", 8)
  gchips = chips
  work:k = Control("work", 9)
  gwork = int(work * 1 + 0.5)
  dist:k = Control("dist", 10)
  gdist = dist
  room:k = Control("room", 11)
  groom = room
endin

instr 95                             // the output for all notes together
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
