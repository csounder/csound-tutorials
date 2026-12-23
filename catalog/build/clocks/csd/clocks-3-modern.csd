<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// clocks-3-modern.csd: On the square
// Step 3 of 3: Build clocks and bells. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "kind"
chnset 21, "cc_kind"
chnset 0.6, "tick"
chnset 22, "cc_tick"
chnset 0.333, "tempo"
chnset 23, "cc_tempo"
chnset 0.25, "strike"
chnset 24, "cc_strike"
chnset 0.67, "ring"
chnset 25, "cc_ring"
chnset 1, "minor"
chnset 26, "cc_minor"
chnset 0.5, "beat"
chnset 27, "cc_beat"
chnset 0.595, "between"
chnset 28, "cc_between"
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
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
tick:i = chnget:i("tick")
gtick@global:k init tick
itempo:i = chnget:i("tempo")
gtempo@global:k init 0.5 * 8^itempo
strike:i = chnget:i("strike")
gstrike@global:k init strike * 12
ring:i = chnget:i("ring")
gring@global:k init 0.3 * 66.6667^ring
minor:i = chnget:i("minor")
gminor@global:k init minor
beat:i = chnget:i("beat")
gbeat@global:k init beat
between:i = chnget:i("between")
gbetween@global:k init 0.3 * 16.6667^between
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
// five clocks: ticks in a second, size of the case in HZ, bell in HZ, level of the bell
gclk@global:i = ftgen(20, 0, 32, -2, 5, 5200, 0, 0, 2, 1900, 1050, 0.5, 1, 620, 311, 1, 1.35, 1150, 700, 0.7, 0.5, 260, 196, 1.3)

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

// one tick. p4 level, p5 case, p6 tick or tock
instr 10
  acl:a = linseg:a(0, 0.0002, 1, 0.0008, 0, 0.004, 0, 0.0002, 0.4, 0.0008, 0, 1, 0) // the tooth falls, and bounces
  ifr:i = p5 * (p6 == 1 ? 1 : 0.86)
  a1:a = mode(acl, ifr, 11)
  a2:a = mode(acl, ifr * 2.37, 16)
  a3:a = mode(acl, ifr * 4.1, 20)
  noi:a = rand:a(1, 2)
  aout:a = ((a1 + a2 * 0.9 + a3 * 0.7) * ifr / sr * 7 + acl * noi * 0.3) * p4
  gaL = gaL + aout * 0.9
  gaR = gaR + aout * 0.8
endin

// one partial: level, length, frequency
opcode Partial(ilv:i, iln:i, ifr:i):a
  env:a = expon:a(1, i(gring) * iln * 2, 0.001)
  aout:a = poscil:a(ilv * env, ifr)
  xout aout
endop

// the cuckoo: two pipes and a bellows. p4 level, p5 frequency
instr 12
  env:a = linseg:a(0, 0.03, 1, p3 - 0.09, 0.9, 0.06, 0)
  a1:a = poscil:a(env, p5)
  a2:a = poscil:a(env * 0.1, p5 * 3)
  noi:a = rand:a(env * 0.3, 2)
  abr:a = reson(noi, p5, 90, 1)
  aout:a = (a1 + a2 + abr) * p4 * 0.4
  gaL = gaL + aout
  gaR = gaR + aout
endin

// a bell after jean-claude risset, 1969. p4 level, p5 frequency
instr 11
  idu:i = i(gring)
  ith:i = 1.25 - 0.05 * i(gminor)     // the third of a church bell is minor
  ibt:i = i(gbeat) * 1.6
  a1:a = Partial(1, 1, p5 * 0.5)
  a2:a = Partial(0.67, 0.9, p5 * 0.5 + ibt * 0.6)
  a3:a = Partial(1, 0.65, p5)
  a4:a = Partial(1.6, 0.55, p5 + ibt)
  a5:a = Partial(2.2, 0.32, p5 * ith)
  a6:a = Partial(1.7, 0.35, p5 * 1.5)
  a7:a = Partial(1.4, 0.25, p5 * 2)
  a8:a = Partial(1.3, 0.2, p5 * 2.51)
  a9:a = Partial(1.1, 0.15, p5 * 3.01)
  a10:a = Partial(1, 0.1, p5 * 4.1)
  noi:a = rand:a(1, 2)
  ast:a = expon:a(1, 0.012, 0.001)
  aout:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10) * 0.09 + ast * noi * 0.12
  aout = aout * p4
  gaL = gaL + aout
  gaR = gaR + aout * 0.92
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
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  ikn:i = i(gkind)
  ibl:i = table:i(ikn * 4 + 2, 20)
  ibv:i = table:i(ikn * 4 + 3, 20)
  inm:i = int(i(gstrike) + 0.5)
  ik:i = 0
  while ik < inm && ibv > 0 do
  iwn:i = 0.3 + ik * i(gbetween)
  if ikn == 3 then
  event_i "i", 12, iwn, 0.26, amp, 740 * icps / 261.626
  event_i "i", 12, iwn + 0.38, 0.34, amp, 587 * icps / 261.626
  else
  event_i "i", 11, iwn, i(gring) * 2, amp * ibv, ibl * icps / 261.626
  endif
  ik = ik + 1
  od
  krt:k = table:k(gkind * 4, 20)
  kcs:k = table:k(gkind * 4 + 1, 20)
  ktk:k = metro(krt * gtempo)
  ktc:k init 0
  if ktk == 1 then
  ktc = 1 - ktc
  event "i", 10, 0, 0.15, amp * gtick, kcs * kcps / 261.626, ktc
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  tick:k = Control("tick", 4)
  gtick = tick
  ktempo:k = Control("tempo", 5)
  gtempo = 0.5 * 8^ktempo
  strike:k = Control("strike", 6)
  gstrike = strike * 12
  ring:k = Control("ring", 7)
  gring = 0.3 * 66.6667^ring
  minor:k = Control("minor", 8)
  gminor = minor
  beat:k = Control("beat", 9)
  gbeat = beat
  between:k = Control("between", 10)
  gbetween = 0.3 * 16.6667^between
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
