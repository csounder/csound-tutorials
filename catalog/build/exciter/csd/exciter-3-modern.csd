<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// exciter-3-modern.csd: Sharper attacks
// Step 3 of 3: Build an aural exciter. Modern (Csound 7) style.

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
chnset 0.57, "tune"
chnset 23, "cc_tune"
chnset 0.31, "drive"
chnset 24, "cc_drive"
chnset 0.4, "amt"
chnset 25, "cc_amt"
chnset 0.5, "odd"
chnset 26, "cc_odd"
chnset 0.504, "btune"
chnset 27, "cc_btune"
chnset 0, "bamt"
chnset 28, "cc_bamt"
chnset 0, "snap"
chnset 14, "cc_snap"
chnset 0, "solo"
chnset 15, "cc_solo"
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
tune:i = chnget:i("tune")
gtune@global:k init 1000 * 9^tune
drive:i = chnget:i("drive")
gdrive@global:k init 1 + drive * 29
amt:i = chnget:i("amt")
gamt@global:k init amt
odd:i = chnget:i("odd")
godd@global:k init odd
btune:i = chnget:i("btune")
gbtune@global:k init 40 * 5^btune
bamt:i = chnget:i("bamt")
gbamt@global:k init bamt
snap:i = chnget:i("snap")
gsnap@global:k init snap
solo:i = chnget:i("solo")
gsolo@global:k init int(solo * 1 + 0.5)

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

// new harmonics from the upper part
opcode Highs(ain:a):a
  aup:a = butterhp(ain, gtune)
  aup = butterhp(aup, gtune)
  bend:a = tanh(aup * gdrive)       // odd harmonics
  even:a = abs(aup * gdrive)        // even harmonics
  even = tanh(even)
  new:a = bend * godd + even * (1 - godd)
  new = butterhp(new, gtune * 1.3)  // keep only what is above
  aout:a = new * 0.25
  xout aout
endop

// the low note that is not there
opcode Lows(ain:a):a
  low:a = butterlp(ain, gbtune)
  low = butterlp(low, gbtune)
  harm:a = tanh(low * 8) * 0.4 + abs(low) * 1.2  // the 2nd and 3rd harmonic
  harm = dcblock2(harm)
  harm = butterhp(harm, gbtune)
  harm = butterlp(harm, gbtune * 5)
  xout harm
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
  tune:k = Control("tune", 5)
  gtune = 1000 * 9^tune
  drive:k = Control("drive", 6)
  gdrive = 1 + drive * 29
  amt:k = Control("amt", 7)
  gamt = amt
  odd:k = Control("odd", 8)
  godd = odd
  btune:k = Control("btune", 9)
  gbtune = 40 * 5^btune
  bamt:k = Control("bamt", 10)
  gbamt = bamt
  snap:k = Control("snap", 11)
  gsnap = snap
  solo:k = Control("solo", 12)
  gsolo = int(solo * 1 + 0.5)
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  anL:a = Highs(aL)
  anR:a = Highs(aR)
  abL:a = Lows(aL)
  abR:a = Lows(aR)
  fast:a = follow2((aL + aR) * 0.5, 0.001, 0.05)
  slow:a = follow2((aL + aR) * 0.5, 0.025, 0.05)
  ahead:k = downsamp((fast - slow) / (fast + 0.001))
  lift:k = portk(1 + limit(ahead, 0, 1) * gsnap * 3, 0.002)
  awL:a = aL * lift * (1 - gsolo) + anL * gamt * 2 * lift + abL * gbamt * 1.5
  awR:a = aR * lift * (1 - gsolo) + anR * gamt * 2 * lift + abR * gbamt * 1.5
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
