<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// frogs-2-modern.csd: Four frogs
// Step 2 of 3: Build a frog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "kind"
chnset 21, "cc_kind"
chnset 0.569, "croak"
chnset 22, "cc_croak"
chnset 0.4, "rise"
chnset 23, "cc_rise"
chnset 0.286, "size"
chnset 24, "cc_size"
chnset 0.507, "length"
chnset 25, "cc_length"
chnset 1, "learn"                   // 1 = not learning

gaL@global:a init 0                 // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                        // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
croak:i = chnget:i("croak")
gcroak@global:k init 10 * 20^croak
rise:i = chnget:i("rise")
grise@global:k init rise * 2
size:i = chnget:i("size")
gsize@global:k init 0.4 + size * 2.1
length:i = chnget:i("length")
glength@global:k init 0.05 * 30^length

// the function tables
// four frogs: clicks, balloon in HZ, whistle
gfrog@global:i = ftgen(20, 0, 16, -2, 38, 260, 0, 0, 62, 1150, 0, 0, 120, 2900, 1, 0, 95, 1500, 0.35, 0)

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

// one croak. p4 level, p5 size of the frog, p6 place, p7 kind
instr 10
  iclick:i = table:i(p7 * 4, 20)    // clicks in a second
  ifor:i = table:i(p7 * 4 + 1, 20)  // the resonance of the balloon
  pure:i = table:i(p7 * 4 + 2, 20)  // how much of a whistle it is
  time:k = linseg:k(0, p3, 1)
  fast:k = iclick * i(gcroak) / 55 * (1 + i(grise) * time) * p5
  aclick:a = mpulse(1, 1 / fast)
  aclick = butterlp(aclick, 5000)
  kfor:k = ifor * p5 * (1 + 0.25 * i(grise) * time) / i(gsize)
  a1:a = reson(aclick, kfor, 70 + kfor * 0.08, 1)
  a2:a = reson(aclick, kfor * 2.3, 160, 1)
  a3:a = poscil:a(pure * 0.4, kfor)
  env:a = linseg:a(0, 0.015, 1, p3 - 0.055, 0.8, 0.04, 0)
  aout:a = ((a1 * 26 + a2 * 12) * (1 - pure) + a3) * env * p4
  aout = dcblock2(aout)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                             // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()              // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  kind:i = i(gkind)
  size:i = icps / 261.626
  if kind == 1 then                 // the tree frog says "rib-bit"
  event_i "i", 10, 0, i(glength) * 0.6, amp * 0.8, size * 0.85, 0.5, kind
  event_i "i", 10, i(glength) * 0.75, i(glength) * 0.5, amp, size * 1.1, 0.5, kind
  elseif kind == 0 then             // the bullfrog says "jug-o-rum"
  event_i "i", 10, 0, i(glength) * 1.5, amp, size, 0.5, kind
  event_i "i", 10, i(glength) * 1.7, i(glength) * 0.7, amp * 0.8, size * 0.9, 0.5, kind
  event_i "i", 10, i(glength) * 2.6, i(glength) * 2, amp, size * 0.95, 0.5, kind
  elseif kind == 2 then             // the peeper is three centimeters long and very loud
  event_i "i", 10, 0, i(glength) * 0.55, amp * 0.6, size, 0.5, kind
  else                              // the toad has one long trill
  event_i "i", 10, 0, i(glength) * 8, amp * 0.7, size, 0.5, kind
  endif
endin

instr 90                            // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  croak:k = Control("croak", 4)
  gcroak = 10 * 20^croak
  rise:k = Control("rise", 5)
  grise = rise * 2
  size:k = Control("size", 6)
  gsize = 0.4 + size * 2.1
  length:k = Control("length", 7)
  glength = 0.05 * 30^length
endin

instr 95                            // the output for all notes together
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
