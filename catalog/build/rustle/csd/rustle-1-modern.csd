<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// rustle-1-modern.csd: Friction
// Step 1 of 3: Build rustling and crackling. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.6, "move"
chnset 22, "cc_move"
chnset 0.578, "speed"
chnset 23, "cc_speed"
chnset 0, "kind"
chnset 26, "cc_kind"
chnset 0.438, "rel"
chnset 27, "cc_rel"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
move:i = chnget:i("move")
gmove@global:k init move
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 26.6667^speed
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 100^rel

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

// the hand: how fast does it move now?
opcode Hand():k
  if gkind == 0 then      // nervous: short movements with stops
  k1:k = randomi:k(-1, 1, gspeed * 2, 3)
  k2:k = randomi:k(0, 1, gspeed * 0.7, 3)
  kv:k = abs(k1) * (k2 > 0.35 ? 1 : 0.05)
  elseif gkind == 1 then  // a slow rub, forward and back
  kv = poscil:k(1, gspeed * 0.5)
  kv = abs(kv)
  else                     // crumple: many short attacks
  kv = randomh:k(0, 1, gspeed * 4, 3)
  kv = kv * kv
  endif
  kout:k = portk(kv * gmove * 1.4, 0.02)
  xout kout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  kv:k = Hand()
  noi:a = rand:a(1, 2)
  rub:a = butterbp(noi, 900 + 3500 * kv, 2500)
  aout:a = rub * kv * 0.8
  env:k = madsr:k(0.02, 0.1, 1, i(grel))
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  move:k = Control("move", 4)
  gmove = move
  speed:k = Control("speed", 5)
  gspeed = 0.3 * 26.6667^speed
  kind:k = Control("kind", 8)
  gkind = int(kind * 2 + 0.5)
  rel:k = Control("rel", 9)
  grel = 0.02 * 100^rel
endin

instr 95                              // the output for all notes together
  outs tanh(gaL * gvolume * gvolume * 2), tanh(gaR * gvolume * gvolume * 2) // tanh keeps a full chord from clipping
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
