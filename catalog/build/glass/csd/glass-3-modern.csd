<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// glass-3-modern.csd: It falls
// Step 3 of 3: Build breaking glass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.455, "size"
chnset 22, "cc_size"
chnset 0.412, "pieces"
chnset 23, "cc_pieces"
chnset 0.3, "thick"
chnset 24, "cc_thick"
chnset 0.512, "fall"
chnset 25, "cc_fall"
chnset 0.7, "force"
chnset 26, "cc_force"
chnset 0, "clink"
chnset 27, "cc_clink"
chnset 0.15, "dist"
chnset 28, "cc_dist"
chnset 0.2, "room"
chnset 14, "cc_room"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 7.5^size
pieces:i = chnget:i("pieces")
gpieces@global:k init 5 + pieces * 85
thick:i = chnget:i("thick")
gthick@global:k init thick
fall:i = chnget:i("fall")
gfall@global:k init 0.1 * 15^fall
force:i = chnget:i("force")
gforce@global:k init force
clink:i = chnget:i("clink")
gclink@global:k init int(clink * 1 + 0.5)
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

// a wine glass that is still whole. p4 level, p5 pitch, p6 place
instr 11
  acl:a = linseg:a(0, 0.0002, 1, 0.0008, 0, 1, 0)
  a1:a = mode(acl, p5, 700)
  a2:a = mode(acl, p5 * 2.32, 800)
  a3:a = mode(acl, p5 * 4.25, 800)
  a4:a = mode(acl, p5 * 6.63, 700)
  aen:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0)
  aout:a = (a1 * 1.2 + a2 + a3 * 0.7 + a4 * 0.5) * p5 / sr * 2.4 * aen * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// one piece. p4 level, p5 pitch, p6 place
instr 10
  acl:a = mpulse(1, 0)
  a1:a = mode(acl, p5, p5 * p3 * 0.45)
  a2:a = mode(acl, p5 * 1.72, p5 * p3 * 0.4)
  a3:a = mode(acl, p5 * 2.55, p5 * p3 * 0.3)
  aen:a = expon:a(1, p3, 0.001)
  aout:a = (a1 + a2 * 0.8 + a3 * 0.5) * p5 / sr * 5 * aen * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the crack. p4 level, p5 size
instr 12
  noi:a = rand:a(1, 2)
  acl:a = linseg:a(0, 0.0002, 1, 0.002, 0, 1, 0)
  aen:a = expon:a(1, 0.09 * p5^0.5, 0.001)
  kdn:k = expon:k(5000, p3, 50)
  adu:a = dust2:a(1, kdn)
  ahs:a = butterhp(noi * aen + adu * aen * 2, 2600)
  thd:a = poscil:a(aen, 190 / p5^0.7)
  aout:a = (acl * noi * 1.2 + ahs * 0.9 + thd * i(gthick) * 1.4) * p4
  gaL = gaL + aout * 0.9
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

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  isz:i = i(gsize) * 261.626 / icps * (i(gkind) == 0 ? 0.6 : (i(gkind) == 1 ? 0.9 : (i(gkind) == 2 ? 1.6 : 3)))
  if i(gclink) == 1 then
  event_i "i", 11, 0, 3, amp, 820 / isz, 0.5
  else
  event_i "i", 12, 0, 0.4, amp * (0.4 + i(gforce) * 0.6), isz
  inm:i = int(i(gpieces) * (i(gkind) == 3 ? 1.6 : 1))
  ik:i = 0
  while ik < inm do
  i1:i = random:i(0, 1)
  i2:i = random:i(0, 1)
  ifr:i = (1500 + i2 * i2 * 8500) / isz^0.45 * (1 - i(gthick) * 0.4)
  iln:i = random:i(0.04, 0.4)
  ilv:i = random:i(0.08, 0.5)
  ipl:i = random:i(0.1, 0.9)
  event_i "i", 10, i1 * i1 * 0.12, iln * (1.2 - i(gthick) * 0.6), amp * ilv, ifr, ipl // it breaks
  i3:i = random:i(0.6, 1.5)
  event_i "i", 10, i(gfall) * i3 + i1 * i1 * i(gfall) * 1.2, iln * 0.8, amp * ilv * 1.1, ifr * 1.05, ipl // and it lands
  i4:i = random:i(0, 1)
  if i4 < 0.3 then                                        // some of them jump once more
  event_i "i", 10, i(gfall) * i3 + i1 * i1 * i(gfall) * 1.2 + 0.06 + 0.12 * i4, iln * 0.6, amp * ilv * 0.5, ifr * 1.08, ipl
  endif
  ik = ik + 1
  od
  endif
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.4 * 7.5^size
  pieces:k = Control("pieces", 5)
  gpieces = 5 + pieces * 85
  thick:k = Control("thick", 6)
  gthick = thick
  fall:k = Control("fall", 7)
  gfall = 0.1 * 15^fall
  force:k = Control("force", 8)
  gforce = force
  clink:k = Control("clink", 9)
  gclink = int(clink * 1 + 0.5)
  dist:k = Control("dist", 10)
  gdist = dist
  room:k = Control("room", 11)
  groom = room
endin

instr 95                                                  // the output for all notes together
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
