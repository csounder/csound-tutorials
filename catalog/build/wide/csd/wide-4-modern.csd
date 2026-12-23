<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// wide-4-modern.csd: Middle and side, and the test
// Step 4 of 4: Build a stereo widener. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.5, "side"
chnset 23, "cc_side"
chnset 0.343, "haas"
chnset 24, "cc_haas"
chnset 0, "comb"
chnset 25, "cc_comb"
chnset 0.4, "pitch"
chnset 26, "cc_pitch"
chnset 0, "det"
chnset 27, "cc_det"
chnset 0.598, "bass"
chnset 28, "cc_bass"
chnset 0, "mono"
chnset 14, "cc_mono"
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
side:i = chnget:i("side")
gside@global:k init side * 3
haas:i = chnget:i("haas")
ghaas@global:k init haas * 35
icomb:i = chnget:i("comb")
gcomb@global:k init icomb
ipitch:i = chnget:i("pitch")
gpitch@global:k init ipitch * 20
det:i = chnget:i("det")
gdet@global:k init det
bass:i = chnget:i("bass")
gbass@global:k init 20 * 20^bass
mono:i = chnget:i("mono")
gmono@global:k init int(mono * 1 + 0.5)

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

// a small change of pitch, with two delay lines that take turns
opcode Shift(ain:a, kcent:k):a
  ratio:k = cent(kcent)
  frq:k = (1 - ratio) / 0.05  // the head moves 50 ms, then it jumps
  ph1:a = phasor:a(frq)
  ph2:a = frac(ph1 + 0.5)
  buf:a delayr 0.12
  a1:a = deltap3(0.002 + ph1 * 0.05)
  a2:a = deltap3(0.002 + ph2 * 0.05)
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
  side:k = Control("side", 5)
  gside = side * 3
  haas:k = Control("haas", 6)
  ghaas = haas * 35
  kcomb:k = Control("comb", 7)
  gcomb = kcomb
  kpitch:k = Control("pitch", 8)
  gpitch = kpitch * 20
  det:k = Control("det", 9)
  gdet = det
  bass:k = Control("bass", 10)
  gbass = 20 * 20^bass
  mono:k = Control("mono", 11)
  gmono = int(mono * 1 + 0.5)
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  haas:a = vdelay3(aR, ghaas, 60)
  ain:a = (aL + aR) * 0.5
  echo:a = delay(ain, 0.013)
  aup:a = Shift(ain, gpitch)
  down:a = Shift(ain, -gpitch)
  awL:a = aL + echo * gcomb * 0.8 + aup * gdet * 0.7
  awR:a = haas - echo * gcomb * 0.8 + down * gdet * 0.7
  mid:a = (awL + awR) * 0.5
  side:a = (awL - awR) * 0.5 * gside
  side = butterhp(side, gbass)
  side = side * (1 - gmono)
  awL = mid + side
  awR = mid - side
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
