<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// crash-1-modern.csd: Stick and slip
// Step 1 of 3: Build screeching tires and a car crash. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.595, "skid"
chnset 22, "cc_skid"
chnset 0.7, "squeal"
chnset 23, "cc_squeal"
chnset 0.459, "grip"
chnset 24, "cc_grip"
chnset 1, "learn"                                    // 1 = not learning

gaL@global:a init 0                                  // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                 // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                         // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
skid:i = chnget:i("skid")
gskid@global:k init 0.3 * 16.6667^skid
squeal:i = chnget:i("squeal")
gsqueal@global:k init squeal
grip:i = chnget:i("grip")
ggrip@global:k init 500 * 3.6^grip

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

// tires. p4 level, p5 pitch
instr 10
  kx:k = line:k(0, p3, 1)
  slow:k = 1 - 0.45 * kx * kx                        // the car gets slower
  k1:k = jspline:k(0.035, 4, 14)
  k2:k = jspline:k(0.05, 3, 11)
  kf:k = p5 * slow * (1 + k1)
  a1:a = vco2(0.5, kf, 4, 0.3)
  a2:a = vco2(0.45, kf * 1.127 * (1 + k2), 4, 0.35)  // four tires, four pitches
  a3:a = vco2(0.35, kf * 0.914 * (1 - k2), 4, 0.3)
  noi:a = rand:a(1, 2)
  asq:a = (a1 + a2 + a3) * (1 + noi * 0.35)
  asq = butterbp(asq, kf * 1.6, kf * 2.2)
  rub:a = butterbp(noi, 1400 * slow, 1600)
  env:a = linseg:a(0, 0.05, 1, p3 - 0.13, 0.8, 0.08, 0)
  aout:a = (asq * gsqueal * 0.9 + rub * (1.1 - gsqueal) * 0.7) * env * p4
  gaL = gaL + aout * 0.8
  gaR = gaR + aout
endin

instr 1                                              // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                               // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                 // two semitones up or down
  event_i "i", 10, 0, i(gskid), amp, i(ggrip) * icps / 261.626
endin

instr 90                                             // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  skid:k = Control("skid", 4)
  gskid = 0.3 * 16.6667^skid
  squeal:k = Control("squeal", 5)
  gsqueal = squeal
  grip:k = Control("grip", 6)
  ggrip = 500 * 3.6^grip
endin

instr 95                                             // the output for all notes together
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
