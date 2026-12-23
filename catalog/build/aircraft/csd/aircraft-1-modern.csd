<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// aircraft-1-modern.csd: Blades
// Step 1 of 3: Build a helicopter and a jet engine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.6, "power"
chnset 22, "cc_power"
chnset 0.333, "blades"
chnset 23, "cc_blades"
chnset 0.6, "slap"
chnset 24, "cc_slap"
chnset 0.4, "whine"
chnset 25, "cc_whine"
chnset 0.6, "roar"
chnset 26, "cc_roar"
chnset 0.481, "start"
chnset 27, "cc_start"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
power:i = chnget:i("power")
gpower@global:k init power
blades:i = chnget:i("blades")
gblades@global:k init int(blades * 3 + 0.5)
slap:i = chnget:i("slap")
gslap@global:k init slap
whine:i = chnget:i("whine")
gwhine@global:k init whine
roar:i = chnget:i("roar")
groar@global:k init roar
istart:i = chnget:i("start")
gstart@global:k init 0.1 * 120^istart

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

// rotor, tail and turbine
opcode Heli(krel:k, kpow:k):a
  kbl:k = gblades + 2
  rot:k = (2.4 + 3.4 * kpow) * krel          // turns in a second
  kbp:k = rot * kbl
  aph:a = phasor:a(kbp)
  noi:a = rand:a(1, 2)
  wsh:a = (1 - aph)^4                        // each blade pushes the air down
  air:a = butterlp(noi, 350 + 1200 * kpow)
  pls:a = mpulse(1, 1 / kbp)
  asl:a = reson(pls, 95, 45, 1)
  as2:a = butterbp(pls * 20, 420, 500)
  amn:a = air * wsh * 1.4 + (asl * 26 + as2 * 1.2) * gslap
  atl:a = vco2(0.12, rot * 5.1 * 2, 2, 0.3)  // the small rotor at the tail
  ktu:k = (1900 + 1400 * kpow) * krel
  atu:a = poscil:a(0.05, ktu)
  at2:a = poscil:a(0.03, ktu * 1.51)
  aro:a = butterbp(noi, 900, 900)
  aout:a = amn + atl * 0.6 + (atu + at2) * gwhine * 1.6 + aro * groar * 0.16
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  kup:k = linseg:k(0.05, i(gstart), 1, 1, 1)
  hel:a = Heli(kcps / 261.626, gpower * kup)
  env:k = madsr:k(0.1, 0.1, 1, 0.4)
  gaL = gaL + hel * env * 0.8 * amp
  gaR = gaR + hel * env * 0.8 * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  power:k = Control("power", 4)
  gpower = power
  blades:k = Control("blades", 5)
  gblades = int(blades * 3 + 0.5)
  slap:k = Control("slap", 6)
  gslap = slap
  whine:k = Control("whine", 7)
  gwhine = whine
  roar:k = Control("roar", 8)
  groar = roar
  kstart:k = Control("start", 9)
  gstart = 0.1 * 120^kstart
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
