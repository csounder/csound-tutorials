<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// delays-5-modern.csd: Make room
// Step 5 of 5: Build a delay. Modern (Csound 7) style.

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
chnset 0.243, "time"
chnset 23, "cc_time"
chnset 0.429, "fb"
chnset 24, "cc_fb"
chnset 1, "pong"
chnset 25, "cc_pong"
chnset 0.45, "tone"
chnset 26, "cc_tone"
chnset 0.3, "low"
chnset 27, "cc_low"
chnset 0.2, "wow"
chnset 28, "cc_wow"
chnset 0.3, "sat"
chnset 14, "cc_sat"
chnset 0, "duck"
chnset 15, "cc_duck"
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
time:i = chnget:i("time")
gtime@global:k init 20 + time * 1480
ifb:i = chnget:i("fb")
gkfb@global:k init ifb * 1.05
pong:i = chnget:i("pong")
gpong@global:k init pong
itone:i = chnget:i("tone")
gtone@global:k init itone
low:i = chnget:i("low")
glow@global:k init low
wow:i = chnget:i("wow")
gwow@global:k init wow
sat:i = chnget:i("sat")
gsat@global:k init sat
duck:i = chnget:i("duck")
gduck@global:k init duck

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

// what a tape does to the sound on every round
opcode Tape(ain:a):a
  drv:k = 1 + gsat * 4
  aout:a = tanh(ain * drv) / (1 + gsat * 2)
  aout = tone(aout, 14000 * (0.06^gtone))
  aout = atone(aout, 20 + glow * 600)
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
  time:k = Control("time", 5)
  gtime = 20 + time * 1480
  kfb:k = Control("fb", 6)
  gkfb = kfb * 1.05
  pong:k = Control("pong", 7)
  gpong = pong
  ktone:k = Control("tone", 8)
  gtone = ktone
  low:k = Control("low", 9)
  glow = low
  wow:k = Control("wow", 10)
  gwow = wow
  sat:k = Control("sat", 11)
  gsat = sat
  duck:k = Control("duck", 12)
  gduck = duck
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  wob:k = poscil:k(gwow * 1.5, 0.7)
  flu:k = randi:k(gwow * 0.4, 6, 2)
  ams:a = interp(portk(gtime, 0.1) + wob + flu)  // a motor is never perfect
  ain:a = (aL + aR) * 0.5
  awR:a init 0
  buf:a delayr 2
  arL:a = deltap3(ams / 1000)
  awL:a = Tape(arL)
  delayw ain + (awR * gpong + awL * (1 - gpong)) * gkfb
  buf delayr 2
  arR:a = deltap3(ams / 1000)
  awR = Tape(arR)
  delayw ain * (1 - gpong) + (awL * gpong + awR * (1 - gpong)) * gkfb
  loud:k = rms(ain, 10)
  duck:k = portk(1 - limit(loud * 12, 0, 1) * gduck, 0.08)
  awL = awL * duck
  awR = awR * duck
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
