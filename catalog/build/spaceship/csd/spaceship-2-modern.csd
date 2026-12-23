<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// spaceship-2-modern.csd: It flies past
// Step 2 of 3: Build a spaceship and a warp drive. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.5, "power"
chnset 23, "cc_power"
chnset 0.4, "sing"
chnset 24, "cc_sing"
chnset 0.586, "throb"
chnset 25, "cc_throb"
chnset 0.3, "beeps"
chnset 26, "cc_beeps"
chnset 0.472, "time"
chnset 27, "cc_time"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 2 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
power:i = chnget:i("power")
gpower@global:k init power
sing:i = chnget:i("sing")
gsing@global:k init sing
throb:i = chnget:i("throb")
gthrob@global:k init 0.2 * 60^throb
beeps:i = chnget:i("beeps")
gbeeps@global:k init beeps
time:i = chnget:i("time")
gtime@global:k init 1.5 * 8^time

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

// something passes by. the phase goes from 0 to 1, and at .5 it is in front of you
opcode Pass(ain:a, kph:k, kfast:k):(a,a)
  kx:k = (kph * 2 - 1) * kfast
  dis:k = sqrt(kx * kx + 1)
  del:a = interp(dis * 18 + 1)
  aout:a = vdelay3(ain, del, 900)  // the way of the sound gets shorter, then longer
  aout = butterlp(aout, 16000 / (1 + dis * 0.35))
  kpan:k = 0.5 + 0.5 * kx / dis
  aoL:a = aout * sqrt(1 - kpan) / (0.5 + dis * 0.5)
  aoR:a = aout * sqrt(kpan) / (0.5 + dis * 0.5)
  xout aoL, aoR
endop

// it flies past. p4 level, p5 size, p6 pitch
instr 10
  kph:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  kf:k = p6 * (70 + 90 * gpower) / p5^0.6
  a1:a = vco2(0.5, kf)
  a2:a = vco2(0.5, kf * 1.007)
  a3:a = vco2(0.4, kf * 2.99)
  asr:a = a1 + a2 + a3 * gsing
  aln:a = poscil:a(1, 27 / p5^0.4)
  ahw:a = asr * (1 + 0.7 * aln)       // an animal that screams, slowed down
  ans:a = butterbp(noi, 1500 / p5^0.4, 1800)
  eng:a = tanh((ahw * 0.8 + ans * 0.7) * 1.6)
  aL:a, aR:a Pass eng, kph, 12 / p5^0.3
  env:a = linseg:a(0, p3 * 0.2, 1, p3 * 0.6, 1, p3 * 0.2, 0)
  gaL = gaL + aL * env * p4 * 1.8
  gaR = gaR + aR * env * p4 * 1.8
endin

// computers
opcode Computers():a
  ktk:k = metro(1 + gbeeps * 7)
  kdo:k = random:k(0, 1)
  kfr:k init 1000
  kgo:k init 0
  if ktk == 1 then
  kgo = (kdo < gbeeps * 0.7 ? 1 : 0)
  kfr = 600 * powoftwo(int(kdo * 30) / 8)
  endif
  kgo = kgo * 0.997^(ksmps / 8)
  kph:k = portk(kfr, 0.001)
  aout:a = poscil:a(kgo * 0.09, kph)
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  if i(gact) == 1 then
  event_i "i", 10, 0, i(gtime), amp, i(gsize), icps / 261.626
  endif
  if i(gact) == 0 then
  shp:a = Ship(kcps / 261.626, gpower)
  acmp:a = Computers()
  shp = shp + acmp * gbeeps * 2
  else
  shp = 0
  endif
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
  act:k = Control("act", 3)
  gact = int(act * 2 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  power:k = Control("power", 5)
  gpower = power
  sing:k = Control("sing", 6)
  gsing = sing
  throb:k = Control("throb", 7)
  gthrob = 0.2 * 60^throb
  beeps:k = Control("beeps", 8)
  gbeeps = beeps
  time:k = Control("time", 9)
  gtime = 1.5 * 8^time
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
