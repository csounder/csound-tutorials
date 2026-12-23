<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// explosions-3-modern.csd: It falls, and the ears ring
// Step 3 of 3: Build explosions and bombs. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "size"
chnset 21, "cc_size"
chnset 0.7, "sub"
chnset 22, "cc_sub"
chnset 0.5, "fire"
chnset 23, "cc_fire"
chnset 0, "suck"
chnset 24, "cc_suck"
chnset 0.5, "debris"
chnset 25, "cc_debris"
chnset 0, "ring"
chnset 26, "cc_ring"
chnset 0, "fall"
chnset 27, "cc_fall"
chnset 0.291, "km"
chnset 28, "cc_km"
chnset 0.5, "room"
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
size:i = chnget:i("size")
gsize@global:k init 0.2 * 25^size
sub:i = chnget:i("sub")
gsub@global:k init sub
fire:i = chnget:i("fire")
gfire@global:k init fire
suck:i = chnget:i("suck")
gsuck@global:k init suck
debris:i = chnget:i("debris")
gdebris@global:k init debris
ring:i = chnget:i("ring")
gring@global:k init ring
fall:i = chnget:i("fall")
gfall@global:k init fall * 4
ikm:i = chnget:i("km")
gkkm@global:k init 0.02 * 250^ikm
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gaE@global:a init 0     // what only you hear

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

// the blast. p4 level, p5 size
instr 10
  len:i = 1.1 * p5^0.7
  noi:a = rand:a(1, 2)
  no2:a = rand:a(1, 2)
  hit:a = linseg:a(0, 0.001, 1, 0.02 * p5^0.5, 0.35, 0.1, 0.3, 1, 0.3)
  env:a = expon:a(1, len, 0.002)
  kcf:k = expseg:k(9000, 0.06, 2200 / p5^0.3, len, 90)
  a1:a = butterlp(noi, kcf)
  a2:a = butterlp(no2, kcf)
  kfs:k = expon:k(95 / p5^0.35, len * 0.8, 20)
  sub:a = poscil:a(1, kfs)
  aeS:a = expon:a(1, len * 1.1, 0.002)
  acr:a = dust2:a(1, 700)
  afr:a = butterbp(noi * 0.5 + acr * 2.5, 1300, 1700)
  kfl:k = randomi:k(0.2, 1, 14, 3)
  efr:a = linseg:a(0, 0.08, 1, len * 0.5, 0.5, len * 0.5, 0, 1, 0)
  afr = afr * kfl * efr * gfire
  aL:a = tanh((a1 * hit * 3.4 * env + sub * aeS * gsub * 1.5 + afr) * 1.6) * p4
  aR:a = tanh((a2 * hit * 3.4 * env + sub * aeS * gsub * 1.5 + afr) * 1.6) * p4
  end:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0)
  gaL = gaL + aL * end
  gaR = gaR + aR * end
endin

// it breathes in. p4 level, p5 size
instr 11
  kx:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  a1:a = butterbp(noi, 300 + 3500 * kx^3, 200 + 1200 * kx)
  aout:a = a1 * kx^4 * p4 * 0.9
  gaL = gaL + aout
  gaR = gaR + aout * 0.9
endin

// one stone comes down. p4 level, p5 pitch, p6 place
instr 12
  clk:a = mpulse(1, 0)
  a1:a = mode(clk, p5, 13)
  a2:a = mode(clk, p5 * 2.71, 11)
  noi:a = rand:a(1, 2)
  asn:a = expon:a(1, 0.02, 0.001)
  aout:a = ((a1 + a2 * 0.6) * p5 / sr * 6 + noi * asn * 0.25) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a bomb falls: the whistle goes down, because it falls away from the plane, not toward you
instr 13
  kf:k = expseg:k(2300, p3, 650)
  kvb:k = poscil:k(12, 6)
  aw:a = poscil:a(0.35, kf + kvb)
  noi:a = rand:a(1, 2)
  awn:a = reson(noi, kf, 90, 2)
  env:a = linseg:a(0, p3 * 0.15, 0.3, p3 * 0.84, 1, 0.01, 0)
  aout:a = (aw + awn * 0.5) * env * p4 * 0.5
  gaL = gaL + aout
  gaR = gaR + aout
endin

// your ears afterward
instr 14
  env:a = linseg:a(0, 0.3, 1, p3 - 2.3, 0.5, 2, 0)
  a1:a = poscil:a(env * 0.06, 3950)
  a2:a = poscil:a(env * 0.04, 4010)
  gaE = gaE + (a1 + a2) * p4
endin

// the landscape
opcode World(aiL:a, aiR:a):(a,a)
  kcf:k = 18000 / (1 + gkkm * 8)
  aL:a = butterlp(aiL, kcf)
  aR:a = butterlp(aiR, kcf)
  adL:a = vdelay3(aL, 170 + gkkm * 120, 1500)
  adR:a = vdelay3(aR, 260 + gkkm * 170, 1500)
  arL:a, arR:a reverbsc aL + adR * 0.4, aR + adL * 0.4, 0.93, 2600
  aoL:a = aL + arL * groom * 0.8 + adL * groom * 0.35
  aoR:a = aR + arR * groom * 0.8 + adR * groom * 0.35
  xout aoL, aoR
endop

instr 1                 // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.9)
  bend:k = pchbend:k()  // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  isz:i = i(gsize) * 261.626 / icps
  beg:i = i(gfall)
  if i(gsuck) > 0.03 then
  event_i "i", 11, beg, i(gsuck), amp, isz
  endif
  beg = beg + i(gsuck)
  event_i "i", 10, beg, 1.4 * isz^0.7, amp, isz
  num:i = int(i(gdebris) * 45 * isz^0.4)
  ik:i = 0
  while ik < num do     // the stones
  when:i = random:i(0.25, 1)
  when = beg + 0.3 + when^2 * 2.6 * isz^0.5
  ifr:i = random:i(300, 2600)
  ipan:i = random:i(0, 1)
  ilv:i = random:i(0.05, 0.5)
  event_i "i", 12, when, 0.15, amp * ilv, ifr / isz^0.25, ipan
  ik = ik + 1
  od
  if i(gfall) > 0.1 then
  event_i "i", 13, 0, i(gfall), amp * 0.7, 0
  endif
  if i(gring) > 0.02 then
  event_i "i", 14, beg + 0.05, 6, i(gring) * amp, 0
  endif
endin

instr 90                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 3)
  gsize = 0.2 * 25^size
  sub:k = Control("sub", 4)
  gsub = sub
  fire:k = Control("fire", 5)
  gfire = fire
  suck:k = Control("suck", 6)
  gsuck = suck
  debris:k = Control("debris", 7)
  gdebris = debris
  ring:k = Control("ring", 8)
  gring = ring
  fall:k = Control("fall", 9)
  gfall = fall * 4
  kkm:k = Control("km", 10)
  gkkm = 0.02 * 250^kkm
  room:k = Control("room", 11)
  groom = room
endin

instr 95                // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR World aL, aR
  ear:k = rms(gaE, 5)
  dull:k = portk((ear > 0.004 ? 1 - gring * 0.9 : 1), 0.3)
  aL = butterlp(aL, 200 + 17000 * dull * dull)
  aR = butterlp(aR, 200 + 17000 * dull * dull)
  outs tanh(aL) + gaE, tanh(aR) + gaE
  gaL = 0
  gaR = 0
  gaE = 0
endin

</CsInstruments>
<CsScore>
// THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
