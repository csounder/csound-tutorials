<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// beasts-4-modern.csd: It is coming
// Step 4 of 4: Build a roaring monster. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "kind"
chnset 21, "cc_kind"
chnset 0.487, "growl"
chnset 22, "cc_growl"
chnset 0.5, "air"
chnset 23, "cc_air"
chnset 0.8, "gape"
chnset 24, "cc_gape"
chnset 0.5, "rage"
chnset 25, "cc_rage"
chnset 0.333, "size"
chnset 26, "cc_size"
chnset 0.63, "len"
chnset 27, "cc_len"
chnset 0, "steps"
chnset 28, "cc_steps"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"         // 1 = not learning

gaL@global:a init 0       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
growl:i = chnget:i("growl")
ggrowl@global:k init 12 * 7.5^growl
air:i = chnget:i("air")
gair@global:k init air
gape:i = chnget:i("gape")
ggape@global:k init gape
rage:i = chnget:i("rage")
grage@global:k init rage
size:i = chnget:i("size")
gsize@global:k init 0.5 + size * 1.5
len:i = chnget:i("len")
glen@global:k init 0.4 * 15^len
steps:i = chnget:i("steps")
gsteps@global:k init steps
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

// one step of something heavy
instr 10
  kf:k = expon:k(70, 0.5, 24)
  env:a = expon:a(1, p3, 0.001)
  tum:a = poscil:a(env, kf)
  noi:a = rand:a(1, 2)
  agr:a = butterlp(noi * env, 350)
  adust:a = butterbp(noi * env^3, 1800, 1500)
  aout:a = (tum + agr * 1.5 + adust * 0.15) * p4
  gaL = gaL + aout * sqrt(1 - p5)
  gaR = gaR + aout * sqrt(p5)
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

instr 1                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()    // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  len:i = i(glen)
  push:k = linseg:k(0, len * 0.12, 1, len * 0.4, 0.85, len * 0.48, 0, 1, 0) // the lungs
  jit:k = jspline:k(0.25, 3, 15)
  grw:k = ggrowl * kcps / 261.626 * (0.6 + 0.7 * push) * (1 + jit)
  pls:a = mpulse(1, 1 / grw)
  pls = butterlp(pls, 2500)
  noi:a = rand:a(1, 2)
  src:a = pls * 14 * (1 - gair * 0.6) + noi * gair * 0.35
  kop:k = push * ggape    // pressure opens the mouth
  a1:a = reson(src, (180 + 420 * kop) / gsize, 90, 1)
  a2:a = reson(src, (520 + 800 * kop) / gsize, 150, 1)
  a3:a = reson(src, (1500 + 1200 * kop) / gsize, 350, 1)
  body:a = a1 * 1.4 + a2 + a3 * 0.6
  kdr:k = 1 + grage * 14
  body = tanh(body * kdr) / (kdr^0.35)
  if gkind == 1 then      // dragon: the fire in the throat
  acr:a = dust2:a(1, 400)
  fire:a = butterbp(noi * 0.4 + acr * 2, 900 + 1800 * kop, 1600)
  body = body * 0.6 + fire * push * 1.1
  elseif gkind == 2 then  // dinosaur: a scream on top
  kscr:k = (420 + 900 * kop) * (1 + jit * 0.15) * kcps / 261.626
  ascr:a = vco2(1, kscr)
  sc2:a = vco2(1, kscr * 1.063)
  ascr = butterbp(ascr + sc2, 1700, 1800)
  body = body * 0.8 + ascr * push * push * 0.55
  elseif gkind == 3 then  // zombie: a tired human voice
  kmoan:k = (85 + 25 * push) * (1 + jit * 0.3) * kcps / 261.626
  amoan:a = vco2(1, kmoan)
  am1:a = reson(amoan, 450 + 150 * kop, 80, 1)
  am2:a = reson(amoan, 950, 120, 1)
  body = body * 0.45 + (am1 + am2) * 0.9
  endif
  aout:a = body * push * 0.7
  kst:k = metro(0.75)
  left:k init 0
  if kst == 1 && gsteps > 0 then
  left = 1 - left
  event "i", 10, 0, 0.9, gsteps * amp * 1.1, 0.3 + 0.4 * left
  endif
  gaL = gaL + aout * amp
  gaR = gaR + aout * amp
endin

instr 90                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  growl:k = Control("growl", 4)
  ggrowl = 12 * 7.5^growl
  air:k = Control("air", 5)
  gair = air
  gape:k = Control("gape", 6)
  ggape = gape
  rage:k = Control("rage", 7)
  grage = rage
  size:k = Control("size", 8)
  gsize = 0.5 + size * 1.5
  len:k = Control("len", 9)
  glen = 0.4 * 15^len
  steps:k = Control("steps", 10)
  gsteps = steps
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                  // the output for all notes together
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
