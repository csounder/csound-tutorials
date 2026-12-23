<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// submarine-4-modern.csd: Inside the boat
// Step 4 of 4: Build sonar, torpedoes, depth charges and scuba. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "act"
chnset 21, "cc_act"
chnset 0.465, "ping"
chnset 22, "cc_ping"
chnset 0.6, "echo"
chnset 23, "cc_echo"
chnset 0.517, "every"
chnset 24, "cc_every"
chnset 0.5, "depth"
chnset 25, "cc_depth"
chnset 0.5, "hull"
chnset 26, "cc_hull"
chnset 0.5, "bub"
chnset 27, "cc_bub"
chnset 0.455, "size"
chnset 28, "cc_size"
chnset 0.5, "room"
chnset 14, "cc_room"
chnset 1, "learn"                                 // 1 = not learning

gaL@global:a init 0                               // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                              // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                      // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 4 + 0.5)
ping:i = chnget:i("ping")
gping@global:k init 500 * 6^ping
echo:i = chnget:i("echo")
gecho@global:k init echo
every:i = chnget:i("every")
gevery@global:k init 1.5 * 6.66667^every
depth:i = chnget:i("depth")
gdepth@global:k init depth
hull:i = chnget:i("hull")
ghull@global:k init hull
bub:i = chnget:i("bub")
gbub@global:k init bub
size:i = chnget:i("size")
gsize@global:k init 0.4 * 7.5^size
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

// a ping. p4 level, p5 frequency, p6 place
instr 10
  aen:a = linseg:a(0, 0.004, 1, 0.09, 0.8, p3 - 0.094, 0)
  aen = aen * aen
  kf:k = linseg:k(p5 * 1.004, p3, p5 * 0.996)
  a1:a = poscil:a(aen, kf)
  a2:a = poscil:a(aen * 0.25, kf * 1.007)
  aout:a = (a1 + a2) * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// one bubble. p4 level, p5 frequency, p6 place
instr 11
  aen:a = expon:a(1, p3, 0.001)
  aat:a = linseg:a(0, 0.002, 1, 1, 1)
  kf:k = linseg:k(p5, p3, p5 * 1.5)
  aout:a = poscil:a(aen * aat * p4, kf)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the diver breathes in, and then out. p4 level
instr 12
  iin:i = p3 * 0.4
  noi:a = rand:a(1, 2)
  aei:a = linseg:a(0, 0.06, 1, iin - 0.16, 0.9, 0.1, 0, 1, 0)
  av1:a = reson(noi, 1450, 260, 1)
  av2:a = reson(noi, 2700, 420, 1)
  av3:a = reson(noi, 4600, 700, 1)
  ahi:a = (av1 * 0.9 + av2 + av3 * 0.7) * aei * 0.55 // the valve of the regulator
  aeo:a = linseg:a(0, iin + 0.15, 0, 0.1, 1, p3 - iin - 0.35, 0.6, 0.1, 0)
  alo:a = butterlp(noi, 480)
  ksh:k = randomi:k(0.3, 1.2, 17, 3)
  aho:a = alo * aeo * ksh * 1.3
  aout:a = (ahi + aho) * p4
  gaL = gaL + aout
  gaR = gaR + aout * 0.95
  kwt:k init p3 * 0.4 + 0.18
  kwt = kwt - ksmps / sr
  ktm:k = timeinsts()
  if kwt <= 0 && ktm < p3 - 0.1 then
  kfr:k = random:k(170, 900)
  kpl:k = random:k(0.2, 0.8)
  kvv:k = random:k(0.15, 0.5)
  event "i", 11, 0, 26 / kfr, p4 * kvv * gbub * 1.4, kfr / gsize, kpl
  ku:k = random:k(0.02, 1)
  kwt = -log(ku) / 32
  endif
endin

// a torpedo. p4 level, p5 size
instr 13
  kx:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  acl:a = expon:a(1, 0.35, 0.001)
  aps:a = butterbp(noi * acl, 700, 900)           // compressed air throws it out
  kdi:k = 1 / (1 + kx * 7)
  kfr:k = (165 - 25 * kx) / p5
  scr:a = vco2(0.5, kfr, 2, 0.3)
  as2:a = vco2(0.4, kfr * 3.02)
  kbl:k = poscil:k(0.4, 23)
  arn:a = butterlp((scr + as2) * (1 + kbl), 900 * kdi + 120)
  abb:a = butterbp(noi, 1500 * kdi + 200, 900)
  aeo:a = linseg:a(1, p3 - 0.1, 1, 0.1, 0)
  aout:a = (aps * 1.7 + (arn * 0.8 + abb * 0.5) * kdi) * aeo * p4
  gaL = gaL + aout * (0.8 - kx * 0.3)
  gaR = gaR + aout * (0.5 + kx * 0.3)
endin

// an explosion under water. p4 level, p5 size, p6 distance
instr 14
  noi:a = rand:a(1, 2)
  acl:a = linseg:a(0, 0.001, 1, 0.006, 0, 1, 0)
  aen:a = expon:a(1, p3 * 0.7, 0.001)
  kcf:k = expon:k(1500 / (1 + p6 * 3), 0.4, 60)
  a1:a = butterlp(noi * aen, kcf)
  kbu:k = 1 + 0.6 * sin(6.28318 * 2.1 / p5^0.4 * timeinsts:k()) // the gas bubble grows and shrinks
  kfs:k = expon:k(58 / p5^0.4, p3, 24)
  asb:a = poscil:a(aen, kfs)
  aout:a = tanh((acl * noi * (1 - p6 * 0.6) + a1 * 3 + asb * 1.6 * kbu) * 2) * p4
  gaL = gaL + aout
  gaR = gaR + aout * 0.92
endin

// the hull groans. p4 level, p5 pitch, p6 place
instr 15
  kgl:k = jspline:k(0.3, 0.5, 2.5)
  kst:k = p5 * (1 + kgl) * 22                     // steel sticks and slips
  apl:a = mpulse(1, 1 / (kst + 8))
  a1:a = reson(apl, p5 * 2, 18, 1)
  a2:a = reson(apl, p5 * 3.37, 26, 1)
  a3:a = reson(apl, p5 * 5.9, 40, 1)
  aen:a = linseg:a(0, p3 * 0.3, 1, p3 * 0.4, 0.7, p3 * 0.3, 0)
  aout:a = tanh((a1 * 3 + a2 * 2.4 + a3 * 1.6) * 5) * aen * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the ocean
opcode Sea(aiL:a, aiR:a):(a,a)
  aL:a = butterlp(aiL, 14000 * (0.16^gdepth))
  aR:a = butterlp(aiR, 14000 * (0.16^gdepth))
  ae1:a = vdelay3(aL + aR, 420, 1500)
  ae2:a = vdelay3(aL + aR, 690, 1500)
  arL:a, arR:a reverbsc aL + ae2 * 0.25, aR + ae1 * 0.25, 0.94, 2800
  aoL:a = aL + arL * groom * 1.1
  aoR:a = aR + arR * groom * 1.1
  xout aoL, aoR
endop

instr 1                                           // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                            // from -1 to 1
  kcps:k = icps * semitone(bend * 2)              // two semitones up or down
  if i(gact) == 0 then
  event_i "i", 10, 0, 1.6, amp, i(gping) * icps / 261.626, 0.5
  event_i "i", 10, 0.9 + i(gdepth) * 1.5, 1.4, amp * i(gecho) * 0.35, i(gping) * icps / 261.626 * 0.985, 0.75
  elseif i(gact) == 1 then
  event_i "i", 12, 0, 4.4, amp
  elseif i(gact) == 2 then
  event_i "i", 13, 0, 4 + i(gdepth) * 4, amp, i(gsize) * (261.626 / icps)^0.5
  event_i "i", 14, 4.2 + i(gdepth) * 4, 3, amp * 0.7, i(gsize), 0.7
  elseif i(gact) == 3 then
  event_i "i", 10, 0, 0.05, amp * 0.8, 3100, 0.5  // click: the fuse
  event_i "i", 14, 0.45, 3.5, amp, i(gsize) * 261.626 / icps, i(gdepth) * 0.7
  endif
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gact == 1 && wait <= 0 then
  wait = 4.7
  event "i", 12, 4.7, 4.4, amp
  endif
  kw2:k init 1
  kw2 = kw2 - ksmps / sr
  kw3:k init 2.5
  kw3 = kw3 - ksmps / sr
  if gact == 4 && kw2 <= 0 then
  event "i", 10, 0, 1.8, amp * 0.55, gping, 0.7
  event "i", 10, 1.1, 1.4, amp * 0.2 * gecho, gping * 0.985, 0.2
  kw2 = gevery
  endif
  if gact == 4 && kw3 <= 0 then
  kgf:k = random:k(55, 130)
  kgl:k = random:k(1, 2.8)
  kgp:k = random:k(0.1, 0.9)
  event "i", 15, 0, kgl, amp * ghull * 0.8, kgf / gsize^0.4, kgp
  kr1:k = random:k(1.5, 6)
  kw3 = kr1
  event "i", 11, kr1 * 0.4, 0.05, amp * 0.35 * gbub, 1300, 0.3
  endif
  a1:a = vco2(0.3, 49 * (kcps / 261.626))
  a2:a = vco2(0.25, 73.7 * (kcps / 261.626))
  amo:a = butterlp(a1 + a2, 170)
  apk:a = pinker()
  avn:a = butterbp(apk, 480, 420)
  kis:k = (gact == 4 ? 1 : 0)
  env:k = linsegr:k(0, 0.8, 1, 1, 1, 1, 0)
  gaL = gaL + (amo * 0.7 + avn * 0.35) * kis * env * amp
  gaR = gaR + (amo * 0.7 + avn * 0.35) * kis * env * amp
endin

instr 90                                          // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 4 + 0.5)
  ping:k = Control("ping", 4)
  gping = 500 * 6^ping
  echo:k = Control("echo", 5)
  gecho = echo
  every:k = Control("every", 6)
  gevery = 1.5 * 6.66667^every
  depth:k = Control("depth", 7)
  gdepth = depth
  hull:k = Control("hull", 8)
  ghull = hull
  bub:k = Control("bub", 9)
  gbub = bub
  size:k = Control("size", 10)
  gsize = 0.4 * 7.5^size
  room:k = Control("room", 11)
  groom = room
endin

instr 95                                          // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Sea aL, aR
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
