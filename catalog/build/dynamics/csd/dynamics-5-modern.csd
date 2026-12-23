<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// dynamics-5-modern.csd: The ducker
// Step 5 of 5: Build a compressor, a limiter and a ducker. Modern (Csound 7) style.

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
chnset 0.52, "thr"
chnset 23, "cc_thr"
chnset 0.158, "rat"
chnset 24, "cc_rat"
chnset 0.3, "knee"
chnset 25, "cc_knee"
chnset 0.634, "att"
chnset 26, "cc_att"
chnset 0.54, "rel"
chnset 27, "cc_rel"
chnset 0.267, "gain"
chnset 28, "cc_gain"
chnset 0.95, "ceil"
chnset 14, "cc_ceil"
chnset 0, "duck"
chnset 15, "cc_duck"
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
thr:i = chnget:i("thr")
gthr@global:k init -50 + thr * 50
rat:i = chnget:i("rat")
grat@global:k init 1 + rat * 19
knee:i = chnget:i("knee")
gknee@global:k init knee * 20
att:i = chnget:i("att")
gatt@global:k init 0.1 * 1000^att
rel:i = chnget:i("rel")
grel@global:k init 10 * 100^rel
igain:i = chnget:i("gain")
ggain@global:k init igain * 30
iceil:i = chnget:i("ceil")
gceil@global:k init -20 + iceil * 20
duck:i = chnget:i("duck")
gduck@global:k init duck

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

// attack and release for a number of decibels
opcode Hand(kwant:k, katt:k, krel:k):k
  now:k init 0
  kc:k = (kwant < now ? exp(-1000 * ksmps / (sr * katt)) : exp(-1000 * ksmps / (sr * krel)))
  now = kwant + (now - kwant) * kc
  xout now
endop

// looks five milliseconds ahead, and nothing gets past
opcode Limiter(aiL:a, aiR:a):(a,a)
  both:a = abs(aiL) + abs(aiR)
  both = both * 0.55
  apk:a = follow2(both, 0.0001, 0.03)
  kpeak:k = downsamp(apk)
  kceil:k = ampdb(gceil)
  want:k = (kpeak > kceil ? kceil / kpeak : 1)
  kg:k init 1
  kg = (want < kg ? kg + (want - kg) * 0.5 : kg + (want - kg) * 0.004)
  adL:a = delay(aiL, 0.005)
  adR:a = delay(aiR, 0.005)
  aoL:a = adL * a(kg)
  aoR:a = adR * a(kg)
  aoL = limit:a(aoL, -kceil, kceil)
  aoR = limit:a(aoR, -kceil, kceil)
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
  thr:k = Control("thr", 5)
  gthr = -50 + thr * 50
  rat:k = Control("rat", 6)
  grat = 1 + rat * 19
  knee:k = Control("knee", 7)
  gknee = knee * 20
  att:k = Control("att", 8)
  gatt = 0.1 * 1000^att
  rel:k = Control("rel", 9)
  grel = 10 * 100^rel
  kgain:k = Control("gain", 10)
  ggain = kgain * 30
  kceil:k = Control("ceil", 11)
  gceil = -20 + kceil * 20
  duck:k = Control("duck", 12)
  gduck = duck
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ain:a = (aL + aR) * 0.5
  apeak:a = follow2(ain, 0.0005, 0.02)
  lev:k = downsamp(apeak)
  kdb:k = dbamp(lev + 0.00001)
  over:k = kdb - gthr                            // how far above the threshold?
  half:k = gknee / 2
  if over <= -half then
  red:k = 0
  elseif over < half then                        // a soft knee: the ratio comes in slowly
  red = (1 / grat - 1) * (over + half)^2 / (2 * gknee + 0.0001)
  else
  red = over * (1 / grat - 1)
  endif
  hand:k = Hand(red, gatt, grel)
  kgain:k = ampdb(hand + ggain)
  spk:a = poscil3:a(gduck * 1.6, sr / ftlen(4), 4) // the speaker
  vox:k = rms(spk, 10)
  back:k = (vox > 0.01 ? -14 * gduck : 0)
  rad:k = Hand(back, 30, 500)
  awL:a, awR:a Limiter aL * kgain * ampdb(rad) + spk, aR * kgain * ampdb(rad) + spk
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
