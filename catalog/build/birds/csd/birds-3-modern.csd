<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// birds-3-modern.csd: A song
// Step 3 of 4: Build a bird. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.25, "kind"
chnset 21, "cc_kind"
chnset 0.7, "sweep"
chnset 22, "cc_sweep"
chnset 0.3, "trill"
chnset 24, "cc_trill"
chnset 0.573, "trate"
chnset 25, "cc_trate"
chnset 0.2, "two"
chnset 26, "cc_two"
chnset 0.691, "rate"
chnset 27, "cc_rate"
chnset 0.45, "pause"
chnset 28, "cc_pause"
chnset 1, "learn"                                 // 1 = not learning

gaL@global:a init 0                               // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                              // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                      // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
sweep:i = chnget:i("sweep")
gsweep@global:k init -2 + sweep * 4
trill:i = chnget:i("trill")
gtrill@global:k init trill
trate:i = chnget:i("trate")
gtrate@global:k init 8 * 11.25^trate
two:i = chnget:i("two")
gtwo@global:k init two
rate:i = chnget:i("rate")
grate@global:k init 0.5 * 28^rate
ipause:i = chnget:i("pause")
gpause@global:k init ipause

// the function tables
// five species: pitch, sweep, length, trill, and how far the pitch jumps
gbird@global:i = ftgen(20, 0, 64, -2,
  4200, 0.7, 0.06, 0.2, 0.35, 0, 0, 0, 2600, 0.5, 0.16, 0.25, 0.7, 0, 0, 0,
  700, -0.12, 0.28, 0, 0, 0, 0, 0, 3600, 0.3, 0.07, 0.9, 0.5, 0, 0, 0,
  1500, -0.7, 0.38, 0.5, 0.15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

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

// one chirp. p4 level, p5 pitch, p6 sweep in octaves, p7 place, p8 trill
instr 10
  move:k = expon:k(1, p3, 0.03)
  klfo:k = poscil:k(p8, i(gtrate) * (0.8 + 0.4 * p7))
  frq:k = p5 * powoftwo(p6 * (move - 0.5) + klfo * 0.16)
  frq = limit:k(frq, 200, 12000)
  env:a = linseg:a(0, p3 * 0.12, 1, p3 * 0.58, 0.7, p3 * 0.3, 0)
  twitter:a = 1 - p8 * 0.5 + p8 * 0.5 * a(klfo)
  a1:a = poscil:a(env * twitter, frq)
  a2:a = poscil:a(env * gtwo * 0.7, frq * 1.335)  // the other lung
  a3:a = poscil:a(env * 0.12, frq * 2)
  aout:a = (a1 + a2 + a3) * p4
  gaL = gaL + aout * sqrt(1 - p7)
  gaR = gaR + aout * sqrt(p7)
endin

// one bird: it decides what to sing next
opcode Bird(krel:k, klev:k, iseat:i, istart:i):void
  base:k = gkind * 8
  wait:k init istart
  phrase:k init 0
  cuck:k init 0
  kfr:k init 1
  wait = wait - ksmps / sr
  if wait <= 0 then
  kpitch:k = table:k(base, 20)
  ksw:k = table:k(base + 1, 20)
  len:k = table:k(base + 2, 20)
  ktr:k = table:k(base + 3, 20)
  jump:k = table:k(base + 4, 20)
  kd:k = random:k(0, 1)
  if kd > 0.45 then    // often it repeats the last syllable
  kfr = random:k(-1, 1)
  endif
  sign:k = random:k(0, 1)
  kln:k = random:k(0.7, 1.3)
  if gkind == 2 then  // the cuckoo knows only two notes
  cuck = 1 - cuck
  kfr = 0
  kpitch = kpitch * (cuck == 1 ? 1 : 0.8)
  endif
  event "i", 10, 0, len * kln, klev, kpitch * krel * powoftwo(kfr * jump), ksw * (sign < 0.7 ? 1 : -1) * (gsweep + 1), iseat, ktr * (gtrill + 0.4)
  phrase = phrase + 1
  end:k = random:k(0, 1)
  gap:k = random:k(0.7, 1.3)
  wait = len * kln + gap / grate * 0.6
  if end < 0.1 + gpause * 0.25 && phrase > 2 || gkind == 2 && cuck == 0 then
  rest:k = random:k(0.3, 1 + gpause * 5)
  wait = wait + rest
  phrase = 0
  endif
  endif
endop

instr 1                                           // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                            // from -1 to 1
  kcps:k = icps * semitone(bend * 2)              // two semitones up or down
  rel:k = kcps / 261.626                          // middle c is the normal size
  Bird(rel, amp, 0.5, 0)
endin

instr 90                                          // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  sweep:k = Control("sweep", 4)
  gsweep = -2 + sweep * 4
  trill:k = Control("trill", 6)
  gtrill = trill
  trate:k = Control("trate", 7)
  gtrate = 8 * 11.25^trate
  two:k = Control("two", 8)
  gtwo = two
  rate:k = Control("rate", 9)
  grate = 0.5 * 28^rate
  kpause:k = Control("pause", 10)
  gpause = kpause
endin

instr 95                                          // the output for all notes together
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
