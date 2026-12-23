<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// whales-4-modern.csd: The song
// Step 4 of 4: Build a whale. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.618, "from"
chnset 21, "cc_from"
chnset 0.426, "to"
chnset 22, "cc_to"
chnset 0.62, "time"
chnset 23, "cc_time"
chnset 0.5, "moan"
chnset 24, "cc_moan"
chnset 0.25, "rough"
chnset 25, "cc_rough"
chnset 0, "click"
chnset 26, "cc_click"
chnset 0.486, "crate"
chnset 27, "cc_crate"
chnset 0, "self"
chnset 28, "cc_self"
chnset 0.5, "deep"
chnset 14, "cc_deep"
chnset 0.6, "room"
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
from:i = chnget:i("from")
gfrom@global:k init 60 * 15^from
ito:i = chnget:i("to")
gkto@global:k init 60 * 15^ito
time:i = chnget:i("time")
gtime@global:k init 0.5 * 18^time
moan:i = chnget:i("moan")
gmoan@global:k init moan
rough:i = chnget:i("rough")
grough@global:k init rough
click:i = chnget:i("click")
gclick@global:k init click
crate:i = chnget:i("crate")
gcrate@global:k init 2 * 40^crate
self:i = chnget:i("self")
gself@global:k init int(self * 1 + 0.5)
deep:i = chnget:i("deep")
gdeep@global:k init deep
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

// a whale. p4 level, p5 transposition, p6 from, p7 to, p8 place
instr 10
  kgl:k = transeg:k(p6, p3 * 0.35, 2, p6 + (p7 - p6) * 0.3, p3 * 0.65, -2, p7)
  wob:k = jspline:k(0.02 + gmoan * 0.05, 0.4, 3)
  frq:k = kgl * p5 * (1 + wob)
  kmo:k = 1 + gmoan * 0.5 * jspline:k(1, 0.3, 1.5)
  aph:a = phasor:a(frq)
  asin:a = sin(aph * 6.28318)
  sat:a = tanh(asin * (1 + grough * 7) + 0.3 * grough) // the harmonics of a large body
  pls:a = poscil:a(grough * 0.5, 23)
  a1:a = sat * (1 - grough * 0.4 + pls)
  a2:a = reson(a1, 420 * kmo, 160, 1)
  a3:a = reson(a1, 900 * kmo, 220, 1)
  song:a = a1 * 0.35 + a2 * 1.1 + a3 * 0.7
  env:a = linseg:a(0, p3 * 0.2, 1, p3 * 0.45, 0.8, p3 * 0.35, 0)
  clk:a = mpulse(gclick, 1 / (gcrate * (1 + 0.4 * jspline:k(1, 0.2, 1))))
  clk = reson(clk, 1900, 500, 1)
  aout:a = (song + clk * 6) * env * p4 * 0.8
  aout = dcblock2(aout)
  gaL = gaL + aout * sqrt(1 - p8)
  gaR = gaR + aout * sqrt(p8)
endin

// water
opcode Ocean(aiL:a, aiR:a):(a,a)
  aL:a = butterlp(aiL, 9000 * (0.12^gdeep))
  aR:a = butterlp(aiR, 9000 * (0.12^gdeep))
  aeL:a = vdelay3(aR, 730, 2000)  // the surface and the bottom send it back
  aeR:a = vdelay3(aL, 910, 2000)
  arL:a, arR:a reverbsc aL + aeL * 0.5, aR + aeR * 0.5, 0.955, 2600
  aoL:a = aL + arL * groom
  aoR:a = aR + arR * groom
  xout aoL, aoR
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  rel:i = icps / 261.626
  event_i "i", 10, 0, i(gtime), amp, rel, i(gfrom), i(gkto), 0.5
  wait:k init i(gtime) * 1.3
  wait = wait - ksmps / sr
  kn:k init 0
  k1:k init i(gfrom)
  k2:k init i(gkto)
  if gself == 1 && wait <= 0 then
  kn = kn + 1
  if kn % 4 == 0 then                 // a new theme
  kr1:k = random:k(-1.2, 1)
  kr2:k = random:k(-1.2, 1)
  k1 = gfrom * powoftwo(kr1)
  k2 = gkto * powoftwo(kr2)
  endif
  kv:k = random:k(0.93, 1.07)
  kl:k = random:k(0.6, 1.4)
  far:k = (kn % 4 == 3 ? 1 : 0)
  event "i", 10, 0, gtime * kl, amp * (1 - far * 0.75), rel * kv * (1 - far * 0.2), k1, k2, 0.5 + far * 0.45
  rest:k = random:k(0.3, 1.5)
  wait = gtime * kl + rest
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  from:k = Control("from", 3)
  gfrom = 60 * 15^from
  kto:k = Control("to", 4)
  gkto = 60 * 15^kto
  time:k = Control("time", 5)
  gtime = 0.5 * 18^time
  moan:k = Control("moan", 6)
  gmoan = moan
  rough:k = Control("rough", 7)
  grough = rough
  click:k = Control("click", 8)
  gclick = click
  crate:k = Control("crate", 9)
  gcrate = 2 * 40^crate
  self:k = Control("self", 10)
  gself = int(self * 1 + 0.5)
  deep:k = Control("deep", 11)
  gdeep = deep
  room:k = Control("room", 12)
  groom = room
endin

instr 95                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Ocean aL, aR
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
