<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// freqshift-3-modern.csd: The spiral
// Step 3 of 3: Build a frequency shifter. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "src"
chnset 21, "cc_src"
chnset 0.7, "mix"
chnset 22, "cc_mix"
chnset 0.333, "kind"
chnset 23, "cc_kind"
chnset 0.646, "freq"
chnset 24, "cc_freq"
chnset 0, "fb"
chnset 26, "cc_fb"
chnset 0.659, "time"
chnset 27, "cc_time"
chnset 0, "lfo"
chnset 28, "cc_lfo"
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
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 3 + 0.5)
freq:i = chnget:i("freq")
gfreq@global:k init 0.1 * 20000^freq
ifb:i = chnget:i("fb")
gkfb@global:k init ifb * 0.95
time:i = chnget:i("time")
gtime@global:k init 1 * 500^time
ilfo:i = chnget:i("lfo")
glfo@global:k init ilfo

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

// only one of the two answers
opcode Single(ain:a, kfrq:k):(a,a)
  are:a, aim:a hilbert ain  // the same sound, a quarter of a wave apart
  acos:a = poscil:a(1, kfrq, -1, 0.25)
  asin:a = poscil:a(1, kfrq)
  aup:a = are * acos - aim * asin
  down:a = are * acos + aim * asin
  xout aup, down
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
  kind:k = Control("kind", 5)
  gkind = int(kind * 3 + 0.5)
  freq:k = Control("freq", 6)
  gfreq = 0.1 * 20000^freq
  kfb:k = Control("fb", 7)
  gkfb = kfb * 0.95
  time:k = Control("time", 8)
  gtime = 1 * 500^time
  klfo:k = Control("lfo", 9)
  glfo = klfo
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  afb:a init 0
  wan:k = jspline:k(glfo, 0.2, 0.8)
  frq:k = portk(gfreq * powoftwo(wan), 0.02)
  ain:a = (aL + aR) * 0.5 + afb
  aup:a, down:a Single ain, frq
  if gkind == 0 then
  mod:a = poscil:a(1, frq)
  awL:a = ain * mod * 1.4
  awR:a = awL
  elseif gkind == 1 then
  awL = aup
  awR = aup
  elseif gkind == 2 then
  awL = down
  awR = down
  else
  awL = aup
  awR = down
  endif
  afb = vdelay3((awL + awR) * 0.5 * gkfb, a(gtime), 600)
  afb = tanh(afb)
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
