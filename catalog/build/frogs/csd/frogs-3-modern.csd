<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// frogs-3-modern.csd: The pond
// Step 3 of 3: Build a frog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "kind"
chnset 21, "cc_kind"
chnset 0.569, "croak"
chnset 22, "cc_croak"
chnset 0.4, "rise"
chnset 23, "cc_rise"
chnset 0.286, "size"
chnset 24, "cc_size"
chnset 0.507, "length"
chnset 25, "cc_length"
chnset 0.611, "rate"
chnset 26, "cc_rate"
chnset 0.6, "answ"
chnset 27, "cc_answ"
chnset 0.2, "wat"
chnset 28, "cc_wat"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"                   // 1 = not learning

gaL@global:a init 0                 // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                        // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
croak:i = chnget:i("croak")
gcroak@global:k init 10 * 20^croak
rise:i = chnget:i("rise")
grise@global:k init rise * 2
size:i = chnget:i("size")
gsize@global:k init 0.4 + size * 2.1
length:i = chnget:i("length")
glength@global:k init 0.05 * 30^length
rate:i = chnget:i("rate")
grate@global:k init 0.1 * 30^rate
answ:i = chnget:i("answ")
gansw@global:k init answ
wat:i = chnget:i("wat")
gwat@global:k init wat
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// four frogs: clicks, balloon in HZ, whistle
gfrog@global:i = ftgen(20, 0, 16, -2, 38, 260, 0, 0, 62, 1150, 0, 0, 120, 2900, 1, 0, 95, 1500, 0.35, 0)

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

// one croak. p4 level, p5 size of the frog, p6 place, p7 kind
instr 10
  iclick:i = table:i(p7 * 4, 20)    // clicks in a second
  ifor:i = table:i(p7 * 4 + 1, 20)  // the resonance of the balloon
  pure:i = table:i(p7 * 4 + 2, 20)  // how much of a whistle it is
  time:k = linseg:k(0, p3, 1)
  fast:k = iclick * i(gcroak) / 55 * (1 + i(grise) * time) * p5
  aclick:a = mpulse(1, 1 / fast)
  aclick = butterlp(aclick, 5000)
  kfor:k = ifor * p5 * (1 + 0.25 * i(grise) * time) / i(gsize)
  a1:a = reson(aclick, kfor, 70 + kfor * 0.08, 1)
  a2:a = reson(aclick, kfor * 2.3, 160, 1)
  a3:a = poscil:a(pure * 0.4, kfor)
  env:a = linseg:a(0, 0.015, 1, p3 - 0.055, 0.8, 0.04, 0)
  aout:a = ((a1 * 26 + a2 * 12) * (1 - pure) + a3) * env * p4
  aout = dcblock2(aout)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a frog that waits for its turn
opcode Caller(klev:k, ksize:k, iseat:i, iwait:i):void
  wait:k init iwait
  wait = wait - ksmps / sr
  if wait <= 0 then
  kv:k = random:k(0.6, 1)
  ksz:k = random:k(0.97, 1.03)
  len:k = glength * (gkind == 3 ? 6 : 1)
  event "i", 10, 0, len * 0.6, klev * kv, ksize * ksz * 0.88, iseat, gkind
  if gkind < 2 then
  event "i", 10, len * 0.75, len * 0.55, klev * kv, ksize * ksz * 1.08, iseat, gkind
  endif
  rest:k = random:k(0.6, 1.7)
  wait = rest / grate + len
  endif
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

instr 1                             // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()              // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  size:i = icps / 261.626
  Caller(amp, size, 0.5, 0)
  Caller(amp * 0.7 * gansw, size * 1.12, 0.12, 0.55)
  Caller(amp * 0.55 * gansw, size * 0.9, 0.88, 0.9)
  Caller(amp * 0.4 * gansw, size * 1.25, 0.3, 1.5)
  blub:a = dust:a(1, 4 * gwat + 0.001)
  bub:a = reson(blub, randomh:k(400, 1300, 5), 25, 1)
  env:k = madsr:k(0.01, 0.1, 1, 0.1)
  gaL = gaL + bub * 14 * gwat * env * amp
  gaR = gaR + bub * 14 * gwat * env * amp
endin

instr 90                            // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  croak:k = Control("croak", 4)
  gcroak = 10 * 20^croak
  rise:k = Control("rise", 5)
  grise = rise * 2
  size:k = Control("size", 6)
  gsize = 0.4 + size * 2.1
  length:k = Control("length", 7)
  glength = 0.05 * 30^length
  rate:k = Control("rate", 8)
  grate = 0.1 * 30^rate
  answ:k = Control("answ", 9)
  gansw = answ
  wat:k = Control("wat", 10)
  gwat = wat
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                            // the output for all notes together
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
