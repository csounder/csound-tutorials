<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// grainfx-4-modern.csd: Freeze, feedback and space
// Step 4 of 4: Build a granular processor. Modern (Csound 7) style.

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
chnset 0.617, "dens"
chnset 23, "cc_dens"
chnset 0.635, "gsize"
chnset 24, "cc_gsize"
chnset 0.075, "ago"
chnset 25, "cc_ago"
chnset 0.3, "spray"
chnset 26, "cc_spray"
chnset 0.5, "pit"
chnset 27, "cc_pit"
chnset 0, "jpit"
chnset 28, "cc_jpit"
chnset 0, "rprob"
chnset 14, "cc_rprob"
chnset 0, "frz"
chnset 15, "cc_frz"
chnset 0, "fb"
chnset 16, "cc_fb"
chnset 0.9, "width"
chnset 17, "cc_width"
chnset 0.2, "room"
chnset 18, "cc_room"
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
dens:i = chnget:i("dens")
gdens@global:k init 2 * 60^dens
gsize:i = chnget:i("gsize")
ggsize@global:k init 10 * 50^gsize
ago:i = chnget:i("ago")
gago@global:k init ago * 4000
spray:i = chnget:i("spray")
gspray@global:k init spray
pit:i = chnget:i("pit")
gpit@global:k init -24 + pit * 48
jpit:i = chnget:i("jpit")
gjpit@global:k init int(jpit * 3 + 0.5)
rprob:i = chnget:i("rprob")
grprob@global:k init rprob
frz:i = chnget:i("frz")
gfrz@global:k init int(frz * 1 + 0.5)
ifb:i = chnget:i("fb")
gkfb@global:k init ifb * 0.95
width:i = chnget:i("width")
gwidth@global:k init width
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
gbuf@global:i = ftgen(12, 0, 262144, -7, 0, 262144, 0) // the memory: almost six seconds
gwin@global:i = ftgen(13, 0, 1024, 20, 2, 1)          // the shape of a grain
gagL@global:a init 0                                  // the grains come here
gagR@global:a init 0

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

// one grain from the memory
instr 10
  aline:a = line:a(p4, 1, p4 + sr * p5)
  aline = wrap:a(aline, 0, 262144)
  agr:a = table3:a(aline, 12)
  env:a = poscil:a(1, 1 / p3, 13)
  gagL = gagL + agr * env * sqrt(1 - p6)
  gagR = gagR + agr * env * sqrt(p6)
endin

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
  dens:k = Control("dens", 5)
  gdens = 2 * 60^dens
  gsize:k = Control("gsize", 6)
  ggsize = 10 * 50^gsize
  ago:k = Control("ago", 7)
  gago = ago * 4000
  spray:k = Control("spray", 8)
  gspray = spray
  pit:k = Control("pit", 9)
  gpit = -24 + pit * 48
  jpit:k = Control("jpit", 10)
  gjpit = int(jpit * 3 + 0.5)
  rprob:k = Control("rprob", 11)
  grprob = rprob
  frz:k = Control("frz", 12)
  gfrz = int(frz * 1 + 0.5)
  kfb:k = Control("fb", 13)
  gkfb = kfb * 0.95
  width:k = Control("width", 14)
  gwidth = width
  room:k = Control("room", 15)
  groom = room
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  fbk:a init 0
  ain:a = (aL + aR) * 0.5 + fbk
  kwr:k init 0
  aw:a = phasor:a(sr / 262144 * (1 - gfrz))           // when it is frozen, the head stands still
  if gfrz == 0 then
  tablew ain, aw, 12, 1
  endif
  kwr = downsamp(aw)
  tick:k = metro(gdens)
  len:k = ggsize / 1000
  ks1:k = random:k(-1, 1)
  kpan:k = random:k(0.5 - gwidth * 0.5, 0.5 + gwidth * 0.5)
  back:k = (gago + (ks1 + 1) * gspray * 1500) / 1000  // every grain has its own distance
  kd:k = random:k(0, 1)
  kj:k = random:k(-12, 12)
  kst:k = (gjpit == 1 ? 12 * int(kd * 3 - 1) : (gjpit == 2 ? 12 * int(kd * 2) + 7 * int(frac(kd * 2) * 2) : (gjpit == 3 ? kj : 0)))
  kr1:k = random:k(0, 1)
  rat:k = semitone(gpit + kst) * (kr1 < grprob ? -1 : 1)
  need:k = (rat > 1 ? rat : 1)                        // a fast grain needs a longer way back
  beg:k = kwr * 262144 - (back + len * need + 0.01) * sr
  beg = wrap:k(beg, 0, 262144)
  schedkwhen tick, 0, 0, 10, 0, len, beg, rat, kpan
  kg:k = 1 / sqrt(1 + gdens * len * 0.6)
  awL:a = gagL * kg * 1.4
  awR:a = gagR * kg * 1.4
  gagL = 0
  gagR = 0
  arL:a, arR:a reverbsc awL, awR, 0.88, 9000
  awL = awL + arL * groom
  awR = awR + arR * groom
  fbk = tanh((awL + awR) * 0.5 * gkfb)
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
