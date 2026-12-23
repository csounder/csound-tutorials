<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// sidechain-3-modern.csd: Order something else
// Step 3 of 3: Build a sidechainer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.492, "bpm"
chnset 23, "cc_bpm"
chnset 0, "trig"
chnset 24, "cc_trig"
chnset 0.5, "kick"
chnset 25, "cc_kick"
chnset 0.9, "depth"
chnset 26, "cc_depth"
chnset 0.133, "wait"
chnset 27, "cc_wait"
chnset 0.635, "rel"
chnset 28, "cc_rel"
chnset 0.5, "curve"
chnset 14, "cc_curve"
chnset 0, "what"
chnset 15, "cc_what"
chnset 1, "learn"                             // 1 = not learning

gaL@global:a init 0                           // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                          // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                  // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
bpm:i = chnget:i("bpm")
gbpm@global:k init 60 + bpm * 120
trig:i = chnget:i("trig")
gtrig@global:k init int(trig * 3 + 0.5)
kick:i = chnget:i("kick")
gkick@global:k init kick
depth:i = chnget:i("depth")
gdepth@global:k init depth
wait:i = chnget:i("wait")
gwait@global:k init wait * 150
rel:i = chnget:i("rel")
grel@global:k init 30 * 30^rel
curve:i = chnget:i("curve")
gcurve@global:k init curve
what:i = chnget:i("what")
gwhat@global:k init int(what * 3 + 0.5)

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4) // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gtrg@global:i = ftgen(20, 0, 64, -2,
  1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0,
  0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0,
  1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
gaK@global:a init 0                           // the kick travels here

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

// four sounds to work with. middle c plays a recording at its own speed
opcode Source(kcps:k):a
  src:i = i(gksrc)
  if src == 0 then  // a synthesizer
  a1:a = vco2(0.5, kcps)
  a2:a = vco2(0.5, kcps * 1.004)
  kcf:k = expsegr:k(5000, 0.5, 900, 0.3, 300)
  aout:a = moogladder(a1 + a2, kcf, 0.3)
  else              // a recording in a loop
  ifn:i = table:i(src, 1)
  aph:a = phasor:a(kcps / 261.626 * ftsr(ifn) / ftlen(ifn))
  aout = table3:a(aph, ifn, 1)
  endif
  lev:i = table:i(src, 5)
  aout = aout * lev
  xout aout
endop

// the kick that gives the orders
instr 10
  fall:k = expon:k(1, 0.045, 0.01)
  amp:a = expon:a(1, 0.28, 0.01)
  beat:a = poscil:a(amp, 50 * (1 + 4 * fall))
  gaK = gaK + tanh(beat * 1.5) * 0.7
endin

instr 1                                       // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                        // from -1 to 1
  kcps:k = icps * semitone(bend * 2)          // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
endin

instr 90                                      // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  src:k = Control("src", 3)
  gksrc = int(src * 3 + 0.5)
  mix:k = Control("mix", 4)
  gmix = mix
  bpm:k = Control("bpm", 5)
  gbpm = 60 + bpm * 120
  trig:k = Control("trig", 6)
  gtrig = int(trig * 3 + 0.5)
  kick:k = Control("kick", 7)
  gkick = kick
  depth:k = Control("depth", 8)
  gdepth = depth
  wait:k = Control("wait", 9)
  gwait = wait * 150
  rel:k = Control("rel", 10)
  grel = 30 * 30^rel
  curve:k = Control("curve", 11)
  gcurve = curve
  what:k = Control("what", 12)
  gwhat = int(what * 3 + 0.5)
endin

instr 95                                      // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  tick:k = metro(gbpm / 15)                   // sixteenth notes
  kn:k init -1
  kgo:k = 0
  if tick == 1 then
  kn = (kn + 1) % 16
  kgo = table:k(kn + gtrig * 16, 20)
  if kgo > 0 then
  event "i", 10, 0, 0.5
  endif
  endif
  since:k init 9
  since = (kgo > 0 ? 0 : since + ksmps / sr)  // time since the last order
  if gtrig == 3 then                          // the drum loop gives the orders
  drum:a = poscil3:a(1, sr / ftlen(2), 2)
  dlow:a = butterlp(drum, 120)
  kdl:k = rms(dlow, 20)
  hit:k = trigger(kdl, 0.08, 0)
  since = (hit == 1 ? 0 : since)
  gaK = gaK + drum * 0.8
  endif
  kx:k = limit:k((since - gwait / 1000) / (grel / 1000), 0, 1)
  shape:k = kx^(0.4 + gcurve * 2.6)           // how the sound comes back
  duck:k = portk(1 - (1 - shape) * gdepth, 0.002)
  loud:k = (gwhat == 0 || gwhat == 2 ? duck : 1)
  kcf:k = (gwhat == 1 || gwhat == 2 ? 150 * (100^duck) : 18000)
  afL:a = moogladder(aL, kcf, 0.25)
  afR:a = moogladder(aR, kcf, 0.25)
  wid:k = (gwhat == 3 ? duck : 1)
  side:a = delay((afL + afR) * 0.5, 0.012)
  awL:a = (afL + side * wid * 0.6) * loud + gaK * gkick
  awR:a = (afR - side * wid * 0.6) * loud + gaK * gkick
  gaK = 0
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                     // tanh keeps the peaks from clipping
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
