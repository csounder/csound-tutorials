<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// thunder-3-modern.csd: The storm
// Step 3 of 3: Build a thunderstorm. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "km"
chnset 21, "cc_km"
chnset 0.7, "crack"
chnset 22, "cc_crack"
chnset 0.6, "roll"
chnset 23, "cc_roll"
chnset 0.648, "length"
chnset 24, "cc_length"
chnset 0.6, "deep"
chnset 25, "cc_deep"
chnset 0, "storm"
chnset 26, "cc_storm"
chnset 0.3, "rain"
chnset 27, "cc_rain"
chnset 0.2, "wind"
chnset 28, "cc_wind"
chnset 0.35, "room"
chnset 14, "cc_room"
chnset 1, "learn"       // 1 = not learning

gaL@global:a init 0     // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0    // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1            // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ikm:i = chnget:i("km")
gkkm@global:k init 0.1 * 100^ikm
crack:i = chnget:i("crack")
gcrack@global:k init crack
roll:i = chnget:i("roll")
groll@global:k init roll
length:i = chnget:i("length")
glength@global:k init 1 * 12^length
deep:i = chnget:i("deep")
gdeep@global:k init deep
storm:i = chnget:i("storm")
gstorm@global:k init storm
rain:i = chnget:i("rain")
gkrain@global:k init rain
wind:i = chnget:i("wind")
gwind@global:k init wind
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

// the crack: a shock, and smaller ones right after it
instr 10
  kn:k = linseg:k(900, p3, 60)
  noi:a = rand:a(1, 2)
  acl:a = dust2:a(1, kn)
  snap:a = expon:a(1, 0.05, 0.001)
  tear:a = expon:a(1, p3, 0.001)
  aout:a = (noi * snap * 2.6 + acl * tear * 3) * p4
  aout = butterlp(aout, p5)
  gaL = gaL + aout * 0.8
  gaR = gaR + aout
endin

// the roll: many explosions, one after the other, from farther and farther away
instr 11
  env:a = linseg:a(0, 0.04 + p5 * 0.05, 1, p3 * 0.25, 0.7, p3 * 0.7, 0, 1, 0)
  bump:k = randomi:k(0, 1, 2 + 4 * groll, 3)
  bum2:k = randomi:k(0, 1, 7, 3)
  wave:k = 1 - groll + groll * bump * bump * 1.8 * (0.5 + bum2)
  noi:a = rand:a(1, 2)
  kcf:k = expseg:k(900 / (1 + p5 * 0.5), p3, 70)
  a1:a = butterlp(noi, kcf * (0.6 + wave * 0.6))
  a1 = butterlp(a1, kcf * 1.6)
  brown:a = tone(noi, 45)
  aout:a = (a1 * 2.6 + brown * gdeep * 9) * env * wave * p4
  adL:a = delay(aout, 0.013)
  gaL = gaL + aout * 0.8 + adL * 0.3
  gaR = gaR + aout * 0.5 + adL * 0.6
endin

instr 1                 // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()  // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  ikm:i = i(gkkm)
  event_i "i", 10, 0, 0.7, amp * i(gcrack) / (0.6 + ikm), 16000 / (1 + ikm * 2.5)
  event_i "i", 11, 0.05 + ikm * 0.05, i(glength), amp * 0.9 / (0.7 + ikm * 0.12), ikm
  wait:k init 3
  wait = wait - ksmps / sr
  if gstorm > 0 && wait <= 0 then
  kk:k = random:k(-1, 1.5)
  dist:k = gkkm * powoftwo(kk)
  kv:k = random:k(0.5, 1)
  kln:k = random:k(0.6, 1.4)
  event "i", 10, 0, 0.7, amp * kv * gcrack / (0.6 + dist), 16000 / (1 + dist * 2.5)
  event "i", 11, 0.05 + dist * 0.05, glength * kln, amp * kv * 0.9 / (0.7 + dist * 0.12), dist
  rest:k = random:k(2, 16)
  wait = rest * (1.15 - gstorm)
  endif
  arn:a = rand:a(1, 2)
  rn2:a = rand:a(1, 2)
  adr:a = dust2:a(1, 1200)
  arL:a = butterhp(arn * 0.12 + adr * 0.5, 2200)
  arR:a = butterhp(rn2 * 0.12 + adr * 0.4, 2200)
  gust:k = jspline:k(0.5, 0.1, 0.5)
  awn:a = pinker()
  awn = butterbp(awn, 400 + 250 * gust, 300)
  env:k = linsegr:k(0, 1.5, 1, 1, 1, 2, 0)
  gaL = gaL + (arL * gkrain * 0.6 + awn * gwind * (1 + gust)) * env * amp
  gaR = gaR + (arR * gkrain * 0.6 + awn * gwind * (1 - gust * 0.5)) * env * amp
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kkm:k = Control("km", 3)
  gkkm = 0.1 * 100^kkm
  crack:k = Control("crack", 4)
  gcrack = crack
  roll:k = Control("roll", 5)
  groll = roll
  length:k = Control("length", 6)
  glength = 1 * 12^length
  deep:k = Control("deep", 7)
  gdeep = deep
  storm:k = Control("storm", 8)
  gstorm = storm
  rain:k = Control("rain", 9)
  gkrain = rain
  wind:k = Control("wind", 10)
  gwind = wind
  room:k = Control("room", 11)
  groom = room
endin

instr 95                // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  arL:a, arR:a reverbsc aL, aR, 0.9, 2500
  aL = aL + arL * groom
  aR = aR + arR * groom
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
