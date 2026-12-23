<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// swords-1-modern.csd: Steel
// Step 1 of 4: Build a sword fight. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.286, "size"
chnset 21, "cc_size"
chnset 0.696, "ring"
chnset 22, "cc_ring"
chnset 0.6, "edge"
chnset 23, "cc_edge"
chnset 1, "learn"                                        // 1 = not learning

gaL@global:a init 0                                      // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                     // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                             // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.4 + size * 2.1
ring:i = chnget:i("ring")
gring@global:k init 0.05 * 120^ring
edge:i = chnget:i("edge")
gedge@global:k init edge

// the function tables
// the modes of a bar that is thinner at one end
gblad@global:i = ftgen(20, 0, 16, -2, 1, 2.67, 3.94, 5.31, 7.12, 8.86, 10.9, 13.3, 15.1, 17.8, 20.4, 22.7)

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

// ten modes of a thin blade. p4 level, p5 size, p6 place
opcode Blade(aex:a, ksz:k, inum:i, iring:i):a
  rat:i = table:i(inum, 20)
  kf:k = limit:k(640 * rat / ksz, 60, 15000)
  kq:k = kf * iring * 0.4546 / (1 + inum * 0.25)
  mod:a = mode(aex, kf, kq)
  aout:a = mod * kf / sr * 4 * (inum < 3 ? 1 : 0.45 + i(gedge) * 0.9)
  if inum < 11 then
  anx:a = Blade(aex, ksz, inum + 1, iring)
  aout = aout + anx
  endif
  xout aout
endop

// two blades meet
instr 10
  clk:a = linseg:a(0, 0.0003, 1, 0.0012, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aex:a = clk + clk * noi * 0.6
  ijt:i = random:i(0.97, 1.03)
  a1:a = Blade(aex, p5, 0, i(gring))
  a2:a = Blade(aex, p5 * 1.17 * ijt, 0, i(gring) * 0.8)  // the other one is not the same
  end:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0)
  aout:a = ((a1 + a2 * 0.8) * 0.2 + aex * 0.25) * p4 * end
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                                  // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                   // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                     // two semitones up or down
  event_i "i", 10, 0, i(gring) * 1.5 + 0.2, amp, i(gsize) * 261.626 / icps, 0.5
endin

instr 90                                                 // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 3)
  gsize = 0.4 + size * 2.1
  ring:k = Control("ring", 4)
  gring = 0.05 * 120^ring
  edge:k = Control("edge", 5)
  gedge = edge
endin

instr 95                                                 // the output for all notes together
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
