<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// fight-1-modern.csd: Three layers
// Step 1 of 3: Build a fist fight. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.6, "hard"
chnset 22, "cc_hard"
chnset 0.5, "swing"
chnset 23, "cc_swing"
chnset 0.3, "bone"
chnset 24, "cc_bone"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 4 + 0.5)
hard:i = chnget:i("hard")
ghard@global:k init hard
swing:i = chnget:i("swing")
gswing@global:k init swing
bone:i = chnget:i("bone")
gbone@global:k init bone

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

// the hit. p4 level, p5 weight, p6 place, p7 kind
instr 10
  noi:a = rand:a(1, 2)
  acl:a = linseg:a(0, 0.0005, 1, 0.003, 0, 1, 0)
  kf:k = expon:k((p7 == 2 ? 260 : 150) / p5, 0.07, (p7 == 2 ? 170 : 52) / p5)
  aen:a = expon:a(1, (p7 == 1 ? 0.2 : 0.11) * p5, 0.001)
  abd:a = poscil:a(aen, kf)                               // the body
  asm:a = expon:a(1, 0.045 * p5, 0.001)
  ame:a = butterbp(noi * asm, (p7 == 2 ? 1700 : 650) / p5, 900) // the leather
  adu:a = expon:a(1, 0.07, 0.001)
  abn:a = dust2:a(1, 260)                                 // the cabbage
  abn = abn * adu
  abn = butterbp(abn, 1500, 1600)
  aout:a = (abd * (p7 == 2 ? 0.3 : 1) + ame * 1.8 + acl * noi * (0.3 + ghard) + abn * gbone * 3) * p4
  aout = tanh(aout * (1.2 + ghard * 2))
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the swing before it. p4 level, p5 weight, p6 place
instr 11
  kx:k = line:k(0, p3, 1)
  ks:k = kx * kx * (1 - kx) * 6.7
  noi:a = rand:a(1, 2)
  aout:a = butterbp(noi, (300 + 1100 * ks) / p5, 450)
  aout = aout * ks * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  isz:i = 261.626 / icps
  event_i "i", 11, 0, 0.17, amp * i(gswing), isz, 0.35
  event_i "i", 10, 0.13, 0.5, amp, isz, 0.5, (i(gact) > 2 ? 0:i(gact))
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 4 + 0.5)
  hard:k = Control("hard", 4)
  ghard = hard
  swing:k = Control("swing", 5)
  gswing = swing
  bone:k = Control("bone", 6)
  gbone = bone
endin

instr 95                                                  // the output for all notes together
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
