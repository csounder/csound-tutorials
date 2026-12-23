<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// rockets-3-modern.csd: Launch
// Step 3 of 3: Build a rocket launch. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.8, "thrust"
chnset 23, "cc_thrust"
chnset 0.6, "crackle"
chnset 24, "cc_crackle"
chnset 0.771, "build"
chnset 25, "cc_build"
chnset 0.683, "burn"
chnset 26, "cc_burn"
chnset 0, "count"
chnset 27, "cc_count"
chnset 0.5, "bang"
chnset 28, "cc_bang"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"                                   // 1 = not learning

gaL@global:a init 0                                 // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                        // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
thrust:i = chnget:i("thrust")
gthrust@global:k init thrust
crackle:i = chnget:i("crackle")
gcrackle@global:k init crackle
build:i = chnget:i("build")
gbuild@global:k init 0.05 * 120^build
burn:i = chnget:i("burn")
gburn@global:k init 1 * 25^burn
icount:i = chnget:i("count")
gcount@global:k init int(icount * 1 + 0.5)
bang:i = chnget:i("bang")
gbang@global:k init bang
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

// fire. p4 level, p5 size, p6 ignition, p7 climb
instr 10
  kup:k = transeg:k(0, p6, 2, 1, p7, 0, 1)
  kaw:k = linseg:k(0, p6, 0, p7, 1)                 // how far away it is
  noi:a = rand:a(1, 2)
  no2:a = pinker()
  kcf:k = (120 + 2200 * kup * kup) / (1 + kaw * 7) / p5^0.4
  low:a = butterlp(noi, kcf)
  rum:a = tone(no2, 60 / p5^0.5)
  ksh:k = randomi:k(0.5, 1.3, 11 / p5^0.3, 3)
  bod:a = (low * 2.6 + rum * 7 * ksh) * kup * gthrust
  acr:a = dust2:a(1, (260 * kup + 1) / (1 + kaw * 3)) // the wave breaks
  acr = butterlp(acr, 5200 / (1 + kaw * 5))
  bod = bod + acr * gcrackle * kup * 2.2
  bod = tanh(bod * 1.7) * (1 - kaw)^1.4
  end:a = linseg:a(1, p3 - 0.3, 1, 0.3, 0)
  aout:a = bod * end * p4
  gaL = gaL + aout
  ars:a = delay(aout, 0.007)
  gaR = gaR + ars
endin

// a missile or a firework leaves. p4 level, p5 size, p6 kind
instr 11
  kx:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  acl:a = linseg:a(0, 0.002, 1, 0.09, 0, 1, 0)
  kf:k = expseg:k(5200, p3 * 0.25, 2600, p3 * 0.75, 500)
  ajt:a = butterbp(noi, kf / p5^0.3, kf)
  kaw:k = 1 / (1 + kx * 9)
  kwh:k = (p6 == 2 ? 1 : 0.12)
  kfw:k = expseg:k(900, p3 * 0.3, 2100, p3 * 0.7, 1500)
  awh:a = poscil:a(kwh * 0.4, kfw * (1 + jspline:k(0.02, 5, 15)))
  aen:a = linseg:a(0, 0.03, 1, p3 - 0.05, 1, 0.02, 0)
  aout:a = (tanh(ajt * 2.2) * (p6 == 2 ? 0.35 : 1) + awh) * kaw * aen + acl * noi * 0.8
  aout = aout * p4
  kpan:k = 0.3 + 0.5 * kx
  gaL = gaL + aout * sqrt(1 - kpan)
  gaR = gaR + aout * sqrt(kpan)
endin

// the bang far away. p4 level, p5 kind
instr 12
  noi:a = rand:a(1, 2)
  env:a = expon:a(1, p3, 0.001)
  kcf:k = expon:k((p5 == 2 ? 3500 : 1200), 0.5, 90)
  abg:a = butterlp(noi * env, kcf)
  asb:a = poscil:a(env, (p5 == 2 ? 70 : 42))
  kdn:k = linseg:k(0, 0.35, 0, 0.05, 500, 1.4, 3, 1, 1)
  asp:a = dust2:a((p5 == 2 ? 0.7 : 0), kdn + 0.01)  // the stars of the firework
  asp = butterhp(asp, 1800)
  aout:a = (tanh((abg * 2.4 + asb) * 1.8) + asp) * p4
  gaL = gaL + aout
  gaR = gaR + aout * 0.9
endin

// a beep of the countdown
instr 13
  env:a = linseg:a(0, 0.005, 1, p3 - 0.02, 1, 0.015, 0)
  aout:a = poscil:a(env * p4 * 0.3, p5)
  gaL = gaL + aout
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

instr 1                                             // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                              // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                // two semitones up or down
  isz:i = i(gsize) * 261.626 / icps
  ibg:i = 0
  if i(gcount) == 1 then
  ik:i = 0
  while ik < 5 do
  event_i "i", 13, ik, 0.12, amp, 880
  ik = ik + 1
  od
  event_i "i", 13, 5, 0.7, amp, 1760
  ibg = 4
  endif
  if i(gkind) == 0 then
  event_i "i", 10, ibg, i(gbuild) + i(gburn), amp, isz, i(gbuild), i(gburn)
  else
  iln:i = (i(gkind) == 2 ? 1.3:i(gburn) * 0.3 + 0.6)
  event_i "i", 11, ibg, iln, amp, isz, i(gkind)
  if i(gbang) > 0.02 then
  event_i "i", 12, ibg + iln + 0.15, 2.4, amp * i(gbang), i(gkind)
  endif
  endif
endin

instr 90                                            // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 2 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  thrust:k = Control("thrust", 5)
  gthrust = thrust
  crackle:k = Control("crackle", 6)
  gcrackle = crackle
  build:k = Control("build", 7)
  gbuild = 0.05 * 120^build
  burn:k = Control("burn", 8)
  gburn = 1 * 25^burn
  kcount:k = Control("count", 9)
  gcount = int(kcount * 1 + 0.5)
  bang:k = Control("bang", 10)
  gbang = bang
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                                            // the output for all notes together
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
