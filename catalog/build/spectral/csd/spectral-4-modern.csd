<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// spectral-4-modern.csd: From one sound into another
// Step 4 of 5: Build a spectral synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "smp"
chnset 21, "cc_smp"
chnset 0.105, "start"
chnset 22, "cc_start"
chnset 0.5, "speed"
chnset 23, "cc_speed"
chnset 0, "frz"
chnset 24, "cc_frz"
chnset 0, "blur"
chnset 25, "cc_blur"
chnset 0.667, "smp2"
chnset 26, "cc_smp2"
chnset 0, "morph"
chnset 27, "cc_morph"
chnset 0.472, "att"
chnset 16, "cc_att"
chnset 0.564, "rel"
chnset 17, "cc_rel"
chnset 1, "learn"                                     // 1 = not learning

gaL@global:a init 0                                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
smp:i = chnget:i("smp")
gsmp@global:k init int(smp * 3 + 0.5)
istart:i = chnget:i("start")
gstart@global:k init istart * 0.95
speed:i = chnget:i("speed")
gspeed@global:k init speed * 2
frz:i = chnget:i("frz")
gfrz@global:k init int(frz * 1 + 0.5)
blur:i = chnget:i("blur")
gblur@global:k init blur * 2
smp2:i = chnget:i("smp2")
gsmp2@global:k init int(smp2 * 3 + 0.5)
morph:i = chnget:i("morph")
gmorph@global:k init morph
att:i = chnget:i("att")
gatt@global:k init 0.001 * 4000^att
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 300^rel

// the function tables
gsam@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)        // the numbers of the samples
gspe@global:i = ftgen(2, 0, 0, 1, "speech1.aiff", 0, 0, 0)
gper@global:i = ftgen(3, 0, 0, 1, "perotin.aif", 0, 0, 0)
gsan@global:i = ftgen(4, 0, 0, 1, "santur1.aiff", 0, 0, 0)
gflu@global:i = ftgen(5, 0, 0, 1, "stoneflute.aif", 0, 0, 0)
glev@global:i = ftgen(6, 0, 4, -2, 2.4, 1.6, 1.2, 1)  // their levels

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

// reads a sample in a loop
opcode Reader(isnd:i, kstart:k, kspeed:k):a
  ifn:i = table:i(isnd, 1)
  lev:i = table:i(isnd, 6)
  len:i = ftlen(ifn)
  aph:a = phasor:a(kspeed * ftsr(ifn) / len, i(kstart))
  aout:a = table3:a(aph, ifn, 1)
  aout = aout * lev
  xout aout
endop

instr 1                                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                  // two semitones up or down
  ain:a = Reader(i(gsmp), gstart, gspeed)
  in2:a = Reader(i(gsmp2), gstart, gspeed)
  fsnd:f = pvsanal(ain, 1024, 256, 1024, 1)
  fsn2:f = pvsanal(in2, 1024, 256, 1024, 1)
  fmor:f = pvsmorph(fsnd, fsn2, gmorph, gmorph)       // levels and frequencies
  old:k = timeinsts()
  frz:k = (gfrz == 1 && old > 0.15 ? 1 : 0)
  fice:f = pvsfreeze(fmor, frz, frz)
  fblr:f = pvsblur(fice, gblur, 2)
  fpit:f = pvscale(fblr, kcps / 261.6)
  aout:a = pvsynth(fpit)
  env:k = madsr:k(i(gatt), 0.1, 1, i(grel))
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  smp:k = Control("smp", 3)
  gsmp = int(smp * 3 + 0.5)
  kstart:k = Control("start", 4)
  gstart = kstart * 0.95
  speed:k = Control("speed", 5)
  gspeed = speed * 2
  frz:k = Control("frz", 6)
  gfrz = int(frz * 1 + 0.5)
  blur:k = Control("blur", 7)
  gblur = blur * 2
  smp2:k = Control("smp2", 8)
  gsmp2 = int(smp2 * 3 + 0.5)
  morph:k = Control("morph", 9)
  gmorph = morph
  att:k = Control("att", 13)
  gatt = 0.001 * 4000^att
  rel:k = Control("rel", 14)
  grel = 0.02 * 300^rel
endin

instr 95                                              // the output for all notes together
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
