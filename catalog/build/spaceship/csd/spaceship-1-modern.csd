<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// spaceship-1-modern.csd: On the bridge
// Step 1 of 3: Build a spaceship and a warp drive. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.5, "power"
chnset 23, "cc_power"
chnset 0.4, "sing"
chnset 24, "cc_sing"
chnset 0.586, "throb"
chnset 25, "cc_throb"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
power:i = chnget:i("power")
gpower@global:k init power
sing:i = chnget:i("sing")
gsing@global:k init sing
throb:i = chnget:i("throb")
gthrob@global:k init 0.2 * 60^throb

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

// the hum of a ship
opcode Ship(krel:k, kpow:k):a
  kf:k = (42 + 30 * kpow) * krel / gsize^0.7
  kj:k = jspline:k(0.004, 0.2, 1)
  a1:a = vco2(0.4, kf * (1 + kj))
  a2:a = vco2(0.4, kf * 1.503 * (1 - kj))
  a3:a = vco2(0.3, kf * 2.007)
  kth:k = poscil:k(0.3, gthrob)
  asum:a = (a1 + a2 + a3) * (1 + kth)
  low:a = moogladder(asum, 160 + 900 * kpow + 120 * kth, 0.35)
  as1:a = poscil:a(0.12, kf * 24.2 * (1 + kj * 2))
  as2:a = poscil:a(0.1, kf * 32.7 * (1 - kj))
  as3:a = poscil:a(0.07, kf * 41.1)
  kto:k = jspline:k(0.5, 0.3, 1.5)
  noi:a = pinker()
  air:a = butterbp(noi, 700, 700)  // the ventilation
  aout:a = low * 1.5 + (as1 + as2 * (0.5 + kto) + as3) * gsing + air * 0.22
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  shp:a = Ship(kcps / 261.626, gpower)
  env:k = madsr:k(0.4, 0.1, 1, 0.6)
  gaL = gaL + shp * env * amp
  gaR = gaR + shp * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  power:k = Control("power", 5)
  gpower = power
  sing:k = Control("sing", 6)
  gsing = sing
  throb:k = Control("throb", 7)
  gthrob = 0.2 * 60^throb
endin

instr 95                              // the output for all notes together
  outs tanh(gaL * gvolume * gvolume * 2), tanh(gaR * gvolume * gvolume * 2) // tanh keeps a full chord from clipping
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
