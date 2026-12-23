<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// balls-2-modern.csd: Down the stairs of time
// Step 2 of 3: Build bouncing balls. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.674, "drop"
chnset 22, "cc_drop"
chnset 0.708, "jump"
chnset 23, "cc_jump"
chnset 0.6, "hard"
chnset 24, "cc_hard"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 5 + 0.5)
drop:i = chnget:i("drop")
gdrop@global:k init 0.1 * 40^drop
jump:i = chnget:i("jump")
gjump@global:k init 0.3 + jump * 0.65
hard:i = chnget:i("hard")
ghard@global:k init hard

// the function tables
// each ball: body in HZ, its length, click in HZ, how much click
gball@global:i = ftgen(20, 0, 32, -2, 92, 0.13, 620, 0.35, 1080, 0.02, 3900, 1, 210, 0.05, 1300, 0.6, 3400, 0.03, 6900, 1.2, 900, 0.018, 4300, 1, 48, 0.25, 380, 0.5)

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

// one bounce. p4 level, p5 kind, p6 place, p7 size
instr 10
  ifb:i = table:i(p5 * 4, 20)
  iln:i = table:i(p5 * 4 + 1, 20)
  ifc:i = table:i(p5 * 4 + 2, 20)
  icl:i = table:i(p5 * 4 + 3, 20)
  kf:k = expon:k(ifb * 1.35 * p7, iln * 0.5, ifb * p7)
  aen:a = expon:a(1, iln * 2.2, 0.001)
  abd:a = poscil:a(aen, kf)
  acl:a = linseg:a(0, 0.0003, 1, 0.0012 + 0.004 * (1 - i(ghard)), 0, 1, 0)
  noi:a = rand:a(1, 2)
  am1:a = mode(acl, ifc * p7, 9)
  am2:a = mode(acl, ifc * 2.31 * p7, 12)
  arg poscil    aen * aen * (p5 == 0 ? 0.35 : 0.05), ifb * 8.4 * p7 // the air inside a basketball rings
  aout:a = (abd + arg + ((am1 + am2 * 0.7) * ifc / sr * 2 + acl * noi * 0.4) * icl * (0.4 + i(ghard) * 0.9)) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  iv:i = sqrt(2 * 9.81 * i(gdrop))    // the speed when it hits the floor
  iw:i = 0
  ilv:i = 1
  ik:i = 0
  while ik < 40 && ilv > 0.015 do
  event_i "i", 10, iw, 0.6, amp * ilv, i(gkind), 0.5 + ik * 0.008, icps / 261.626
  iv = iv * i(gjump)                  // it loses the same part every time
  iw = iw + 2 * iv / 9.81             // so long is it in the air
  ilv = ilv * i(gjump)^1.4
  ik = ik + 1
  od
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 5 + 0.5)
  drop:k = Control("drop", 4)
  gdrop = 0.1 * 40^drop
  jump:k = Control("jump", 5)
  gjump = 0.3 + jump * 0.65
  hard:k = Control("hard", 6)
  ghard = hard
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
