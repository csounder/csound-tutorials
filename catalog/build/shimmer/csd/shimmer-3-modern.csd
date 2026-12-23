<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// shimmer-3-modern.csd: Two intervals, a bloom and ice
// Step 3 of 3: Build a shimmer reverb. Modern (Csound 7) style.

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
chnset 0.8, "time"
chnset 23, "cc_time"
chnset 0.679, "dark"
chnset 24, "cc_dark"
chnset 0.6, "shim"
chnset 25, "cc_shim"
chnset 0.75, "int1"
chnset 26, "cc_int1"
chnset 0.5, "int2"
chnset 27, "cc_int2"
chnset 0, "bal"
chnset 28, "cc_bal"
chnset 0.4, "bloom"
chnset 14, "cc_bloom"
chnset 0, "frz"
chnset 15, "cc_frz"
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
gtime@global:k init time
dark:i = chnget:i("dark")
gdark@global:k init 1000 * 14^dark
shim:i = chnget:i("shim")
gshim@global:k init shim
int1:i = chnget:i("int1")
gint1@global:k init int(int1 * 4 + 0.5)
int2:i = chnget:i("int2")
gint2@global:k init int(int2 * 4 + 0.5)
bal:i = chnget:i("bal")
gbal@global:k init bal
bloom:i = chnget:i("bloom")
gbloom@global:k init bloom
frz:i = chnget:i("frz")
gfrz@global:k init int(frz * 1 + 0.5)

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gshi@global:i = ftgen(20, 0, 8, -2, -12, 5, 7, 12, 19)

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
  gtime = time
  dark:k = Control("dark", 6)
  gdark = 1000 * 14^dark
  shim:k = Control("shim", 7)
  gshim = shim
  int1:k = Control("int1", 8)
  gint1 = int(int1 * 4 + 0.5)
  int2:k = Control("int2", 9)
  gint2 = int(int2 * 4 + 0.5)
  bal:k = Control("bal", 10)
  gbal = bal
  bloom:k = Control("bloom", 11)
  gbloom = bloom
  frz:k = Control("frz", 12)
  gfrz = int(frz * 1 + 0.5)
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  afL:a init 0
  afR:a init 0
  open:k = portk(1 - gfrz, 0.05)
  loud:k = rms(aL + aR, 10)
  wake:k = portk((loud > 0.01 ? 1 : 0), 0.1 + gbloom * 2.5)
  ksh:k = gshim * (1 - gbloom + gbloom * wake)
  awL:a, awR:a reverbsc aL * open + afL * open, aR * open + afR * open, (gfrz == 1 ? 1 : 0.7 + gtime * 0.26), (gfrz == 1 ? 15000 : gdark)
  ks1:k = table:k(gint1, 20)
  ks2:k = table:k(gint2, 20)
  up1:a = Heads((awL + awR) * 0.5, semitone(ks1), 0.09)
  up2:a = Heads((awL + awR) * 0.5, semitone(ks2), 0.077)
  aup:a = up1 * (1 - gbal) + up2 * gbal
  aup = butterhp(aup, 200)
  afL = tanh(aup * ksh * 0.55)
  afR = delay(afL, 0.017)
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
