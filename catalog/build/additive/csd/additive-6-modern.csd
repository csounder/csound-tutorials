<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// additive-6-modern.csd: Space
// Step 6 of 6: Build an additive synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.652, "num"
chnset 21, "cc_num"
chnset 0.4, "slope"
chnset 22, "cc_slope"
chnset 1, "even"
chnset 23, "cc_even"
chnset 0, "str"
chnset 24, "cc_str"
chnset 0.233, "att"
chnset 25, "cc_att"
chnset 0.771, "dec"
chnset 26, "cc_dec"
chnset 0.4, "damp"
chnset 27, "cc_damp"
chnset 0.565, "rel"
chnset 28, "cc_rel"
chnset 0.4, "hard"
chnset 14, "cc_hard"
chnset 0.25, "drift"
chnset 15, "cc_drift"
chnset 0.6, "spread"
chnset 16, "cc_spread"
chnset 0.3, "cho"
chnset 17, "cc_cho"
chnset 0.15, "del"
chnset 18, "cc_del"
chnset 0.368, "dtime"
chnset 19, "cc_dtime"
chnset 0.25, "rev"
chnset 70, "cc_rev"
chnset 1, "learn"          // 1 = not learning

gaL@global:a init 0        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
num:i = chnget:i("num")
gnum@global:k init 1 + num * 23
slope:i = chnget:i("slope")
gslope@global:k init slope * 3
even:i = chnget:i("even")
geven@global:k init even
istr:i = chnget:i("str")
gstr@global:k init istr * 0.03
att:i = chnget:i("att")
gatt@global:k init 0.002 * 1000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.1 * 120^dec
damp:i = chnget:i("damp")
gdamp@global:k init damp * 1.5
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel
hard:i = chnget:i("hard")
ghard@global:k init hard * 1.5
drift:i = chnget:i("drift")
gdrift@global:k init drift * 12
spread:i = chnget:i("spread")
gspread@global:k init spread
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

// one partial, which calls the next one until all are playing
opcode Partials(kcps:k, inum:i, imax:i):a
  amp:k = inum^(-gslope)                          // the higher, the softer
  amp = (int(inum) % 2 == 0 ? amp * geven : amp)  // even harmonics have their own level
  frq:k = kcps * inum
  amp = (frq > 17000 ? 0 : amp)                    // nothing above the range
  sig:a = poscil:a(amp, frq)
  next:a init 0
  if inum < imax then
  next = Partials(kcps, inum + 1, imax)
  endif
  asum:a = sig + next
  xout asum
endop

// one partial with its own decay, which calls the next one
opcode Struck(kcps:k, inum:i, imax:i, ivel:i):a
  amp:k = inum^(-gslope - (1 - ivel) * i(ghard))  // a soft touch has fewer highs
  amp = (int(inum) % 2 == 0 ? amp * geven : amp)
  frq:k = kcps * inum
  amp = (frq > 17000 ? 0 : amp)
  idec:i = i(gdec) / inum^i(gdamp)                // the higher, the shorter
  kdec:k = expon:k(1, idec, 0.001)
  sig:a = poscil:a(amp * kdec, frq)
  next:a init 0
  if inum < imax then
  next = Struck(kcps, inum + 1, imax, ivel)
  endif
  asum:a = sig + next
  xout asum
endop

// one partial of a stiff string, which calls the next one
opcode Stiff(kcps:k, inum:i, imax:i, ivel:i):a
  amp:k = inum^(-gslope - (1 - ivel) * i(ghard))        // a soft touch has fewer highs
  amp = (int(inum) % 2 == 0 ? amp * geven : amp)
  frq:k = kcps * inum * sqrt(1 + gstr * gstr * inum * inum) // stiffness makes the partials sharp
  amp = (frq > 17000 ? 0 : amp)
  idec:i = i(gdec) / inum^i(gdamp)                      // the higher, the shorter
  kdec:k = expon:k(1, idec, 0.001)
  sig:a = poscil:a(amp * kdec, frq)
  next:a init 0
  if inum < imax then
  next = Stiff(kcps, inum + 1, imax, ivel)
  endif
  asum:a = sig + next
  xout asum
endop

// one partial that wanders and has its own place, which calls the next one
opcode Alive(kcps:k, inum:i, imax:i, ivel:i):(a,a)
  amp:k = inum^(-gslope - (1 - ivel) * i(ghard))
  amp = (int(inum) % 2 == 0 ? amp * geven : amp)
  wan:k = randi:k(gdrift, 0.4 + inum * 0.1, 2)    // every partial wanders by itself
  frq:k = kcps * inum * sqrt(1 + gstr * gstr * inum * inum) * cent(wan)
  amp = (frq > 17000 ? 0 : amp)
  idec:i = i(gdec) / inum^i(gdamp)
  kdec:k = expon:k(1, idec, 0.001)
  sig:a = poscil:a(amp * kdec, frq)
  kpan:k = 0.5 + sin(inum * 2.4) * 0.5 * gspread  // its place from left to right
  aL:a = sig * sqrt(1 - kpan) * 1.4
  aR:a = sig * sqrt(kpan) * 1.4
  anL:a init 0
  anR:a init 0
  if inum < imax then
  anL, anR Alive kcps, inum + 1, imax, ivel
  endif
  aL = aL + anL
  aR = aR + anR
  xout aL, aR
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

instr 1                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.25)
  bend:k = pchbend:k()     // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  vel:i = amp / 0.25
  aL:a, aR:a Alive kcps, 1, int(i(gnum)), vel
  env:k = madsr:k(i(gatt), 0.1, 1, i(grel))
  gaL = gaL + aL * env * amp
  gaR = gaR + aR * env * amp
endin

instr 90                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  num:k = Control("num", 3)
  gnum = 1 + num * 23
  slope:k = Control("slope", 4)
  gslope = slope * 3
  even:k = Control("even", 5)
  geven = even
  kstr:k = Control("str", 6)
  gstr = kstr * 0.03
  att:k = Control("att", 7)
  gatt = 0.002 * 1000^att
  dec:k = Control("dec", 8)
  gdec = 0.1 * 120^dec
  damp:k = Control("damp", 9)
  gdamp = damp * 1.5
  rel:k = Control("rel", 10)
  grel = 0.02 * 200^rel
  hard:k = Control("hard", 11)
  ghard = hard * 1.5
  drift:k = Control("drift", 12)
  gdrift = drift * 12
  spread:k = Control("spread", 13)
  gspread = spread
  cho:k = Control("cho", 14)
  gcho = cho
  del:k = Control("del", 15)
  gdel = del
  dtime:k = Control("dtime", 16)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 17)
  grev = rev
endin

instr 95                   // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)  // tanh keeps a full chord from clipping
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
