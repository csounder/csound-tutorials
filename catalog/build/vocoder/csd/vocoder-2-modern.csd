<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vocoder-2-modern.csd: One band
// Step 2 of 5: Build a vocoder. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "mod"
chnset 21, "cc_mod"
chnset 0.429, "speed"
chnset 22, "cc_speed"
chnset 0.303, "att"
chnset 15, "cc_att"
chnset 0.435, "rel"
chnset 16, "cc_rel"
chnset 1, "learn"                                 // 1 = not learning

gaL@global:a init 0                               // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                              // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                      // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
mod:i = chnget:i("mod")
gkmod@global:k init int(mod * 3 + 0.5)
speed:i = chnget:i("speed")
gspeed@global:k init 0.25 + speed * 1.75
att:i = chnget:i("att")
gatt@global:k init 0.001 * 2000^att
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel

// the function tables
gimod@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)
gspe@global:i = ftgen(2, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ghel@global:i = ftgen(3, 0, 0, 1, "hellorcb.aif", 0, 0, 0)
gdru@global:i = ftgen(4, 0, 0, 1, "drumloop.aif", 0, 0, 0)
gper@global:i = ftgen(5, 0, 0, 1, "perotin.aif", 0, 0, 0)
glev@global:i = ftgen(6, 0, 4, -2, 3, 1, 1.2, 2)  // their levels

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

// the sound that gives the words. it runs in a loop from the start of the note
opcode Words():a
  ifn:i = table:i(i(gkmod), 1)
  lev:i = table:i(i(gkmod), 6)
  aph:a = phasor:a(gspeed * ftsr(ifn) / ftlen(ifn))
  aout:a = table3:a(aph, ifn, 1)
  aout = aout * lev
  xout aout
endop

instr 1                                           // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                            // from -1 to 1
  kcps:k = icps * semitone(bend * 2)              // two semitones up or down
  words:a = Words()
  car:a = vco2(1, kcps)
  band:a = butterbp(words, 800, 200)              // one band of the voice
  loud:k = rms(band, 20)
  acb:a = butterbp(car, 800, 200)                 // the same band of the synthesizer
  aout:a = acb * loud * 12
  env:k = madsr:k(i(gatt), 0.1, 1, i(grel))
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                          // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  mod:k = Control("mod", 3)
  gkmod = int(mod * 3 + 0.5)
  speed:k = Control("speed", 4)
  gspeed = 0.25 + speed * 1.75
  att:k = Control("att", 12)
  gatt = 0.001 * 2000^att
  rel:k = Control("rel", 13)
  grel = 0.02 * 200^rel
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
