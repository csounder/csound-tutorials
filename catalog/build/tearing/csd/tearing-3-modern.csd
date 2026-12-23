<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// tearing-3-modern.csd: In both hands
// Step 3 of 3: Build tearing paper, cardboard and cloth. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "mat"
chnset 21, "cc_mat"
chnset 0.602, "time"
chnset 22, "cc_time"
chnset 0.3, "jerk"
chnset 23, "cc_jerk"
chnset 0.455, "size"
chnset 24, "cc_size"
chnset 0.567, "rise"
chnset 25, "cc_rise"
chnset 0.5, "rough"
chnset 26, "cc_rough"
chnset 0, "hand"
chnset 27, "cc_hand"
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
gmat@global:k init int(mat * 4 + 0.5)
time:i = chnget:i("time")
gtime@global:k init 0.05 * 80^time
jerk:i = chnget:i("jerk")
gjerk@global:k init jerk
size:i = chnget:i("size")
gsize@global:k init 0.4 * 7.5^size
rise:i = chnget:i("rise")
grise@global:k init -1 + rise * 3
rough:i = chnget:i("rough")
grough@global:k init rough
hand:i = chnget:i("hand")
ghand@global:k init int(hand * 1 + 0.5)
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// each material: fibers in a second, pitch, width, body in HZ, level of the body
gtear@global:i = ftgen(20, 0, 64, -2,
  2600, 3300, 4200, 900, 0.25, 0, 0, 0, 700, 1300, 1800, 210, 1, 0, 0, 0,
  1300, 1700, 2000, 420, 0.35, 0, 0, 0, 3600, 4600, 4500, 1900, 0.5, 0, 0, 0,
  420, 3000, 4800, 600, 0.5, 0, 0, 0)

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

// fibers break
opcode Tear(kv:k, krise:k, ksz:k):a
  den:k = table:k(gmat * 8, 20)
  kfr:k = table:k(gmat * 8 + 1, 20)
  kwd:k = table:k(gmat * 8 + 2, 20)
  kbf:k = table:k(gmat * 8 + 3, 20)
  kbl:k = table:k(gmat * 8 + 4, 20)
  kup:k = powoftwo(krise)
  adu:a = dust2:a(1, den * kv + 1)
  noi:a = rand:a(1, 2)
  aev:a = follow2(abs(adu), 0.0001, 0.0008 + 0.002 * grough)
  abt:a = adu * 1.5 + noi * aev * 0.9
  a1:a = butterbp(abt, limit(kfr * kup / ksz^0.4, 80, 15000), kwd)
  a2:a = reson(abt, limit(kbf * kup / ksz^0.6, 40, 9000), kbf * 0.5, 1)
  aout:a = (a1 * 1.8 + a2 * kbl * 2.4) * (0.3 + kv * 0.7)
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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  kx:k = linseg:k(0, i(gtime), 1, 1, 1)
  kj:k = randomi:k(0, 1, 5 / gtime + 3, 3)
  kjk:k = 1 - gjerk + gjerk * (kj > 0.45 ? 1.3 : 0.05) // the hand stops and pulls again
  if ghand == 0 then
  kv:k = (kx < 1 ? sin(kx * 3.14159)^0.4 : 0) * kjk
  kri:k = kx * grise
  else
  kv = kjk * (0.6 + 0.4 * kj)
  kph:k = phasor:k(1 / gtime)
  kri = kph * grise
  endif
  kv = portk(kv, 0.006)
  kgo:k = (ghand == 0 ? (kx < 1 ? 1 : 0) : 1)
  kgo = portk(kgo, 0.005)
  env:k = linsegr:k(0, 0.004, 1, 1, 1, 0.03, 0)
  atr:a = Tear(kv, kri, 261.626 / kcps * gsize)
  at2:a = Tear(kv * 0.8, kri * 0.9, 261.626 / kcps * gsize * 1.1)
  gaL = gaL + (atr * (1 - kx * 0.5) + at2 * 0.3) * kgo * env * amp
  gaR = gaR + (at2 * (1 - kx * 0.5) + atr * 0.3) * kgo * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  mat:k = Control("mat", 3)
  gmat = int(mat * 4 + 0.5)
  time:k = Control("time", 4)
  gtime = 0.05 * 80^time
  jerk:k = Control("jerk", 5)
  gjerk = jerk
  size:k = Control("size", 6)
  gsize = 0.4 * 7.5^size
  rise:k = Control("rise", 7)
  grise = -1 + rise * 3
  rough:k = Control("rough", 8)
  grough = rough
  hand:k = Control("hand", 9)
  ghand = int(hand * 1 + 0.5)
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
