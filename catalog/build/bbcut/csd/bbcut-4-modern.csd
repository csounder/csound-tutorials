<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// bbcut-4-modern.csd: bbcut
// Step 4 of 4: Build a breakbeat cutter. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.421, "bpm"
chnset 23, "cc_bpm"
chnset 0.5, "cuts"
chnset 24, "cc_cuts"
chnset 0.5, "order"
chnset 25, "cc_order"
chnset 0.2, "roll"
chnset 26, "cc_roll"
chnset 0.1, "back"
chnset 27, "cc_back"
chnset 0, "mode"
chnset 28, "cc_mode"
chnset 0.333, "rep"
chnset 14, "cc_rep"
chnset 0.2, "stut"
chnset 15, "cc_stut"
chnset 0, "sspd"
chnset 16, "cc_sspd"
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
bpm:i = chnget:i("bpm")
gbpm@global:k init 60 + bpm * 140
cuts:i = chnget:i("cuts")
gcuts@global:k init int(cuts * 2 + 0.5)
order:i = chnget:i("order")
gorder@global:k init order
roll:i = chnget:i("roll")
groll@global:k init roll
back:i = chnget:i("back")
gback@global:k init back
imode:i = chnget:i("mode")
gmode@global:k init int(imode * 1 + 0.5)
rep:i = chnget:i("rep")
grep@global:k init int(rep * 3 + 0.5)
stut:i = chnget:i("stut")
gstut@global:k init stut
sspd:i = chnget:i("sspd")
gsspd@global:k init int(sspd * 2 + 0.5)

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gcut@global:i = ftgen(11, 0, 4, -2, 4, 8, 16, 16) // number of pieces
gaC@global:a init 0                              // the pieces come here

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

// plays one piece of the loop
instr 10
  dir:i = p5
  ist:i = (dir > 0 ? p4 : p4 + p3 * sr)
  aline:a = line:a(ist, 1, ist + sr * dir)
  apc:a = table3:a(aline, 2, 0, 0, 1)            // the end is followed by the beginning
  env:a = linseg:a(0, 0.002, 1, p3 - 0.008, 1, 0.006, 0)
  gaC = gaC + apc * env * p6
endin

instr 1                                          // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                           // from -1 to 1
  kcps:k = icps * semitone(bend * 2)             // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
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
  bpm:k = Control("bpm", 5)
  gbpm = 60 + bpm * 140
  cuts:k = Control("cuts", 6)
  gcuts = int(cuts * 2 + 0.5)
  order:k = Control("order", 7)
  gorder = order
  roll:k = Control("roll", 8)
  groll = roll
  back:k = Control("back", 9)
  gback = back
  kmode:k = Control("mode", 10)
  gmode = int(kmode * 1 + 0.5)
  rep:k = Control("rep", 11)
  grep = int(rep * 3 + 0.5)
  stut:k = Control("stut", 12)
  gstut = stut
  sspd:k = Control("sspd", 13)
  gsspd = int(sspd * 2 + 0.5)
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  open:k = rms(aL + aR, 10)
  open = portk((open > 0.0005 ? 1 : 0), 0.02)
  kn:k = table:k(gcuts, 11)
  kph:k = phasor:k(gbpm / 240)
  piece:k = int(kph * kn)
  kls:k = 240 / gbpm / kn                        // length of one piece
  if changed2(piece) == 1 then
  kd1:k = random:k(0, 1)
  kd2:k = random:k(0, 1)
  kd3:k = random:k(0, 1)
  kpk:k = random:k(0, kn)
  kplay:k = (kd1 < gorder ? int(kpk) : piece)    // another piece, or the right one
  dir:k = (kd2 < gback ? -1 : 1)
  if kd3 < groll then                            // a roll: the same piece, two, three or four times
  num:k = 2 + int(kpk) % 3
  ki:k = 0
  while ki < num do
  event "i", 10, ki * kls / num, kls / num, kplay / kn * ftlen(2), dir, 0.4 + 0.4 * (ki + 1) / num
  ki = ki + 1
  od
  else
  event "i", 10, 0, kls, kplay / kn * ftlen(2), dir, 0.8
  endif
  endif
  if changed2(gbpm, gcuts, grep, gstut, gsspd) == 1 then
  reinit Again
  endif
Again:
  sub:i = table:i(i(gcuts), 11)
  cut:a = bbcutm((aL + aR) * 0.5, i(gbpm) / 60, sub * 2, 4, 1, i(grep) + 1, i(gsspd) + 2, i(gstut), 1)
  rireturn
  if gmode == 0 then
  awL:a = gaC * open * gvolume * gvolume * 2
  else
  awL = cut
  endif
  awR:a = awL
  gaC = 0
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
