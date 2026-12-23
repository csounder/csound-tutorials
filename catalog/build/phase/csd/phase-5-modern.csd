<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// phase-5-modern.csd: Two lines and space
// Step 5 of 5: Build a phase distortion synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "wave"
chnset 21, "cc_wave"
chnset 0.8, "bend"
chnset 22, "cc_bend"
chnset 0.568, "btime"
chnset 23, "cc_btime"
chnset 0.2, "bsus"
chnset 24, "cc_bsus"
chnset 0.333, "peak"
chnset 25, "cc_peak"
chnset 0, "fb"
chnset 26, "cc_fb"
chnset 0.6, "fbkey"
chnset 27, "cc_fbkey"
chnset 0.267, "det"
chnset 28, "cc_det"
chnset 0.278, "att"
chnset 14, "cc_att"
chnset 0.596, "dec"
chnset 15, "cc_dec"
chnset 0.6, "sus"
chnset 16, "cc_sus"
chnset 0.525, "rel"
chnset 17, "cc_rel"
chnset 0.3, "cho"
chnset 18, "cc_cho"
chnset 0.15, "del"
chnset 19, "cc_del"
chnset 0.368, "dtime"
chnset 70, "cc_dtime"
chnset 0.25, "rev"
chnset 71, "cc_rev"
chnset 1, "learn"                          // 1 = not learning

gaL@global:a init 0                        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
wave:i = chnget:i("wave")
gwave@global:k init int(wave * 2 + 0.5)
bend:i = chnget:i("bend")
gbend@global:k init bend
btime:i = chnget:i("btime")
gbtime@global:k init 0.02 * 400^btime
bsus:i = chnget:i("bsus")
gbsus@global:k init bsus
ipeak:i = chnget:i("peak")
gpeak@global:k init 1 + ipeak * 15
ifb:i = chnget:i("fb")
gkfb@global:k init ifb * 1.5
fbkey:i = chnget:i("fbkey")
gfbkey@global:k init fbkey
det:i = chnget:i("det")
gdet@global:k init det * 30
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

// the function tables
gcos@global:i = ftgen(1, 0, 16384, 11, 1)  // one period of a cosine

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

// one line of a phase distortion synthesizer
opcode Line(kcps:k, kbend:k, iwave:i):a
  aph:a = phasor:a(kcps)
  if iwave == 0 then      // saw
  bent:a = pdhalf(aph, -kbend * 0.96)
  aout:a = tablei:a(bent, 1, 1, 0, 1)
  elseif iwave == 1 then  // pulse: fast, wait, fast, wait
  bent = pdclip(aph, kbend * 0.96, 0)
  aout = tablei:a(bent, 1, 1, 0, 1)
  else                    // resonant: a faster cosine that fades in every period
  res:a = cos(aph * 6.28318 * (1 + kbend * (gpeak - 1)))
  aout = 1 - (1 - res) * (1 - aph)
  endif
  aout = dcblock2(aout)
  xout aout
endop

// a sine that listens to itself
opcode Selfish(kcps:k, kfb:k):a
  setksmps 1
  last:a init 0
  old:a init 0
  aph:a = phasor:a(kcps)
  aout:a = sin(6.28318 * aph + kfb * (last + old) * 0.5)  // the mean of the last two samples keeps it calm
  old = last
  last = aout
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

instr 1                                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                     // from -1 to 1
  kcps:k = icps * semitone(bend * 2)       // two semitones up or down
  kb:k = expsegr:k(1, i(gbtime), 0.001, 0.1, 0.001)
  bend = gbend * (gbsus + (1 - gbsus) * kb) // the bend falls like a filter envelope
  kfb:k = gkfb * (1 - gfbkey * limit((octcps(kcps) - 7) * 0.25, 0, 0.9))
  self:a = Selfish(kcps, kfb * (0.4 + 0.6 * kb))
  one:a = Line(kcps * cent(-gdet), bend, i(gwave))
  two:a = Line(kcps * cent(gdet), bend, i(gwave))
  thr:a = Line(kcps, bend * 0.7, 2)
  self = self * limit(gkfb * 4, 0, 1) * 0.6
  aL:a = one * 0.55 + two * 0.2 + thr * 0.25 + self
  aR:a = two * 0.55 + one * 0.2 + thr * 0.25 + self
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  gaL = gaL + aL * env * amp
  gaR = gaR + aR * env * amp
endin

instr 90                                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  wave:k = Control("wave", 3)
  gwave = int(wave * 2 + 0.5)
  bend:k = Control("bend", 4)
  gbend = bend
  btime:k = Control("btime", 5)
  gbtime = 0.02 * 400^btime
  bsus:k = Control("bsus", 6)
  gbsus = bsus
  kpeak:k = Control("peak", 7)
  gpeak = 1 + kpeak * 15
  kfb:k = Control("fb", 8)
  gkfb = kfb * 1.5
  fbkey:k = Control("fbkey", 9)
  gfbkey = fbkey
  det:k = Control("det", 10)
  gdet = det * 30
  att:k = Control("att", 11)
  gatt = 0.001 * 4000^att
  dec:k = Control("dec", 12)
  gdec = 0.02 * 300^dec
  sus:k = Control("sus", 13)
  gsus = sus
  rel:k = Control("rel", 14)
  grel = 0.02 * 300^rel
  cho:k = Control("cho", 15)
  gcho = cho
  del:k = Control("del", 16)
  gdel = del
  dtime:k = Control("dtime", 17)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 18)
  grev = rev
endin

instr 95                                   // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)                  // tanh keeps a full chord from clipping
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
