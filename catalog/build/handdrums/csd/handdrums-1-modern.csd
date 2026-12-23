<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// handdrums-1-modern.csd: Three strokes on one drum
// Step 1 of 3: Build a hand drum ensemble. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "tune"
chnset 28, "cc_tune"
chnset 0.504, "ringd"
chnset 14, "cc_ringd"
chnset 0.5, "hand"
chnset 15, "cc_hand"
chnset 1, "learn"                             // 1 = not learning

gaL@global:a init 0                           // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                          // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                  // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
tune:i = chnget:i("tune")
gtune@global:k init -7 + tune * 14
ringd:i = chnget:i("ringd")
gringd@global:k init 0.08 * 18.75^ringd
hand:i = chnget:i("hand")
ghand@global:k init hand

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

// one stroke. p4 level, p5 pitch, p6 stroke (0 bass, 1 tone, 2 slap), p7 place
instr 10
  ifr:i = p5 * semitone(i(gtune))
  ihd:i = i(ghand)
  con:i = (p6 == 0 ? 0.007 : (p6 == 1 ? 0.0035 : 0.0008)) * (1.4 - ihd)
  hit:a = linseg:a(0, con * 0.5, 1, con * 0.5, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aex:a = hit * 0.0012 / con + hit * noi * (p6 == 2 ? 0.5 : 0.06)
  dec:i = i(gringd) * (p6 == 0 ? 1.3 : (p6 == 1 ? 1 : 0.35))
  bend:k = expon:k(1.12, 0.05, 1)             // a hard stroke stretches the skin
  bend = (bend < 1.001 ? 1 : bend)
  kf0:k = ifr * (p6 == 0 ? 0.5 : 1) * bend
  a0:a = mode(aex, kf0, ifr * dec * 0.8)      // the air in the body and the lowest mode
  a1:a = mode(aex, kf0 * 1.594, ifr * dec * 1.1)
  a2:a = mode(aex, kf0 * 2.136, ifr * dec * 1.1)
  a3:a = mode(aex, kf0 * 2.653, ifr * dec)
  a4:a = mode(aex, kf0 * 3.6, ifr * dec * 1.4)
  ig1:i = (p6 == 0 ? 7 : (p6 == 1 ? 1 : 0.25))
  ig2:i = (p6 == 0 ? 0.1 : (p6 == 1 ? 0.55 : 0.9))
  aout:a = (a0 * ig1 + (a1 + a2 + a3 * 0.8 + a4 * 0.6) * ig2) * ifr / sr * 14
  slap:a = butterbp(hit * noi, 3200, 2600)
  aout = aout + slap * (p6 == 2 ? 0.7 : 0.05)
  aout = dcblock2(aout)
  end:a = linseg:a(1, p3 - 0.03, 1, 0.03, 0)
  aout = aout * p4 * end
  gaL = gaL + aout * sqrt(1 - p7)
  gaR = gaR + aout * sqrt(p7)
endin

instr 1                                       // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                        // from -1 to 1
  kcps:k = icps * semitone(bend * 2)          // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5)
  key:i = note % 12
  istr:i = (key < 4 ? 0 : (key < 8 ? 1 : 2))  // c to d# bass, e to g tone, g# to b slap
  event_i "i", 10, 0, 0.9, amp, 195 * powoftwo(int(note / 12) - 5), istr, 0.5
endin

instr 90                                      // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  tune:k = Control("tune", 10)
  gtune = -7 + tune * 14
  ringd:k = Control("ringd", 11)
  gringd = 0.08 * 18.75^ringd
  hand:k = Control("hand", 12)
  ghand = hand
endin

instr 95                                      // the output for all notes together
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
