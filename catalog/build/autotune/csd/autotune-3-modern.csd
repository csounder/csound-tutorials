<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// autotune-3-modern.csd: Voice and space
// Step 3 of 3: Build an auto-tune. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.5, "scale"
chnset 23, "cc_scale"
chnset 0, "key"
chnset 24, "cc_key"
chnset 0, "speed"
chnset 25, "cc_speed"
chnset 1, "amt"
chnset 26, "cc_amt"
chnset 0.333, "range"
chnset 27, "cc_range"
chnset 0.5, "trans"
chnset 28, "cc_trans"
chnset 1, "mouth"
chnset 14, "cc_mouth"
chnset 0, "dbl"
chnset 15, "cc_dbl"
chnset 0.15, "room"
chnset 16, "cc_room"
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
iscale:i = chnget:i("scale")
gscale@global:k init int(iscale * 4 + 0.5)
key:i = chnget:i("key")
gkey@global:k init int(key * 11 + 0.5)
speed:i = chnget:i("speed")
gspeed@global:k init 1 * 400^speed
amt:i = chnget:i("amt")
gamt@global:k init amt
range:i = chnget:i("range")
grange@global:k init range * 3
trans:i = chnget:i("trans")
gtrans@global:k init -12 + trans * 24
mouth:i = chnget:i("mouth")
gmouth@global:k init int(mouth * 1 + 0.5)
dbl:i = chnget:i("dbl")
gdbl@global:k init dbl
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gscl@global:i = ftgen(20, 0, 64, -2,
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0,
  1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0,
  1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0,
  1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0) // semitones, major, minor, pentatonic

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

// moves a pitch to the nearest note of a scale
opcode Snap(kfrq:k, kgrid:k, kkey:k):k
  note:k = 69 + 12 * log2(limit(kfrq, 20, 9999) / 440)
  best:k = note
  if kgrid == 4 then                                      // only one note, in the nearest octave
  best = kkey + 12 * int((note - kkey) / 12 + 0.5)
  else
  dist:k = 99
  ki:k = -3
  while ki <= 3 do
  try:k = int(note + 0.5) + ki
  kin:k = table:k(((try - kkey + 1200) % 12) + (kgrid) * 16, 20) // is this note in the scale?
  if kin > 0 && abs(try - note) < dist then
  dist = abs(try - note)
  best = try
  endif
  ki = ki + 1
  od
  endif
  xout best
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
  kscale:k = Control("scale", 5)
  gscale = int(kscale * 4 + 0.5)
  key:k = Control("key", 6)
  gkey = int(key * 11 + 0.5)
  speed:k = Control("speed", 7)
  gspeed = 1 * 400^speed
  amt:k = Control("amt", 8)
  gamt = amt
  range:k = Control("range", 9)
  grange = range * 3
  trans:k = Control("trans", 10)
  gtrans = -12 + trans * 24
  mouth:k = Control("mouth", 11)
  gmouth = int(mouth * 1 + 0.5)
  dbl:k = Control("dbl", 12)
  gdbl = dbl
  room:k = Control("room", 13)
  groom = room
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  pit:k, loud:k Pitch ain
  now:k = 69 + 12 * log2(limit(pit, 20, 9999) / 440)
  wish:k = 60 + (now - 60) * grange              // exaggerate the melody, or make it flat
  goal:k = Snap(cpsmidinn(wish), gscale, gkey)
  err:k = goal - now                             // so much is it wrong
  err = portk(err * gamt, gspeed / 1000)
  all:k = semitone(err + gtrans)
  fana:f = pvsanal(ain, 1024, 128, 1024, 1)
  fstay:f = pvscale(fana, all, 1)
  fmove:f = pvscale(fana, all)
  stay:a = pvsynth(fstay)
  move:a = pvsynth(fmove)
  vox:a = (gmouth == 1 ? stay : move)
  cop:a = vdelay3(vox, a(18 + 3 * poscil:k(1, 0.4)), 60)
  awL:a = vox + cop * gdbl * 0.7
  awR:a = vox - cop * gdbl * 0.7
  arL:a, arR:a reverbsc vox, vox, 0.86, 8000
  awL = awL + arL * groom
  awR = awR + arR * groom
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
