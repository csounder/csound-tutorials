<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vocoder-4-modern.csd: Carriers and consonants
// Step 4 of 5: Build a vocoder. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "mod"
chnset 21, "cc_mod"
chnset 0.429, "speed"
chnset 22, "cc_speed"
chnset 0, "car"
chnset 23, "cc_car"
chnset 0.3, "det"
chnset 24, "cc_det"
chnset 0.333, "q"
chnset 25, "cc_q"
chnset 0.438, "fol"
chnset 26, "cc_fol"
chnset 0.5, "shift"
chnset 27, "cc_shift"
chnset 0.4, "hiss"
chnset 28, "cc_hiss"
chnset 0, "own"
chnset 14, "cc_own"
chnset 0.303, "att"
chnset 15, "cc_att"
chnset 0.435, "rel"
chnset 16, "cc_rel"
chnset 1, "learn"                                 // 1 = not learning

gaL@global:a init 0                               // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                              // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                      // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
mod:i = chnget:i("mod")
gkmod@global:k init int(mod * 3 + 0.5)
speed:i = chnget:i("speed")
gspeed@global:k init 0.25 + speed * 1.75
car:i = chnget:i("car")
gcar@global:k init int(car * 3 + 0.5)
det:i = chnget:i("det")
gdet@global:k init det * 40
iq:i = chnget:i("q")
gkq@global:k init 2 + iq * 18
fol:i = chnget:i("fol")
gfol@global:k init 2 * 100^fol
shift:i = chnget:i("shift")
gshift@global:k init -12 + shift * 24
hiss:i = chnget:i("hiss")
ghiss@global:k init hiss
own:i = chnget:i("own")
gown@global:k init own
att:i = chnget:i("att")
gatt@global:k init 0.001 * 2000^att
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel

// the function tables
gimod@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)
gspe@global:i = ftgen(2, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ghel@global:i = ftgen(3, 0, 0, 1, "hellorcb.aif", 0, 0, 0)
gdru@global:i = ftgen(4, 0, 0, 1, "drumloop.aif", 0, 0, 0)
gper@global:i = ftgen(5, 0, 0, 1, "perotin.aif", 0, 0, 0)
glev@global:i = ftgen(6, 0, 4, -2, 3, 1, 1.2, 2)  // their levels
gcos@global:i = ftgen(7, 0, 16384, 11, 1)         // cosine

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

// the sound that gives the words. it runs in a loop from the start of the note
opcode Words():a
  ifn:i = table:i(i(gkmod), 1)
  lev:i = table:i(i(gkmod), 6)
  aph:a = phasor:a(gspeed * ftsr(ifn) / ftlen(ifn))
  aout:a = table3:a(aph, ifn, 1)
  aout = aout * lev
  xout aout
endop

// one band of the vocoder, which calls the next one
opcode Bands(awords:a, acar:a, inum:i, imax:i):a
  kfc:k = 110 * (75^(inum / (imax - 1)))  // from 110 to 8250 HZ
  kfs:k = limit:k(kfc * semitone(gshift), 60, 15000)
  a1:a = butterbp(awords, kfc, kfc / gkq)
  a1 = butterbp(a1, kfc, kfc / gkq)
  loud:k = rms(a1, 1000 / i(gfol) / 6)
  a2:a = butterbp(acar, kfs, kfs / gkq)
  a2 = butterbp(a2, kfs, kfs / gkq)
  aout:a = a2 * loud
  if inum < imax - 1 then
  next:a = Bands(awords, acar, inum + 1, imax)
  aout = aout + next
  endif
  xout aout
endop

// four carriers
opcode Carrier(kcps:k):a
  if i(gcar) == 0 then
  aout:a = vco2(0.6, kcps * cent(-gdet))
  ou2:a = vco2(0.6, kcps * cent(gdet))
  aout = aout + ou2
  elseif i(gcar) == 1 then
  aout = vco2(1, kcps, 2, 0.15)
  elseif i(gcar) == 2 then
  aout = rand:a(1, 2)
  else
  aout = gbuzz(1, kcps, 40, 1, 0.85, 7)
  endif
  xout aout
endop

instr 1                                           // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                            // from -1 to 1
  kcps:k = icps * semitone(bend * 2)              // two semitones up or down
  words:a = Words()
  car:a = Carrier(kcps)
  high:a = butterhp(words, 5000)
  hiss:k = rms(high, 60)
  anoise:a = rand:a(1, 2)
  car = car + anoise * ghiss * limit(hiss * 60, 0, 1.5)
  aout:a = Bands(words, car, 0, 16)
  aout = aout * 22 * sqrt(gkq / 8) + words * gown * 0.8
  env:k = madsr:k(i(gatt), 0.1, 1, i(grel))
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                          // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  mod:k = Control("mod", 3)
  gkmod = int(mod * 3 + 0.5)
  speed:k = Control("speed", 4)
  gspeed = 0.25 + speed * 1.75
  car:k = Control("car", 5)
  gcar = int(car * 3 + 0.5)
  det:k = Control("det", 6)
  gdet = det * 40
  kq:k = Control("q", 7)
  gkq = 2 + kq * 18
  fol:k = Control("fol", 8)
  gfol = 2 * 100^fol
  shift:k = Control("shift", 9)
  gshift = -12 + shift * 24
  hiss:k = Control("hiss", 10)
  ghiss = hiss
  own:k = Control("own", 11)
  gown = own
  att:k = Control("att", 12)
  gatt = 0.001 * 2000^att
  rel:k = Control("rel", 13)
  grel = 0.02 * 200^rel
endin

instr 95                                          // the output for all notes together
  outs tanh(gaL * gvolume * gvolume * 2), tanh(gaR * gvolume * gvolume * 2) // tanh keeps a full chord from clipping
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
