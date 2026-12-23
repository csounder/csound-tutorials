<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// shields-2-modern.csd: The arrow
// Step 2 of 3: Build shields and armor. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.5, "size"
chnset 22, "cc_size"
chnset 0.4, "ring"
chnset 23, "cc_ring"
chnset 0.4, "strap"
chnset 24, "cc_strap"
chnset 0, "hit"
chnset 25, "cc_hit"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 6.25^size
ring:i = chnget:i("ring")
gring@global:k init ring
strap:i = chnget:i("strap")
gstrap@global:k init strap
hit:i = chnget:i("hit")
ghit@global:k init int(hit * 3 + 0.5)

// the function tables
// modes: wood, bronze, iron, leather. first the lowest one in HZ, then the ratios, then the quality
gshi@global:i = ftgen(20, 0, 32, -2,
  145, 1.9, 3.1, 4.7, 7.4, 13, 0, 0, 190, 1.52, 2.4, 3.55, 5.1, 230, 0, 0,
  260, 1.7, 2.8, 4.4, 6.9, 70, 0, 0, 95, 1.6, 2.3, 3.4, 5, 5, 0, 0)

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

// a shield is hit. p4 level, p5 size, p6 place, p7 weapon
instr 10
  ib:i = i(gkind) * 8
  if0:i = table:i(ib, 20)
  ir1:i = table:i(ib + 1, 20)
  ir2:i = table:i(ib + 2, 20)
  ir3:i = table:i(ib + 3, 20)
  ir4:i = table:i(ib + 4, 20)
  iqq:i = table:i(ib + 5, 20)
  iqq = iqq * (0.4 + i(gring) * 1.6)
  if0 = if0 / p5
  iw:i = (p7 == 0 ? 0.0012 : (p7 == 1 ? 0.003 : (p7 == 2 ? 0.0007 : 0.006)))
  acl:a = linseg:a(0, iw * 0.3, 1, iw * 0.7, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aex:a = (acl + acl * noi * 0.6) * 0.0014 / iw
  a1:a = mode(aex, if0, iqq)
  a2:a = mode(aex, if0 * ir1, iqq * 1.2)
  a3:a = mode(aex, if0 * ir2, iqq * 1.3)
  a4:a = mode(aex, if0 * ir3, iqq * 1.3)
  a5:a = mode(aex, if0 * ir4, iqq * 1.2)
  abd:a = (a1 * 1.2 + a2 + a3 * 0.9 + a4 * 0.8 + a5 * 0.7) * if0 / sr * 9
  abl:a = expon:a(1, (p7 == 0 ? 0.5 : 0.12), 0.001)
  ast:a = poscil:a(abl * (p7 == 0 ? 0.1 : (p7 == 1 ? 0.05 : 0)), 2350) // the steel of the weapon
  as2:a = poscil:a(abl * (p7 == 0 ? 0.08 : 0), 3910)
  amh:a = expon:a(1, 0.22, 0.001)
  aml:a = dust2:a(1, 700)                                 // rings and straps
  aml = aml * amh
  aml = butterbp(aml, 5200, 4000)
  aen:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0)
  aout:a = tanh((abd + acl * noi * 0.7 + ast + as2 + aml * gstrap * 1.6) * 1.5) * aen * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// an arrow flies in. p4 level, p5 speed, p6 place
instr 11
  kx:k = line:k(0, p3, 1)
  noi:a = rand:a(1, 2)
  kf:k = 2300 - 900 * kx
  aw:a = reson(noi, kf, 260, 2)
  af:a = poscil:a(0.1, 118)                               // the feathers tremble
  aout:a = aw * (1 + af * 4) * kx^3 * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the shaft swings in the wood. p4 level, p5 pitch, p6 place
instr 12
  aen:a = expon:a(1, p3, 0.001)
  kf:k = expon:k(p5 * 1.2, p3, p5)
  a1:a = vco2(1, kf, 12)
  aout:a = a1 * aen * p4 * 0.35
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  isz:i = 261.626 / icps
  if i(ghit) == 2 then
  event_i "i", 11, 0, 0.28, amp, 1, 0.3
  event_i "i", 10, 0.28, 1, amp * 0.8, isz * i(gsize), 0.5, 2
  event_i "i", 12, 0.285, 0.35, amp, 62, 0.5
  else
  event_i "i", 10, 0, 1.6, amp, isz * i(gsize), 0.5, i(ghit)
  endif
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 3 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.4 * 6.25^size
  ring:k = Control("ring", 5)
  gring = ring
  strap:k = Control("strap", 6)
  gstrap = strap
  hit:k = Control("hit", 7)
  ghit = int(hit * 3 + 0.5)
endin

instr 95                                                  // the output for all notes together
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
