<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// looper-3-modern.csd: Another speed
// Step 3 of 3: Build a looper. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.5, "mode"
chnset 23, "cc_mode"
chnset 0.667, "beats"
chnset 24, "cc_beats"
chnset 0.492, "bpm"
chnset 25, "cc_bpm"
chnset 1, "keep"
chnset 26, "cc_keep"
chnset 0.333, "speed"
chnset 27, "cc_speed"
chnset 1, "live"
chnset 28, "cc_live"
chnset 1, "loop"
chnset 14, "cc_loop"
chnset 1, "fade"
chnset 15, "cc_fade"
chnset 0, "wipe"
chnset 16, "cc_wipe"
chnset 1, "learn"                                     // 1 = not learning

gaL@global:a init 0                                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
imode:i = chnget:i("mode")
gmode@global:k init int(imode * 2 + 0.5)
beats:i = chnget:i("beats")
gbeats@global:k init int(beats * 3 + 0.5)
bpm:i = chnget:i("bpm")
gbpm@global:k init 60 + bpm * 120
keep:i = chnget:i("keep")
gkeep@global:k init keep
speed:i = chnget:i("speed")
gspeed@global:k init int(speed * 3 + 0.5)
live:i = chnget:i("live")
glive@global:k init live
loop:i = chnget:i("loop")
gloop@global:k init loop
fade:i = chnget:i("fade")
gfade@global:k init 400 * 40^fade
wipe:i = chnget:i("wipe")
gwipe@global:k init int(wipe * 1 + 0.5)

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
glen@global:i = ftgen(20, 0, 4, -2, 1, 2, 4, 8)       // beats
glop@global:i = ftgen(21, 0, 524288, -7, 0, 524288, 0) // the tape: almost twelve seconds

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

instr 1                                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                  // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
endin

instr 90                                              // reads the MIDI controllers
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
  kmode:k = Control("mode", 5)
  gmode = int(kmode * 2 + 0.5)
  beats:k = Control("beats", 6)
  gbeats = int(beats * 3 + 0.5)
  bpm:k = Control("bpm", 7)
  gbpm = 60 + bpm * 120
  keep:k = Control("keep", 8)
  gkeep = keep
  speed:k = Control("speed", 9)
  gspeed = int(speed * 3 + 0.5)
  live:k = Control("live", 10)
  glive = live
  loop:k = Control("loop", 11)
  gloop = loop
  fade:k = Control("fade", 12)
  gfade = 400 * 40^fade
  wipe:k = Control("wipe", 13)
  gwipe = int(wipe * 1 + 0.5)
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  kbt:k = table:k(gbeats, 20)
  kn:k = limit:k(kbt * 60 / gbpm * sr, 1000, 524000)  // length of the loop in samples
  ain:a = (aL + aR) * 0.5
  aph:a = phasor:a(sr / kn)                           // one round
  pos:a = aph * kn
  old:a = tablei:a(pos, 21)
  ovr:k = portk((gmode == 2 ? 1 : 0), 0.01)
  rec:k = portk((gmode == 1 ? 1 : 0), 0.01)
  keep:k = (1 - rec) * (1 - (1 - gkeep) * ovr * 0.5)
  keep = (gwipe == 1 ? 0 : keep)
  new:a = old * keep + ain * (rec + ovr)
  tablew new, pos, 21
  rat:k = (gspeed == 0 ? 0.5 : (gspeed == 1 ? 1 : (gspeed == 2 ? 2 : -1)))
  ph2:a = phasor:a(sr / kn * rat)
  oth:a = table3:a(ph2 * kn, 21)
  ply:a = (gspeed == 1 ? old : oth)
  ply = butterlp(ply, gfade)
  adL:a = delay(ply, 0.011)
  awL:a = ain * glive + ply * gloop * (1 - rec)
  awR:a = ain * glive + adL * gloop * (1 - rec)
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                             // tanh keeps the peaks from clipping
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
