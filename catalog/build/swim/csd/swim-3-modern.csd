<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// swim-3-modern.csd: Swimming
// Step 3 of 3: Build swimming and a dive into the pool. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "act"
chnset 21, "cc_act"
chnset 0.537, "size"
chnset 22, "cc_size"
chnset 0.3, "clean"
chnset 23, "cc_clean"
chnset 0.6, "under"
chnset 24, "cc_under"
chnset 0.518, "stroke"
chnset 25, "cc_stroke"
chnset 0.5, "kick"
chnset 26, "cc_kick"
chnset 0.4, "breath"
chnset 27, "cc_breath"
chnset 0.5, "bub"
chnset 28, "cc_bub"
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
act:i = chnget:i("act")
gact@global:k init int(act * 2 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.2 * 20^size
clean:i = chnget:i("clean")
gclean@global:k init clean
under:i = chnget:i("under")
gunder@global:k init under
stroke:i = chnget:i("stroke")
gstroke@global:k init 0.3 * 8.33333^stroke
kick:i = chnget:i("kick")
gkick@global:k init kick
breath:i = chnget:i("breath")
gbreath@global:k init breath
bub:i = chnget:i("bub")
gbub@global:k init bub
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
ghead@global:k init 0
gaU@global:a init 0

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

// water flies. p4 level, p5 size, p6 place
instr 10
  noi:a = rand:a(1, 2)
  aen:a = linseg:a(0, 0.006, 1, p3 * 0.12, 0.5, p3 * 0.88 - 0.006, 0)
  aen = aen * aen
  kcf:k = expseg:k(5200 / p5^0.4, p3, 1400 / p5^0.3)
  a1:a = butterlp(noi, kcf)
  a1 = butterhp(a1, 250 / p5^0.4)
  adr:a = dust2:a(1, 300)
  adr = adr * aen
  adr = reson(adr, 2600, 1100, 1)
  aout:a = (a1 * aen * 1.3 + adr * 2.5) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// one bubble. p4 level, p5 frequency, p6 place
instr 11
  aen:a = expon:a(1, p3, 0.001)
  aat:a = linseg:a(0, 0.002, 1, 1, 1)
  kf:k = linseg:k(p5, p3, p5 * 1.45)
  aout:a = poscil:a(aen * aat * p4, kf)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the hole closes. p4 level, p5 size
instr 12
  kf:k = expseg:k(170 / p5^0.5, 0.05, 75 / p5^0.5, p3, 130 / p5^0.5)
  aen:a = linseg:a(0, 0.015, 1, p3 * 0.3, 0.4, p3 * 0.7 - 0.015, 0)
  a1:a = poscil:a(aen, kf)
  a2:a = poscil:a(aen * aen * 0.4, kf * 2.1)
  aout:a = tanh((a1 + a2) * 1.6) * p4
  gaL = gaL + aout * 0.9
  gaR = gaR + aout
  gaU = gaU + aout * 0.3
endin

// the head is under water for a while
instr 13
  khd:k = linseg:k(0, 0.05, 1, p3 - 0.35, 1, 0.3, 0)
  ghead = khd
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

// a stroke of the arm. p4 level, p5 size, p6 place
instr 14
  noi:a = rand:a(1, 2)
  kx:k = line:k(0, p3, 1)
  ken:k = sin(kx * 3.14159)
  kcf:k = 500 + 1500 * ken^2
  a1:a = butterbp(noi, kcf / p5^0.3, 900)
  aout:a = a1 * ken * ken * p4 * 0.9
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a breath. p4 level
instr 15
  noi:a = rand:a(1, 2)
  aen:a = linseg:a(0, p3 * 0.6, 1, p3 * 0.4, 0)
  a1:a = butterbp(noi, 1500, 1400)
  aout:a = a1 * aen * p4 * 0.6
  gaL = gaL + aout
  gaR = gaR + aout
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  isz:i = 261.626 / icps
  isz = isz * i(gsize)
  if i(gact) == 0 then
  event_i "i", 10, 0, 0.7 * isz^0.4, amp, isz, 0.5
  inb:i = int(i(gbub) * 40)
  ik:i = 0
  while ik < inb do                   // drops and bubbles
  i1:i = random:i(0, 1)
  ifb:i = random:i(300, 2200)
  ilv:i = random:i(0.05, 0.3)
  ipl:i = random:i(0.15, 0.85)
  event_i "i", 11, 0 + 0.05 + i1 * i1 * 1.3, 22 / ifb + 0.02, amp * ilv, ifb / isz^0.3, ipl
  ik = ik + 1
  od
  elseif i(gact) == 1 then
  event_i "i", 10, 0, 0.6 * isz^0.4, amp * (1.1 - i(gclean)), isz, 0.5
  event_i "i", 12, 0.07, 0.55 * isz^0.3, amp * (1.2 - i(gclean) * 0.8), isz
  event_i "i", 13, 0.1, 2.2, 1
  inb = int(i(gbub) * 40)
  ik = 0
  while ik < inb do                   // drops and bubbles
  i1 = random:i(0, 1)
  ifb = random:i(300, 2200)
  ilv = random:i(0.05, 0.3)
  ipl = random:i(0.15, 0.85)
  event_i "i", 11, 0.2 + 0.05 + i1 * i1 * 1.3, 22 / ifb + 0.02, amp * ilv, ifb / isz^0.3, ipl
  ik = ik + 1
  od
  endif
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gact == 2 && wait <= 0 then
  arm:k init 1
  kcn:k init 0
  arm = -arm
  kcn = kcn + 1
  event "i", 10, 0, 0.28, amp * 0.45, gsize * 0.4, 0.5 + 0.25 * arm
  event "i", 14, 0.06, 0.5 / gstroke, amp * 0.8, gsize, 0.5 + 0.2 * arm
  kj:k = 0
  while kj < 3 do
  event "i", 10, (kj + 0.4) / 3 / gstroke, 0.14, amp * 0.28 * gkick, gsize * 0.6, 0.5 + 0.08 * arm
  event "i", 11, (kj + 0.5) / 3 / gstroke, 0.06, amp * 0.25 * gbub, 420 + 130 * kj, 0.5
  kj = kj + 1
  od
  if kcn % 3 == 0 then
  event "i", 15, 0.1, 0.4, amp * gbreath
  endif
  wait = 1 / gstroke
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 2 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.2 * 20^size
  clean:k = Control("clean", 5)
  gclean = clean
  under:k = Control("under", 6)
  gunder = under
  stroke:k = Control("stroke", 7)
  gstroke = 0.3 * 8.33333^stroke
  kick:k = Control("kick", 8)
  gkick = kick
  breath:k = Control("breath", 9)
  gbreath = breath
  bub:k = Control("bub", 10)
  gbub = bub
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  kun:k = portk(ghead * gunder, 0.07) // your head is under water
  aL = butterlp(aL, 18000 * (0.025^kun))
  aR = butterlp(aR, 18000 * (0.025^kun))
  aL, aR Place aL, aR
  outs tanh(aL * (1 + kun)), tanh(aR * (1 + kun))
  gaL = 0
  gaR = 0
  gaU = 0
endin

</CsInstruments>
<CsScore>
// THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
