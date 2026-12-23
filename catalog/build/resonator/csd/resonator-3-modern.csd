<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// resonator-3-modern.csd: Only the attacks
// Step 3 of 3: Build a resonator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "src"
chnset 21, "cc_src"
chnset 0.6, "mix"
chnset 22, "cc_mix"
chnset 0.396, "root"
chnset 23, "cc_root"
chnset 0.6, "chord"
chnset 24, "cc_chord"
chnset 0.686, "ring"
chnset 25, "cc_ring"
chnset 0.35, "damp"
chnset 26, "cc_damp"
chnset 0, "move"
chnset 27, "cc_move"
chnset 0.353, "mrate"
chnset 28, "cc_mrate"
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
root:i = chnget:i("root")
groot@global:k init 24 + root * 48
chord:i = chnget:i("chord")
gchord@global:k init int(chord * 5 + 0.5)
ring:i = chnget:i("ring")
gring@global:k init 0.05 * 300^ring
damp:i = chnget:i("damp")
gdamp@global:k init damp
move:i = chnget:i("move")
gmove@global:k init move
mrate:i = chnget:i("mrate")
gmrate@global:k init 0.05 * 160^mrate

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
// six chords with six strings, in semitones above the root
gcho@global:i = ftgen(10, 0, 64, -2,
  0, 12, 24, 36, 12, 24, 0, 0, 0, 7, 12, 19, 24, 31, 0, 0,
  0, 7, 12, 16, 19, 24, 0, 0, 0, 7, 12, 15, 19, 24, 0, 0,
  0, 7, 12, 17, 19, 24, 0, 0, 0, 11.3, 18.7, 25.1, 30.6, 34.9)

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

// one string that answers
opcode Answer(ain:a, kfreq:k):a
  setksmps 1
  last:a init 0
  kf:k = limit:k(kfreq, 20, 8000)
  kg:k = 0.001^(1 / (kf * gring))
  buf:a delayr 0.06
  tap:a = deltap3(1 / kf)
  last = tap * (1 - gdamp * 0.8) + last * gdamp * 0.8
  delayw ain + last * kg
  xout tap
endop

// six strings tuned to a chord: each one calls the next
opcode Chord(ain:a, inum:i):(a,a)
  kst:k = table:k(gchord * 8 + inum, 10)
  kmv:k = poscil:k(gmove * 2.5, gmrate * (1 + inum * 0.13), -1, inum / 6)
  kst = portk(kst, 0.05)
  ast:a = Answer(ain, cpsmidinn(int(groot) + kst + kmv))
  ipan:i = 0.1 + 0.16 * inum
  aoL:a = ast * sqrt(1 - ipan)
  aoR:a = ast * sqrt(ipan)
  if inum < 5 then
  anL:a, anR:a Chord ain, inum + 1
  aoL = aoL + anL
  aoR = aoR + anR
  endif
  xout aoL, aoR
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
  root:k = Control("root", 5)
  groot = 24 + root * 48
  chord:k = Control("chord", 6)
  gchord = int(chord * 5 + 0.5)
  ring:k = Control("ring", 7)
  gring = 0.05 * 300^ring
  damp:k = Control("damp", 8)
  gdamp = damp
  move:k = Control("move", 9)
  gmove = move
  mrate:k = Control("mrate", 10)
  gmrate = 0.05 * 160^mrate
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  fast:a = follow2(ain, 0.001, 0.02)
  slow:a = follow2(ain, 0.03, 0.15)
  open:k = downsamp(fast - slow * 0.8)
  hit:a = ain * portk(limit(open * 15, 0, 1), 0.002)
  awL:a, awR:a Chord hit, 0
  awL = awL * 0.22
  awR = awR * 0.22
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
