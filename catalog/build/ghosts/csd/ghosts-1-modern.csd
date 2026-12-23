<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// ghosts-1-modern.csd: A tone that does not know where to go
// Step 1 of 4: Build a ghost. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.417, "wail"
chnset 21, "cc_wail"
chnset 0.508, "wander"
chnset 22, "cc_wander"
chnset 0.684, "att"
chnset 28, "cc_att"
chnset 0.776, "rel"
chnset 14, "cc_rel"
chnset 1, "learn"                          // 1 = not learning

gaL@global:a init 0                        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
wail:i = chnget:i("wail")
gwail@global:k init wail * 12
wander:i = chnget:i("wander")
gwander@global:k init 0.05 * 60^wander
att:i = chnget:i("att")
gatt@global:k init 0.05 * 80^att
rel:i = chnget:i("rel")
grel@global:k init 0.1 * 80^rel

// the function tables
gcos@global:i = ftgen(1, 0, 16384, 11, 1)  // cosine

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

instr 1                                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.4)
  bend:k = pchbend:k()                     // from -1 to 1
  kcps:k = icps * semitone(bend * 2)       // two semitones up or down
  kw:k = jspline:k(gwail, gwander * 0.4, gwander * 1.5)
  vib:k = poscil:k(0.25, 5.5 + kw * 0.05)
  frq:k = kcps * semitone(kw + vib)
  env:a = linsegr:a(0, i(gatt), 1, 1, 1, i(grel), 0)
  aout:a = poscil:a(env, frq)
  gaL = gaL + aout * amp
  gaR = gaR + aout * amp
endin

instr 90                                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  wail:k = Control("wail", 3)
  gwail = wail * 12
  wander:k = Control("wander", 4)
  gwander = 0.05 * 60^wander
  att:k = Control("att", 10)
  gatt = 0.05 * 80^att
  rel:k = Control("rel", 11)
  grel = 0.1 * 80^rel
endin

instr 95                                   // the output for all notes together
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
