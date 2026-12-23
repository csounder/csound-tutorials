<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// clocks-1-modern.csd: Tick and tock
// Step 1 of 3: Build clocks and bells. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "kind"
chnset 21, "cc_kind"
chnset 0.6, "tick"
chnset 22, "cc_tick"
chnset 0.333, "tempo"
chnset 23, "cc_tempo"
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
gkind@global:k init int(kind * 4 + 0.5)
tick:i = chnget:i("tick")
gtick@global:k init tick
itempo:i = chnget:i("tempo")
gtempo@global:k init 0.5 * 8^itempo

// the function tables
// five clocks: ticks in a second, size of the case in HZ, bell in HZ, level of the bell
gclk@global:i = ftgen(20, 0, 32, -2, 5, 5200, 0, 0, 2, 1900, 1050, 0.5, 1, 620, 311, 1, 1.35, 1150, 700, 0.7, 0.5, 260, 196, 1.3)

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

// one tick. p4 level, p5 case, p6 tick or tock
instr 10
  acl:a = linseg:a(0, 0.0002, 1, 0.0008, 0, 0.004, 0, 0.0002, 0.4, 0.0008, 0, 1, 0) // the tooth falls, and bounces
  ifr:i = p5 * (p6 == 1 ? 1 : 0.86)
  a1:a = mode(acl, ifr, 11)
  a2:a = mode(acl, ifr * 2.37, 16)
  a3:a = mode(acl, ifr * 4.1, 20)
  noi:a = rand:a(1, 2)
  aout:a = ((a1 + a2 * 0.9 + a3 * 0.7) * ifr / sr * 7 + acl * noi * 0.3) * p4
  gaL = gaL + aout * 0.9
  gaR = gaR + aout * 0.8
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  krt:k = table:k(gkind * 4, 20)
  kcs:k = table:k(gkind * 4 + 1, 20)
  ktk:k = metro(krt * gtempo)
  ktc:k init 0
  if ktk == 1 then
  ktc = 1 - ktc
  event "i", 10, 0, 0.15, amp * gtick, kcs * kcps / 261.626, ktc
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
  gkind = int(kind * 4 + 0.5)
  tick:k = Control("tick", 4)
  gtick = tick
  ktempo:k = Control("tempo", 5)
  gtempo = 0.5 * 8^ktempo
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
