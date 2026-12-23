<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// swords-4-modern.csd: The duel
// Step 4 of 4: Build a sword fight. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.286, "size"
chnset 21, "cc_size"
chnset 0.696, "ring"
chnset 22, "cc_ring"
chnset 0.6, "edge"
chnset 23, "cc_edge"
chnset 0.6, "swing"
chnset 24, "cc_swing"
chnset 0.435, "swt"
chnset 25, "cc_swt"
chnset 0.4, "scrape"
chnset 26, "cc_scrape"
chnset 0, "act"
chnset 27, "cc_act"
chnset 0.559, "pace"
chnset 28, "cc_pace"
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
size:i = chnget:i("size")
gsize@global:k init 0.4 + size * 2.1
ring:i = chnget:i("ring")
gring@global:k init 0.05 * 120^ring
edge:i = chnget:i("edge")
gedge@global:k init edge
swing:i = chnget:i("swing")
gswing@global:k init swing
swt:i = chnget:i("swt")
gswt@global:k init 0.08 * 12.5^swt
scrape:i = chnget:i("scrape")
gscrape@global:k init scrape
act:i = chnget:i("act")
gact@global:k init int(act * 3 + 0.5)
pace:i = chnget:i("pace")
gpace@global:k init 0.3 * 20^pace
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// the modes of a bar that is thinner at one end
gblad@global:i = ftgen(20, 0, 16, -2, 1, 2.67, 3.94, 5.31, 7.12, 8.86, 10.9, 13.3, 15.1, 17.8, 20.4, 22.7)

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

// ten modes of a thin blade. p4 level, p5 size, p6 place
opcode Blade(aex:a, ksz:k, inum:i, iring:i):a
  rat:i = table:i(inum, 20)
  kf:k = limit:k(640 * rat / ksz, 60, 15000)
  kq:k = kf * iring * 0.4546 / (1 + inum * 0.25)
  mod:a = mode(aex, kf, kq)
  aout:a = mod * kf / sr * 4 * (inum < 3 ? 1 : 0.45 + i(gedge) * 0.9)
  if inum < 11 then
  anx:a = Blade(aex, ksz, inum + 1, iring)
  aout = aout + anx
  endif
  xout aout
endop

// two blades meet
instr 10
  clk:a = linseg:a(0, 0.0003, 1, 0.0012, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aex:a = clk + clk * noi * 0.6
  ijt:i = random:i(0.97, 1.03)
  a1:a = Blade(aex, p5, 0, i(gring))
  a2:a = Blade(aex, p5 * 1.17 * ijt, 0, i(gring) * 0.8) // the other one is not the same
  end:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0)
  aout:a = ((a1 + a2 * 0.8) * 0.2 + aex * 0.25) * p4 * end
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the blade cuts the air. p4 level, p5 size, p6 place
instr 11
  kx:k = linseg:k(0, p3, 1)
  fast:k = sin(kx * 3.14159)^3        // slow, fast, slow
  noi:a = rand:a(1, 2)
  a1:a = butterbp(noi, (500 + 2600 * fast) / p5, 500 + 900 * fast)
  aout:a = a1 * fast * p4 * 1.3
  kpan:k = p6 + (kx - 0.5) * 0.6
  kpan = limit:k(kpan, 0, 1)
  gaL = gaL + aout * sqrt(1 - kpan)
  gaR = gaR + aout * sqrt(kpan)
endin

// steel slides along steel. p4 level, p5 size, p6 place
instr 12
  kx:k = linseg:k(0, p3, 1)
  noi:a = dust2:a(0.6, 2500 + 5000 * kx)
  asl:a = butterbp(noi, 2500 + 3500 * kx, 3500)
  a1:a = Blade(noi * 0.05, p5 * (1.25 - 0.35 * kx), 0, 0.35)
  env:a = linseg:a(0, p3 * 0.15, 0.5, p3 * 0.75, 1, p3 * 0.1, 0)
  aout:a = (asl * 0.4 + a1 * 1.4) * env * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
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
  isz:i = i(gsize) * 261.626 / icps
  act:i = i(gact)
  if act == 0 || act == 3 then
  event_i "i", 11, 0, i(gswt), amp * i(gswing), isz, 0.4
  event_i "i", 10, i(gswt) * 0.55, i(gring) * 1.5 + 0.2, amp, isz, 0.5
  event_i "i", 12, i(gswt) * 0.6, 0.25, amp * i(gscrape) * 0.6, isz, 0.5
  elseif act == 1 then
  event_i "i", 12, 0, 0.75, amp * (0.3 + i(gscrape)), isz, 0.5
  event_i "i", 10, 0.7, i(gring) * 1.5 + 0.2, amp * 0.3, isz, 0.5
  elseif act == 2 then
  event_i "i", 11, 0, i(gswt), amp * (0.4 + i(gswing)), isz, 0.4
  endif
  wait:k init 0.8
  wait = wait - ksmps / sr
  if gact == 3 && wait <= 0 then
  kd:k = random:k(0, 1)
  ks:k = random:k(0.85, 1.2)
  kp:k = random:k(0.25, 0.75)
  kv:k = random:k(0.55, 1)
  event "i", 11, 0, gswt, amp * gswing * kv, isz * ks, kp
  if kd < 0.72 then
  event "i", 10, gswt * 0.55, gring * 1.2 + 0.2, amp * kv, isz * ks, kp
  endif
  if kd > 0.5 && kd < 0.72 then
  event "i", 12, gswt * 0.6, 0.35, amp * gscrape * kv, isz * ks, kp
  endif
  krs:k = random:k(0.5, 1.6)
  wait = krs / gpace + (kd > 0.93 ? 1.5 : 0)
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 3)
  gsize = 0.4 + size * 2.1
  ring:k = Control("ring", 4)
  gring = 0.05 * 120^ring
  edge:k = Control("edge", 5)
  gedge = edge
  swing:k = Control("swing", 6)
  gswing = swing
  swt:k = Control("swt", 7)
  gswt = 0.08 * 12.5^swt
  scrape:k = Control("scrape", 8)
  gscrape = scrape
  act:k = Control("act", 9)
  gact = int(act * 3 + 0.5)
  pace:k = Control("pace", 10)
  gpace = 0.3 * 20^pace
  dist:k = Control("dist", 11)
  gdist = dist
  room:k = Control("room", 12)
  groom = room
endin

instr 95                              // the output for all notes together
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
