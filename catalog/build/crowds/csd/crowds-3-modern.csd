<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crowds-3-modern.csd: The stadium
// Step 3 of 3: Build applause and a roaring crowd. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.67, "people"
chnset 21, "cc_people"
chnset 0.8, "clap"
chnset 22, "cc_clap"
chnset 0.3, "voice"
chnset 23, "cc_voice"
chnset 0.5, "joy"
chnset 24, "cc_joy"
chnset 0, "sync"
chnset 25, "cc_sync"
chnset 0.2, "whist"
chnset 26, "cc_whist"
chnset 0.5, "talk"
chnset 27, "cc_talk"
chnset 0.602, "att"
chnset 28, "cc_att"
chnset 0.685, "rel"
chnset 14, "cc_rel"
chnset 0.15, "dist"
chnset 15, "cc_dist"
chnset 0.2, "room"
chnset 16, "cc_room"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
people:i = chnget:i("people")
gpeople@global:k init 1 * 5000^people
clap:i = chnget:i("clap")
gclap@global:k init clap
ivoice:i = chnget:i("voice")
gvoice@global:k init ivoice
joy:i = chnget:i("joy")
gjoy@global:k init joy
sync:i = chnget:i("sync")
gsync@global:k init sync
whist:i = chnget:i("whist")
gwhist@global:k init whist
talk:i = chnget:i("talk")
gtalk@global:k init int(talk * 2 + 0.5)
att:i = chnget:i("att")
gatt@global:k init 0.05 * 100^att
rel:i = chnget:i("rel")
grel@global:k init 0.2 * 40^rel
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gsin@global:i = ftgen(1, 0, 16384, 10, 1) // sine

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

// one person claps. p4 level, p5 pitch, p6 place
instr 10
  acl:a = linseg:a(0, 0.0006, 1, 0.004, 0, 1, 0)
  aen:a = expon:a(1, 0.05, 0.001)
  noi:a = rand:a(1, 2)
  aex:a = acl * noi + noi * aen * 0.2
  a1:a = reson(aex, 1150 * p5, 450, 1)
  a2:a = reson(aex, 2350 * p5, 900, 1)
  aout:a = (a1 * 2 + a2 * 1.3 + aex * 0.3) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the people close to you: eight of them, each with a tempo and two hands
opcode Person(klev:k, kjoy:k, inum:i):void
  ipt:i = 0.8 + frac(inum * 0.618) * 0.5
  ipl:i = 0.08 + frac(inum * 0.382 + 0.2) * 0.84
  kwt:k init frac(inum * 0.77) * 0.4
  kwt = kwt - ksmps / sr
  kon:k = (gpeople > inum ? 1 : 0)
  if kwt <= 0 then
  kv:k = random:k(0.5, 1)
  event "i", 10, 0, 0.12, klev * kv * kon, ipt, ipl
  krn:k = random:k(0.88, 1.12)
  kfr:k = 2.4 + kjoy * 2.2 + frac(inum * 0.29) * 0.9
  kwt = krn / kfr
  if gsync > 0.01 then  // they listen to each other
  now:k = times:k()
  kbt:k = 2.15
  knx:k = (1 - frac(now * kbt)) / kbt
  kwt = kwt * (1 - gsync) + (knx < 0.12 ? knx + 1 / kbt : knx) * gsync + (krn - 1) * (1 - gsync) * 0.2
  endif
  endif
  if inum < 7 then
  Person(klev, kjoy, inum + 1)
  endif
endop

// the people whom you cannot count
opcode Mass(kseed:k):a
  kmn:k = limit:k(gpeople - 8, 0, 5000)
  adu:a = dust:a(1, limit(kmn * 3.6, 0.01, 9000))
  aev:a = follow2(adu, 0.0004, 0.007)
  noi:a = rand:a(1, 2)
  a1:a = butterbp(noi * aev, 1500, 1900)
  aout:a = a1 * limit(kmn / 60, 0, 1) * 1.3
  kby:k = randomi:k(0.75, 1.2, 1.5, 3)
  aout = aout * kby
  xout aout
endop

// voices. many throats are noise through a mouth
opcode Throats(krel:k):a
  noi:a = pinker()
  awh:a = rand:a(1, 2)
  kop:k = jspline:k(0.25, 0.2, 0.9)
  kup:k = gjoy + kop
  if gtalk == 0 then      // everybody talks
  kf1:k = randomi:k(350, 650, 4, 3)
  kf2:k = randomi:k(900, 1700, 5, 3)
  klv:k = randomi:k(0.4, 1, 6, 3)
  elseif gtalk == 1 then  // "yeah"
  kf1 = 560 + 260 * kup
  kf2 = 1250 + 500 * kup
  klv = 0.7 + 0.5 * kup
  else                     // "boo"
  kf1 = 310
  kf2 = 720
  klv = 0.9
  endif
  src:a = noi * 2 + awh * 0.15
  a1:a = reson(src, kf1 * krel, 170, 1)
  a2:a = reson(src, kf2 * krel, 260, 1)
  a3:a = reson(src, 2700 * krel, 500, 1)
  abz:a = buzz(0.35, (gtalk == 2 ? 150 : 260 + 120 * kup) * krel * (1 + kop * 0.1), 12, 1)
  a4:a = reson(abz, kf1 * krel, 200, 1)
  aout:a = (a1 * 1.1 + a2 * 0.8 + a3 * 0.25 * gjoy + a4 * 0.25) * klv
  aout = aout * limit(log(gpeople + 1) / 6, 0.1, 1.3)
  xout aout
endop

// somebody whistles. p4 level, p5 pitch, p6 place
instr 11
  kf:k = linseg:k(p5 * 0.7, p3 * 0.3, p5, p3 * 0.25, p5 * 0.95, p3 * 0.45, p5 * 1.25)
  aen:a = linseg:a(0, 0.03, 1, p3 - 0.08, 1, 0.05, 0)
  a1:a = poscil:a(aen, kf)
  noi:a = rand:a(aen * 0.25, 2)
  abr:a = reson(noi, kf, 160, 1)
  aout:a = (a1 + abr) * p4 * 0.22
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
  env:k = linsegr:k(0, i(gatt), 1, 1, 1, i(grel), 0)
  Person(amp * 0.45 * env * gclap, gjoy, 0)
  amL:a = Mass(1)
  amR:a = Mass(2)
  avL:a = Throats((kcps / 261.626)^0.3)
  avR:a = Throats((kcps / 261.626)^0.3 * 1.03)
  wait:k init 0.05
  wait = wait - ksmps / sr
  if gwhist > 0.01 && wait <= 0 then
  kwv:k = random:k(0.4, 1)
  kwf:k = random:k(1700, 3000)
  kwl:k = random:k(0.25, 0.7)
  kwp:k = random:k(0.05, 0.95)
  event "i", 11, 0, kwl, amp * kwv * gwhist * env, kwf, kwp
  krs:k = random:k(0.2, 2.4)
  wait = krs / (gwhist + 0.1) * (1.4 - gjoy)
  endif
  gaL = gaL + (amL * gclap + avL * gvoice * 1.3) * env * amp
  gaR = gaR + (amR * gclap + avR * gvoice * 1.3) * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  people:k = Control("people", 3)
  gpeople = 1 * 5000^people
  clap:k = Control("clap", 4)
  gclap = clap
  kvoice:k = Control("voice", 5)
  gvoice = kvoice
  joy:k = Control("joy", 6)
  gjoy = joy
  sync:k = Control("sync", 7)
  gsync = sync
  whist:k = Control("whist", 8)
  gwhist = whist
  talk:k = Control("talk", 9)
  gtalk = int(talk * 2 + 0.5)
  att:k = Control("att", 10)
  gatt = 0.05 * 100^att
  rel:k = Control("rel", 11)
  grel = 0.2 * 40^rel
  dist:k = Control("dist", 12)
  gdist = dist
  room:k = Control("room", 13)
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
