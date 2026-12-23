<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crowds-2-modern.csd: Five thousand
// Step 2 of 3: Build applause and a roaring crowd. Modern (Csound 7) style.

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
chnset 0.5, "talk"
chnset 27, "cc_talk"
chnset 0.602, "att"
chnset 28, "cc_att"
chnset 0.685, "rel"
chnset 14, "cc_rel"
chnset 1, "learn"                          // 1 = not learning

gaL@global:a init 0                        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                               // all MIDI channels play instr 1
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
talk:i = chnget:i("talk")
gtalk@global:k init int(talk * 2 + 0.5)
att:i = chnget:i("att")
gatt@global:k init 0.05 * 100^att
rel:i = chnget:i("rel")
grel@global:k init 0.2 * 40^rel

// the function tables
gsin@global:i = ftgen(1, 0, 16384, 10, 1)  // sine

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

instr 1                                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                     // from -1 to 1
  kcps:k = icps * semitone(bend * 2)       // two semitones up or down
  env:k = linsegr:k(0, i(gatt), 1, 1, 1, i(grel), 0)
  Person(amp * 0.45 * env * gclap, gjoy, 0)
  amL:a = Mass(1)
  amR:a = Mass(2)
  avL:a = Throats((kcps / 261.626)^0.3)
  avR:a = Throats((kcps / 261.626)^0.3 * 1.03)
  gaL = gaL + (amL * gclap + avL * gvoice * 1.3) * env * amp
  gaR = gaR + (amR * gclap + avR * gvoice * 1.3) * env * amp
endin

instr 90                                   // reads the MIDI controllers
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
  talk:k = Control("talk", 9)
  gtalk = int(talk * 2 + 0.5)
  att:k = Control("att", 10)
  gatt = 0.05 * 100^att
  rel:k = Control("rel", 11)
  grel = 0.2 * 40^rel
endin

instr 95                                   // the output for all notes together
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
