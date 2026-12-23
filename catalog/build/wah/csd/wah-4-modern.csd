<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// wah-4-modern.csd: Let it talk
// Step 4 of 4: Build a wah-wah. Modern (Csound 7) style.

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
chnset 0.4, "pedal"
chnset 23, "cc_pedal"
chnset 0.316, "q"
chnset 24, "cc_q"
chnset 0, "mode"
chnset 25, "cc_mode"
chnset 0.589, "rate"
chnset 26, "cc_rate"
chnset 0.8, "depth"
chnset 27, "cc_depth"
chnset 0.368, "sens"
chnset 28, "cc_sens"
chnset 0.546, "back"
chnset 14, "cc_back"
chnset 0, "talk"
chnset 15, "cc_talk"
chnset 0.2, "dirt"
chnset 16, "cc_dirt"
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
pedal:i = chnget:i("pedal")
gpedal@global:k init pedal
iq:i = chnget:i("q")
gkq@global:k init 1 + iq * 19
imode:i = chnget:i("mode")
gmode@global:k init int(imode * 2 + 0.5)
rate:i = chnget:i("rate")
grate@global:k init 0.2 * 50^rate
depth:i = chnget:i("depth")
gdepth@global:k init -1 + depth * 2
sens:i = chnget:i("sens")
gsens@global:k init 1 + sens * 19
back:i = chnget:i("back")
gback@global:k init 20 * 40^back
talk:i = chnget:i("talk")
gtalk@global:k init talk
dirt:i = chnget:i("dirt")
gdirt@global:k init dirt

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

// the filter of the pedal, from 350 to 2200 hz
opcode Wah(ain:a, kpos:k):a
  kfc:k = 350 * (6.3^limit(kpos, 0, 1))
  low:a, high:a, band:a svfilter ain, kfc, gkq
  aout:a = band * 2.5 / sqrt(gkq) + low * 0.15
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
  pedal:k = Control("pedal", 5)
  gpedal = pedal
  kq:k = Control("q", 6)
  gkq = 1 + kq * 19
  kmode:k = Control("mode", 7)
  gmode = int(kmode * 2 + 0.5)
  rate:k = Control("rate", 8)
  grate = 0.2 * 50^rate
  depth:k = Control("depth", 9)
  gdepth = -1 + depth * 2
  sens:k = Control("sens", 10)
  gsens = 1 + sens * 19
  back:k = Control("back", 11)
  gback = 20 * 40^back
  talk:k = Control("talk", 12)
  gtalk = talk
  dirt:k = Control("dirt", 13)
  gdirt = dirt
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  klfo:k = poscil:k(0.5 * gdepth, grate)
  loud:k = rms((aL + aR) * 0.5, 30)
  kup:k = portk(limit(loud * gsens, 0, 1), 0.008)
  env:k init 0
  fall:k = 0.001^(1 / (kr * gback / 1000))       // how much is left after each k-cycle
  env = (kup > env ? kup : env * fall)
  move:k = (gmode == 1 ? klfo : (gmode == 2 ? env * gdepth : 0))
  pos:k = portk(gpedal + move, 0.01)
  kdr:k = 1 + gdirt * 20
  adr:a = tanh(ain * kdr) / sqrt(kdr)
  wah:a = Wah(adr, pos)
  kf1:k = 300 + 500 * limit(pos, 0, 1)
  kf2:k = 800 + 1500 * limit(pos, 0, 1)
  a1:a = reson(adr, kf1, 60, 1)
  a2:a = reson(adr, kf2, 110, 1)
  talk:a = a1 * 2.2 + a2 * 2
  awL:a = wah * (1 - gtalk) + talk * gtalk
  awR:a = awL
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
