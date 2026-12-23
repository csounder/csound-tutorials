<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// horns-3-modern.csd: Traffic jam
// Step 3 of 3: Build horns, honks and beeps. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.6, "press"
chnset 22, "cc_press"
chnset 0.5, "tune"
chnset 23, "cc_tune"
chnset 0.4, "rough"
chnset 24, "cc_rough"
chnset 0, "beat"
chnset 25, "cc_beat"
chnset 0.6, "jam"
chnset 26, "cc_jam"
chnset 0.5, "anger"
chnset 27, "cc_anger"
chnset 0.15, "dist"
chnset 28, "cc_dist"
chnset 0.2, "room"
chnset 14, "cc_room"
chnset 1, "learn"       // 1 = not learning

gaL@global:a init 0     // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0    // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1            // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 6 + 0.5)
press:i = chnget:i("press")
gpress@global:k init press
tune:i = chnget:i("tune")
gtune@global:k init -12 + tune * 24
rough:i = chnget:i("rough")
grough@global:k init rough
beat:i = chnget:i("beat")
gbeat@global:k init int(beat * 1 + 0.5)
jam:i = chnget:i("jam")
gjam@global:k init 1 + jam * 5
anger:i = chnget:i("anger")
ganger@global:k init anger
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

// one horn. p4 level, p5 kind, p6 tuning, p7 place
instr 10
  itn:i = p6 * semitone(i(gtune))
  irg:i = i(grough)
  env:a = linseg:a(0, 0.012, 1, p3 - 0.05, 1, 0.038, 0)
  kup:k = expon:k(0.94, 0.05, 1) // the membrane needs a moment
  if p5 == 0 then       // car: two notes, a major third
  a1:a = vco2(0.5, 415 * itn * kup, 2, 0.32)
  a2:a = vco2(0.5, 520 * itn * kup, 2, 0.28)
  aout:a = tanh((a1 + a2) * (1 + irg * 4))
  aout = butterbp(aout, 1900, 2600)
  aout = aout * 1.5
  elseif p5 == 1 then   // truck: air through long trumpets
  a1 = vco2(0.4, 155 * itn * kup)
  a2 = vco2(0.4, 196 * itn * kup)
  a3:a = vco2(0.4, 233 * itn * kup)
  noi:a = rand:a(irg * 0.12, 2)
  aout = tanh((a1 + a2 + a3) * (1.3 + irg * 3) + noi)
  aout = butterlp(aout, 2400)
  elseif p5 == 2 then   // bicycle: a little bell, struck twenty times
  kst:k = linseg:k(26, 0.5, 12, 1, 12)
  acl:a = mpulse(1, 1 / kst)
  kon:k = linseg:k(1, 0.38, 1, 0.01, 0, 1, 0)
  acl = acl * kon
  a1 = mode(acl, 2150 * itn, 900)
  a2 = mode(acl, 2163 * itn, 900)
  a3 = mode(acl, 5620 * itn, 700)
  aout = (a1 + a2 * 0.8 + a3 * 1.2) * 0.035
  env = linseg:a(1, p3 - 0.1, 1, 0.1, 0)
  elseif p5 == 3 then   // a rubber ball and a brass horn: ah-oo-gah
  kgl:k = linseg:k(0.75, 0.12, 1.25, 0.16, 0.8, p3 - 0.28, 0.7)
  a1 = vco2(0.7, 290 * itn * kgl, 2, 0.2)
  aout = butterbp(a1, 900 * kgl, 500)
  aout = tanh(aout * (2 + irg * 6))
  elseif p5 == 4 then   // a truck backs up
  kgt:k = (frac(line:k(0, 1, 1) * 1.05) < 0.5 ? 1 : 0)
  kgt = portk(kgt, 0.003)
  a1 = vco2(0.5, 1240 * itn, 10)
  aout = butterlp(a1, 4500)
  aout = aout * kgt
  elseif p5 == 5 then   // your soup is ready
  kgt = (frac(line:k(0, 1, 1) * 1.4) < 0.55 ? 1 : 0)
  kgt = portk(kgt, 0.003)
  a1 = poscil:a(0.6, 2000 * itn)
  aout = a1 * kgt
  else                  // wrong answer
  a1 = vco2(0.5, 98 * itn)
  a2 = vco2(0.5, 104 * itn)
  aout = tanh((a1 + a2) * (2 + irg * 4))
  aout = butterlp(aout, 3000)
  endif
  aout = aout * env * p4 * 0.8
  gaL = gaL + aout * sqrt(1 - p7)
  gaR = gaR + aout * sqrt(p7)
endin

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
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()  // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  len:i = (i(gkind) == 2 ? 1.6 : (i(gkind) == 3 ? 0.75 : (i(gkind) == 4 ? 2.86 : (i(gkind) == 5 ? 2.14 : 0.25 + i(gpress) * 0.9))))
  event_i "i", 10, 0, len, amp, i(gkind), icps / 261.626, 0.5
  wait:k init 0.6
  wait = wait - ksmps / sr
  if gbeat == 1 && wait <= 0 then
  kc:k = random:k(0, gjam)
  kci:k = int(kc)
  kpt:k = 1 + (kci * 37 % 11 - 5) * 0.035
  kln:k = random:k(0.1, 0.35 + ganger * 1.3)
  kv:k = random:k(0.3, 1)
  kk:k = random:k(0, 1)
  event "i", 10, 0, kln, amp * kv * 0.7, (kk < 0.18 ? 1 : 0), kpt, frac(kci * 0.382 + 0.1)
  krs:k = random:k(0.15, 1.9)
  wait = krs * (1.25 - ganger)
  endif
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 6 + 0.5)
  press:k = Control("press", 4)
  gpress = press
  tune:k = Control("tune", 5)
  gtune = -12 + tune * 24
  rough:k = Control("rough", 6)
  grough = rough
  beat:k = Control("beat", 7)
  gbeat = int(beat * 1 + 0.5)
  jam:k = Control("jam", 8)
  gjam = 1 + jam * 5
  anger:k = Control("anger", 9)
  ganger = anger
  dist:k = Control("dist", 10)
  gdist = dist
  room:k = Control("room", 11)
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
