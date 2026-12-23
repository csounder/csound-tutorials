<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// cross-4-modern.csd: Morph and blur
// Step 4 of 4: Build a cross synthesis effect. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0, "sec"
chnset 23, "cc_sec"
chnset 0, "kind"
chnset 24, "cc_kind"
chnset 0.46, "fol"
chnset 25, "cc_fol"
chnset 1, "amt"
chnset 26, "cc_amt"
chnset 0.7, "sharp"
chnset 27, "cc_sharp"
chnset 0, "blur"
chnset 28, "cc_blur"
chnset 0.333, "gain"
chnset 14, "cc_gain"
chnset 1, "learn"                                // 1 = not learning

gaL@global:a init 0                              // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                             // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                     // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
sec:i = chnget:i("sec")
gksec@global:k init int(sec * 3 + 0.5)
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
fol:i = chnget:i("fol")
gfol@global:k init 2 * 150^fol
amt:i = chnget:i("amt")
gamt@global:k init amt
sharp:i = chnget:i("sharp")
gsharp@global:k init sharp
blur:i = chnget:i("blur")
gblur@global:k init blur
igain:i = chnget:i("gain")
ggain@global:k init igain * 3

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gisec@global:i = ftgen(6, 0, 4, -2, 7, 8, 9, 0)  // the second sounds
gper@global:i = ftgen(7, 0, 0, 1, "perotin.aif", 0, 0, 0)
gsan@global:i = ftgen(8, 0, 0, 1, "santur1.aiff", 0, 0, 0)
gflu@global:i = ftgen(9, 0, 0, 1, "stoneflute.aif", 0, 0, 0)
gaB@global:a init 0                              // the second sound travels here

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

// four sounds to work with. middle c plays a recording at its own speed
opcode Source(kcps:k):a
  src:i = i(gksrc)
  if src == 0 then  // a synthesizer
  a1:a = vco2(0.5, kcps)
  a2:a = vco2(0.5, kcps * 1.004)
  kcf:k = expsegr:k(5000, 0.5, 900, 0.3, 300)
  aout:a = moogladder(a1 + a2, kcf, 0.3)
  else              // a recording in a loop
  ifn:i = table:i(src, 1)
  aph:a = phasor:a(kcps / 261.626 * ftsr(ifn) / ftlen(ifn))
  aout = table3:a(aph, ifn, 1)
  endif
  lev:i = table:i(src, 5)
  aout = aout * lev
  xout aout
endop

instr 1                                          // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                           // from -1 to 1
  kcps:k = icps * semitone(bend * 2)             // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
  if i(gksec) == 3 then
  sec:a = vco2(0.5, kcps)
  else
  if2:i = table:i(i(gksec), 6)
  aph:a = phasor:a(kcps / 261.626 * ftsr(if2) / ftlen(if2))
  sec = table3:a(aph, if2, 1)
  endif
  gaB = gaB + sec * env * amp * 0.8
endin

instr 90                                         // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  src:k = Control("src", 3)
  gksrc = int(src * 3 + 0.5)
  mix:k = Control("mix", 4)
  gmix = mix
  sec:k = Control("sec", 5)
  gksec = int(sec * 3 + 0.5)
  kind:k = Control("kind", 6)
  gkind = int(kind * 3 + 0.5)
  fol:k = Control("fol", 7)
  gfol = 2 * 150^fol
  amt:k = Control("amt", 8)
  gamt = amt
  sharp:k = Control("sharp", 9)
  gsharp = sharp
  blur:k = Control("blur", 10)
  gblur = blur
  kgain:k = Control("gain", 11)
  ggain = kgain * 3
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  sec:a = gaB * gvolume * gvolume * 2
  gaB = 0
  loud:k = rms(ain, 50)
  loud = portk(loud, gfol / 1000)
  fone:f = pvsanal(ain, 1024, 256, 1024, 1)
  ftwo:f = pvsanal(sec, 1024, 256, 1024, 1)
  ffl:f = pvsfilter(ftwo, fone, gamt, 30)
  fmo:f = pvsmorph(fone, ftwo, gamt, gsharp * gamt)
  fsm1:f = pvsblur(ffl, gblur, 1)
  fsm2:f = pvsblur(fmo, gblur, 1)
  spe:a = pvsynth(fsm1)
  mor:a = pvsynth(fsm2)
  if gkind == 0 then
  awL:a = sec * loud * 2.5 * ggain
  elseif gkind == 1 then
  awL = ain * sec * 6 * ggain
  elseif gkind == 2 then
  awL = spe * ggain
  else
  awL = mor * 1.5 * ggain
  endif
  awR:a = awL
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                        // tanh keeps the peaks from clipping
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
