<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// aircraft-3-modern.csd: Over your head
// Step 3 of 3: Build a helicopter and a jet engine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.6, "power"
chnset 22, "cc_power"
chnset 0.333, "blades"
chnset 23, "cc_blades"
chnset 0.6, "slap"
chnset 24, "cc_slap"
chnset 0.4, "whine"
chnset 25, "cc_whine"
chnset 0.6, "roar"
chnset 26, "cc_roar"
chnset 0.481, "start"
chnset 27, "cc_start"
chnset 0, "pass"
chnset 28, "cc_pass"
chnset 0.602, "time"
chnset 14, "cc_time"
chnset 0.243, "fast"
chnset 15, "cc_fast"
chnset 0.15, "dist"
chnset 16, "cc_dist"
chnset 0.2, "room"
chnset 17, "cc_room"
chnset 1, "learn"       // 1 = not learning

gaL@global:a init 0     // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0    // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1            // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
power:i = chnget:i("power")
gpower@global:k init power
blades:i = chnget:i("blades")
gblades@global:k init int(blades * 3 + 0.5)
slap:i = chnget:i("slap")
gslap@global:k init slap
whine:i = chnget:i("whine")
gwhine@global:k init whine
roar:i = chnget:i("roar")
groar@global:k init roar
istart:i = chnget:i("start")
gstart@global:k init 0.1 * 120^istart
pass:i = chnget:i("pass")
gpass@global:k init int(pass * 1 + 0.5)
time:i = chnget:i("time")
gtime@global:k init 2 * 10^time
fast:i = chnget:i("fast")
gfast@global:k init 1.5 + fast * 18.5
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

// rotor, tail and turbine
opcode Heli(krel:k, kpow:k):a
  kbl:k = gblades + 2
  rot:k = (2.4 + 3.4 * kpow) * krel          // turns in a second
  kbp:k = rot * kbl
  aph:a = phasor:a(kbp)
  noi:a = rand:a(1, 2)
  wsh:a = (1 - aph)^4                        // each blade pushes the air down
  air:a = butterlp(noi, 350 + 1200 * kpow)
  pls:a = mpulse(1, 1 / kbp)
  asl:a = reson(pls, 95, 45, 1)
  as2:a = butterbp(pls * 20, 420, 500)
  amn:a = air * wsh * 1.4 + (asl * 26 + as2 * 1.2) * gslap
  atl:a = vco2(0.12, rot * 5.1 * 2, 2, 0.3)  // the small rotor at the tail
  ktu:k = (1900 + 1400 * kpow) * krel
  atu:a = poscil:a(0.05, ktu)
  at2:a = poscil:a(0.03, ktu * 1.51)
  aro:a = butterbp(noi, 900, 900)
  aout:a = amn + atl * 0.6 + (atu + at2) * gwhine * 1.6 + aro * groar * 0.16
  xout aout
endop

// a jet: the compressor sings, the exhaust roars
opcode Jet(krel:k, kpow:k):a
  kn:k = kpow^0.7
  kfr:k = (260 + 1500 * kn) * krel
  kj1:k = jspline:k(0.004, 1, 5)
  aw1:a = poscil:a(0.3, kfr * (1 + kj1))
  aw2:a = poscil:a(0.2, kfr * 2.31 * (1 + kj1))
  aw3:a = vco2(0.12, kfr * 4.67)
  aw4:a = poscil:a(0.12, kfr * 6.9 * (1 - kj1))
  noi:a = rand:a(1, 2)
  no2:a = pinker()
  kcf:k = 180 + 1500 * kn * kn
  aro:a = butterlp(noi, kcf)
  aro = aro * (1 + kcf / 600)^-0.3 * 3
  ksh:k = randomi:k(0.6, 1.2, 9, 3)
  adp:a = tone(no2, 90)
  aro = (aro * ksh + adp * 5) * kn * kn
  ahs:a = butterbp(noi, 3500 + 3000 * kn, 4500)
  aout:a = (aw1 + aw2 + aw3 + aw4) * gwhine * (0.25 + kn * 0.6) + aro * groar * 0.9 + ahs * 0.2 * kn * groar
  xout aout
endop

// a propeller: an engine and blades at the same speed
opcode Prop(krel:k, kpow:k):a
  kf:k = (38 + 75 * kpow) * krel
  kj:k = jspline:k(0.01, 1, 5)
  a1:a = vco2(0.5, kf * (1 + kj))
  a2:a = vco2(0.35, kf * 1.008)
  noi:a = rand:a(1, 2)
  aph:a = phasor:a(kf)
  aa:a = noi * (1 - aph)^2 * 0.5
  aout:a = tanh((a1 + a2 + aa) * 1.6)
  aout = butterlp(aout, 700 + 2600 * kpow)
  xout aout
endop

// something passes by. the phase goes from 0 to 1, and at .5 it is in front of you
opcode Pass(ain:a, kph:k, kfast:k):(a,a)
  kx:k = (kph * 2 - 1) * kfast
  dis:k = sqrt(kx * kx + 1)
  del:a = interp(dis * 18 + 1)
  aout:a = vdelay3(ain, del, 900)  // the way of the sound gets shorter, then longer
  aout = butterlp(aout, 16000 / (1 + dis * 0.35))
  kpan:k = 0.5 + 0.5 * kx / dis
  aoL:a = aout * sqrt(1 - kpan) / (0.5 + dis * 0.5)
  aoR:a = aout * sqrt(kpan) / (0.5 + dis * 0.5)
  xout aoL, aoR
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

instr 1                 // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()  // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  kup:k = linseg:k(0.05, i(gstart), 1, 1, 1)
  if gkind == 0 then
  eng:a = Heli(kcps / 261.626, gpower * kup)
  elseif gkind == 1 then
  eng = Jet(kcps / 261.626, gpower * kup)
  else
  eng = Prop(kcps / 261.626, gpower * kup)
  endif
  env:k = madsr:k(0.1, 0.1, 1, 0.6)
  kph:k = linseg:k(0, i(gtime), 1, 1, 1)
  aL:a, aR:a Pass eng, kph, gfast
  gaL = gaL + (aL * gpass * 1.5 + eng * (1 - gpass) * 0.8) * env * amp
  gaR = gaR + (aR * gpass * 1.5 + eng * (1 - gpass) * 0.8) * env * amp
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 2 + 0.5)
  power:k = Control("power", 4)
  gpower = power
  blades:k = Control("blades", 5)
  gblades = int(blades * 3 + 0.5)
  slap:k = Control("slap", 6)
  gslap = slap
  whine:k = Control("whine", 7)
  gwhine = whine
  roar:k = Control("roar", 8)
  groar = roar
  kstart:k = Control("start", 9)
  gstart = 0.1 * 120^kstart
  pass:k = Control("pass", 10)
  gpass = int(pass * 1 + 0.5)
  time:k = Control("time", 11)
  gtime = 2 * 10^time
  fast:k = Control("fast", 12)
  gfast = 1.5 + fast * 18.5
  dist:k = Control("dist", 13)
  gdist = dist
  room:k = Control("room", 14)
  groom = room
endin

instr 95                // the output for all notes together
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
