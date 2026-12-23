<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// beats-5-modern.csd: Ghost notes and fills
// Step 5 of 5: Build a beat maker. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "run"
chnset 21, "cc_run"
chnset 0.413, "bpm"
chnset 22, "cc_bpm"
chnset 0.2, "beat"
chnset 23, "cc_beat"
chnset 0, "swing"
chnset 24, "cc_swing"
chnset 0, "late"
chnset 25, "cc_late"
chnset 0, "touch"
chnset 26, "cc_touch"
chnset 0.4, "back"
chnset 27, "cc_back"
chnset 0, "ghost"
chnset 28, "cc_ghost"
chnset 0, "prob"
chnset 14, "cc_prob"
chnset 0, "fill"
chnset 15, "cc_fill"
chnset 0.428, "ktune"
chnset 16, "cc_ktune"
chnset 0.572, "kdec"
chnset 17, "cc_kdec"
chnset 0.4, "kclk"
chnset 18, "cc_kclk"
chnset 0.404, "stune"
chnset 19, "cc_stune"
chnset 0.462, "sdec"
chnset 70, "cc_sdec"
chnset 0.6, "snap"
chnset 71, "cc_snap"
chnset 0.661, "htone"
chnset 72, "cc_htone"
chnset 0.306, "hdec"
chnset 73, "cc_hdec"
chnset 0.25, "drive"
chnset 74, "cc_drive"
chnset 0.12, "room"
chnset 75, "cc_room"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
irun:i = chnget:i("run")
grun@global:k init int(irun * 1 + 0.5)
bpm:i = chnget:i("bpm")
gbpm@global:k init 50 + bpm * 150
beat:i = chnget:i("beat")
gbeat@global:k init int(beat * 5 + 0.5)
swing:i = chnget:i("swing")
gswing@global:k init swing
late:i = chnget:i("late")
glate@global:k init late * 40
touch:i = chnget:i("touch")
gtouch@global:k init touch
back:i = chnget:i("back")
gback@global:k init -20 + back * 50
ghost:i = chnget:i("ghost")
gghost@global:k init ghost
prob:i = chnget:i("prob")
gprob@global:k init prob
fill:i = chnget:i("fill")
gfill@global:k init int(fill * 2 + 0.5)
ktune:i = chnget:i("ktune")
gktune@global:k init 30 * 3^ktune
kdec:i = chnget:i("kdec")
gkdec@global:k init 0.05 * 30^kdec
kclk:i = chnget:i("kclk")
gkclk@global:k init kclk
stune:i = chnget:i("stune")
gstune@global:k init 120 * 2.91667^stune
sdec:i = chnget:i("sdec")
gsdec@global:k init 0.05 * 16^sdec
snap:i = chnget:i("snap")
gsnap@global:k init snap
htone:i = chnget:i("htone")
ghtone@global:k init 3000 * 4^htone
hdec:i = chnget:i("hdec")
ghdec@global:k init 0.02 * 20^hdec
drive:i = chnget:i("drive")
gdrive@global:k init drive
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// six beats. in each table: 16 steps for one beat, then 16 for the next
gkik@global:i = ftgen(21, 0, 128, -2,
  1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0,
  1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0,
  1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0,
  1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0,
  1, 0, 0, 0.6, 1, 0, 0, 0.6, 1, 0, 0, 0.6, 1, 0, 0, 0.6,
  1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0) // kick
gsna@global:i = ftgen(22, 0, 128, -2,
  0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
  0, 0.3, 0, 0, 1, 0, 0, 0.3, 0, 0.3, 0, 0, 1, 0, 0, 0.3,
  0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
  0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0.3,
  1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0,
  0, 0, 0, 0, 1, 0, 0, 0.3, 0, 0.3, 0, 0, 1, 0, 0, 0.3) // snare
ghat@global:i = ftgen(23, 0, 128, -2,
  1, 0, 0.6, 0, 1, 0, 0.6, 0, 1, 0, 0.6, 0, 1, 0, 0.6, 0,
  1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6,
  0, 0.3, 1, 0.3, 0, 0.3, 1, 0.3, 0, 0.3, 1, 0.3, 0, 0.3, 1, 0.3,
  1, 0, 0.6, 0, 1, 0, 0.6, 0.6, 1, 0, 0.6, 0, 1, 0, 0.6, 0.3,
  1, 0.3, 0.6, 0.3, 1, 0.3, 0.6, 0.3, 1, 0.3, 0.6, 0.3, 1, 0.3, 0.6, 0.3,
  1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0) // closed hat
gopn@global:i = ftgen(24, 0, 128, -2,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0,
  0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0) // open hat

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

// kick: a sine that falls, and a click
instr 11
  p3 = i(gkdec) * 3
  fall:k = expon:k(1, 0.045, 0.01)
  frq:k = i(gktune) * (1 + 4 * fall)
  amp:a = expon:a(1, i(gkdec), 0.05)
  skin:a = poscil:a(amp, frq)
  click:a = expon:a(1, 0.004, 0.001)
  anoise:a = rand:a(click, 2)
  aout:a = tanh((skin + anoise * i(gkclk) * 0.5) * 1.6) * p4 * 0.8
  end:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  gaL = gaL + aout * end
  gaR = gaR + aout * end
endin

// snare: two modes of the skin, and the noise of the wires
instr 12
  p3 = i(gsdec) * 3
  env:a = expon:a(1, i(gsdec), 0.05)
  body:a = expon:a(1, 0.06, 0.05)
  a1:a = poscil:a(body, i(gstune))
  a2:a = poscil:a(body * 0.6, i(gstune) * 1.78)
  anoise:a = rand:a(1, 2)
  anoise = butterhp(anoise, 1400)
  anoise = butterlp(anoise, 9000)
  aout:a = ((a1 + a2) * (1 - i(gsnap) * 0.6) + anoise * env * i(gsnap) * 1.1) * p4 * 0.55
  end:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  gaL = gaL + aout * end
  gaR = gaR + aout * end
endin

// hats: six square waves that do not fit together. p5 is the length
instr 13
  dec:i = i(ghdec) * p5
  p3 = dec * 3
  if p5 < 2 then                                          // a closed hat stops the open one
  turnoff2_i 13.2, 4, 0
  endif
  a1:a = vco2(0.2, 205.3, 10)
  a2:a = vco2(0.2, 304.4, 10)
  a3:a = vco2(0.2, 369.6, 10)
  a4:a = vco2(0.2, 522.7, 10)
  a5:a = vco2(0.2, 540, 10)
  a6:a = vco2(0.2, 800, 10)
  anoise:a = rand:a(0.3, 2)
  asum:a = a1 + a2 + a3 + a4 + a5 + a6 + anoise
  asum = butterhp(asum, i(ghtone))
  asum = butterhp(asum, i(ghtone))
  env:a = expon:a(1, dec, 0.05)
  end:a = linseg:a(1, p3 - 0.01, 1, 0.01, 0)
  aout:a = asum * env * end * p4 * 0.9
  gaL = gaL + aout * 0.8
  gaR = gaR + aout
endin

// clap: noise, four times, very fast
instr 14
  p3 = 0.35
  anoise:a = rand:a(1, 2)
  anoise = butterbp(anoise, 1300, 1100)
  env:a = linseg:a(1, 0.010, 0.1, 0, 1, 0.011, 0.1, 0, 1, 0.010, 0.1, 0, 1, 0.02, 0.5, 0.16, 0, 1, 0)
  aout:a = anoise * env * p4 * 1.5
  gaL = gaL + aout
  gaR = gaR + aout * 0.8
endin

// cowbell: two square waves, 540 and 800 HZ
instr 15
  p3 = 0.4
  a1:a = vco2(0.4, 540, 10)
  a2:a = vco2(0.4, 800, 10)
  env:a = expon:a(1, 0.4, 0.01)
  aout:a = butterbp(a1 + a2, 900, 700)
  aout = aout * env * p4 * 1.1
  gaL = gaL + aout * 0.6
  gaR = gaR + aout
endin

// tom: a kick that can sing. p5 is its pitch
instr 16
  p3 = 0.6
  fall:k = expon:k(1, 0.08, 0.05)
  tom:a = poscil:a(1, p5 * (1 + fall * 0.6))
  env:a = expon:a(1, 0.5, 0.01)
  aout:a = tom * env * p4 * 0.6
  gaL = gaL + aout
  gaR = gaR + aout * 0.7
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(1)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5)            // the number of the key
  key:i = note % 12                                       // C IS 0
  vel:i = amp
  if key == 0 then
  event_i "i", 11, 0, 1, vel
  elseif key == 2 || key == 1 then
  event_i "i", 12, 0, 1, vel
  elseif key == 5 || key == 6 then
  event_i "i", 13.1, 0, 1, vel, 1
  elseif key == 7 || key == 8 then
  event_i "i", 13.2, 0, 1, vel, 7
  elseif key == 4 || key == 3 then
  event_i "i", 14, 0, 1, vel
  elseif key == 9 || key == 10 then
  event_i "i", 15, 0, 1, vel
  elseif key == 11 then
  event_i "i", 16, 0, 1, vel, 90 * powoftwo((int(note / 12) - 5) * 0.4)
  endif
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  krun:k = Control("run", 3)
  grun = int(krun * 1 + 0.5)
  bpm:k = Control("bpm", 4)
  gbpm = 50 + bpm * 150
  beat:k = Control("beat", 5)
  gbeat = int(beat * 5 + 0.5)
  swing:k = Control("swing", 6)
  gswing = swing
  late:k = Control("late", 7)
  glate = late * 40
  touch:k = Control("touch", 8)
  gtouch = touch
  back:k = Control("back", 9)
  gback = -20 + back * 50
  ghost:k = Control("ghost", 10)
  gghost = ghost
  prob:k = Control("prob", 11)
  gprob = prob
  fill:k = Control("fill", 12)
  gfill = int(fill * 2 + 0.5)
  ktune:k = Control("ktune", 13)
  gktune = 30 * 3^ktune
  kdec:k = Control("kdec", 14)
  gkdec = 0.05 * 30^kdec
  kclk:k = Control("kclk", 15)
  gkclk = kclk
  stune:k = Control("stune", 16)
  gstune = 120 * 2.91667^stune
  sdec:k = Control("sdec", 17)
  gsdec = 0.05 * 16^sdec
  snap:k = Control("snap", 18)
  gsnap = snap
  htone:k = Control("htone", 19)
  ghtone = 3000 * 4^htone
  hdec:k = Control("hdec", 20)
  ghdec = 0.02 * 20^hdec
  drive:k = Control("drive", 21)
  gdrive = drive
  room:k = Control("room", 22)
  groom = room
endin

instr 95                                                  // the output for all notes together
  pos:k init 0                                            // the place in the bar, from 0 to 1
  old:k init -1
  bar:k init 0
  if grun == 1 then
  step:k = int(pos * 16)
  if step != old then                                     // a new sixteenth note
  kat:k = gbeat * 16 + step                               // where to look in the tables
  kk:k = table:k(kat, 21)
  ks:k = table:k(kat, 22)
  kh:k = table:k(kat, 23)
  ko:k = table:k(kat, 24)
  dur:k = 15 / gbpm                                       // length of one step in seconds
  swing:k = (step % 2 == 1 ? gswing * dur * 0.5 : 0)      // every second step comes late
  kr1:k = random:k(0, 1)
  kr2:k = random:k(0, 1)
  kr3:k = random:k(0, 1)
  loose:k = glate / 1000
  klk:k = swing + kr1 * loose * 0.6                       // the foot is steady
  klh:k = swing + kr2 * loose                             // the right hand less so
  kls:k = swing + kr3 * loose + gback / 1000              // and the snare has its own idea of time
  kls = (kls < 0 ? 0 : kls)
  kv1:k = random:k(1 - gtouch * 0.35, 1)
  kv2:k = random:k(1 - gtouch * 0.6, 1)
  kv3:k = random:k(1 - gtouch * 0.3, 1)
  accent:k = (step % 4 == 0 ? 1 : 1 - gtouch * 0.3)       // the strong beats
  kk = kk * kv1
  ks = ks * kv3
  kh = kh * kv2 * accent
  // a drummer fills the holes with very soft strokes, and sometimes leaves one out
  kd1:k = random:k(0, 1)
  kd2:k = random:k(0, 1)
  if ks == 0 && step % 2 == 1 && kd1 < gghost * 0.6 then
  ks = random:k(0.08, 0.22)
  endif
  if kd2 < gprob * 0.5 && step > 0 then
  kh = 0
  kk = (step % 4 == 0 ? kk : 0)                           // the strong beats stay
  endif
  len:k = (gfill == 1 ? 4 : 8)
  if gfill > 0 && bar % len == len - 1 && step >= 10 then // the fill
  kh = 0
  kk = (step == 12 ? 1 : 0)
  pick:k = random:k(0, 3)
  event "i", 16, klh, 1, 0.5 + 0.03 * step, 150 - (step - 10) * 13
  if pick < 1.2 then
  ks = random:k(0.5, 0.9)
  endif
  endif
  if step == 0 && bar > 0 && bar % len == 0 && gfill > 0 then
  ko = 1                                                  // and a crash after it
  endif
  if kk > 0 then
  event "i", 11, klk, 1, kk
  endif
  if ks > 0 then
  event "i", 12, kls, 1, ks
  endif
  if kh > 0 then
  event "i", 13.1, klh, 1, kh * 0.6, 1
  endif
  if ko > 0 then
  event "i", 13.2, klh, 1, ko * 0.6, 7
  endif
  endif
  old = step
  pos = pos + gbpm / 240 / kr
  if pos >= 1 then
  pos = pos - 1
  bar = bar + 1
  endif
  else
  pos = 0
  old = -1
  endif
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  kdr:k = 1 + gdrive * 5
  aL = tanh(aL * kdr) / sqrt(kdr)                         // the drums push one another
  aR = tanh(aR * kdr) / sqrt(kdr)
  asL:a = butterhp(aL, 300)                               // no kick in the room
  asR:a = butterhp(aR, 300)
  arL:a, arR:a reverbsc asL, asR, 0.6, 7000
  aL = aL + arL * groom
  aR = aR + arR * groom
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
