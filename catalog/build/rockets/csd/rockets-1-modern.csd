<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// rockets-1-modern.csd: Ignition
// Step 1 of 3: Build a rocket launch. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.8, "thrust"
chnset 23, "cc_thrust"
chnset 0.6, "crackle"
chnset 24, "cc_crackle"
chnset 0.771, "build"
chnset 25, "cc_build"
chnset 0.683, "burn"
chnset 26, "cc_burn"
chnset 1, "learn"                                      // 1 = not learning

gaL@global:a init 0                                    // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                   // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                           // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
thrust:i = chnget:i("thrust")
gthrust@global:k init thrust
crackle:i = chnget:i("crackle")
gcrackle@global:k init crackle
build:i = chnget:i("build")
gbuild@global:k init 0.05 * 120^build
burn:i = chnget:i("burn")
gburn@global:k init 1 * 25^burn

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

// fire. p4 level, p5 size, p6 ignition, p7 climb
instr 10
  kup:k = transeg:k(0, p6, 2, 1, p7, 0, 1)
  kaw:k = linseg:k(0, p6, 0, p7, 1)                    // how far away it is
  noi:a = rand:a(1, 2)
  no2:a = pinker()
  kcf:k = (120 + 2200 * kup * kup) / (1 + kaw * 7) / p5^0.4
  low:a = butterlp(noi, kcf)
  rum:a = tone(no2, 60 / p5^0.5)
  ksh:k = randomi:k(0.5, 1.3, 11 / p5^0.3, 3)
  bod:a = (low * 2.6 + rum * 7 * ksh) * kup * gthrust
  acr:a = dust2:a(1, (260 * kup + 1) / (1 + kaw * 3))  // the wave breaks
  acr = butterlp(acr, 5200 / (1 + kaw * 5))
  bod = bod + acr * gcrackle * kup * 2.2
  bod = tanh(bod * 1.7) * (1 - kaw)^1.4
  end:a = linseg:a(1, p3 - 0.3, 1, 0.3, 0)
  aout:a = bod * end * p4
  gaL = gaL + aout
  ars:a = delay(aout, 0.007)
  gaR = gaR + ars
endin

instr 1                                                // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                 // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                   // two semitones up or down
  event_i "i", 10, 0, i(gbuild) + i(gburn), amp, i(gsize) * 261.626 / icps, i(gbuild), i(gburn)
endin

instr 90                                               // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  thrust:k = Control("thrust", 5)
  gthrust = thrust
  crackle:k = Control("crackle", 6)
  gcrackle = crackle
  build:k = Control("build", 7)
  gbuild = 0.05 * 120^build
  burn:k = Control("burn", 8)
  gburn = 1 * 25^burn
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
