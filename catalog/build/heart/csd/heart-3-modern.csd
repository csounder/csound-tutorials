<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// heart-3-modern.csd: Where are you?
// Step 3 of 3: Build a heartbeat. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.393, "bpm"
chnset 21, "cc_bpm"
chnset 0.6, "strong"
chnset 22, "cc_strong"
chnset 0.7, "second"
chnset 23, "cc_second"
chnset 0.15, "uneven"
chnset 24, "cc_uneven"
chnset 0, "breath"
chnset 25, "cc_breath"
chnset 0.2, "blood"
chnset 26, "cc_blood"
chnset 1, "where"
chnset 27, "cc_where"
chnset 0, "fear"
chnset 28, "cc_fear"
chnset 0.15, "dist"
chnset 14, "cc_dist"
chnset 0.2, "room"
chnset 15, "cc_room"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
bpm:i = chnget:i("bpm")
gbpm@global:k init 35 * 5.42857^bpm
strong:i = chnget:i("strong")
gstrong@global:k init strong
second:i = chnget:i("second")
gsecond@global:k init second
uneven:i = chnget:i("uneven")
guneven@global:k init uneven
breath:i = chnget:i("breath")
gbreath@global:k init breath
blood:i = chnget:i("blood")
gblood@global:k init blood
where:i = chnget:i("where")
gwhere@global:k init int(where * 2 + 0.5)
fear:i = chnget:i("fear")
gfear@global:k init fear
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

// one valve closes. p4 level, p5 pitch
instr 10
  kf:k = expon:k(p5 * 1.5, 0.06, p5)
  aen:a = linseg:a(0, 0.008, 1, 0.05, 0.35, p3 - 0.058, 0)
  a1:a = poscil:a(aen, kf)
  noi:a = rand:a(1, 2)
  at:a = butterlp(noi * aen, 160)
  acl:a = expon:a(1, 0.012, 0.001)
  at2:a = butterbp(noi * acl, 420, 300)
  aout:a = (tanh(a1 * (1.3 + gstrong * 3)) * 0.8 + at * 1.4 + at2 * (gwhere == 1 ? 1.2 : 0.15)) * p4
  gaL = gaL + aout
  gaR = gaR + aout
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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  kwt:k init 0
  kwt = kwt - ksmps / sr
  kbp:k = gbpm * (1 + gfear * 0.9)
  if kwt <= 0 then
  kv:k = random:k(0.85, 1)
  event "i", 10, 0, 0.2, amp * (0.5 + gstrong * 0.5) * kv, 46 * kcps / 261.626
  kgp:k = 0.3 * (60 / kbp)^0.45       // the first pause hardly changes. the second one does
  event "i", 10, kgp, 0.15, amp * gsecond * 0.75 * kv, 62 * kcps / 261.626
  kr1:k = random:k(-1, 1)
  kwt = 60 / kbp * (1 + kr1 * guneven * 0.25)
  endif
  noi:a = rand:a(1, 2)
  apk:a = pinker()
  kpl:k = portk((kwt > 60 / kbp * 0.65 ? 1 : 0), 0.07)
  abl:a = butterbp(apk, 180 + 140 * kpl, 160)
  abl = abl * (0.25 + kpl) * gblood * 2.4 // the blood rushes
  kbr:k = 0.24 * (1 + gfear * 1.8)
  kph:k = phasor:k(kbr)
  kin:k = (kph < 0.4 ? sin(kph / 0.4 * 3.14159) : 0)
  kou:k = (kph > 0.46 ? sin((kph - 0.46) / 0.54 * 3.14159)^1.4 : 0)
  ab1:a = butterbp(noi, 1500, 1100)   // IN
  ab2:a = butterbp(noi, 750, 800)     // and out
  abr:a = (ab1 * kin * 0.7 + ab2 * kou) * gbreath * 0.6
  ksh:k = randomi:k(0.5, 1.2, 9, 3)
  abr = abr * (1 - gfear * 0.5 + gfear * 0.5 * ksh)
  env:k = linsegr:k(0, 0.1, 1, 1, 1, 0.2, 0)
  gaL = gaL + (abl + abr) * env * amp
  gaR = gaR + (abl + abr) * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  bpm:k = Control("bpm", 3)
  gbpm = 35 * 5.42857^bpm
  strong:k = Control("strong", 4)
  gstrong = strong
  second:k = Control("second", 5)
  gsecond = second
  uneven:k = Control("uneven", 6)
  guneven = uneven
  breath:k = Control("breath", 7)
  gbreath = breath
  blood:k = Control("blood", 8)
  gblood = blood
  where:k = Control("where", 9)
  gwhere = int(where * 2 + 0.5)
  fear:k = Control("fear", 10)
  gfear = fear
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  kcf:k = (gwhere == 0 ? 190 : (gwhere == 1 ? 900 : 9000))
  aL = butterlp(aL, kcf)
  aR = butterlp(aR, kcf)
  kgn:k = (gwhere == 0 ? 1.7 : (gwhere == 1 ? 1.2 : 1))
  aL, aR Place aL * kgn, aR * kgn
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
