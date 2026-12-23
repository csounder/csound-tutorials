<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crusher-4-modern.csd: Clean up, or not
// Step 4 of 4: Build a bit crusher. Modern (Csound 7) style.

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
chnset 0.333, "bits"
chnset 23, "cc_bits"
chnset 0.705, "rate"
chnset 24, "cc_rate"
chnset 0, "jit"
chnset 25, "cc_jit"
chnset 0, "track"
chnset 26, "cc_track"
chnset 0.3, "smooth"
chnset 27, "cc_smooth"
chnset 0.2, "gate"
chnset 28, "cc_gate"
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
bits:i = chnget:i("bits")
gbits@global:k init 1 + bits * 15
rate:i = chnget:i("rate")
grate@global:k init 200 * 220.5^rate
jit:i = chnget:i("jit")
gjit@global:k init jit
track:i = chnget:i("track")
gtrack@global:k init track
smooth:i = chnget:i("smooth")
gsmooth@global:k init smooth
gate:i = chnget:i("gate")
ggate@global:k init gate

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

// holds every sample until the next tick of a slower clock
opcode Hold(ain:a, krate:k):a
  setksmps 1
  kph:k init 1
  val:k init 0
  jit:k init 1
  kph = kph + krate * jit / sr
  if kph >= 1 then
  kph = kph - 1
  val = downsamp(ain)
  new:k = random:k(-0.9, 0.9)
  jit = 1 + new * gjit  // an unsteady clock
  endif
  aout:a = upsamp(val)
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
  bits:k = Control("bits", 5)
  gbits = 1 + bits * 15
  rate:k = Control("rate", 6)
  grate = 200 * 220.5^rate
  jit:k = Control("jit", 7)
  gjit = jit
  track:k = Control("track", 8)
  gtrack = track
  smooth:k = Control("smooth", 9)
  gsmooth = smooth
  gate:k = Control("gate", 10)
  ggate = gate
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  loud:k = rms((aL + aR) * 0.5, 20)
  fol:k = portk(limit(loud * 6, 0.02, 1), 0.03)
  krt:k = grate * (1 - gtrack) + grate * 3 * fol * gtrack
  ahL:a = Hold(aL, krt)
  ahR:a = Hold(aR, krt)
  step:k = 2^(1 - gbits)
  awL:a = floor(ahL / step + 0.5) * step
  awR:a = floor(ahR / step + 0.5) * step
  kcf:k = limit:k(krt * (0.5 + 3 * (1 - gsmooth)^2), 100, 18000)
  awL = butterlp(awL, kcf)
  awR = butterlp(awR, kcf)
  open:k = portk((loud > ggate * 0.05 ? 1 : 0), 0.01)
  awL = awL * open
  awR = awR * open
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
