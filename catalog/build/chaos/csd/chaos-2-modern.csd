<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// chaos-2-modern.csd: The map as a wave
// Step 2 of 5: Build a chaotic synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.75, "rule"
chnset 21, "cc_rule"
chnset 1, "smooth"
chnset 22, "cc_smooth"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
rule:i = chnget:i("rule")
grule@global:k init 2.8 + rule * 1.2
smooth:i = chnget:i("smooth")
gsmooth@global:k init smooth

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

// the logistic map: x = r * x * (1 - x)
opcode Logistic(kclock:k, krule:k):k
  kx:k init 0.37
  if kclock > 0 then
  kx = krule * kx * (1 - kx)
  endif
  kx = limit:k(kx, 0.0001, 0.9999)
  xout kx
endop

// the same rule as an oscillator: one new number for each half period
opcode LogOsc(kcps:k, krule:k):a
  setksmps 1
  kx:k init 0.37
  old:k init 0.37
  kph:k init 0
  kph = kph + 2 * kcps / sr
  if kph >= 1 then
  kph = kph - 1
  old = kx
  kx = krule * kx * (1 - kx)
  kx = limit:k(kx, 0.0001, 0.9999)
  endif
  step:k = kx
  kline:k = old + (kx - old) * kph
  aout:a = a((step + (kline - step) * gsmooth) * 2 - 1)
  aout = dcblock2(aout)
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.35)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  sig:a = LogOsc(kcps, grule)
  env:k = madsr:k(0.01, 0.2, 0.8, 0.3)
  gaL = gaL + sig * env * amp * 1.3
  gaR = gaR + sig * env * amp * 1.3
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  rule:k = Control("rule", 3)
  grule = 2.8 + rule * 1.2
  smooth:k = Control("smooth", 4)
  gsmooth = smooth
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
