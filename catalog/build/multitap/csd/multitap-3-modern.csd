<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// multitap-3-modern.csd: Feedback for all of them
// Step 3 of 3: Build a multitap delay. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "src"
chnset 21, "cc_src"
chnset 0.6, "mix"
chnset 22, "cc_mix"
chnset 0.492, "bpm"
chnset 23, "cc_bpm"
chnset 0.5, "pat"
chnset 24, "cc_pat"
chnset 1, "taps"
chnset 25, "cc_taps"
chnset 0.5, "fade"
chnset 26, "cc_fade"
chnset 0.9, "spread"
chnset 27, "cc_spread"
chnset 0.316, "fb"
chnset 28, "cc_fb"
chnset 0.7, "climb"
chnset 14, "cc_climb"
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
gbpm@global:k init 60 + bpm * 120
pat:i = chnget:i("pat")
gkpat@global:k init int(pat * 4 + 0.5)
taps:i = chnget:i("taps")
gtaps@global:k init 1 + taps * 7
fade:i = chnget:i("fade")
gfade@global:k init fade
spread:i = chnget:i("spread")
gspread@global:k init spread
ifb:i = chnget:i("fb")
gkfb@global:k init ifb * 0.95
climb:i = chnget:i("climb")
gclimb@global:k init -1 + climb * 2

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
// five patterns with eight taps, in sixteenth notes
gipat@global:i = ftgen(10, 0, 64, -2,
  2, 4, 6, 8, 10, 12, 14, 16, 3, 6, 9, 12, 15, 18, 21, 24,
  3, 6, 8, 11, 14, 16, 19, 22, 1, 2.2, 3.7, 5.5, 7.6, 10, 12.8, 16,
  0.7, 1.3, 2.6, 3.1, 4.9, 5.2, 6.8, 7.7)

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

// eight taps on one line: each one calls the next
opcode Taps(ain:a, k16:k, inum:i, ion:i):(a,a)
  kst:k = table:k(gkpat * 8 + inum, 10)
  kst = portk(kst * k16, 0.05, 0.2)
  tap:a = vdelayx(ain, a(limit(kst, 0.005, 6)), 6.2, 16)
  kon:k = limit(gtaps - inum, 0, 1)
  lev:k = kon * (1 - gfade * 0.9 * inum / 8)
  kcf:k = 1200 * powoftwo(gclimb * (inum - 3.5) * 0.8)  // every tap has its own color
  flt:a = butterbp(tap, kcf, kcf * 1.2)
  col:k = abs(gclimb)
  tap = (tap * (1 - col) + flt * col * 1.6) * lev
  ipan:i = (inum % 2 == 0 ? -1 : 1) * (1 - inum * 0.09)
  kpan:k = 0.5 + ipan * 0.5 * gspread
  aoL:a = tap * sqrt(1 - kpan)
  aoR:a = tap * sqrt(kpan)
  if inum < 7 then
  anL:a, anR:a Taps ain, k16, inum + 1, ion
  aoL = aoL + anL
  aoR = aoR + anR
  endif
  xout aoL, aoR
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
  bpm:k = Control("bpm", 5)
  gbpm = 60 + bpm * 120
  pat:k = Control("pat", 6)
  gkpat = int(pat * 4 + 0.5)
  taps:k = Control("taps", 7)
  gtaps = 1 + taps * 7
  fade:k = Control("fade", 8)
  gfade = fade
  spread:k = Control("spread", 9)
  gspread = spread
  kfb:k = Control("fb", 10)
  gkfb = kfb * 0.95
  climb:k = Control("climb", 11)
  gclimb = -1 + climb * 2
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  afb:a init 0
  ain:a = (aL + aR) * 0.5 + afb
  awL:a, awR:a Taps ain, 15 / gbpm, 0, 0
  awL = awL * 0.6
  awR = awR * 0.6
  afb = tanh((awL + awR) * 0.7 * gkfb)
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
