<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// submarine-3-modern.csd: Torpedo and depth charge
// Step 3 of 4: Build sonar, torpedoes, depth charges and scuba. Modern (Csound 7) style.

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
chnset 0.5, "depth"
chnset 25, "cc_depth"
chnset 0.5, "bub"
chnset 27, "cc_bub"
chnset 0.455, "size"
chnset 28, "cc_size"
chnset 1, "learn"                                     // 1 = not learning

gaL@global:a init 0                                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 4 + 0.5)
ping:i = chnget:i("ping")
gping@global:k init 500 * 6^ping
echo:i = chnget:i("echo")
gecho@global:k init echo
depth:i = chnget:i("depth")
gdepth@global:k init depth
bub:i = chnget:i("bub")
gbub@global:k init bub
size:i = chnget:i("size")
gsize@global:k init 0.4 * 7.5^size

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
  ahi:a = (av1 * 0.9 + av2 + av3 * 0.7) * aei * 0.55  // the valve of the regulator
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
  aps:a = butterbp(noi * acl, 700, 900)               // compressed air throws it out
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

instr 1                                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                  // two semitones up or down
  if i(gact) == 0 then
  event_i "i", 10, 0, 1.6, amp, i(gping) * icps / 261.626, 0.5
  event_i "i", 10, 0.9 + i(gdepth) * 1.5, 1.4, amp * i(gecho) * 0.35, i(gping) * icps / 261.626 * 0.985, 0.75
  elseif i(gact) == 1 then
  event_i "i", 12, 0, 4.4, amp
  elseif i(gact) == 2 then
  event_i "i", 13, 0, 4 + i(gdepth) * 4, amp, i(gsize) * (261.626 / icps)^0.5
  event_i "i", 14, 4.2 + i(gdepth) * 4, 3, amp * 0.7, i(gsize), 0.7
  elseif i(gact) >= 3 then
  event_i "i", 10, 0, 0.05, amp * 0.8, 3100, 0.5      // click: the fuse
  event_i "i", 14, 0.45, 3.5, amp, i(gsize) * 261.626 / icps, i(gdepth) * 0.7
  endif
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gact == 1 && wait <= 0 then
  wait = 4.7
  event "i", 12, 4.7, 4.4, amp
  endif
endin

instr 90                                              // reads the MIDI controllers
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
  depth:k = Control("depth", 7)
  gdepth = depth
  bub:k = Control("bub", 9)
  gbub = bub
  size:k = Control("size", 10)
  gsize = 0.4 * 7.5^size
endin

instr 95                                              // the output for all notes together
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
