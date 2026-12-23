<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// handdrums-3-modern.csd: The master drum
// Step 3 of 3: Build a hand drum ensemble. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "play"
chnset 21, "cc_play"
chnset 0.433, "bpm"
chnset 22, "cc_bpm"
chnset 0, "pat"
chnset 23, "cc_pat"
chnset 0.5, "bell"
chnset 24, "cc_bell"
chnset 0.6, "high"
chnset 25, "cc_high"
chnset 0.7, "low"
chnset 26, "cc_low"
chnset 0.6, "lead"
chnset 27, "cc_lead"
chnset 0.5, "tune"
chnset 28, "cc_tune"
chnset 0.504, "ringd"
chnset 14, "cc_ringd"
chnset 0.5, "hand"
chnset 15, "cc_hand"
chnset 0.5, "human"
chnset 16, "cc_human"
chnset 0.25, "room"
chnset 17, "cc_room"
chnset 1, "learn"                             // 1 = not learning

gaL@global:a init 0                           // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                          // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                  // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
iplay:i = chnget:i("play")
gplay@global:k init int(iplay * 1 + 0.5)
bpm:i = chnget:i("bpm")
gbpm@global:k init 60 + bpm * 120
pat:i = chnget:i("pat")
gpat@global:k init int(pat * 3 + 0.5)
bell:i = chnget:i("bell")
gbell@global:k init bell
high:i = chnget:i("high")
ghigh@global:k init high
low:i = chnget:i("low")
glow@global:k init low
lead:i = chnget:i("lead")
glead@global:k init lead
tune:i = chnget:i("tune")
gtune@global:k init -7 + tune * 14
ringd:i = chnget:i("ringd")
gringd@global:k init 0.08 * 18.75^ringd
hand:i = chnget:i("hand")
ghand@global:k init hand
human:i = chnget:i("human")
ghuman@global:k init human
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// four rhythms. in each: bell, high drum, low drum, lead. 0 rest, 1 bass, 2 tone, 3 slap. for the bell 1 low, 2 high
grhy@global:i = ftgen(20, 0, 256, -2,
  1, 0, 2, 0, 2, 2, 0, 2, 0, 2, 0, 2, 0, 0, 0, 0,
  0, 2, 2, 0, 2, 2, 0, 2, 2, 0, 2, 2, 0, 0, 0, 0,
  1, 0, 0, 2, 2, 0, 1, 0, 0, 2, 2, 0, 0, 0, 0, 0,
  1, 0, 3, 0, 2, 2, 0, 3, 0, 2, 0, 3, 0, 0, 0, 0,
  2, 0, 0, 2, 0, 0, 2, 0, 0, 0, 2, 0, 2, 0, 0, 0,
  3, 0, 2, 2, 0, 0, 3, 0, 3, 0, 2, 2, 0, 0, 3, 0,
  1, 0, 0, 0, 0, 0, 2, 2, 1, 0, 0, 0, 0, 0, 2, 0,
  1, 0, 3, 0, 2, 2, 0, 3, 0, 0, 2, 0, 2, 2, 3, 0,
  1, 0, 2, 0, 1, 0, 2, 0, 1, 0, 2, 0, 0, 0, 0, 0,
  2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 0, 0, 0, 0,
  1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0,
  1, 2, 0, 2, 1, 0, 2, 2, 0, 3, 0, 3, 0, 0, 0, 0,
  1, 0, 1, 0, 2, 0, 1, 0, 1, 0, 1, 0, 2, 0, 2, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 3, 2, 0, 2, 3, 0,
  1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 2, 0, 0, 1, 0,
  3, 0, 3, 2, 0, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0)
glen@global:i = ftgen(21, 0, 4, -2, 12, 16, 12, 16) // how many steps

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

// one stroke. p4 level, p5 pitch, p6 stroke (0 bass, 1 tone, 2 slap), p7 place
instr 10
  ifr:i = p5 * semitone(i(gtune))
  ihd:i = i(ghand)
  con:i = (p6 == 0 ? 0.007 : (p6 == 1 ? 0.0035 : 0.0008)) * (1.4 - ihd)
  hit:a = linseg:a(0, con * 0.5, 1, con * 0.5, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aex:a = hit * 0.0012 / con + hit * noi * (p6 == 2 ? 0.5 : 0.06)
  dec:i = i(gringd) * (p6 == 0 ? 1.3 : (p6 == 1 ? 1 : 0.35))
  bend:k = expon:k(1.12, 0.05, 1)             // a hard stroke stretches the skin
  bend = (bend < 1.001 ? 1 : bend)
  kf0:k = ifr * (p6 == 0 ? 0.5 : 1) * bend
  a0:a = mode(aex, kf0, ifr * dec * 0.8)      // the air in the body and the lowest mode
  a1:a = mode(aex, kf0 * 1.594, ifr * dec * 1.1)
  a2:a = mode(aex, kf0 * 2.136, ifr * dec * 1.1)
  a3:a = mode(aex, kf0 * 2.653, ifr * dec)
  a4:a = mode(aex, kf0 * 3.6, ifr * dec * 1.4)
  ig1:i = (p6 == 0 ? 7 : (p6 == 1 ? 1 : 0.25))
  ig2:i = (p6 == 0 ? 0.1 : (p6 == 1 ? 0.55 : 0.9))
  aout:a = (a0 * ig1 + (a1 + a2 + a3 * 0.8 + a4 * 0.6) * ig2) * ifr / sr * 14
  slap:a = butterbp(hit * noi, 3200, 2600)
  aout = aout + slap * (p6 == 2 ? 0.7 : 0.05)
  aout = dcblock2(aout)
  end:a = linseg:a(1, p3 - 0.03, 1, 0.03, 0)
  aout = aout * p4 * end
  gaL = gaL + aout * sqrt(1 - p7)
  gaR = gaR + aout * sqrt(p7)
endin

// the bell: two cones of iron. p4 level, p5 high or low
instr 11
  ifb:i = (p5 == 1 ? 870 : 585)
  ast:a = mpulse(1, 0)
  a1:a = mode(ast, ifb, 160)
  a2:a = mode(ast, ifb * 2.63, 220)
  a3:a = mode(ast, ifb * 4.21, 240)
  aout:a = (a1 + a2 * 0.8 + a3 * 0.5) * ifb / sr * 5 * p4
  gaL = gaL + aout * 0.45
  gaR = gaR + aout * 0.75
endin

instr 1                                       // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                        // from -1 to 1
  kcps:k = icps * semitone(bend * 2)          // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5)
  key:i = note % 12
  istr:i = (key < 4 ? 0 : (key < 8 ? 1 : 2))  // c to d# bass, e to g tone, g# to b slap
  event_i "i", 10, 0, 0.9, amp, 195 * powoftwo(int(note / 12) - 5), istr, 0.5
endin

instr 90                                      // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kplay:k = Control("play", 3)
  gplay = int(kplay * 1 + 0.5)
  bpm:k = Control("bpm", 4)
  gbpm = 60 + bpm * 120
  pat:k = Control("pat", 5)
  gpat = int(pat * 3 + 0.5)
  bell:k = Control("bell", 6)
  gbell = bell
  high:k = Control("high", 7)
  ghigh = high
  low:k = Control("low", 8)
  glow = low
  lead:k = Control("lead", 9)
  glead = lead
  tune:k = Control("tune", 10)
  gtune = -7 + tune * 14
  ringd:k = Control("ringd", 11)
  gringd = 0.08 * 18.75^ringd
  hand:k = Control("hand", 12)
  ghand = hand
  human:k = Control("human", 13)
  ghuman = human
  room:k = Control("room", 14)
  groom = room
endin

instr 95                                      // the output for all notes together
  pos:k init 0
  old:k init -1
  bar:k init 0
  slt:k = table:k(gpat, 21)
  dur:k = (slt == 12 ? 20 / gbpm : 15 / gbpm) // three or four steps for one beat
  if gplay == 1 then
  step:k = int(pos)
  if step != old then
  bas:k = gpat * 64 + step
  kb:k = table:k(bas, 20)
  kh:k = table:k(bas + 16, 20)
  kl:k = table:k(bas + 32, 20)
  km:k = table:k(bas + 48, 20)
  kt1:k = random:k(0, ghuman * 0.014)
  kt2:k = random:k(0, ghuman * 0.02)
  kt3:k = random:k(0, ghuman * 0.02)
  kv1:k = random:k(1 - ghuman * 0.45, 1)
  kv2:k = random:k(1 - ghuman * 0.45, 1)
  if kb > 0 then
  event "i", 11, 0, 0.5, gbell * 0.8, kb - 1
  endif
  if kh > 0 then
  event "i", 10, kt1, 0.7, ghigh * kv1, 330, kh - 1, 0.2
  endif
  if kl > 0 then
  event "i", 10, kt2, 1.1, glow * kv2 * 1.2, 150, kl - 1, 0.8
  endif
  call:k = bar % 4                            // the master drum speaks in phrases of four rounds
  kdo:k = random:k(0, 1)
  if call == 0 || call == 2 then              // he says something that everybody knows
  kst:k = km
  elseif call == 1 then                       // he changes it
  kst = (kdo < 0.3 ? 0 : (kdo < 0.55 ? 3 : km))
  else                                        // and then he is free
  free:k = random:k(0, 3.99)
  kst = (kdo < 0.62 ? int(free) : 0)
  endif
  if kst > 0 then
  kv3:k = random:k(0.7, 1)
  event "i", 10, kt3, 1, glead * kv3 * (step == 0 ? 1.2 : 1), 215, kst - 1, 0.5
  if kst == 2 && kdo > 0.85 then              // a flam: two hands, not quite together
  event "i", 10, kt3 + 0.032, 1, glead * 0.7, 215, 1, 0.5
  endif
  endif
  endif
  old = step
  pos = pos + ksmps / sr / dur
  if pos >= slt then
  pos = pos - slt
  bar = bar + 1
  endif
  else
  pos = 0
  old = -1
  endif
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  arL:a, arR:a reverbsc aL, aR, 0.78, 5500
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
