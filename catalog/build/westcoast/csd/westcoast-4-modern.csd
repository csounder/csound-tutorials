<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// westcoast-4-modern.csd: A complex oscillator
// Step 4 of 5: Build a West Coast synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.4, "fold"
chnset 21, "cc_fold"
chnset 0.575, "sym"
chnset 22, "cc_sym"
chnset 0.4, "fenv"
chnset 23, "cc_fenv"
chnset 0.161, "ratio"
chnset 24, "cc_ratio"
chnset 0.1, "fmi"
chnset 25, "cc_fmi"
chnset 0, "ami"
chnset 26, "cc_ami"
chnset 0.889, "strike"
chnset 27, "cc_strike"
chnset 0.54, "ldec"
chnset 28, "cc_ldec"
chnset 0.1, "held"
chnset 14, "cc_held"
chnset 0.5, "rel"
chnset 17, "cc_rel"
chnset 1, "learn"                                      // 1 = not learning

gaL@global:a init 0                                    // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                   // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                           // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ifold:i = chnget:i("fold")
gfold@global:k init ifold
sym:i = chnget:i("sym")
gsym@global:k init -1 + sym * 2
fenv:i = chnget:i("fenv")
gfenv@global:k init fenv
ratio:i = chnget:i("ratio")
gratio@global:k init 0.25 + ratio * 7.75
fmi:i = chnget:i("fmi")
gfmi@global:k init fmi
ami:i = chnget:i("ami")
gami@global:k init ami
strike:i = chnget:i("strike")
gstrike@global:k init 0.1 + strike * 0.9
ldec:i = chnget:i("ldec")
gldec@global:k init 0.05 * 100^ldec
held:i = chnget:i("held")
gheld@global:k init held
rel:i = chnget:i("rel")
grel@global:k init 0.05 * 100^rel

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

// a smooth folder: the sine of a sine
opcode Folder(ain:a, kfold:k, ksym:k):a
  aout:a = sin((ain + ksym) * (1.57 + kfold * 9))
  aout = dcblock2(aout)
  xout aout
endop

// a low-pass gate: loudness and brightness fall together
opcode Gate(ain:a, kctl:k, ivel:i):a
  klag:k = portk(kctl, 0.004)  // the lamp in the vactrol is not fast
  kcf:k = 60 + 11000 * (klag^2.2) * (0.4 + 0.6 * ivel)
  a1:a = tone(ain, kcf)
  aout:a = tone(a1, kcf * 1.5)
  aout = aout * sqrt(klag)
  xout aout
endop

instr 1                                                // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.4)
  bend:k = pchbend:k()                                 // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                   // two semitones up or down
  vel:i = amp / 0.4
  kstr:k = expsegr:k(1, i(gldec), 0.02, i(grel), 0.001)
  gate:k = linsegr:k(1, 1, 1, i(grel), 0)
  ctl:k = gstrike * (gheld * gate + (1 - gheld) * kstr)
  mod:a = poscil:a(1, kcps * gratio)                   // the modulation oscillator
  sine:a = poscil:a(1, kcps * (1 + a(gfmi) * 2 * mod))
  sine = sine * (1 - gami) + sine * mod * gami
  kfold:k = gfold * (1 - gfenv) + gfold * gfenv * ctl  // the strike folds it too
  sig:a = Folder(sine, kfold, gsym)
  aout:a = Gate(sig, ctl, vel)
  gaL = gaL + aout * amp * 1.4
  gaR = gaR + aout * amp * 1.4
endin

instr 90                                               // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kfold:k = Control("fold", 3)
  gfold = kfold
  sym:k = Control("sym", 4)
  gsym = -1 + sym * 2
  fenv:k = Control("fenv", 5)
  gfenv = fenv
  ratio:k = Control("ratio", 6)
  gratio = 0.25 + ratio * 7.75
  fmi:k = Control("fmi", 7)
  gfmi = fmi
  ami:k = Control("ami", 8)
  gami = ami
  strike:k = Control("strike", 9)
  gstrike = 0.1 + strike * 0.9
  ldec:k = Control("ldec", 10)
  gldec = 0.05 * 100^ldec
  held:k = Control("held", 11)
  gheld = held
  rel:k = Control("rel", 14)
  grel = 0.05 * 100^rel
endin

instr 95                                               // the output for all notes together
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
