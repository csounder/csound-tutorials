<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// space3d-3-modern.csd: The room
// Step 3 of 3: Build 3D sound with Doppler. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.25, "path"
chnset 23, "cc_path"
chnset 0.667, "angle"
chnset 24, "cc_angle"
chnset 0.46, "speed"
chnset 25, "cc_speed"
chnset 0.383, "near"
chnset 26, "cc_near"
chnset 0.469, "far"
chnset 27, "cc_far"
chnset 0.5, "dop"
chnset 28, "cc_dop"
chnset 0.5, "air"
chnset 14, "cc_air"
chnset 0.15, "room"
chnset 15, "cc_room"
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
path:i = chnget:i("path")
gpath@global:k init int(path * 4 + 0.5)
angle:i = chnget:i("angle")
gangle@global:k init -180 + angle * 360
speed:i = chnget:i("speed")
gspeed@global:k init 0.02 * 150^speed
near:i = chnget:i("near")
gnear@global:k init 0.3 * 66.6667^near
far:i = chnget:i("far")
gfar@global:k init 1 * 200^far
dop:i = chnget:i("dop")
gdop@global:k init dop * 2
air:i = chnget:i("air")
gair@global:k init air
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4) // the numbers of the recordings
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

// two ears. the angle is in degrees: 0 in front, 90 right, 180 behind
opcode Ears(ain:a, kang:k):(a,a)
  rad:k = kang * 0.0174533
  ks:k = sin(rad)
  back:k = 0.5 - 0.5 * cos(rad)                           // 1 when it is behind you
  ktL:k = 0.4 + 0.33 * ks                                 // up to .66 milliseconds later on the far side
  ktR:k = 0.4 - 0.33 * ks
  aeL:a = vdelay3(ain, a(ktL), 5)
  aeR:a = vdelay3(ain, a(ktR), 5)
  kcL:k = 18000 * (0.14^limit(ks, 0, 1)) * (1 - back * 0.45) // the head throws a shadow
  kcR:k = 18000 * (0.14^limit(-ks, 0, 1)) * (1 - back * 0.45)
  aeL = butterlp(aeL, kcL)
  aeR = butterlp(aeR, kcR)
  aeL = aeL * (1 - 0.35 * limit(ks, 0, 1))
  aeR = aeR * (1 - 0.35 * limit(-ks, 0, 1))
  xout aeL, aeR
endop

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
  path:k = Control("path", 5)
  gpath = int(path * 4 + 0.5)
  angle:k = Control("angle", 6)
  gangle = -180 + angle * 360
  speed:k = Control("speed", 7)
  gspeed = 0.02 * 150^speed
  near:k = Control("near", 8)
  gnear = 0.3 * 66.6667^near
  far:k = Control("far", 9)
  gfar = 1 * 200^far
  dop:k = Control("dop", 10)
  gdop = dop * 2
  air:k = Control("air", 11)
  gair = air
  room:k = Control("room", 12)
  groom = room
endin

instr 95                                      // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  kph:k = phasor:k(gspeed)
  if gpath == 0 then
  kx:k = sin(gangle * 0.0174533) * gnear
  ky:k = cos(gangle * 0.0174533) * gnear
  elseif gpath == 1 then
  kx = sin(kph * 6.28318) * gnear * 2
  ky = cos(kph * 6.28318) * gnear * 2
  elseif gpath == 2 then                      // from the left to the right, past your nose
  kx = (kph * 2 - 1) * gfar
  ky = gnear
  elseif gpath == 3 then                      // a bee that likes you
  kx = jspline:k(gfar * 0.3, gspeed, gspeed * 5)
  ky = jspline:k(gfar * 0.3, gspeed, gspeed * 5)
  else
  kx = sin(kph * 6.28318) * gfar * 0.5
  ky = gnear
  endif
  dis:k = sqrt(kx * kx + ky * ky) + 0.2
  ang:k = taninv2(kx, ky) * 57.2958
  kdl:k = portk(dis * 2.94 * gdop, 0.02, 20)  // 2.94 milliseconds for every meter
  dop:a = vdelay3(ain, a(kdl), 1500)
  kcf:k = 18000 / (1 + dis * gair * 0.06)
  dop = butterlp(dop, kcf)
  dop = dop * limit(1.5 / dis, 0, 1.6)
  awL:a, awR:a Ears dop, ang
  arL:a, arR:a reverbsc ain * 0.35, ain * 0.35, 0.82, 6500
  awL = awL + arL * groom
  awR = awR + arR * groom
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
