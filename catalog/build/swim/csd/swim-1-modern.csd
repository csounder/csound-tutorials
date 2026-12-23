<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// swim-1-modern.csd: A splash
// Step 1 of 3: Build swimming and a dive into the pool. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.537, "size"
chnset 22, "cc_size"
chnset 0.5, "bub"
chnset 28, "cc_bub"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.2 * 20^size
bub:i = chnget:i("bub")
gbub@global:k init bub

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

// water flies. p4 level, p5 size, p6 place
instr 10
  noi:a = rand:a(1, 2)
  aen:a = linseg:a(0, 0.006, 1, p3 * 0.12, 0.5, p3 * 0.88 - 0.006, 0)
  aen = aen * aen
  kcf:k = expseg:k(5200 / p5^0.4, p3, 1400 / p5^0.3)
  a1:a = butterlp(noi, kcf)
  a1 = butterhp(a1, 250 / p5^0.4)
  adr:a = dust2:a(1, 300)
  adr = adr * aen
  adr = reson(adr, 2600, 1100, 1)
  aout:a = (a1 * aen * 1.3 + adr * 2.5) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// one bubble. p4 level, p5 frequency, p6 place
instr 11
  aen:a = expon:a(1, p3, 0.001)
  aat:a = linseg:a(0, 0.002, 1, 1, 1)
  kf:k = linseg:k(p5, p3, p5 * 1.45)
  aout:a = poscil:a(aen * aat * p4, kf)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  isz:i = 261.626 / icps
  isz = isz * i(gsize)
  event_i "i", 10, 0, 0.7 * isz^0.4, amp, isz, 0.5
  inb:i = int(i(gbub) * 40)
  ik:i = 0
  while ik < inb do                   // drops and bubbles
  i1:i = random:i(0, 1)
  ifb:i = random:i(300, 2200)
  ilv:i = random:i(0.05, 0.3)
  ipl:i = random:i(0.15, 0.85)
  event_i "i", 11, 0 + 0.05 + i1 * i1 * 1.3, 22 / ifb + 0.02, amp * ilv, ifb / isz^0.3, ipl
  ik = ik + 1
  od
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 4)
  gsize = 0.2 * 20^size
  bub:k = Control("bub", 10)
  gbub = bub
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
