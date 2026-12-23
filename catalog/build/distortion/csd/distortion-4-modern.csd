<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// distortion-4-modern.csd: The loudspeaker
// Step 4 of 4: Build a distortion. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "src"
chnset 21, "cc_src"
chnset 0.6, "mix"
chnset 22, "cc_mix"
chnset 0.469, "drive"
chnset 23, "cc_drive"
chnset 0.25, "kind"
chnset 24, "cc_kind"
chnset 0.3, "bias"
chnset 25, "cc_bias"
chnset 0.3, "tight"
chnset 26, "cc_tight"
chnset 0.5, "bass"
chnset 27, "cc_bass"
chnset 0.5, "mid"
chnset 28, "cc_mid"
chnset 0.5, "treb"
chnset 14, "cc_treb"
chnset 0.5, "cab"
chnset 15, "cc_cab"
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
drive:i = chnget:i("drive")
gdrive@global:k init 1 * 200^drive
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
bias:i = chnget:i("bias")
gbias@global:k init bias
tight:i = chnget:i("tight")
gtight@global:k init tight
bass:i = chnget:i("bass")
gbass@global:k init -15 + bass * 30
mid:i = chnget:i("mid")
gmid@global:k init -15 + mid * 30
treb:i = chnget:i("treb")
gtreb@global:k init -15 + treb * 30
cab:i = chnget:i("cab")
gcab@global:k init cab

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels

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

// five curves
opcode Curve(ain:a):a
  ax:a = ain * gdrive
  if gkind == 0 then      // hard
  aout:a = limit:a(ax, -1, 1)
  elseif gkind == 1 then  // soft
  aout = tanh(ax)
  elseif gkind == 2 then  // tube: the two halves of the wave are not treated alike
  aout = tanh(ax + gbias) - tanh(ax * 0.5 - gbias) * 0.35
  elseif gkind == 3 then  // fuzz: nearly a square wave
  aout = tanh(ax * 8 + gbias * 3)
  else                     // folding
  aout = sin(ax * 1.57)
  endif
  aout = dcblock2(aout)
  aout = aout * 0.5
  xout aout
endop

// bass, middle and treble
opcode Tone(ain:a):a
  a1:a = pareq(ain, 150, ampdb(gbass), 0.7, 1)
  a2:a = pareq(a1, 800, ampdb(gmid), 0.7, 0)
  aout:a = pareq(a2, 3500, ampdb(gtreb), 0.7, 2)
  xout aout
endop

// a guitar loudspeaker
opcode Speaker(ain:a):a
  a1:a = butterhp(ain, 75)
  a1 = pareq(a1, 110, 1.8, 1.2, 0)
  a1 = pareq(a1, 2800, 2, 1.5, 0)
  a1 = butterlp(a1, 4800)
  a1 = butterlp(a1, 5500)
  aout:a = ain * (1 - gcab) + a1 * gcab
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
  drive:k = Control("drive", 5)
  gdrive = 1 * 200^drive
  kind:k = Control("kind", 6)
  gkind = int(kind * 4 + 0.5)
  bias:k = Control("bias", 7)
  gbias = bias
  tight:k = Control("tight", 8)
  gtight = tight
  bass:k = Control("bass", 9)
  gbass = -15 + bass * 30
  mid:k = Control("mid", 10)
  gmid = -15 + mid * 30
  treb:k = Control("treb", 11)
  gtreb = -15 + treb * 30
  cab:k = Control("cab", 12)
  gcab = cab
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aiL:a = atone(aL, 20 + gtight * 500)
  aiR:a = atone(aR, 20 + gtight * 500)
  awL:a = Curve(aiL)
  awR:a = Curve(aiR)
  awL = Tone(awL)
  awR = Tone(awR)
  awL = Speaker(awL)
  awR = Speaker(awR)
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
