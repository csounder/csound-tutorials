<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// waves-4-modern.csd: The whole beach
// Step 4 of 4: Build the sea. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.517, "period"
chnset 21, "cc_period"
chnset 0.6, "high"
chnset 22, "cc_high"
chnset 0.4, "deep"
chnset 23, "cc_deep"
chnset 0.6, "break"
chnset 24, "cc_break"
chnset 0.5, "foam"
chnset 25, "cc_foam"
chnset 0.3, "stone"
chnset 26, "cc_stone"
chnset 0.4, "irreg"
chnset 27, "cc_irreg"
chnset 0.684, "rel"
chnset 28, "cc_rel"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"       // 1 = not learning

gaL@global:a init 0     // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0    // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1            // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
period:i = chnget:i("period")
gperiod@global:k init 3 * 6.66667^period
high:i = chnget:i("high")
ghigh@global:k init high
deep:i = chnget:i("deep")
gdeep@global:k init deep
ibreak:i = chnget:i("break")
gbreak@global:k init ibreak
foam:i = chnget:i("foam")
gfoam@global:k init foam
stone:i = chnget:i("stone")
gstone@global:k init stone
irreg:i = chnget:i("irreg")
girreg@global:k init irreg
rel:i = chnget:i("rel")
grel@global:k init 0.1 * 80^rel
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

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

// one beach. the phase of the wave goes from 0 to 1
opcode Beach(iseed:i):a
  var:k = randomh:k(1 - girreg * 0.4, 1 + girreg * 0.4, 1 / gperiod)
  kph:k = phasor:k(var / gperiod, frac(iseed + 0.2))
  come:k = (kph < 0.35 ? (kph / 0.35)^2.5 : exp(-(kph - 0.35) * 7)) // it grows slowly and falls quickly
  brk:k = (kph > 0.33 ? exp(-(kph - 0.33) * 13) : 0)
  brk = portk(brk, 0.04)
  krun:k = (kph > 0.36 ? sin(limit((kph - 0.36) / 0.5, 0, 1) * 3.14159) : 0) // up and back
  noi:a = pinker()
  whi:a = rand:a(1, 2)
  swell:a = butterlp(noi, 180 + 900 * come)
  swell = swell * come * 2.4
  krach:a = butterbp(whi, 700 + 900 * brk, 1400)          // the wave falls over
  foam:a = butterhp(whi, 2500 + 3500 * krun)
  foam = foam * krun * 0.35
  back:k = (kph > 0.55 ? sin(limit((kph - 0.55) / 0.42, 0, 1) * 3.14159) : 0) // it goes back
  acl:a = dust:a(1, 260 * back + 0.01)
  peb:a = reson(acl, 2100, 500, 1)
  pb2:a = reson(acl, 3400, 700, 1)
  deep:a = tone(noi, 60)
  deep = deep * 2.5
  aout:a = (swell + krach * brk * gbreak * 0.9 + foam * gfoam + (peb + pb2) * back * gstone * 5 + deep * gdeep) * 1.7
  aout = aout * (0.3 + ghigh)
  xout aout
endop

// far away means softer, darker, and more echo than sound
opcode Place(aL:a, aR:a):(a,a)
  kcf:k = 18000 * (0.06^gdist)
  adL:a = butterlp(aL, kcf)
  adR:a = butterlp(aR, kcf)
  lev:k = 1 - gdist * 0.75
  arL:a, arR:a reverbsc aL, aR, 0.7 + groom * 0.24, 9000 - gdist * 5000
  aoL:a = adL * lev + arL * groom * (0.4 + gdist * 0.6)
  aoR:a = adR * lev + arR * groom * (0.4 + gdist * 0.6)
  xout aoL, aoR
endop

instr 1                 // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()  // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  asL:a = Beach(0)
  asR:a = Beach(0.37)
  asM:a = Beach(0.68)
  env:a = linsegr:a(0, 0.6, 1, 1, 1, i(grel), 0)
  gaL = gaL + (asL + asM * 0.6) * env * 0.8 * amp
  gaR = gaR + (asR + asM * 0.6) * env * 0.8 * amp
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  period:k = Control("period", 3)
  gperiod = 3 * 6.66667^period
  high:k = Control("high", 4)
  ghigh = high
  deep:k = Control("deep", 5)
  gdeep = deep
  kbreak:k = Control("break", 6)
  gbreak = kbreak
  foam:k = Control("foam", 7)
  gfoam = foam
  stone:k = Control("stone", 8)
  gstone = stone
  irreg:k = Control("irreg", 9)
  girreg = irreg
  rel:k = Control("rel", 10)
  grel = 0.1 * 80^rel
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Place aL, aR
  outs tanh(aL), tanh(aR)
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
