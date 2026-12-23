<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// spaceship-3-modern.csd: Warp
// Step 3 of 3: Build a spaceship and a warp drive. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.5, "power"
chnset 23, "cc_power"
chnset 0.4, "sing"
chnset 24, "cc_sing"
chnset 0.586, "throb"
chnset 25, "cc_throb"
chnset 0.3, "beeps"
chnset 26, "cc_beeps"
chnset 0.472, "time"
chnset 27, "cc_time"
chnset 0.6, "stars"
chnset 28, "cc_stars"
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
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
power:i = chnget:i("power")
gpower@global:k init power
sing:i = chnget:i("sing")
gsing@global:k init sing
throb:i = chnget:i("throb")
gthrob@global:k init 0.2 * 60^throb
beeps:i = chnget:i("beeps")
gbeeps@global:k init beeps
time:i = chnget:i("time")
gtime@global:k init 1.5 * 8^time
stars:i = chnget:i("stars")
gstars@global:k init stars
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

// the hum of a ship
opcode Ship(krel:k, kpow:k):a
  kf:k = (42 + 30 * kpow) * krel / gsize^0.7
  kj:k = jspline:k(0.004, 0.2, 1)
  a1:a = vco2(0.4, kf * (1 + kj))
  a2:a = vco2(0.4, kf * 1.503 * (1 - kj))
  a3:a = vco2(0.3, kf * 2.007)
  kth:k = poscil:k(0.3, gthrob)
  asum:a = (a1 + a2 + a3) * (1 + kth)
  low:a = moogladder(asum, 160 + 900 * kpow + 120 * kth, 0.35)
  as1:a = poscil:a(0.12, kf * 24.2 * (1 + kj * 2))
  as2:a = poscil:a(0.1, kf * 32.7 * (1 - kj))
  as3:a = poscil:a(0.07, kf * 41.1)
  kto:k = jspline:k(0.5, 0.3, 1.5)
  noi:a = pinker()
  air:a = butterbp(noi, 700, 700)  // the ventilation
  aout:a = low * 1.5 + (as1 + as2 * (0.5 + kto) + as3) * gsing + air * 0.22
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

// it flies past. p4 level, p5 size, p6 pitch
instr 10
  kph:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  kf:k = p6 * (70 + 90 * gpower) / p5^0.6
  a1:a = vco2(0.5, kf)
  a2:a = vco2(0.5, kf * 1.007)
  a3:a = vco2(0.4, kf * 2.99)
  asr:a = a1 + a2 + a3 * gsing
  aln:a = poscil:a(1, 27 / p5^0.4)
  ahw:a = asr * (1 + 0.7 * aln)       // an animal that screams, slowed down
  ans:a = butterbp(noi, 1500 / p5^0.4, 1800)
  eng:a = tanh((ahw * 0.8 + ans * 0.7) * 1.6)
  aL:a, aR:a Pass eng, kph, 12 / p5^0.3
  env:a = linseg:a(0, p3 * 0.2, 1, p3 * 0.6, 1, p3 * 0.2, 0)
  gaL = gaL + aL * env * p4 * 1.8
  gaR = gaR + aR * env * p4 * 1.8
endin

// computers
opcode Computers():a
  ktk:k = metro(1 + gbeeps * 7)
  kdo:k = random:k(0, 1)
  kfr:k init 1000
  kgo:k init 0
  if ktk == 1 then
  kgo = (kdo < gbeeps * 0.7 ? 1 : 0)
  kfr = 600 * powoftwo(int(kdo * 30) / 8)
  endif
  kgo = kgo * 0.997^(ksmps / 8)
  kph:k = portk(kfr, 0.001)
  aout:a = poscil:a(kgo * 0.09, kph)
  xout aout
endop

// the warp drive. p4 level, p5 pitch
instr 11
  ich:i = p3 * 0.45                   // it loads
  kch:k = linseg:k(0, ich, 1, 0.02, 0, 1, 0)
  kf:k = expseg:k(55, ich, 1300, 0.04, 5000, p3 - ich - 0.04, 40)
  a1:a = vco2(0.4, kf * p5)
  a2:a = vco2(0.4, kf * p5 * 1.012)
  a3:a = poscil:a(0.4, kf * p5 * 3.02)
  noi:a = rand:a(1, 2)
  asw:a = butterbp(noi, kf * 2, kf * 1.5)
  env:a = linseg:a(0, ich * 0.9, 0.7, ich * 0.1, 1, 0.12, 0.25, p3 - ich - 0.12, 0)
  aout:a = (a1 + a2 + a3 * gsing + asw) * env * 0.6
  abm:a = linseg:a(0, ich, 0, 0.004, 1, 0.5, 0.2, p3 - ich - 0.504, 0) // the jump
  asb:a = poscil:a(abm, 38)
  anb:a = butterlp(noi * abm, 700)
  aout = tanh((aout + asb * 1.6 + anb * 2) * 1.5)
  kst:k = linseg:k(0, ich, 0, 0.1, 1, p3 - ich - 0.3, 0.3, 0.2, 0)
  acr:a = dust2:a(kst * gstars, 90)   // the stars become lines
  as1:a = reson(acr, 5200, 60, 1)
  as2:a = reson(acr, 7300, 70, 1)
  kpn:k = jspline:k(0.45, 0.5, 3)
  gaL = gaL + (aout + (as1 + as2) * 9 * (0.5 - kpn)) * p4
  gaR = gaR + (aout + (as1 + as2) * 9 * (0.5 + kpn)) * p4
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
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  if i(gact) == 1 then
  event_i "i", 10, 0, i(gtime), amp, i(gsize), icps / 261.626
  elseif i(gact) == 2 then
  event_i "i", 11, 0, i(gtime) * 1.6 + 1, amp, icps / 261.626 / i(gsize)^0.4
  endif
  if i(gact) == 0 then
  shp:a = Ship(kcps / 261.626, gpower)
  acmp:a = Computers()
  shp = shp + acmp * gbeeps * 2
  else
  shp = 0
  endif
  env:k = madsr:k(0.4, 0.1, 1, 0.6)
  gaL = gaL + shp * env * amp
  gaR = gaR + shp * env * amp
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
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  power:k = Control("power", 5)
  gpower = power
  sing:k = Control("sing", 6)
  gsing = sing
  throb:k = Control("throb", 7)
  gthrob = 0.2 * 60^throb
  beeps:k = Control("beeps", 8)
  gbeeps = beeps
  time:k = Control("time", 9)
  gtime = 1.5 * 8^time
  stars:k = Control("stars", 10)
  gstars = stars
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
