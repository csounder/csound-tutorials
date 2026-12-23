<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// eq-4-modern.csd: An equalizer that listens
// Step 4 of 4: Build a parametric equalizer. Modern (Csound 7) style.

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
chnset 0.367, "f1"
chnset 23, "cc_f1"
chnset 0.5, "g1"
chnset 24, "cc_g1"
chnset 0.454, "f2"
chnset 25, "cc_f2"
chnset 0.75, "g2"
chnset 26, "cc_g2"
chnset 0.436, "q2"
chnset 27, "cc_q2"
chnset 0.516, "f3"
chnset 28, "cc_f3"
chnset 0.5, "g3"
chnset 14, "cc_g3"
chnset 0.326, "q3"
chnset 15, "cc_q3"
chnset 0, "hp"
chnset 16, "cc_hp"
chnset 1, "lp"
chnset 17, "cc_lp"
chnset 0, "dyn"
chnset 18, "cc_dyn"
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
if1:i = chnget:i("f1")
gkf1@global:k init 40 * 20^if1
ig1:i = chnget:i("g1")
gkg1@global:k init -18 + ig1 * 36
if2:i = chnget:i("f2")
gkf2@global:k init 150 * 40^if2
ig2:i = chnget:i("g2")
gkg2@global:k init -18 + ig2 * 36
iq2:i = chnget:i("q2")
gkq2@global:k init 0.3 * 40^iq2
if3:i = chnget:i("f3")
gkf3@global:k init 800 * 17.5^if3
ig3:i = chnget:i("g3")
gkg3@global:k init -18 + ig3 * 36
iq3:i = chnget:i("q3")
gkq3@global:k init 0.3 * 40^iq3
ihp:i = chnget:i("hp")
gkhp@global:k init 20 * 30^ihp
ilp:i = chnget:i("lp")
gklp@global:k init 1000 * 20^ilp
dyn:i = chnget:i("dyn")
gdyn@global:k init dyn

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

// the whole equalizer
opcode Equalizer(ain:a, kg1:k, kg2:k, kg3:k):a
  a1:a = butterhp(ain, gkhp)
  a1 = pareq(a1, gkf1, ampdb(kg1), 0.7, 1)
  a1 = pareq(a1, gkf2, ampdb(kg2), gkq2)
  a1 = pareq(a1, gkf3, ampdb(kg3), gkq3)
  aout:a = butterlp(a1, gklp)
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
  kf1:k = Control("f1", 5)
  gkf1 = 40 * 20^kf1
  kg1:k = Control("g1", 6)
  gkg1 = -18 + kg1 * 36
  kf2:k = Control("f2", 7)
  gkf2 = 150 * 40^kf2
  kg2:k = Control("g2", 8)
  gkg2 = -18 + kg2 * 36
  kq2:k = Control("q2", 9)
  gkq2 = 0.3 * 40^kq2
  kf3:k = Control("f3", 10)
  gkf3 = 800 * 17.5^kf3
  kg3:k = Control("g3", 11)
  gkg3 = -18 + kg3 * 36
  kq3:k = Control("q3", 12)
  gkq3 = 0.3 * 40^kq3
  khp:k = Control("hp", 13)
  gkhp = 20 * 30^khp
  klp:k = Control("lp", 14)
  gklp = 1000 * 20^klp
  dyn:k = Control("dyn", 15)
  gdyn = dyn
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  loud:k = rms((aL + aR) * 0.5, 15)
  act:k = portk(limit(loud * 8, 0, 1), 0.03)
  act = 1 - gdyn + gdyn * act
  awL:a = Equalizer(aL, gkg1 * act, gkg2 * act, gkg3 * act)
  awR:a = Equalizer(aR, gkg1 * act, gkg2 * act, gkg3 * act)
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
