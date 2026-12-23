<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// insects-1-modern.csd: Wings
// Step 1 of 4: Build bees, crickets and cicadas. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.75, "kind"
chnset 21, "cc_kind"
chnset 0.4, "nerv"
chnset 22, "cc_nerv"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
nerv:i = chnget:i("nerv")
gnerv@global:k init nerv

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

// wings. the kind decides how fast they beat
opcode Wings(krel:k, iseed:i):a
  base:k = (gkind == 1 ? 170 : (gkind == 2 ? 480 : 225))
  wob:k = jspline:k(gnerv * 0.12, 1, 6)
  drift:k = jspline:k(0.03, 0.1, 0.5)
  frq:k = base * krel * (1 + wob + drift) * (1 + iseed * 0.03)
  aw1:a = vco2(1, frq)
  aw2:a = vco2(0.6, frq * 2.01, 2, 0.3)
  rough:a = rand:a(0.25, 2)
  abuzz:a = (aw1 + aw2) * (0.85 + rough)
  aout:a = resonx(abuzz, frq * 4, frq * 4, 1, 1)
  aout = aout * 0.25 + abuzz * 0.12
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  rel:k = kcps / 261.626              // middle c is the normal size
  bee:a = Wings(rel, 0)
  env:k = madsr:k(0.1, 0.1, 1, 0.2)
  gaL = gaL + bee * env * amp
  gaR = gaR + bee * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  nerv:k = Control("nerv", 4)
  gnerv = nerv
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
