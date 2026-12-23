<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// turntable-4-modern.csd: Vinyl
// Step 4 of 4: Build a turntable. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "rec"
chnset 21, "cc_rec"
chnset 0, "start"
chnset 22, "cc_start"
chnset 0.5, "rpm"
chnset 23, "cc_rpm"
chnset 1, "motor"
chnset 24, "cc_motor"
chnset 0.607, "brake"
chnset 25, "cc_brake"
chnset 0, "scr"
chnset 26, "cc_scr"
chnset 0.538, "srate"
chnset 27, "cc_srate"
chnset 0.4, "sdist"
chnset 28, "cc_sdist"
chnset 0.5, "hand"
chnset 14, "cc_hand"
chnset 1, "cut"
chnset 15, "cc_cut"
chnset 0.2, "dust"
chnset 16, "cc_dust"
chnset 0.1, "warp"
chnset 17, "cc_warp"
chnset 1, "learn"                               // 1 = not learning

gaL@global:a init 0                             // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                            // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                    // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
rec:i = chnget:i("rec")
grec@global:k init int(rec * 3 + 0.5)
istart:i = chnget:i("start")
gstart@global:k init istart * 0.95
rpm:i = chnget:i("rpm")
grpm@global:k init -50 + rpm * 100
motor:i = chnget:i("motor")
gmotor@global:k init int(motor * 1 + 0.5)
brake:i = chnget:i("brake")
gbrake@global:k init 0.05 * 60^brake
scr:i = chnget:i("scr")
gscr@global:k init int(scr * 5 + 0.5)
srate:i = chnget:i("srate")
gsrate@global:k init 0.5 * 28^srate
sdist:i = chnget:i("sdist")
gsdist@global:k init sdist
hand:i = chnget:i("hand")
ghand@global:k init hand
cut:i = chnget:i("cut")
gcut@global:k init cut
idust:i = chnget:i("dust")
gdust@global:k init idust
warp:i = chnget:i("warp")
gwarp@global:k init warp

// the function tables
gpic@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)  // the numbers of the recordings
gspe@global:i = ftgen(2, 0, 0, 1, "speech1.aiff", 0, 0, 0)
gper@global:i = ftgen(3, 0, 0, 1, "perotin.aif", 0, 0, 0)
gdru@global:i = ftgen(4, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(5, 0, 0, 1, "guitar.aif", 0, 0, 0)
glev@global:i = ftgen(6, 0, 4, -2, 2.4, 1.8, 1, 1.3) // their levels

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

instr 1                                         // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                          // from -1 to 1
  kcps:k = icps * semitone(bend * 2)            // two semitones up or down
  ifn:i = table:i(i(grec), 1)
  lev:i = table:i(i(grec), 6)
  len:i = ftlen(ifn)
  goal:k = (gmotor == 1 ? 1 + grpm / 100 : 0)
  spd:k init 0
  kc:k = exp(-3 * ksmps / (sr * gbrake))
  spd = goal + (spd - goal) * kc                // the plate is heavy: it needs time
  warp:k = poscil:k(gwarp * 0.03, 0.5556)       // one turn of the record
  spd2:k = spd * (1 + warp)
  kph:k = phasor:k(gsrate)
  wave:k = sin(kph * 6.28318)                   // forward and back
  if gscr == 0 then
  hand:k = 0
  held:k = 0
  elseif gscr == 4 then                         // scribble: very short and fast
  hand = poscil:k(gsdist * 0.03, gsrate * 3)
  held = 1
  elseif gscr == 5 then                         // your own hand
  hand = portk((ghand - 0.5) * gsdist * 2, 0.03)
  held = 1
  else
  hand = wave * gsdist * 0.16
  held = 1
  endif
  krun:k init i(gstart) * len / ftsr(ifn)
  held = portk(held, 0.02)
  krun = krun + spd2 * (1 - held) * ksmps / sr  // the hand stops the record, not the motor
  kplace:k = krun + hand
  kplace = wrap:k(kplace, 0, len / ftsr(ifn))
  old:k init 0
  jump:k = (abs(kplace - old) > 0.5 ? 1 : 0)
  old = kplace
  // the other hand is on the crossfader
  if gscr == 2 then                             // chirp: closed when the hand turns around
  cut:k = (abs(cos(kph * 6.28318)) > 0.35 ? 1 : 0)
  elseif gscr == 3 then                         // transformer: opens and closes four times
  cut = (frac(kph * 8) < 0.5 ? 1 : 0)
  else
  cut = 1
  endif
  cut = portk(cut * gcut, 0.002)
  aplace:a = interp(kplace)
  aout:a = table3:a(aplace * ftsr(ifn), ifn)
  aout = dcblock2(aout * lev)
  aout = aout * cut
  adust:a = dust2:a(gdust * 0.25, 14 * gdust + 1)
  adust = butterbp(adust * 4, 2500, 2500)
  surf:a = pinker()
  surf = butterhp(surf * gdust * 0.015, 400)
  aout = aout + adust + surf
  aout = butterhp(aout, 40)
  aout = pareq(aout, 9000, 1 - gdust * 0.5, 0.7, 2)
  env:k = madsr:k(0.01, 0.1, 1, 0.1)
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                        // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  rec:k = Control("rec", 3)
  grec = int(rec * 3 + 0.5)
  kstart:k = Control("start", 4)
  gstart = kstart * 0.95
  rpm:k = Control("rpm", 5)
  grpm = -50 + rpm * 100
  motor:k = Control("motor", 6)
  gmotor = int(motor * 1 + 0.5)
  brake:k = Control("brake", 7)
  gbrake = 0.05 * 60^brake
  scr:k = Control("scr", 8)
  gscr = int(scr * 5 + 0.5)
  srate:k = Control("srate", 9)
  gsrate = 0.5 * 28^srate
  sdist:k = Control("sdist", 10)
  gsdist = sdist
  hand:k = Control("hand", 11)
  ghand = hand
  cut:k = Control("cut", 12)
  gcut = cut
  kdust:k = Control("dust", 13)
  gdust = kdust
  warp:k = Control("warp", 14)
  gwarp = warp
endin

instr 95                                        // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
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
