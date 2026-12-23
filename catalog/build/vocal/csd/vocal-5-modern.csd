<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vocal-5-modern.csd: A choir
// Step 5 of 5: Build a vocal synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "vow"
chnset 21, "cc_vow"
chnset 0.4, "vow2"
chnset 22, "cc_vow2"
chnset 0.567, "move"
chnset 23, "cc_move"
chnset 0.286, "size"
chnset 24, "cc_size"
chnset 0.6, "bright"
chnset 25, "cc_bright"
chnset 0.15, "breath"
chnset 26, "cc_breath"
chnset 0.438, "vib"
chnset 27, "cc_vib"
chnset 0.48, "vrate"
chnset 28, "cc_vrate"
chnset 0.392, "att"
chnset 14, "cc_att"
chnset 0.54, "rel"
chnset 15, "cc_rel"
chnset 0.6, "sing"
chnset 16, "cc_sing"
chnset 0.3, "cho"
chnset 17, "cc_cho"
chnset 0.15, "del"
chnset 18, "cc_del"
chnset 0.368, "dtime"
chnset 19, "cc_dtime"
chnset 0.25, "rev"
chnset 70, "cc_rev"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
vow:i = chnget:i("vow")
gvow@global:k init vow
vow2:i = chnget:i("vow2")
gvow2@global:k init vow2
move:i = chnget:i("move")
gmove@global:k init 0.05 * 80^move
size:i = chnget:i("size")
gsize@global:k init 0.8 + size * 0.7
bright:i = chnget:i("bright")
gbright@global:k init bright
breath:i = chnget:i("breath")
gbreath@global:k init breath
vib:i = chnget:i("vib")
gvib@global:k init vib * 80
vrate:i = chnget:i("vrate")
gvrate@global:k init 3 + vrate * 5
att:i = chnget:i("att")
gatt@global:k init 0.01 * 200^att
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 150^rel
sing:i = chnget:i("sing")
gsing@global:k init sing
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

// the function tables
// formants of five vowels (a e i o u): frequency, level in db and width, for a tenor
gif1@global:i = ftgen(11, 0, 8, -2, 650, 400, 290, 400, 350)
gif2@global:i = ftgen(12, 0, 8, -2, 1080, 1700, 1870, 800, 600)
gif3@global:i = ftgen(13, 0, 8, -2, 2650, 2600, 2800, 2600, 2700)
gif4@global:i = ftgen(14, 0, 8, -2, 2900, 3200, 3250, 2800, 2900)
gia2@global:i = ftgen(22, 0, 8, -2, -6, -14, -15, -10, -20)
gia3@global:i = ftgen(23, 0, 8, -2, -7, -12, -18, -12, -17)
gia4@global:i = ftgen(24, 0, 8, -2, -8, -14, -20, -12, -14)
gcos@global:i = ftgen(3, 0, 16384, 11, 1) // cosine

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

// the four formants of the mouth
opcode Mouth(ain:a, kvow:k):a
  pos:k = kvow * 3.999  // from a to u
  kf1:k = tablei:k(pos, 11)
  kf2:k = tablei:k(pos, 12)
  kf3:k = tablei:k(pos, 13)
  kf4:k = tablei:k(pos, 14)
  ka2:k = tablei:k(pos, 22)
  ka3:k = tablei:k(pos, 23)
  ka4:k = tablei:k(pos, 24)
  a1:a = reson(ain, kf1 * gsize, 80, 1)
  a2:a = reson(ain, kf2 * gsize, 90, 1)
  a3:a = reson(ain, kf3 * gsize, 120, 1)
  a4:a = reson(ain, kf4 * gsize, 130, 1)
  aout:a = a1 + a2 * ampdb(ka2) + a3 * ampdb(ka3) + a4 * ampdb(ka4)
  xout aout
endop

// the cords of one singer, with vibrato, a little unrest, and breath
opcode Cords(kcps:k, isig:i):a
  del:k = linseg:k(0, 0.25, 0, 0.6, 1, 1, 1)  // the vibrato comes late
  vib:k = poscil:k(gvib * del, gvrate * (1 + isig * 0.06))
  jit:k = jitter(9, 3, 9)                     // nobody holds a pitch exactly
  kf:k = kcps * cent(vib + jit)
  abuzz:a = gbuzz(1, kf, 60, 1, 0.5 + gbright * 0.45, 3)
  anoise:a = rand:a(0.5, 2)
  puff:a = poscil:a(0.5, kf)
  abr:a = anoise * (0.5 + puff)               // the breath comes in puffs too
  aout:a = abuzz + abr * gbreath * 0.6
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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  kgo:k = linseg:k(0, i(gmove), 1, 1, 1)
  kv:k = gvow + (gvow2 - gvow) * kgo
  a1:a = Cords(kcps, 0)
  a2:a = Cords(kcps * cent(9), 1)
  a3:a = Cords(kcps * cent(-8), 2)
  a4:a = Cords(kcps * cent(-14), 3)
  aL:a = Mouth(a1 + (a2 + a4 * 0.4) * gsing, kv)
  aR:a = Mouth(a1 + (a3 + a4 * 0.7) * gsing, kv * 0.97)
  env:k = madsr:k(i(gatt), 0.1, 0.9, i(grel))
  gaL = gaL + aL * env * amp * 3
  gaR = gaR + aR * env * amp * 3
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  vow:k = Control("vow", 3)
  gvow = vow
  vow2:k = Control("vow2", 4)
  gvow2 = vow2
  move:k = Control("move", 5)
  gmove = 0.05 * 80^move
  size:k = Control("size", 6)
  gsize = 0.8 + size * 0.7
  bright:k = Control("bright", 7)
  gbright = bright
  breath:k = Control("breath", 8)
  gbreath = breath
  vib:k = Control("vib", 9)
  gvib = vib * 80
  vrate:k = Control("vrate", 10)
  gvrate = 3 + vrate * 5
  att:k = Control("att", 11)
  gatt = 0.01 * 200^att
  rel:k = Control("rel", 12)
  grel = 0.02 * 150^rel
  sing:k = Control("sing", 13)
  gsing = sing
  cho:k = Control("cho", 14)
  gcho = cho
  del:k = Control("del", 15)
  gdel = del
  dtime:k = Control("dtime", 16)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 17)
  grev = rev
endin

instr 95                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)             // tanh keeps a full chord from clipping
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
