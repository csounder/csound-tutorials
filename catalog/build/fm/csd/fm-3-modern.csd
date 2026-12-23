<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// fm-3-modern.csd: The index gets an envelope
// Step 3 of 6: Build an FM synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.037, "ratio"
chnset 21, "cc_ratio"
chnset 0.5, "fine"
chnset 22, "cc_fine"
chnset 0.333, "index"
chnset 23, "cc_index"
chnset 0.683, "md"
chnset 24, "cc_md"
chnset 0.2, "ms"
chnset 25, "cc_ms"
chnset 0.7, "touch"
chnset 26, "cc_touch"
chnset 0.1, "att"
chnset 18, "cc_att"
chnset 0.827, "dec"
chnset 19, "cc_dec"
chnset 0.3, "sus"
chnset 70, "cc_sus"
chnset 0.565, "rel"
chnset 71, "cc_rel"
chnset 1, "learn"                                // 1 = not learning

gaL@global:a init 0                              // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                             // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                     // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ratio:i = chnget:i("ratio")
gratio@global:k init 0.5 + ratio * 13.5
fine:i = chnget:i("fine")
gfine@global:k init -0.05 + fine * 0.1
index:i = chnget:i("index")
gindex@global:k init index * 12
imd:i = chnget:i("md")
gkmd@global:k init 0.02 * 400^imd
ims:i = chnget:i("ms")
gkms@global:k init ims
touch:i = chnget:i("touch")
gtouch@global:k init touch
att:i = chnget:i("att")
gatt@global:k init 0.002 * 1000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.05 * 200^dec
sus:i = chnget:i("sus")
gsus@global:k init sus
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel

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

instr 1                                          // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                           // from -1 to 1
  kcps:k = icps * semitone(bend * 2)             // two semitones up or down
  vel:i = amp / 0.3
  kmod:k = kcps * (gratio + gfine)
  idx:k = madsr:k(0.002, i(gkmd), i(gkms), 0.3)  // the envelope of the spectrum
  idx = idx * gindex * (1 - gtouch * (1 - vel))  // a soft touch is a pure one
  amod:a = poscil:a(idx * kmod, kmod)
  car:a = poscil:a(amp, kcps + amod)
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  gaL = gaL + car * env
  gaR = gaR + car * env
endin

instr 90                                         // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  ratio:k = Control("ratio", 3)
  gratio = 0.5 + ratio * 13.5
  fine:k = Control("fine", 4)
  gfine = -0.05 + fine * 0.1
  index:k = Control("index", 5)
  gindex = index * 12
  kmd:k = Control("md", 6)
  gkmd = 0.02 * 400^kmd
  kms:k = Control("ms", 7)
  gkms = kms
  touch:k = Control("touch", 8)
  gtouch = touch
  att:k = Control("att", 15)
  gatt = 0.002 * 1000^att
  dec:k = Control("dec", 16)
  gdec = 0.05 * 200^dec
  sus:k = Control("sus", 17)
  gsus = sus
  rel:k = Control("rel", 18)
  grel = 0.02 * 200^rel
endin

instr 95                                         // the output for all notes together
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
