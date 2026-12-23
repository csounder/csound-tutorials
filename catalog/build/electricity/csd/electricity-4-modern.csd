<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// electricity-4-modern.csd: The laboratory
// Step 4 of 4: Build electricity: hum, sizzle and a Tesla coil. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "act"
chnset 21, "cc_act"
chnset 0.6, "volts"
chnset 22, "cc_volts"
chnset 1, "mains"
chnset 23, "cc_mains"
chnset 0.5, "buzz"
chnset 24, "cc_buzz"
chnset 0.6, "spark"
chnset 25, "cc_spark"
chnset 0.5, "sizz"
chnset 26, "cc_sizz"
chnset 0.5, "arc"
chnset 27, "cc_arc"
chnset 0.3, "wild"
chnset 28, "cc_wild"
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
act:i = chnget:i("act")
gact@global:k init int(act * 3 + 0.5)
volts:i = chnget:i("volts")
gvolts@global:k init volts
mains:i = chnget:i("mains")
gmains@global:k init int(mains * 1 + 0.5)
ibuzz:i = chnget:i("buzz")
gkbuzz@global:k init ibuzz
spark:i = chnget:i("spark")
gspark@global:k init spark
sizz:i = chnget:i("sizz")
gsizz@global:k init sizz
arc:i = chnget:i("arc")
garc@global:k init arc
wild:i = chnget:i("wild")
gwild@global:k init wild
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

// a transformer
opcode Hum():a
  kfr:k = (gmains == 0 ? 50 : 60)
  a1:a = poscil:a(0.35, kfr * 2)  // the iron is pulled twice in every period
  a2:a = poscil:a(0.16, kfr * 4)
  a3:a = poscil:a(0.1 * gkbuzz, kfr * 6)
  ab:a = vco2(0.3 * gkbuzz * gvolts, kfr * 2, 2, 0.06)
  ab = butterbp(ab, 1400, 1800)
  aout:a = (a1 + a2 + a3) * (0.4 + gvolts * 0.6) + ab * 1.4
  xout aout
endop

// the air breaks
opcode Sparks():a
  kmn:k = (gmains == 0 ? 100 : 120)
  kjt:k = jspline:k(gwild * 0.8, 3, 12)
  kon:k = portk((kjt > -0.25 ? 1 : 0), 0.003)
  noi:a = rand:a(1, 2)
  aph:a = phasor:a(kmn)
  agt:a = (1 - aph)^6  // it lights up twice in every period and goes out again
  asz:a = butterhp(noi * agt, 2800)
  acr:a = dust2:a(1, 12 + 380 * gspark * gvolts)
  ac2:a = butterbp(acr, 3800, 5000)
  abg:a = dust2:a(1, 2.5 * gspark + 0.01)
  ab2:a = reson(abg, 1500, 1200, 1)
  aout:a = asz * gsizz * 0.6 * kon * (0.3 + gvolts) + ac2 * gspark * 3 + ab2 * gspark * 14
  xout aout
endop

// a tesla coil that plays notes
opcode Coil(kcps:k):a
  kjt:k = jspline:k(gwild * 0.02, 4, 15)
  kfr:k = kcps * (1 + kjt)
  apl:a = mpulse(1, 1 / kfr)         // every period is one lightning bolt
  noi:a = rand:a(1, 2)
  aev:a = follow2(apl, 0.00005, 0.0006 + 0.002 * garc)
  abt:a = aev * (0.4 + noi * 0.9)
  kbr:k = randomh:k(0.55, 1, 40, 3)  // the arc looks for a new way
  abt = abt * kbr
  a1:a = butterhp(abt, 300)
  a2:a = butterbp(abt, 2600, 2600)
  aout:a = tanh((a1 * 1.1 + a2 * 1.6) * (1.2 + gvolts * 3))
  atr:a = vco2(0.16 * garc, kfr, 2, 0.05)
  aout = aout * 0.8 + atr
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
  ahm:a = Hum()
  asp:a = Sparks()
  aco:a = Coil(kcps)
  kh:k = (gact == 0 ? 1 : (gact == 1 ? 0.4 : (gact == 2 ? 0.08 : 0.5)))
  ks:k = (gact == 0 ? 0 : (gact == 1 ? 1 : (gact == 2 ? 0.15 : 0.8)))
  kc:k = (gact == 2 ? 1 : (gact == 3 ? 0.35 : 0))
  aout:a = ahm * kh + asp * ks + aco * kc
  env:k = madsr:k(0.004, 0.1, 1, 0.08)
  kpn:k = jspline:k(0.4, 0.5, 4)
  gaL = gaL + (ahm * kh + asp * ks * (0.5 - kpn) * 1.4 + aco * kc) * env * amp
  gaR = gaR + (ahm * kh + asp * ks * (0.5 + kpn) * 1.4 + aco * kc) * env * amp
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 3 + 0.5)
  volts:k = Control("volts", 4)
  gvolts = volts
  mains:k = Control("mains", 5)
  gmains = int(mains * 1 + 0.5)
  kbuzz:k = Control("buzz", 6)
  gkbuzz = kbuzz
  spark:k = Control("spark", 7)
  gspark = spark
  sizz:k = Control("sizz", 8)
  gsizz = sizz
  arc:k = Control("arc", 9)
  garc = arc
  wild:k = Control("wild", 10)
  gwild = wild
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
