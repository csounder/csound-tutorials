<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// shifter-4-modern.csd: Again and again
// Step 4 of 4: Build a pitch shifter. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "src"
chnset 21, "cc_src"
chnset 0.6, "mix"
chnset 22, "cc_mix"
chnset 0.646, "semi"
chnset 23, "cc_semi"
chnset 0.5, "cents"
chnset 24, "cc_cents"
chnset 0.598, "win"
chnset 25, "cc_win"
chnset 0, "kind"
chnset 26, "cc_kind"
chnset 0, "fb"
chnset 27, "cc_fb"
chnset 0.27, "fbt"
chnset 28, "cc_fbt"
chnset 1, "learn"                                // 1 = not learning

gaL@global:a init 0                              // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                             // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                     // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
semi:i = chnget:i("semi")
gsemi@global:k init -24 + semi * 48
cents:i = chnget:i("cents")
gcents@global:k init -50 + cents * 100
win:i = chnget:i("win")
gwin@global:k init 10 * 20^win
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
ifb:i = chnget:i("fb")
gkfb@global:k init ifb * 0.95
fbt:i = chnget:i("fbt")
gfbt@global:k init 10 + fbt * 890

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels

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

// changes the pitch with two playback heads that take turns
opcode Heads(ain:a, kratio:k, kwin:k):a
  kw:k = limit:k(kwin, 0.005, 0.2)
  ph1:a = phasor:a((1 - kratio) / kw)  // the head moves, and then it jumps back
  ph2:a = frac(ph1 + 0.5)
  buf:a delayr 0.25
  a1:a = deltap3(0.002 + ph1 * kw)
  a2:a = deltap3(0.002 + ph2 * kw)
  delayw ain
  aout:a = a1 * sin(ph1 * 3.14159)^2 + a2 * sin(ph2 * 3.14159)^2
  xout aout
endop

instr 1                                          // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                           // from -1 to 1
  kcps:k = icps * semitone(bend * 2)             // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
endin

instr 90                                         // reads the MIDI controllers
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
  semi:k = Control("semi", 5)
  gsemi = -24 + semi * 48
  cents:k = Control("cents", 6)
  gcents = -50 + cents * 100
  win:k = Control("win", 7)
  gwin = 10 * 20^win
  kind:k = Control("kind", 8)
  gkind = int(kind * 2 + 0.5)
  kfb:k = Control("fb", 9)
  gkfb = kfb * 0.95
  fbt:k = Control("fbt", 10)
  gfbt = 10 + fbt * 890
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  afb:a init 0
  ain:a = (aL + aR) * 0.5 + afb
  ratio:k = semitone(gsemi + gcents / 100)
  fana:f = pvsanal(ain, 2048, 256, 2048, 1)
  fup:f = pvscale(fana, ratio)
  fkeep:f = pvscale(fana, ratio, 1)              // 1 keeps the formants
  aup:a = pvsynth(fup)
  keep:a = pvsynth(fkeep)
  head:a = Heads(ain, ratio, gwin / 1000)
  awL:a = (gkind == 0 ? head : (gkind == 1 ? aup : keep))
  afb = vdelay3(awL * gkfb, a(gfbt), 1000)
  afb = tanh(afb)
  awR:a = delay(awL, 0.011)
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                        // tanh keeps the peaks from clipping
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
