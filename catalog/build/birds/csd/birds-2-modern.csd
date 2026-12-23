<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// birds-2-modern.csd: A trill and a second voice
// Step 2 of 4: Build a bird. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.7, "sweep"
chnset 22, "cc_sweep"
chnset 0.501, "len"
chnset 23, "cc_len"
chnset 0.3, "trill"
chnset 24, "cc_trill"
chnset 0.573, "trate"
chnset 25, "cc_trate"
chnset 0.2, "two"
chnset 26, "cc_two"
chnset 1, "learn"                                 // 1 = not learning

gaL@global:a init 0                               // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                              // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                      // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
sweep:i = chnget:i("sweep")
gsweep@global:k init -2 + sweep * 4
len:i = chnget:i("len")
glen@global:k init 20 * 30^len
trill:i = chnget:i("trill")
gtrill@global:k init trill
trate:i = chnget:i("trate")
gtrate@global:k init 8 * 11.25^trate
two:i = chnget:i("two")
gtwo@global:k init two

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

instr 1                                           // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                            // from -1 to 1
  kcps:k = icps * semitone(bend * 2)              // two semitones up or down
  event_i "i", 10, 0, i(glen) / 1000, amp, 3200 * icps / 261.626, i(gsweep), 0.5, i(gtrill)
endin

instr 90                                          // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  sweep:k = Control("sweep", 4)
  gsweep = -2 + sweep * 4
  len:k = Control("len", 5)
  glen = 20 * 30^len
  trill:k = Control("trill", 6)
  gtrill = trill
  trate:k = Control("trate", 7)
  gtrate = 8 * 11.25^trate
  two:k = Control("two", 8)
  gtwo = two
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
