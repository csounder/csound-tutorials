<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// tracker-4-modern.csd: Side by side
// Step 4 of 4: Build a pitch tracker. Modern (Csound 7) style.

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
chnset 0.333, "inst"
chnset 23, "cc_inst"
chnset 0.5, "oct"
chnset 24, "cc_oct"
chnset 0.525, "gli"
chnset 25, "cc_gli"
chnset 0, "grid"
chnset 26, "cc_grid"
chnset 0.458, "sens"
chnset 27, "cc_sens"
chnset 0.5, "bri"
chnset 28, "cc_bri"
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
inst:i = chnget:i("inst")
ginst@global:k init int(inst * 3 + 0.5)
oct:i = chnget:i("oct")
goct@global:k init int(oct * 4 + 0.5)
gli:i = chnget:i("gli")
ggli@global:k init 1 * 300^gli
grid:i = chnget:i("grid")
ggrid@global:k init int(grid * 3 + 0.5)
sens:i = chnget:i("sens")
gsens@global:k init 0.002 * 50^sens
bri:i = chnget:i("bri")
gbri@global:k init bri

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
gscl@global:i = ftgen(20, 0, 64, -2,
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0,
  1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0,
  1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0) // semitones, minor, pentatonic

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
  if kgrid > 0 then
  dist:k = 99
  ki:k = -3
  while ki <= 3 do
  try:k = int(note + 0.5) + ki
  kin:k = table:k(((try - kkey + 1200) % 12) + (kgrid - 1) * 16, 20) // is this note in the scale?
  if kin > 0 && abs(try - note) < dist then
  dist = abs(try - note)
  best = try
  endif
  ki = ki + 1
  od
  endif
  xout best
endop

// four synthesizers that follow
opcode Follow(kfrq:k, klev:k, ktrig:k):a
  if ginst == 0 then
  aout:a = poscil:a(klev, kfrq)
  elseif ginst == 1 then
  osc:a = vco2(klev, kfrq)
  aout = moogladder(osc, 300 + gbri * 6000 * limit(klev * 3, 0, 1), 0.3)
  elseif ginst == 2 then  // a string that your voice keeps plucking
  anoise:a = rand:a(klev, 2)
  aout = streson(anoise * 0.12, kfrq, 0.9 + gbri * 0.09)
  else
  car:a = poscil:a(klev, kfrq)
  mod:a = poscil:a(kfrq * 3.5 * (gbri * 3 + 0.2) * klev, kfrq * 3.5)
  aout = poscil:a(klev, kfrq + mod)
  endif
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
  inst:k = Control("inst", 5)
  ginst = int(inst * 3 + 0.5)
  oct:k = Control("oct", 6)
  goct = int(oct * 4 + 0.5)
  gli:k = Control("gli", 7)
  ggli = 1 * 300^gli
  grid:k = Control("grid", 8)
  ggrid = int(grid * 3 + 0.5)
  sens:k = Control("sens", 9)
  gsens = 0.002 * 50^sens
  bri:k = Control("bri", 10)
  gbri = bri
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  pit:k, loud:k Pitch ain
  note:k = Snap(pit, ggrid, 0)
  frq:k = cpsmidinn(note + 12 * (goct - 2))
  frq = portk(frq, ggli / 1000, 200)
  open:k = portk((loud > gsens ? 1 : 0), 0.02)
  awL:a = Follow(frq * 1.004, loud * 2.5 * open, 0)
  awR:a = Follow(frq * 0.996, loud * 2.5 * open, 0)
  adL:a = delay(awL, 0.24)
  adR:a = delay(awR, 0.36)
  awL = awL + adR * 0.35
  awR = awR + adL * 0.35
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
