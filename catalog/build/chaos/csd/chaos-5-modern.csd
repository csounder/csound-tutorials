<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// chaos-5-modern.csd: Two orbits and space
// Step 5 of 5: Build a chaotic synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.75, "rule"
chnset 21, "cc_rule"
chnset 1, "smooth"
chnset 22, "cc_smooth"
chnset 0.5, "kind"
chnset 23, "cc_kind"
chnset 0.2, "lx"
chnset 24, "cc_lx"
chnset 0.3, "wild"
chnset 25, "cc_wild"
chnset 0.717, "mrate"
chnset 26, "cc_mrate"
chnset 0, "mamt"
chnset 27, "cc_mamt"
chnset 0.67, "cut"
chnset 28, "cc_cut"
chnset 0.3, "res"
chnset 14, "cc_res"
chnset 0.375, "cmod"
chnset 15, "cc_cmod"
chnset 0.435, "crate"
chnset 16, "cc_crate"
chnset 0.278, "att"
chnset 17, "cc_att"
chnset 0.596, "dec"
chnset 18, "cc_dec"
chnset 0.6, "sus"
chnset 19, "cc_sus"
chnset 0.525, "rel"
chnset 70, "cc_rel"
chnset 0.3, "cho"
chnset 71, "cc_cho"
chnset 0.15, "del"
chnset 72, "cc_del"
chnset 0.368, "dtime"
chnset 73, "cc_dtime"
chnset 0.25, "rev"
chnset 74, "cc_rev"
chnset 1, "learn"            // 1 = not learning

gaL@global:a init 0          // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0         // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                 // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
rule:i = chnget:i("rule")
grule@global:k init 2.8 + rule * 1.2
smooth:i = chnget:i("smooth")
gsmooth@global:k init smooth
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
ilx:i = chnget:i("lx")
gklx@global:k init 20 + ilx * 40
wild:i = chnget:i("wild")
gwild@global:k init wild
mrate:i = chnget:i("mrate")
gmrate@global:k init 0.5 * 32^mrate
mamt:i = chnget:i("mamt")
gmamt@global:k init mamt * 36
cut:i = chnget:i("cut")
gcut@global:k init 100 * 160^cut
res:i = chnget:i("res")
gres@global:k init res
cmod:i = chnget:i("cmod")
gcmod@global:k init cmod * 4
crate:i = chnget:i("crate")
gcrate@global:k init 0.05 * 200^crate
att:i = chnget:i("att")
gatt@global:k init 0.001 * 4000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.02 * 300^dec
sus:i = chnget:i("sus")
gsus@global:k init sus
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 300^rel
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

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

// the logistic map: x = r * x * (1 - x)
opcode Logistic(kclock:k, krule:k):k
  kx:k init 0.37
  if kclock > 0 then
  kx = krule * kx * (1 - kx)
  endif
  kx = limit:k(kx, 0.0001, 0.9999)
  xout kx
endop

// the same rule as an oscillator: one new number for each half period
opcode LogOsc(kcps:k, krule:k):a
  setksmps 1
  kx:k init 0.37
  old:k init 0.37
  kph:k init 0
  kph = kph + 2 * kcps / sr
  if kph >= 1 then
  kph = kph - 1
  old = kx
  kx = krule * kx * (1 - kx)
  kx = limit:k(kx, 0.0001, 0.9999)
  endif
  step:k = kx
  kline:k = old + (kx - old) * kph
  aout:a = a((step + (kline - step) * gsmooth) * 2 - 1)
  aout = dcblock2(aout)
  xout aout
endop

// three chaotic oscillators
opcode Chaos(kcps:k):a
  if i(gkind) == 0 then
  aout:a = LogOsc(kcps, grule)
  aout = aout * 1.3
  elseif i(gkind) == 1 then  // the weather of edward lorenz, 1963
  kh:k = kcps * 0.0000165
  ax:a, ay:a, az:a lorenz 10, gklx, 2.667, kh, 0.6, 0.6, 20, 1
  aout = ax * 0.05
  aout = dcblock2(aout)
  else                        // the broken lines of iannis xenakis
  aout = gendy:a(0.9, 1, 1, 1, 1, kcps * (1 - gwild * 0.04), kcps * (1 + gwild * 0.04), 0.1 + gwild * 0.8, 0.1 + gwild * 0.8, 12, 12)
  endif
  xout aout
endop

// chorus, stereo delay and reverb for the whole instrument
opcode Space(aL:a, aR:a, kcho:k, kdel:k, kms:k, krev:k):(a,a)
  alfo:a = poscil:a(2.5, 0.4)
  lfo2:a = poscil:a(2.5, 0.53)
  ac1:a = vdelay3(aL, 14 + alfo, 50)
  ac2:a = vdelay3(aR, 17 + lfo2, 50)
  aL = aL + ac2 * kcho  // the chorus crosses the sides
  aR = aR + ac1 * kcho
  adL:a init 0
  adR:a init 0
  ams:a = interp(kms)
  abL:a delayr 1.1
  atL:a = deltap3(ams / 1000)
  delayw aL + adR * 0.45
  abR:a delayr 1.1
  atR:a = deltap3(ams / 1000)
  delayw aR + adL * 0.45
  adL = tone(atL, 4500)
  adR = tone(atR, 4500)
  aL = aL + adL * kdel
  aR = aR + adR * kdel
  arL:a, arR:a reverbsc aL, aR, 0.85, 8000
  aL = aL + arL * krev
  aR = aR + arR * krev
  xout aL, aR
endop

instr 1                      // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.35)
  bend:k = pchbend:k()       // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  tick:k = metro(gmrate)
  step:k = Logistic(tick, grule)
  kp:k = kcps * semitone(int(step * gmamt))
  aL:a = Chaos(kp)
  aR:a = Chaos(kp * 1.0005)  // a very small difference
  slow:k = Logistic(metro(gcrate), 3.9)
  slow = lineto(slow, 1 / gcrate)
  kcf:k = limit:k(gcut * powoftwo((slow * 2 - 1) * gcmod), 40, 16000)
  aL = moogladder(aL, kcf, gres * 0.9)
  aR = moogladder(aR, kcf * 1.02, gres * 0.9)
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  gaL = gaL + aL * env * amp
  gaR = gaR + aR * env * amp
endin

instr 90                     // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  rule:k = Control("rule", 3)
  grule = 2.8 + rule * 1.2
  smooth:k = Control("smooth", 4)
  gsmooth = smooth
  kind:k = Control("kind", 5)
  gkind = int(kind * 2 + 0.5)
  klx:k = Control("lx", 6)
  gklx = 20 + klx * 40
  wild:k = Control("wild", 7)
  gwild = wild
  mrate:k = Control("mrate", 8)
  gmrate = 0.5 * 32^mrate
  mamt:k = Control("mamt", 9)
  gmamt = mamt * 36
  cut:k = Control("cut", 10)
  gcut = 100 * 160^cut
  res:k = Control("res", 11)
  gres = res
  cmod:k = Control("cmod", 12)
  gcmod = cmod * 4
  crate:k = Control("crate", 13)
  gcrate = 0.05 * 200^crate
  att:k = Control("att", 14)
  gatt = 0.001 * 4000^att
  dec:k = Control("dec", 15)
  gdec = 0.02 * 300^dec
  sus:k = Control("sus", 16)
  gsus = sus
  rel:k = Control("rel", 17)
  grel = 0.02 * 300^rel
  cho:k = Control("cho", 18)
  gcho = cho
  del:k = Control("del", 19)
  gdel = del
  dtime:k = Control("dtime", 20)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 21)
  grev = rev
endin

instr 95                     // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)    // tanh keeps a full chord from clipping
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
