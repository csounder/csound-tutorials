<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// waveshaping-5-modern.csd: Two voices, a tone control and space
// Step 5 of 5: Build a waveshaping synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "curve"
chnset 21, "cc_curve"
chnset 0.304, "drive"
chnset 22, "cc_drive"
chnset 0.1, "bias"
chnset 23, "cc_bias"
chnset 0.233, "att"
chnset 24, "cc_att"
chnset 0.546, "dec"
chnset 25, "cc_dec"
chnset 0.35, "sus"
chnset 26, "cc_sus"
chnset 0.6, "touch"
chnset 27, "cc_touch"
chnset 0.5, "h2"
chnset 28, "cc_h2"
chnset 0.35, "h3"
chnset 14, "cc_h3"
chnset 0.2, "h4"
chnset 15, "cc_h4"
chnset 0.3, "h5"
chnset 16, "cc_h5"
chnset 0.4, "cheb"
chnset 17, "cc_cheb"
chnset 0.511, "rel"
chnset 18, "cc_rel"
chnset 0.3, "det"
chnset 19, "cc_det"
chnset 0.792, "tone"
chnset 70, "cc_tone"
chnset 0.3, "cho"
chnset 71, "cc_cho"
chnset 0.15, "del"
chnset 72, "cc_del"
chnset 0.368, "dtime"
chnset 73, "cc_dtime"
chnset 0.25, "rev"
chnset 74, "cc_rev"
chnset 1, "learn"          // 1 = not learning

gaL@global:a init 0        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
curve:i = chnget:i("curve")
gcurve@global:k init int(curve * 4 + 0.5)
drive:i = chnget:i("drive")
gdrive@global:k init 0.5 + drive * 11.5
bias:i = chnget:i("bias")
gbias@global:k init bias
att:i = chnget:i("att")
gatt@global:k init 0.002 * 1000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.05 * 160^dec
sus:i = chnget:i("sus")
gsus@global:k init sus
touch:i = chnget:i("touch")
gtouch@global:k init touch
ih2:i = chnget:i("h2")
gkh2@global:k init ih2
ih3:i = chnget:i("h3")
gkh3@global:k init ih3
ih4:i = chnget:i("h4")
gkh4@global:k init ih4
ih5:i = chnget:i("h5")
gkh5@global:k init ih5
cheb:i = chnget:i("cheb")
gcheb@global:k init cheb
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel
det:i = chnget:i("det")
gdet@global:k init det * 20
itone:i = chnget:i("tone")
gtone@global:k init 300 * 53.3333^itone
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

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

// five curves
opcode Shape(ain:a, icurve:i):a
  if icurve == 0 then
  aout:a = tanh(ain)             // soft
  elseif icurve == 1 then
  aout = sin(ain * 1.5708)       // fold: what is too loud comes back down
  elseif icurve == 2 then
  aout = limit:a(ain, -1, 1)     // hard: cut off at the edge
  elseif icurve == 3 then
  aout = tanh(abs(ain)) * 2 - 1  // rectify: one octave higher
  else
  aout = tanh(int(ain * 4) / 4)  // staircase: only a few levels
  endif
  xout aout
endop

// the whole design of the last step, as one opcode
opcode Voice(kcps:k, kdrv:k):a
  asin:a = poscil:a(a(kdrv), kcps)
  shp:a = Shape(asin + gbias * 2 * kdrv / gdrive, i(gcurve))
  one:a = poscil:a(1, kcps)
  chb:a = chebyshevpoly(one, 0, 1, gkh2, gkh3, gkh4, gkh5)
  chb = chb / (1 + gkh2 + gkh3 + gkh4 + gkh5) * limit(kdrv, 0, 1)
  aout:a = shp * (1 - gcheb) + chb * gcheb * 1.5
  aout = dcblock2(aout)
  xout aout
endop

// chorus, stereo delay and reverb for the whole instrument
opcode Space(aL:a, aR:a, kcho:k, kdel:k, kms:k, krev:k):(a,a)
  alfo:a = poscil:a(2.5, 0.4)
  lfo2:a = poscil:a(2.5, 0.53)
  ac1:a = vdelay3(aL, 14 + alfo, 50)
  ac2:a = vdelay3(aR, 17 + lfo2, 50)
  aL = aL + ac2 * kcho  // the chorus crosses the sides
  aR = aR + ac1 * kcho
  adL:a init 0
  adR:a init 0
  ams:a = interp(kms)
  abL:a delayr 1.1
  atL:a = deltap3(ams / 1000)
  delayw aL + adR * 0.45
  abR:a delayr 1.1
  atR:a = deltap3(ams / 1000)
  delayw aR + adL * 0.45
  adL = tone(atL, 4500)
  adR = tone(atR, 4500)
  aL = aL + adL * kdel
  aR = aR + adR * kdel
  arL:a, arR:a reverbsc aL, aR, 0.85, 8000
  aL = aL + arL * krev
  aR = aR + arR * krev
  xout aL, aR
endop

instr 1                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()     // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  vel:i = amp / 0.3
  drv:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  drv = drv * gdrive * (1 - gtouch * (1 - vel)) + 0.05
  aL:a = Voice(kcps * cent(gdet), drv)
  aR:a = Voice(kcps * cent(-gdet), drv)
  aL = butterlp(aL, gtone)
  aR = butterlp(aR, gtone)
  env:k = madsr:k(0.005, 0.1, 1, i(grel))
  gaL = gaL + aL * env * amp
  gaR = gaR + aR * env * amp
endin

instr 90                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  curve:k = Control("curve", 3)
  gcurve = int(curve * 4 + 0.5)
  drive:k = Control("drive", 4)
  gdrive = 0.5 + drive * 11.5
  bias:k = Control("bias", 5)
  gbias = bias
  att:k = Control("att", 6)
  gatt = 0.002 * 1000^att
  dec:k = Control("dec", 7)
  gdec = 0.05 * 160^dec
  sus:k = Control("sus", 8)
  gsus = sus
  touch:k = Control("touch", 9)
  gtouch = touch
  kh2:k = Control("h2", 10)
  gkh2 = kh2
  kh3:k = Control("h3", 11)
  gkh3 = kh3
  kh4:k = Control("h4", 12)
  gkh4 = kh4
  kh5:k = Control("h5", 13)
  gkh5 = kh5
  cheb:k = Control("cheb", 14)
  gcheb = cheb
  rel:k = Control("rel", 15)
  grel = 0.02 * 200^rel
  det:k = Control("det", 16)
  gdet = det * 20
  ktone:k = Control("tone", 17)
  gtone = 300 * 53.3333^ktone
  cho:k = Control("cho", 18)
  gcho = cho
  del:k = Control("del", 19)
  gdel = del
  dtime:k = Control("dtime", 20)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 21)
  grev = rev
endin

instr 95                   // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)  // tanh keeps a full chord from clipping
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
