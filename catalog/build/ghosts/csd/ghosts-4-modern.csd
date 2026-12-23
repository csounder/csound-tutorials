<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// ghosts-4-modern.csd: The house
// Step 4 of 4: Build a ghost. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.417, "wail"
chnset 21, "cc_wail"
chnset 0.508, "wander"
chnset 22, "cc_wander"
chnset 0.5, "breath"
chnset 23, "cc_breath"
chnset 0.3, "word"
chnset 24, "cc_word"
chnset 0.4, "cold"
chnset 25, "cc_cold"
chnset 0.3, "back"
chnset 26, "cc_back"
chnset 0.7, "float"
chnset 27, "cc_float"
chnset 0.684, "att"
chnset 28, "cc_att"
chnset 0.776, "rel"
chnset 14, "cc_rel"
chnset 0.6, "room"
chnset 15, "cc_room"
chnset 1, "learn"                          // 1 = not learning

gaL@global:a init 0                        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
wail:i = chnget:i("wail")
gwail@global:k init wail * 12
wander:i = chnget:i("wander")
gwander@global:k init 0.05 * 60^wander
breath:i = chnget:i("breath")
gbreath@global:k init breath
word:i = chnget:i("word")
gword@global:k init word
cold:i = chnget:i("cold")
gcold@global:k init cold
back:i = chnget:i("back")
gback@global:k init back
float:i = chnget:i("float")
gfloat@global:k init float
att:i = chnget:i("att")
gatt@global:k init 0.05 * 80^att
rel:i = chnget:i("rel")
grel@global:k init 0.1 * 80^rel
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gcos@global:i = ftgen(1, 0, 16384, 11, 1)  // cosine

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

instr 1                                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.4)
  bend:k = pchbend:k()                     // from -1 to 1
  kcps:k = icps * semitone(bend * 2)       // two semitones up or down
  kw:k = jspline:k(gwail, gwander * 0.4, gwander * 1.5)
  vib:k = poscil:k(0.25, 5.5 + kw * 0.05)
  frq:k = kcps * semitone(kw + vib)
  src:a = gbuzz(1, frq, 20, 1, 0.5, 1)
  noi:a = rand:a(1, 2)
  mix:a = src * (1 - gbreath) + noi * gbreath * 0.7
  km:k = limit(gword + jspline:k(0.3, 0.1, 0.6), 0, 1) // the mouth moves too: from u to a
  a1:a = reson(mix, 300 + 450 * km, 70, 1)
  a2:a = reson(mix, 750 + 500 * km, 90, 1)
  a3:a = reson(mix, 2400 + 300 * km, 160, 1)
  vox:a = (a1 + a2 * 0.7 + a3 * 0.35) * 5
  kring:k = 7 + 90 * gcold                 // cold: the partials lose their order
  aring:a = poscil:a(1, kring)
  vox = vox * (1 - gcold * 0.6) + vox * aring * gcold * 1.2
  blk:a = phasor:a(-2.2)                   // backward: swells that break off
  abk:a = vox * blk * blk * 1.6
  vox = vox * (1 - gback) + abk * gback
  kx:k = jspline:k(gfloat * 0.5, 0.1, 0.5)
  env:a = linsegr:a(0, i(gatt), 1, 1, 1, i(grel), 0)
  gaL = gaL + vox * env * sqrt(0.5 - kx) * 1.3 * amp
  gaR = gaR + vox * env * sqrt(0.5 + kx) * 1.3 * amp
endin

instr 90                                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  wail:k = Control("wail", 3)
  gwail = wail * 12
  wander:k = Control("wander", 4)
  gwander = 0.05 * 60^wander
  breath:k = Control("breath", 5)
  gbreath = breath
  word:k = Control("word", 6)
  gword = word
  cold:k = Control("cold", 7)
  gcold = cold
  back:k = Control("back", 8)
  gback = back
  float:k = Control("float", 9)
  gfloat = float
  att:k = Control("att", 10)
  gatt = 0.05 * 80^att
  rel:k = Control("rel", 11)
  grel = 0.1 * 80^rel
  room:k = Control("room", 12)
  groom = room
endin

instr 95                                   // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  arL:a, arR:a reverbsc aR, aL, 0.94, 3500 // the echo comes from the other side
  adL:a = delay(aL, 0.35)                  // and the voice comes late
  adR:a = delay(aR, 0.35)
  aL = adL * (1 - groom * 0.6) + arL * groom
  aR = adR * (1 - groom * 0.6) + arR * groom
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
