<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// reverb-5-modern.csd: Before and around the room
// Step 5 of 5: Build a reverb. Modern (Csound 7) style.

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
chnset 0.533, "time"
chnset 23, "cc_time"
chnset 0.375, "size"
chnset 24, "cc_size"
chnset 0.4, "damp"
chnset 25, "cc_damp"
chnset 0.1, "pre"
chnset 26, "cc_pre"
chnset 0.3, "mod"
chnset 27, "cc_mod"
chnset 0.3, "low"
chnset 28, "cc_low"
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
gtime@global:k init 0.2 * 75^time
size:i = chnget:i("size")
gsize@global:k init 0.4 + size * 1.6
damp:i = chnget:i("damp")
gdamp@global:k init damp
pre:i = chnget:i("pre")
gpre@global:k init pre * 150
mod:i = chnget:i("mod")
gmod@global:k init mod
low:i = chnget:i("low")
glow@global:k init low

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

// one line: a delay, a loss, and a soft wall
opcode Line(ain:a, kdel:k, kg:k, kdamp:k):a
  setksmps 1
  last:a init 0
  buf:a delayr 0.2
  tap:a = deltap3(kdel)
  delayw ain
  last = tap * (1 - kdamp) + last * kdamp
  aout:a = last * kg
  xout aout
endop

// eight delay lines that all feed one another
opcode Room(ain:a):(a,a)
  setksmps 1
  row1:a init 0
  row2:a init 0
  row3:a init 0
  row4:a init 0
  row5:a init 0
  row6:a init 0
  row7:a init 0
  row8:a init 0
  asum:a = (row1 + row2 + row3 + row4 + row5 + row6 + row7 + row8) * 0.25 // the matrix: each line gets the sum, minus itself
  mod:k = poscil:k(gmod * 0.0004, 0.6)
  mo2:k = poscil:k(gmod * 0.0004, 0.47, -1, 0.5)
  kg:k = 0.001^(0.05 * gsize / gtime)
  kd:k = gdamp * 0.75
  row1 = Line(ain + asum - row1, 0.0353 * gsize + mod, kg, kd)
  row2 = Line(ain + asum - row2, 0.0367 * gsize, kg, kd)
  row3 = Line(ain + asum - row3, 0.0401 * gsize + mo2, kg, kd)
  row4 = Line(ain + asum - row4, 0.0433 * gsize, kg, kd)
  row5 = Line(ain + asum - row5, 0.0479 * gsize - mod, kg, kd)
  row6 = Line(ain + asum - row6, 0.0547 * gsize, kg, kd)
  row7 = Line(ain + asum - row7, 0.0601 * gsize - mo2, kg, kd)
  row8 = Line(ain + asum - row8, 0.0673 * gsize, kg, kd)
  aoL:a = row1 + row3 - row5 + row7
  aoR:a = row2 - row4 + row6 + row8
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
  time:k = Control("time", 5)
  gtime = 0.2 * 75^time
  size:k = Control("size", 6)
  gsize = 0.4 + size * 1.6
  damp:k = Control("damp", 7)
  gdamp = damp
  pre:k = Control("pre", 8)
  gpre = pre * 150
  mod:k = Control("mod", 9)
  gmod = mod
  low:k = Control("low", 10)
  glow = low
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.18
  ain = vdelay3(ain, gpre, 200)
  ain = atone(ain, 20 + glow * 500)
  awL:a, awR:a Room ain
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
