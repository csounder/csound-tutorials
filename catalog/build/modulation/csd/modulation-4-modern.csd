<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// modulation-4-modern.csd: Phaser
// Step 4 of 4: Build a chorus, flanger and phaser. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "src"
chnset 21, "cc_src"
chnset 0.6, "mix"
chnset 22, "cc_mix"
chnset 0, "kind"
chnset 23, "cc_kind"
chnset 0.504, "rate"
chnset 24, "cc_rate"
chnset 0.5, "depth"
chnset 25, "cc_depth"
chnset 1, "wide"
chnset 26, "cc_wide"
chnset 0.816, "fb"
chnset 27, "cc_fb"
chnset 0.667, "stages"
chnset 28, "cc_stages"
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
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
rate:i = chnget:i("rate")
grate@global:k init 0.03 * 266.667^rate
depth:i = chnget:i("depth")
gdepth@global:k init depth
wide:i = chnget:i("wide")
gwide@global:k init wide
ifb:i = chnget:i("fb")
gkfb@global:k init -0.95 + ifb * 1.9
stages:i = chnget:i("stages")
gstages@global:k init int(stages * 3 + 0.5)

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gstg@global:i = ftgen(6, 0, 4, -2, 4, 6, 8, 12)  // number of stages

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

// a flanger: a delay of less than 10 ms, with feedback
opcode Flanger(ain:a, kph:k):a
  aph:a = phasor:a(grate, i(kph))
  alfo:a = 0.5 - 0.5 * cos(aph * 6.28318)
  del:a = 0.0003 + alfo * gdepth * 0.009
  aout:a = flanger(ain, del, gkfb, 0.02)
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
  kind:k = Control("kind", 5)
  gkind = int(kind * 2 + 0.5)
  rate:k = Control("rate", 6)
  grate = 0.03 * 266.667^rate
  depth:k = Control("depth", 7)
  gdepth = depth
  wide:k = Control("wide", 8)
  gwide = wide
  kfb:k = Control("fb", 9)
  gkfb = -0.95 + kfb * 1.9
  stages:k = Control("stages", 10)
  gstages = int(stages * 3 + 0.5)
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  if gkind == 0 then
  buf:a delayr 0.06
  al1:a = poscil:a(gdepth * 3, grate)
  al2:a = poscil:a(gdepth * 3, grate * 1.13, -1, 0.33)
  al3:a = poscil:a(gdepth * 3, grate * 0.89, -1, 0.66)
  at1:a = deltap3((14 + al1) / 1000)
  at2:a = deltap3((19 + al2) / 1000)
  at3:a = deltap3((24 + al3) / 1000)
  delayw ain
  awL:a = at1 + at2 * 0.7 + at3 * (1 - gwide) * 0.7
  awR:a = at3 + at2 * 0.7 + at1 * (1 - gwide) * 0.7
  elseif gkind == 1 then
  awL = Flanger(ain, 0)
  awR = Flanger(ain, 0.25)
  awR = awL * (1 - gwide) + awR * gwide
  else
  klf:k = poscil:k(gdepth * 2, grate)
  lf2:k = poscil:k(gdepth * 2, grate, -1, 0.25 * i(gwide))
  if changed2(gstages, gwide) == 1 then
  reinit Again
  endif
Again:
  ord:i = table:i(i(gstages), 6)
  awL = phaser1(ain, 700 * powoftwo(klf), ord, gkfb * 0.9)
  awR = phaser1(ain, 700 * powoftwo(lf2), ord, gkfb * 0.9)
  rireturn
  endif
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
