<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// scrubber-2-modern.csd: Time and pitch apart
// Step 2 of 4: Build a scrubber. Modern (Csound 7) style.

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
chnset 1, "learn"                               // 1 = not learning

gaL@global:a init 0                             // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                            // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                    // all MIDI channels play instr 1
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

// the function tables
gpic@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)  // the numbers of the recordings
gspe@global:i = ftgen(2, 0, 0, 1, "speech1.aiff", 0, 0, 0)
gper@global:i = ftgen(3, 0, 0, 1, "perotin.aif", 0, 0, 0)
gdru@global:i = ftgen(4, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(5, 0, 0, 1, "guitar.aif", 0, 0, 0)
glev@global:i = ftgen(6, 0, 4, -2, 2.4, 1.8, 1, 1.3) // their levels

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

instr 1                                         // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                          // from -1 to 1
  kcps:k = icps * semitone(bend * 2)            // two semitones up or down
  ifn:i = table:i(i(grec), 1)
  lev:i = table:i(i(grec), 6)
  len:i = ftlen(ifn)
  kplace:k = portk(gpos, ghand / 1000)
  aplace:a = interp(kplace)
  tape:a = table3:a(aplace * len, ifn)
  tape = dcblock2(tape)
  spec:a = mincer:a(aplace * len / ftsr(ifn), 1, kcps / 261.626, ifn, 0, 2048, 8)
  aout:a = (gkind == 0 ? tape : spec) * lev
  env:k = madsr:k(0.01, 0.1, 1, 0.1)
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                        // reads the MIDI controllers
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
endin

instr 95                                        // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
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
