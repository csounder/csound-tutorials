<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// strikes-2-modern.csd: The swing
// Step 2 of 3: Build a home run and a strike. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.8, "sweet"
chnset 22, "cc_sweet"
chnset 0.8, "power"
chnset 23, "cc_power"
chnset 0.5, "swing"
chnset 24, "cc_swing"
chnset 1, "learn"                             // 1 = not learning

gaL@global:a init 0                           // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                          // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                  // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 2 + 0.5)
sweet:i = chnget:i("sweet")
gsweet@global:k init sweet
power:i = chnget:i("power")
gpower@global:k init power
swing:i = chnget:i("swing")
gswing@global:k init swing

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

// bat and ball. p4 level, p5 wood 0 or metal 1, p6 place
instr 10
  isw:i = i(gsweet)
  acl:a = linseg:a(0, 0.0002, 1, 0.0007 + 0.002 * (1 - i(gpower)), 0, 1, 0)
  noi:a = rand:a(1, 2)
  ifr:i = (p5 == 0 ? 540 : 1850)
  iq:i = (p5 == 0 ? 22 : 320)
  a1:a = mode(acl, 172, (p5 == 0 ? 16 : 40))  // this one stings your hands
  a2:a = mode(acl, ifr, iq)
  a3:a = mode(acl, ifr * 2.27, iq * 0.9)
  a4:a = mode(acl, ifr * 3.65, iq * 0.8)
  aen:a = expon:a(1, 0.025, 0.001)
  aout:a = a1 * 0.02 * (1.1 - isw) + (a2 * 1.2 + a3 + a4 * 0.8) * ifr / sr * 2.2 * (0.35 + isw) + acl * noi * 1.2 * (0.4 + isw) + noi * aen * 0.25
  aout = tanh(aout * 1.6) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the swing. p4 level, p5 length, p6 place
instr 11
  kx:k = line:k(0, p3, 1)
  ks:k = sin(kx * 3.14159)^3
  noi:a = rand:a(1, 2)
  aout:a = butterbp(noi, 250 + 1300 * ks, 300 + 500 * ks)
  aout = aout * ks * p4 * 1.3
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                       // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                        // from -1 to 1
  kcps:k = icps * semitone(bend * 2)          // two semitones up or down
  if i(gact) < 2 then
  event_i "i", 11, 0, 0.34, amp * i(gswing), 1, 0.4
  event_i "i", 10, 0.17, 0.8, amp * i(gpower), i(gact), 0.5
  endif
endin

instr 90                                      // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 2 + 0.5)
  sweet:k = Control("sweet", 4)
  gsweet = sweet
  power:k = Control("power", 5)
  gpower = power
  swing:k = Control("swing", 6)
  gswing = swing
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
