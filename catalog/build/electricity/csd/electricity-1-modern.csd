<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// electricity-1-modern.csd: The hum
// Step 1 of 4: Build electricity: hum, sizzle and a Tesla coil. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.6, "volts"
chnset 22, "cc_volts"
chnset 1, "mains"
chnset 23, "cc_mains"
chnset 0.5, "buzz"
chnset 24, "cc_buzz"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
volts:i = chnget:i("volts")
gvolts@global:k init volts
mains:i = chnget:i("mains")
gmains@global:k init int(mains * 1 + 0.5)
ibuzz:i = chnget:i("buzz")
gkbuzz@global:k init ibuzz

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

// a transformer
opcode Hum():a
  kfr:k = (gmains == 0 ? 50 : 60)
  a1:a = poscil:a(0.35, kfr * 2)  // the iron is pulled twice in every period
  a2:a = poscil:a(0.16, kfr * 4)
  a3:a = poscil:a(0.1 * gkbuzz, kfr * 6)
  ab:a = vco2(0.3 * gkbuzz * gvolts, kfr * 2, 2, 0.06)
  ab = butterbp(ab, 1400, 1800)
  aout:a = (a1 + a2 + a3) * (0.4 + gvolts * 0.6) + ab * 1.4
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  aout:a = Hum()
  env:k = madsr:k(0.02, 0.1, 1, 0.05)
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  volts:k = Control("volts", 4)
  gvolts = volts
  mains:k = Control("mains", 5)
  gmains = int(mains * 1 + 0.5)
  kbuzz:k = Control("buzz", 6)
  gkbuzz = kbuzz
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
