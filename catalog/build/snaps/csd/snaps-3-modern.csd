<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// snaps-3-modern.csd: Finished for the mix
// Step 3 of 3: Build finger snaps, claps and a whip. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.5, "size"
chnset 22, "cc_size"
chnset 0, "crowd"
chnset 23, "cc_crowd"
chnset 0.3, "loose"
chnset 24, "cc_loose"
chnset 0.5, "tone"
chnset 25, "cc_tone"
chnset 0.4, "body"
chnset 26, "cc_body"
chnset 0.2, "drive"
chnset 27, "cc_drive"
chnset 0.508, "tail"
chnset 28, "cc_tail"
chnset 0.25, "room"
chnset 14, "cc_room"
chnset 0, "gate"
chnset 15, "cc_gate"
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
gkind@global:k init int(kind * 3 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 6.25^size
crowd:i = chnget:i("crowd")
gcrowd@global:k init 1 + crowd * 11
loose:i = chnget:i("loose")
gloose@global:k init loose * 60
itone:i = chnget:i("tone")
gtone@global:k init 0.5 * 4^itone
body:i = chnget:i("body")
gbody@global:k init body
drive:i = chnget:i("drive")
gdrive@global:k init drive
tail:i = chnget:i("tail")
gtail@global:k init 0.05 * 60^tail
room:i = chnget:i("room")
groom@global:k init room
gate:i = chnget:i("gate")
ggate@global:k init int(gate * 1 + 0.5)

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

// one snap, clap or whip. p4 level, p5 kind, p6 place, p7 pitch
instr 10
  noi:a = rand:a(1, 2)
  if p5 == 0 then       // the finger hits the palm, and the palm is a small box
  acl:a = linseg:a(0, 0.0003, 1, 0.0015, 0, 1, 0)
  aen:a = expon:a(1, 0.035, 0.001)
  a1:a = reson(acl * noi + noi * aen * 0.08, 2150 * p7, 320, 1)
  a2:a = reson(acl * noi + noi * aen * 0.08, 3400 * p7, 650, 1)
  a3:a = poscil:a(aen * i(gbody) * 0.5, 1180 * p7)
  aout:a = a1 * 3.2 + a2 * 2 + a3 + acl * noi * 0.5
  elseif p5 == 1 then   // two palms, and the air between them
  acl = linseg:a(0, 0.0006, 1, 0.004, 0, 1, 0)
  aen = expon:a(1, 0.06, 0.001)
  aex:a = acl * noi + noi * aen * 0.25
  a1 = reson(aex, 1080 * p7, 420, 1)
  a2 = reson(aex, 2300 * p7, 900, 1)
  a3 = reson(aex, 520 * p7, 220, 1)
  aout = a1 * 1.9 + a2 * 1.3 + a3 * i(gbody) * 2.2 + acl * noi * 0.4
  else                  // the end of a whip is faster than sound
  ish:i = 0.16
  kx:k = linseg:k(0, ish, 1, 0.001, 0, 1, 0)
  asw:a = butterbp(noi, 500 + 2600 * kx * kx, 900)
  acl = linseg:a(0, ish, 0, 0.0002, 1.4, 0.001, -1, 0.001, 0, 1, 0)
  aen = expseg:a(0.001, ish, 0.001, 0.001, 1, 0.05, 0.001, 1, 0.001)
  a1 = butterhp(noi * aen, 1800 * p7)
  aout = asw * kx * kx * kx * 0.9 + acl * 2 + a1 * 1.6
  endif
  aout = aout * p4 * 0.75
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                 // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()  // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  inm:i = int(i(gcrowd) + 0.5)
  ik:i = 0
  while ik < inm do
  ild:i = random:i(0, 1)
  ild = (ik == 0 ? 0 : ild * i(gloose) / 1000)
  ipt:i = random:i(0.88, 1.14)
  ipl:i = random:i(0.1, 0.9)
  ilv:i = random:i(0.5, 1)
  ikd:i = (i(gkind) == 3 ? ik % 2:i(gkind))
  event_i "i", 10, ild, 0.5, amp * (ik == 0 ? 1 : ilv) / (inm^0.45), ikd, (ik == 0 ? 0.5 : ipl), i(gtone) * (ik == 0 ? 1 : ipt) * icps / 261.626 / i(gsize)^0.4
  ik = ik + 1
  od
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.4 * 6.25^size
  crowd:k = Control("crowd", 5)
  gcrowd = 1 + crowd * 11
  loose:k = Control("loose", 6)
  gloose = loose * 60
  ktone:k = Control("tone", 7)
  gtone = 0.5 * 4^ktone
  body:k = Control("body", 8)
  gbody = body
  drive:k = Control("drive", 9)
  gdrive = drive
  tail:k = Control("tail", 10)
  gtail = 0.05 * 60^tail
  room:k = Control("room", 11)
  groom = room
  gate:k = Control("gate", 12)
  ggate = int(gate * 1 + 0.5)
endin

instr 95                // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  kd:k = 1 + gdrive * 8
  aL = tanh(aL * kd) / (kd^0.6)
  aR = tanh(aR * kd) / (kd^0.6)
  arL:a, arR:a reverbsc aL, aR, 0.001^(0.045 / gtail), 9000
  loud:k = rms(aL + aR, 30)
  hold:k init 0
  hold = (loud > 0.02 ? 0.16 : hold - ksmps / sr)
  kgt:k = portk((hold > 0 ? 1 : 1 - ggate), 0.008)
  aL = aL + arL * groom * 1.4 * kgt
  aR = aR + arR * groom * 1.4 * kgt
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
