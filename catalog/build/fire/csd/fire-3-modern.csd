<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// fire-3-modern.csd: Popcorn
// Step 3 of 3: Build fire, crackle and popcorn. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.595, "crackle"
chnset 23, "cc_crackle"
chnset 0.4, "snap"
chnset 24, "cc_snap"
chnset 0.5, "flap"
chnset 25, "cc_flap"
chnset 0.3, "hiss"
chnset 26, "cc_hiss"
chnset 0.5, "pan"
chnset 27, "cc_pan"
chnset 0.558, "heat"
chnset 28, "cc_heat"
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
gkind@global:k init int(kind * 3 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
crackle:i = chnget:i("crackle")
gcrackle@global:k init 0.3 * 200^crackle
snap:i = chnget:i("snap")
gsnap@global:k init snap
flap:i = chnget:i("flap")
gflap@global:k init flap
hiss:i = chnget:i("hiss")
ghiss@global:k init hiss
ipan:i = chnget:i("pan")
gpan@global:k init ipan
heat:i = chnget:i("heat")
gheat@global:k init 5 * 12^heat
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

// one crack. p4 level, p5 pitch, p6 place
instr 10
  acl:a = linseg:a(0, 0.0002, 1, 0.0012, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aen:a = expon:a(1, p3, 0.001)
  aex:a = acl + noi * aen * 0.35
  a1:a = reson(aex, p5, p5 * 0.25, 1)
  a2:a = reson(aex, p5 * 2.3, p5 * 0.6, 1)
  aout:a = (aex * 0.5 + a1 * 5 + a2 * 3) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// flames and hiss
opcode Flames(ksz:k):(a,a)
  noi:a = rand:a(1, 2)
  apk:a = pinker()
  kf1:k = jspline:k(1, 3, 11)
  kf2:k = jspline:k(1, 0.3, 1.2)
  kfl:k = limit(0.5 + 0.5 * kf1 + 0.3 * kf2, 0, 2)
  low:a = butterlp(apk, 160 / ksz + 240 * kfl)
  low = butterlp(low, 500)
  afl:a = low * kfl * 4
  abd:a = butterbp(apk, 420 / ksz^0.5, 400)
  khs:k = jspline:k(0.5, 0.4, 2)
  ahs:a = butterhp(noi, 4500)
  aL:a = afl * gflap + abd * gflap * 0.6 * (0.7 + 0.3 * kf2) + ahs * ghiss * 0.05 * (0.6 + khs)
  aR:a = delay(aL, 0.011)
  xout aL, aR
endop

// one corn. p4 level, p5 pitch, p6 place
instr 11
  kf:k = expon:k(p5 * 1.7, 0.02, p5)
  aen:a = expon:a(1, 0.035, 0.001)
  a1:a = poscil:a(aen, kf)
  acl:a = linseg:a(0, 0.0003, 1, 0.002, 0, 1, 0)
  noi:a = rand:a(1, 2)
  am1:a = mode(acl, 1350, 22)         // it hits the lid
  am2:a = mode(acl, 3120, 26)
  aout:a = (a1 * 0.6 + acl * noi * 0.7 + (am1 + am2) * 0.02 * gpan) * p4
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
  ksz:k = gsize * 261.626 / kcps
  kmy:k = (gkind == 0 ? 1 : (gkind == 1 ? 1.6 : 3.5))
  wait:k init 0
  wait = wait - ksmps / sr
  if gkind < 3 && wait <= 0 then
  ku:k = random:k(0.001, 1)
  kv:k = random:k(0, 1)
  kf:k = random:k(900, 5200)
  kp:k = random:k(0.1, 0.9)
  event "i", 10, 0, 0.03, amp * (0.12 + kv^5), kf / ksz^0.4, kp
  kb:k = random:k(0, 1)
  if kb > 1 - gsnap * 0.06 then       // a log breaks
  event "i", 10, 0.01, 0.12, amp * 1.6, 480 / ksz^0.5, kp
  endif
  wait = -log(ku) / (gcrackle * kmy) * (kb < 0.35 ? 0.08 : 1.3)
  endif
  afL:a, afR:a Flames ksz * (gkind == 2 ? 2 : 1)
  kfg:k = (gkind == 3 ? 0 : (gkind == 2 ? 1.7 : 1))
  env:k = linsegr:k(0, 0.4, 1, 1, 1, 0.6, 0)
  if i(gkind) == 3 then
  inm:i = 90
  ik:i = 0
  while ik < inm do
  i1:i = random:i(0, 1)
  i2:i = random:i(0, 1)
  i3:i = random:i(0, 1)
  iwn:i = (i1 + i2 + i3) / 3 * i(gheat) // the sum of three dice is a bell curve
  ilv:i = random:i(0.3, 1)
  ifr:i = random:i(420, 900)
  ipl:i = random:i(0.2, 0.8)
  event_i "i", 11, iwn, 0.06, amp * ilv, ifr * icps / 261.626, ipl
  ik = ik + 1
  od
  endif
  gaL = gaL + afL * kfg * env * amp
  gaR = gaR + afR * kfg * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  crackle:k = Control("crackle", 5)
  gcrackle = 0.3 * 200^crackle
  snap:k = Control("snap", 6)
  gsnap = snap
  flap:k = Control("flap", 7)
  gflap = flap
  hiss:k = Control("hiss", 8)
  ghiss = hiss
  kpan:k = Control("pan", 9)
  gpan = kpan
  heat:k = Control("heat", 10)
  gheat = 5 * 12^heat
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
