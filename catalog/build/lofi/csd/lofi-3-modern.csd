<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// lofi-3-modern.csd: The narrow window
// Step 3 of 3: Build vinyl and lo-fi. Modern (Csound 7) style.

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
chnset 0, "medium"
chnset 23, "cc_medium"
chnset 0.5, "age"
chnset 24, "cc_age"
chnset 0.4, "wow"
chnset 25, "cc_wow"
chnset 0.4, "noise"
chnset 26, "cc_noise"
chnset 0.4, "crack"
chnset 27, "cc_crack"
chnset 0.4, "sat"
chnset 28, "cc_sat"
chnset 0.2, "bits"
chnset 14, "cc_bits"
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
medium:i = chnget:i("medium")
gmedium@global:k init int(medium * 4 + 0.5)
age:i = chnget:i("age")
gage@global:k init age
wow:i = chnget:i("wow")
gwow@global:k init wow
inoise:i = chnget:i("noise")
gnoise@global:k init inoise
crack:i = chnget:i("crack")
gcrack@global:k init crack
sat:i = chnget:i("sat")
gsat@global:k init sat
bits:i = chnget:i("bits")
gbits@global:k init bits
duck:i = chnget:i("duck")
gduck@global:k init duck

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels
gwin@global:i = ftgen(20, 0, 16, -2, 45, 13000, 60, 9500, 250, 4200, 320, 3400, 420, 3800, 0, 0, 0, 0, 0, 0) // the window of each medium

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

// what you hear when nobody plays
opcode Dirt():a
  apk:a = pinker()
  adu:a = dust2:a(gcrack, 9 * gcrack + 0.01)
  apo:a = dust2:a(gcrack * 1.4, 1.2 * gcrack + 0.01)
  adu = butterbp(adu, 3200, 3000)
  apo = butterlp(apo, 900)
  ahm:a = poscil:a(0.02, 60)
  ah2:a = poscil:a(0.012, 180)
  if gmedium == 1 then
  aout:a = butterhp(apk * 0.06, 2000)                     // tape hiss
  aout = aout * gnoise
  elseif gmedium == 2 then
  fad:k = jspline:k(0.5, 0.3, 2)
  sta:a = dust2:a(0.5, 300)
  aout = (apk * 0.05 + sta * 0.04) * (0.7 + fad) * gnoise + ahm * gnoise // a station far away
  elseif gmedium == 3 then
  aout = (apk * 0.03 + ah2) * gnoise
  else
  aout = apk * 0.035 * gnoise + adu * 0.8 + apo * 2 + ahm * 0.3 * gnoise
  endif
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
  medium:k = Control("medium", 5)
  gmedium = int(medium * 4 + 0.5)
  age:k = Control("age", 6)
  gage = age
  wow:k = Control("wow", 7)
  gwow = wow
  knoise:k = Control("noise", 8)
  gnoise = knoise
  crack:k = Control("crack", 9)
  gcrack = crack
  sat:k = Control("sat", 10)
  gsat = sat
  bits:k = Control("bits", 11)
  gbits = bits
  duck:k = Control("duck", 12)
  gduck = duck
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  kw1:k = poscil:k(gwow * 1.6, 0.5556)           // once in every turn of the record
  kw2:k = jspline:k(gwow * 0.6, 0.3, 2)
  kw3:k = poscil:k(gwow * 0.05, 8.7)             // flutter: the small wheels of a cassette
  wob:k = (gmedium == 1 ? kw2 + kw3 : (gmedium == 2 || gmedium == 3 ? 0 : kw1 + kw2 * 0.4))
  awL:a = vdelay3(aL, a(6 + wob), 30)
  awR:a = vdelay3(aR, a(6 + wob * 0.97), 30)
  klo:k = table:k(gmedium * 2, 20)
  khi:k = table:k(gmedium * 2 + 1, 20)
  klo = klo * (1 + gage * 0.6)
  khi = khi * (1 - gage * 0.55)
  kc:k = 1 + gsat * 5
  awL = tanh(awL * kc) / (kc^0.6)
  awR = tanh(awR * kc) / (kc^0.6)
  awL = butterhp(awL, klo)
  awR = butterhp(awR, klo)
  awL = butterlp(awL, khi)
  awR = butterlp(awR, khi)
  awL = butterlp(awL, khi * 1.2)
  awR = butterlp(awR, khi * 1.2)
  if gmedium == 4 then                           // the horn
  awL = pareq(awL, 1100, 3.2, 2)
  awR = pareq(awR, 1100, 3.2, 2)
  endif
  kst:k = 2^(1 - (16 - gbits * 10))
  awL = int(awL / kst + 0.5) * kst
  awR = int(awR / kst + 0.5) * kst
  loud:k = rms(aL + aR, 15)
  pump:k = portk(1 - limit(loud * 5, 0, 1) * gduck * 0.7, 0.09, 1)
  adL:a = Dirt()
  adR:a = Dirt()
  awL = (awL + adL) * pump
  awR = (awR + adR * 0.8 + adL * 0.2) * pump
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
