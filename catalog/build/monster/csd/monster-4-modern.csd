<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// monster-4-modern.csd: Many of them, in a cave
// Step 4 of 4: Build a monster voice. Modern (Csound 7) style.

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
chnset 0, "who"
chnset 23, "cc_who"
chnset 0.5, "size"
chnset 24, "cc_size"
chnset 0.4, "growl"
chnset 25, "cc_growl"
chnset 0.468, "grate"
chnset 26, "cc_grate"
chnset 0.3, "rough"
chnset 27, "cc_rough"
chnset 0, "legion"
chnset 28, "cc_legion"
chnset 0.25, "cave"
chnset 14, "cc_cave"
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
who:i = chnget:i("who")
gkwho@global:k init int(who * 4 + 0.5)
size:i = chnget:i("size")
gsize@global:k init -1 + size * 2
growl:i = chnget:i("growl")
ggrowl@global:k init growl
grate:i = chnget:i("grate")
ggrate@global:k init 10 * 12^grate
rough:i = chnget:i("rough")
grough@global:k init rough
legion:i = chnget:i("legion")
glegion@global:k init legion
cave:i = chnget:i("cave")
gcave@global:k init cave

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
giwho@global:i = ftgen(20, 0, 8, -2, -8, 9, 0, 4, -5) // semitones for each creature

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

// a throat that does not close well
opcode Throat(ain:a):a
  jit:k = jspline:k(ggrate * 0.3, 4, 15)
  pulse:a = vco2(0.5, ggrate + jit, 4, 0.3)  // the false vocal cords open and close
  pulse = 0.5 + pulse
  agr:a = ain * (1 - ggrowl) + ain * pulse * ggrowl * 1.7
  kdr:k = 1 + grough * 25
  aout:a = tanh(agr * kdr) / sqrt(kdr)
  aout = agr * (1 - grough) + aout * grough
  xout aout
endop

// what makes each creature special
opcode Creature(ain:a):a
  if gkwho == 2 then      // robot: one pitch for everything, and a metal tube
  loud:k = rms(ain, 30)
  saw:a = vco2(1, 110)
  fvox:f = pvsanal(ain, 1024, 256, 1024, 1)
  fsaw:f = pvsanal(saw, 1024, 256, 1024, 1)
  frob:f = pvsfilter(fsaw, fvox, 1, 30)
  aout:a = pvsynth(frob)
  aout = comb(aout * 0.6, 0.12, 0.0045)
  elseif gkwho == 3 then  // alien: every partial moves by the same amount
  fvox = pvsanal(ain, 1024, 256, 1024, 1)
  wob:k = poscil:k(60, 5)
  falien:f = pvshift(fvox, 180 + wob, 0)
  aout = pvsynth(falien)
  elseif gkwho == 4 then  // demon: a second voice, much lower
  deep:a = Heads(ain, 0.6, 0.09)
  aout = ain * 0.6 + deep
  else
  aout = ain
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
  who:k = Control("who", 5)
  gkwho = int(who * 4 + 0.5)
  size:k = Control("size", 6)
  gsize = -1 + size * 2
  growl:k = Control("growl", 7)
  ggrowl = growl
  grate:k = Control("grate", 8)
  ggrate = 10 * 12^grate
  rough:k = Control("rough", 9)
  grough = rough
  legion:k = Control("legion", 10)
  glegion = legion
  cave:k = Control("cave", 11)
  gcave = cave
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  kst:k = table:k(gkwho, 20)
  body:a = Heads(ain, semitone(kst + gsize * 5), 0.07)
  spec:a = Creature(body)
  mon:a = Throat(spec)
  low:a = Heads(mon, 0.84, 0.08)
  high:a = Heads(mon, 1.12, 0.06)
  low = delay(low, 0.031)
  high = delay(high, 0.047)
  awL:a = mon + low * glegion
  awR:a = mon + high * glegion
  arL:a, arR:a reverbsc awL, awR, 0.92, 3000
  awL = awL + arL * gcave
  awR = awR + arR * gcave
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
