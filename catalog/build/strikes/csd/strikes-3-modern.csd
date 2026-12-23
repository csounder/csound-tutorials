<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// strikes-3-modern.csd: Ten pins
// Step 3 of 3: Build a home run and a strike. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.8, "sweet"
chnset 22, "cc_sweet"
chnset 0.8, "power"
chnset 23, "cc_power"
chnset 0.5, "swing"
chnset 24, "cc_swing"
chnset 0.653, "roll"
chnset 25, "cc_roll"
chnset 1, "pins"
chnset 26, "cc_pins"
chnset 0.5, "spin"
chnset 27, "cc_spin"
chnset 0.15, "dist"
chnset 28, "cc_dist"
chnset 0.2, "room"
chnset 14, "cc_room"
chnset 1, "learn"                        // 1 = not learning

gaL@global:a init 0                      // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                     // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                             // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 2 + 0.5)
sweet:i = chnget:i("sweet")
gsweet@global:k init sweet
power:i = chnget:i("power")
gpower@global:k init power
swing:i = chnget:i("swing")
gswing@global:k init swing
roll:i = chnget:i("roll")
groll@global:k init 0.4 * 10^roll
pins:i = chnget:i("pins")
gpins@global:k init 1 + pins * 9
spin:i = chnget:i("spin")
gspin@global:k init spin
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

// bat and ball. p4 level, p5 wood 0 or metal 1, p6 place
instr 10
  isw:i = i(gsweet)
  acl:a = linseg:a(0, 0.0002, 1, 0.0007 + 0.002 * (1 - i(gpower)), 0, 1, 0)
  noi:a = rand:a(1, 2)
  ifr:i = (p5 == 0 ? 540 : 1850)
  iq:i = (p5 == 0 ? 22 : 320)
  a1:a = mode(acl, 172, (p5 == 0 ? 16 : 40)) // this one stings your hands
  a2:a = mode(acl, ifr, iq)
  a3:a = mode(acl, ifr * 2.27, iq * 0.9)
  a4:a = mode(acl, ifr * 3.65, iq * 0.8)
  aen:a = expon:a(1, 0.025, 0.001)
  aout:a = a1 * 0.02 * (1.1 - isw) + (a2 * 1.2 + a3 + a4 * 0.8) * ifr / sr * 2.2 * (0.35 + isw) + acl * noi * 1.2 * (0.4 + isw) + noi * aen * 0.25
  aout = tanh(aout * 1.6) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the swing. p4 level, p5 length, p6 place
instr 11
  kx:k = line:k(0, p3, 1)
  ks:k = sin(kx * 3.14159)^3
  noi:a = rand:a(1, 2)
  aout:a = butterbp(noi, 250 + 1300 * ks, 300 + 500 * ks)
  aout = aout * ks * p4 * 1.3
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the ball rolls. p4 level, p5 how long
instr 12
  kx:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  apk:a = pinker()
  krt:k = 7.5 * (1 - 0.2 * kx)
  kth:k = poscil:k(0.25, krt)            // the holes for the fingers come around
  alo:a = butterlp(apk, 130 + 90 * kx)
  aup:a = butterbp(noi, 700, 500)
  aen:a = linseg:a(0, 0.06, 1, p3 - 0.08, 0.7, 0.02, 0)
  aout:a = (alo * 5 + aup * 0.12) * (1 + kth) * aen * p4
  adu:a = expon:a(1, 0.2, 0.001)
  adt:a = poscil:a(adu, 62)
  aout = aout + adt * p4 * 0.8
  gaL = gaL + aout * 0.9
  gaR = gaR + aout * 0.8
endin

// one pin. p4 level, p5 pitch, p6 place
instr 13
  acl:a = linseg:a(0, 0.0002, 1, 0.0009, 0, 1, 0)
  a1:a = mode(acl, 640 * p5, 24)
  a2:a = mode(acl, 1510 * p5, 30)
  a3:a = mode(acl, 2660 * p5, 30)
  noi:a = rand:a(1, 2)
  aout:a = ((a1 + a2 * 0.9 + a3 * 0.7) * 0.045 + acl * noi * 0.5) * p4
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

instr 1                                  // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                   // from -1 to 1
  kcps:k = icps * semitone(bend * 2)     // two semitones up or down
  if i(gact) < 2 then
  event_i "i", 11, 0, 0.34, amp * i(gswing), 1, 0.4
  event_i "i", 10, 0.17, 0.8, amp * i(gpower), i(gact), 0.5
  elseif i(gact) == 2 then
  event_i "i", 12, 0, i(groll), amp * 0.7, 1
  inm:i = int(i(gpins) + 0.5)
  ihs:i = inm * (3 + int(i(gspin) * 7))  // every pin hits several others
  ik:i = 0
  while ik < ihs do
  i1:i = random:i(0, 1)
  iwn:i = i(groll) + (ik < inm * 0.4 ? i1 * 0.03 : i1 * i1 * (0.35 + i(gspin) * 1.5))
  ilv:i = random:i(0.25, 1)
  ipt:i = random:i(0.85, 1.2)
  ipl:i = random:i(0.2, 0.8)
  event_i "i", 13, iwn, 0.3, amp * ilv * (ik < inm * 0.4 ? 1 : 0.5), ipt * (icps / 261.626), ipl
  ik = ik + 1
  od
  endif
endin

instr 90                                 // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 2 + 0.5)
  sweet:k = Control("sweet", 4)
  gsweet = sweet
  power:k = Control("power", 5)
  gpower = power
  swing:k = Control("swing", 6)
  gswing = swing
  roll:k = Control("roll", 7)
  groll = 0.4 * 10^roll
  pins:k = Control("pins", 8)
  gpins = 1 + pins * 9
  spin:k = Control("spin", 9)
  gspin = spin
  dist:k = Control("dist", 10)
  gdist = dist
  room:k = Control("room", 11)
  groom = room
endin

instr 95                                 // the output for all notes together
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
