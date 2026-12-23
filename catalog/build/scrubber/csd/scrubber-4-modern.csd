<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// scrubber-4-modern.csd: The machine around it
// Step 4 of 4: Build a scrubber. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "rec"
chnset 21, "cc_rec"
chnset 0.1, "pos"
chnset 22, "cc_pos"
chnset 0.523, "hand"
chnset 23, "cc_hand"
chnset 0, "kind"
chnset 24, "cc_kind"
chnset 0, "move"
chnset 25, "cc_move"
chnset 0.384, "mrate"
chnset 26, "cc_mrate"
chnset 0.2, "mamt"
chnset 27, "cc_mamt"
chnset 0.1, "grit"
chnset 28, "cc_grit"
chnset 0.1, "room"
chnset 14, "cc_room"
chnset 1, "learn"                                     // 1 = not learning

gaL@global:a init 0                                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
rec:i = chnget:i("rec")
grec@global:k init int(rec * 3 + 0.5)
pos:i = chnget:i("pos")
gpos@global:k init pos
hand:i = chnget:i("hand")
ghand@global:k init 5 * 200^hand
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 1 + 0.5)
move:i = chnget:i("move")
gmove@global:k init int(move * 4 + 0.5)
mrate:i = chnget:i("mrate")
gmrate@global:k init 0.02 * 400^mrate
mamt:i = chnget:i("mamt")
gmamt@global:k init mamt
grit:i = chnget:i("grit")
ggrit@global:k init grit
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gpic@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)        // the numbers of the recordings
gspe@global:i = ftgen(2, 0, 0, 1, "speech1.aiff", 0, 0, 0)
gper@global:i = ftgen(3, 0, 0, 1, "perotin.aif", 0, 0, 0)
gdru@global:i = ftgen(4, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(5, 0, 0, 1, "guitar.aif", 0, 0, 0)
glev@global:i = ftgen(6, 0, 4, -2, 2.4, 1.8, 1, 1.3)  // their levels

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

instr 1                                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                  // two semitones up or down
  ifn:i = table:i(i(grec), 1)
  lev:i = table:i(i(grec), 6)
  len:i = ftlen(ifn)
  lsec:i = len / ftsr(ifn)
  if gmove == 1 then
  add:k = poscil:k(gmamt * 0.5, gmrate)
  elseif gmove == 2 then
  add = jspline:k(gmamt * 0.5, gmrate * 0.5, gmrate * 2)
  elseif gmove == 3 then
  add = randh:k(gmamt * 0.5, gmrate, 2)
  elseif gmove == 4 then
  add = phasor:k(gmrate * 5 / lsec)
  else
  add = 0
  endif
  kplace:k = portk(gpos + (gmove == 4 ? 0 : add), ghand / 1000)
  kplace = kplace + (gmove == 4 ? add : 0)
  kplace = wrap:k(kplace, 0, 0.999)
  aplace:a = interp(kplace)
  tape:a = table3:a(aplace * len, ifn)
  tape = dcblock2(tape)
  old:k init 0
  fast:k = portk(abs(kplace - old) * sr / ksmps * lsec, 0.02) // how fast is the tape?
  old = kplace
  tape = butterlp(tape, limit(fast * 9000, 200, 16000))
  spec:a = mincer:a(aplace * len / ftsr(ifn), 1, kcps / 261.626, ifn, 0, 2048, 8)
  hiss:a = pinker()
  aout:a = (gkind == 0 ? tape : spec) * lev + hiss * ggrit * 0.03
  env:k = madsr:k(0.01, 0.1, 1, 0.1)
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  rec:k = Control("rec", 3)
  grec = int(rec * 3 + 0.5)
  pos:k = Control("pos", 4)
  gpos = pos
  hand:k = Control("hand", 5)
  ghand = 5 * 200^hand
  kind:k = Control("kind", 6)
  gkind = int(kind * 1 + 0.5)
  move:k = Control("move", 7)
  gmove = int(move * 4 + 0.5)
  mrate:k = Control("mrate", 8)
  gmrate = 0.02 * 400^mrate
  mamt:k = Control("mamt", 9)
  gmamt = mamt
  grit:k = Control("grit", 10)
  ggrit = grit
  room:k = Control("room", 11)
  groom = room
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  arL:a, arR:a reverbsc aL, aR, 0.88, 7000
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
