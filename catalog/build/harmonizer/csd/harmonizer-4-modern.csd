<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// harmonizer-4-modern.csd: A choir of people
// Step 4 of 4: Build a harmonizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "src"
chnset 21, "cc_src"
chnset 0.6, "mix"
chnset 22, "cc_mix"
chnset 0.667, "v1"
chnset 23, "cc_v1"
chnset 0.792, "v2"
chnset 24, "cc_v2"
chnset 0.333, "v3"
chnset 25, "cc_v3"
chnset 0.5, "l3"
chnset 26, "cc_l3"
chnset 0, "mode"
chnset 27, "cc_mode"
chnset 0, "key"
chnset 28, "cc_key"
chnset 0.4, "hum"
chnset 14, "cc_hum"
chnset 0.8, "wide"
chnset 15, "cc_wide"
chnset 0.2, "room"
chnset 16, "cc_room"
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
iv1:i = chnget:i("v1")
gkv1@global:k init -12 + iv1 * 24
iv2:i = chnget:i("v2")
gkv2@global:k init -12 + iv2 * 24
iv3:i = chnget:i("v3")
gkv3@global:k init -24 + iv3 * 36
il3:i = chnget:i("l3")
gkl3@global:k init il3
imode:i = chnget:i("mode")
gmode@global:k init int(imode * 2 + 0.5)
key:i = chnget:i("key")
gkey@global:k init int(key * 11 + 0.5)
hum:i = chnget:i("hum")
ghum@global:k init hum
wide:i = chnget:i("wide")
gwide@global:k init wide
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
gscl@global:i = ftgen(20, 0, 32, -2,
  1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0,
  1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0) // major and minor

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

// how high is it? a pitch that you can trust
opcode Pitch(ain:a):(k,k)
  low:a = butterlp(ain, 1200)
  raw:k, kdb:k ptrack low, 512
  loud:k = rms(ain, 20)
  good:k init 180
  if raw > 60 && raw < 1000 && loud > 0.008 then
  good = raw                    // only when it is loud enough and makes sense
  endif
  pit:k = mediank(good, 9, 17)  // the middle of the last values: errors disappear
  xout pit, loud
endop

// how far is it to the voice above, inside the key?
opcode Above(knote:k, kfix:k, kstart:k):k
  dist:k = kfix
  if gmode > 0 then
  base:k = (int(knote + 0.5) - gkey + 1200) % 12
  want:k = int(abs(kfix) + 0.5)
  best:k = 99
  ki:k = -1
  while ki <= 1 do  // look a semitone below and above
  kpc:k = (base + want + ki + 24) % 12
  kin:k = table:k(kpc + (gmode - 1) * 16, 20)
  if kin > 0 && abs(ki) < best then
  best = abs(ki)
  dist = want + ki
  endif
  ki = ki + 1
  od
  endif
  xout dist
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
  kv1:k = Control("v1", 5)
  gkv1 = -12 + kv1 * 24
  kv2:k = Control("v2", 6)
  gkv2 = -12 + kv2 * 24
  kv3:k = Control("v3", 7)
  gkv3 = -24 + kv3 * 36
  kl3:k = Control("l3", 8)
  gkl3 = kl3
  kmode:k = Control("mode", 9)
  gmode = int(kmode * 2 + 0.5)
  key:k = Control("key", 10)
  gkey = int(key * 11 + 0.5)
  hum:k = Control("hum", 11)
  ghum = hum
  wide:k = Control("wide", 12)
  gwide = wide
  room:k = Control("room", 13)
  groom = room
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  pit:k, loud:k Pitch ain
  note:k = 69 + 12 * log2(limit(pit, 20, 9999) / 440)
  kd1:k = Above(note, gkv1, 0)
  kd2:k = Above(note, gkv2, 0)
  kd1 = portk(kd1, 0.02)
  kd2 = portk(kd2, 0.02)
  kh1:k = jspline:k(ghum * 0.35, 0.5, 4)
  kh2:k = jspline:k(ghum * 0.35, 0.5, 4)
  kh3:k = jspline:k(ghum * 0.35, 0.5, 4)
  a1:a = Heads(ain, semitone(kd1 + kh1), 0.06)
  a2:a = Heads(ain, semitone(kd2 + kh2), 0.053)
  a3:a = Heads(ain, semitone(gkv3 + kh3), 0.08)
  a1 = vdelay3(a1, a(5 + ghum * 18 + kh1 * 6), 60)
  a2 = vdelay3(a2, a(5 + ghum * 27 + kh2 * 6), 60)
  awL:a = (a1 + a2 * (1 - gwide) + a3 * gkl3) * 0.7
  awR:a = (a2 + a1 * (1 - gwide) + a3 * gkl3) * 0.7
  arL:a, arR:a reverbsc awL, awR, 0.85, 7000
  awL = awL + arL * groom
  awR = awR + arR * groom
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
