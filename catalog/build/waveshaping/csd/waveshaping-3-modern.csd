<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// waveshaping-3-modern.csd: The drive gets an envelope
// Step 3 of 5: Build a waveshaping synthesizer. Modern (Csound 7) style.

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
chnset 0.511, "rel"
chnset 18, "cc_rel"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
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
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel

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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  vel:i = amp / 0.3
  drv:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  drv = drv * gdrive * (1 - gtouch * (1 - vel)) + 0.05
  asin:a = poscil:a(a(drv), kcps)
  shp:a = Shape(asin + gbias * 2 * drv / gdrive, i(gcurve))
  shp = dcblock2(shp)
  env:k = madsr:k(0.005, 0.1, 1, i(grel))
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
  rel:k = Control("rel", 15)
  grel = 0.02 * 200^rel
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
