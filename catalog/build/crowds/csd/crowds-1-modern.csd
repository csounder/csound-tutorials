<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crowds-1-modern.csd: Eight people
// Step 1 of 3: Build applause and a roaring crowd. Modern (Csound 7) style.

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
chnset 0.5, "joy"
chnset 24, "cc_joy"
chnset 0, "sync"
chnset 25, "cc_sync"
chnset 0.602, "att"
chnset 28, "cc_att"
chnset 0.685, "rel"
chnset 14, "cc_rel"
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
joy:i = chnget:i("joy")
gjoy@global:k init joy
sync:i = chnget:i("sync")
gsync@global:k init sync
att:i = chnget:i("att")
gatt@global:k init 0.05 * 100^att
rel:i = chnget:i("rel")
grel@global:k init 0.2 * 40^rel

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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  env:k = linsegr:k(0, i(gatt), 1, 1, 1, i(grel), 0)
  Person(amp * 0.55 * env * gclap, gjoy, 0)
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
  joy:k = Control("joy", 6)
  gjoy = joy
  sync:k = Control("sync", 7)
  gsync = sync
  att:k = Control("att", 10)
  gatt = 0.05 * 100^att
  rel:k = Control("rel", 11)
  grel = 0.2 * 40^rel
endin

instr 95                              // the output for all notes together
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
