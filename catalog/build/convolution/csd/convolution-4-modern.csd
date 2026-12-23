<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// convolution-4-modern.csd: Shape the room
// Step 4 of 4: Build a convolution reverb. Modern (Csound 7) style.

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
chnset 0, "ir"
chnset 23, "cc_ir"
chnset 0, "pre"
chnset 24, "cc_pre"
chnset 0.2, "low"
chnset 25, "cc_low"
chnset 0.2, "high"
chnset 26, "cc_high"
chnset 1, "width"
chnset 27, "cc_width"
chnset 0, "gate"
chnset 28, "cc_gate"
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
iir:i = chnget:i("ir")
gkir@global:k init int(iir * 4 + 0.5)
pre:i = chnget:i("pre")
gpre@global:k init pre * 200
low:i = chnget:i("low")
glow@global:k init low
high:i = chnget:i("high")
ghigh@global:k init high
width:i = chnget:i("width")
gwidth@global:k init width
gate:i = chnget:i("gate")
ggate@global:k init gate

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
gclk@global:i = ftgen(6, 0, 32768, 2, 0)              // empty, and three clicks
tablew 1, 0, 6
tablew 0.7, 11025, 6
tablew 0.5, 24000, 6
// two rooms made of noise that dies away, and a backward one
groL@global:i = ftgen(10, 0, 65536, -7, 0, 65536, 0)
groR@global:i = ftgen(11, 0, 65536, -7, 0, 65536, 0)
gplL@global:i = ftgen(12, 0, 65536, -7, 0, 65536, 0)
gplR@global:i = ftgen(13, 0, 65536, -7, 0, 65536, 0)
gbaL@global:i = ftgen(18, 0, 65536, -7, 0, 65536, 0)
gbaR@global:i = ftgen(19, 0, 65536, -7, 0, 65536, 0)
ndx:i = 0
soft:i = 0
sof2:i = 0
while ndx < 65536 do
in1:i = random:i(-1, 1)
in2:i = random:i(-1, 1)
ig:i = 0.3 - 0.27 * exp(-ndx / 9000)                  // the walls eat the highs first
soft = soft + (in1 - soft) * (0.33 - ig) * 2
sof2 = sof2 + (in2 - sof2) * (0.33 - ig) * 2
die:i = exp(-ndx / 11000) * 0.045
tablew soft * die, ndx, 10
tablew sof2 * die, ndx, 11
tablew in1 * exp(-ndx / 6000) * 0.022, ndx, 12
tablew in2 * exp(-ndx / 6000) * 0.022, ndx, 13
tablew soft * die, 65535 - ndx, 18
tablew sof2 * die, 65535 - ndx, 19
ndx += 1
od
gsan@global:i = ftgen(14, 0, 65536, 1, "santur1.aiff", 0, 0, 0)
gflu@global:i = ftgen(15, 0, 65536, 1, "stoneflute.aif", 0, 0, 0)
ndx = 0
while ndx < 65536 do                                  // make the recordings softer and let them end
val:i = tab_i(ndx, 14)
tablew val * 0.03 * (1 - ndx / 65536), ndx, 14
val = tab_i(ndx, 15)
tablew val * 0.012 * (1 - ndx / 65536), ndx, 15
ndx += 1
od
gleft@global:i = ftgen(20, 0, 8, -2, 10, 12, 14, 15, 18) // the rooms on the left
grigh@global:i = ftgen(21, 0, 8, -2, 11, 13, 14, 15, 19) // and on the right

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

// the chosen room, left and right
opcode Rooms(ain:a):(a,a)
  if changed2(gkir) == 1 then
  reinit Again
  endif
Again:
  left:i = table:i(i(gkir), 20)
  rig:i = table:i(i(gkir), 21)
  aoL:a = ftconv:a(ain, left, 1024, 0, 65536)
  aoR:a = ftconv:a(ain, rig, 1024, 0, 65536)
  rireturn
  xout aoL, aoR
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
  kir:k = Control("ir", 5)
  gkir = int(kir * 4 + 0.5)
  pre:k = Control("pre", 6)
  gpre = pre * 200
  low:k = Control("low", 7)
  glow = low
  high:k = Control("high", 8)
  ghigh = high
  width:k = Control("width", 9)
  gwidth = width
  gate:k = Control("gate", 10)
  ggate = gate
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  ins:a = vdelay3(ain, gpre, 300)
  ins = atone(ins, 20 + glow * 500)
  ins = tone(ins, 16000 * (0.08^ghigh))
  awL:a, awR:a Rooms ins
  mid:a = (awL + awR) * 0.5
  side:a = (awL - awR) * 0.5 * gwidth
  loud:k = rms(ain, 20)
  gate:k = portk((loud > 0.03 ? 1 : 1 - ggate), 0.02)
  awL = (mid + side) * gate
  awR = (mid - side) * gate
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
