<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vector-5-modern.csd: Two walkers, a filter and space
// Step 5 of 5: Build a vector synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "x"
chnset 21, "cc_x"
chnset 0.5, "y"
chnset 22, "cc_y"
chnset 0, "wa"
chnset 23, "cc_wa"
chnset 0.143, "wb"
chnset 24, "cc_wb"
chnset 0.714, "wc"
chnset 25, "cc_wc"
chnset 0.571, "wd"
chnset 26, "cc_wd"
chnset 0.28, "det"
chnset 27, "cc_det"
chnset 0, "path"
chnset 28, "cc_path"
chnset 0.384, "lrate"
chnset 14, "cc_lrate"
chnset 0.6, "lsize"
chnset 15, "cc_lsize"
chnset 1, "x0"
chnset 16, "cc_x0"
chnset 0, "y0"
chnset 17, "cc_y0"
chnset 0.629, "wtime"
chnset 18, "cc_wtime"
chnset 0.807, "cut"
chnset 19, "cc_cut"
chnset 0.2, "res"
chnset 70, "cc_res"
chnset 0.423, "att"
chnset 71, "cc_att"
chnset 0.647, "rel"
chnset 72, "cc_rel"
chnset 0.3, "cho"
chnset 73, "cc_cho"
chnset 0.15, "del"
chnset 74, "cc_del"
chnset 0.368, "dtime"
chnset 75, "cc_dtime"
chnset 0.25, "rev"
chnset 76, "cc_rev"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ix:i = chnget:i("x")
gkx@global:k init ix
iy:i = chnget:i("y")
gky@global:k init iy
iwa:i = chnget:i("wa")
gkwa@global:k init int(iwa * 7 + 0.5)
iwb:i = chnget:i("wb")
gkwb@global:k init int(iwb * 7 + 0.5)
iwc:i = chnget:i("wc")
gkwc@global:k init int(iwc * 7 + 0.5)
iwd:i = chnget:i("wd")
gkwd@global:k init int(iwd * 7 + 0.5)
det:i = chnget:i("det")
gdet@global:k init det * 25
path:i = chnget:i("path")
gpath@global:k init int(path * 3 + 0.5)
lrate:i = chnget:i("lrate")
glrate@global:k init 0.02 * 400^lrate
lsize:i = chnget:i("lsize")
glsize@global:k init lsize
ix0:i = chnget:i("x0")
gkx0@global:k init ix0
iy0:i = chnget:i("y0")
gky0@global:k init iy0
wtime:i = chnget:i("wtime")
gwtime@global:k init 0.02 * 500^wtime
cut:i = chnget:i("cut")
gcut@global:k init 100 * 160^cut
res:i = chnget:i("res")
gres@global:k init res
att:i = chnget:i("att")
gatt@global:k init 0.002 * 2000^att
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
// eight waves
giw1@global:i = ftgen(1, 0, 8192, 10, 1)                  // sine
giw2@global:i = ftgen(2, 0, 8192, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1, 0.09, 0.083) // sawtooth
giw3@global:i = ftgen(3, 0, 8192, 10, 1, 0, 0.333, 0, 0.2, 0, 0.143, 0, 0.111, 0, 0.09) // square
giw4@global:i = ftgen(4, 0, 8192, 10, 1, 0.8, 0, 0.6, 0, 0, 0, 0.5) // organ
giw5@global:i = ftgen(5, 0, 8192, 10, 0.3, 0.5, 1, 0.6, 0.2, 0.1, 0.1, 0.3, 0.4, 0.2) // voice
giw6@global:i = ftgen(6, 0, 8192, 10, 1, 0, 0, 0.4, 0, 0, 0.3, 0, 0, 0, 0, 0.3, 0, 0, 0, 0.15) // glass
giw7@global:i = ftgen(7, 0, 8192, 10, 0.6, 0.1, 0.2, 0.1, 0.5, 0.1, 0.1, 0.6, 0.1, 0.1, 0.5, 0.1, 0.1, 0.3) // digital
giw8@global:i = ftgen(8, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1) // pulse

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

// four waves in the corners of a square
opcode Square(kcps:k, kx:k, ky:k):a
  kx = limit:k(kx, 0, 1)
  ky = limit:k(ky, 0, 1)
  aA:a = poscil:a(1, kcps * cent(-gdet), i(gkwa) + 1)
  aB:a = poscil:a(1, kcps * cent(gdet * 0.4), i(gkwb) + 1)
  aC:a = poscil:a(1, kcps * cent(-gdet * 0.3), i(gkwc) + 1)
  aD:a = poscil:a(1, kcps * cent(gdet), i(gkwd) + 1)
  aout:a = aA * sqrt((1 - kx) * (1 - ky)) + aB * sqrt(kx * (1 - ky)) + aC * sqrt((1 - kx) * ky) + aD * sqrt(kx * ky)
  xout aout
endop

// a walk around the point that you chose
opcode Walk(iph:i):(k,k)
  kph:k = phasor:k(glrate, iph)
  ka:k = kph * 6.2832
  if gpath == 0 then      // circle
  kx:k = cos(ka)
  ky:k = sin(ka)
  elseif gpath == 1 then  // figure eight
  kx = sin(ka)
  ky = sin(ka * 2)
  elseif gpath == 2 then  // left and right
  kx = sin(ka)
  ky = 0
  else                     // random
  kx = randi:k(1, glrate * 4, 2)
  ky = randi:k(1, glrate * 3.3, 2)
  endif
  kx = gkx + kx * glsize * 0.5
  ky = gky + ky * glsize * 0.5
  xout kx, ky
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

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.25)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  iph:i = random:i(0, 1)
  kxL:k, kyL:k Walk iph
  kxR:k, kyR:k Walk frac(iph + 0.5)
  home:k = linseg:k(0, i(gwtime), 1, 1, 1)
  aL:a = Square(kcps * cent(3), gkx0 + (kxL - gkx0) * home, gky0 + (kyL - gky0) * home)
  aR:a = Square(kcps * cent(-3), gkx0 + (kxR - gkx0) * home, gky0 + (kyR - gky0) * home)
  aL = moogladder(aL, gcut, gres * 0.9)
  aR = moogladder(aR, gcut, gres * 0.9)
  env:k = madsr:k(i(gatt), 0.1, 0.9, i(grel))
  gaL = gaL + aL * env * amp
  gaR = gaR + aR * env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kx:k = Control("x", 3)
  gkx = kx
  ky:k = Control("y", 4)
  gky = ky
  kwa:k = Control("wa", 5)
  gkwa = int(kwa * 7 + 0.5)
  kwb:k = Control("wb", 6)
  gkwb = int(kwb * 7 + 0.5)
  kwc:k = Control("wc", 7)
  gkwc = int(kwc * 7 + 0.5)
  kwd:k = Control("wd", 8)
  gkwd = int(kwd * 7 + 0.5)
  det:k = Control("det", 9)
  gdet = det * 25
  path:k = Control("path", 10)
  gpath = int(path * 3 + 0.5)
  lrate:k = Control("lrate", 11)
  glrate = 0.02 * 400^lrate
  lsize:k = Control("lsize", 12)
  glsize = lsize
  kx0:k = Control("x0", 13)
  gkx0 = kx0
  ky0:k = Control("y0", 14)
  gky0 = ky0
  wtime:k = Control("wtime", 15)
  gwtime = 0.02 * 500^wtime
  cut:k = Control("cut", 16)
  gcut = 100 * 160^cut
  res:k = Control("res", 17)
  gres = res
  att:k = Control("att", 18)
  gatt = 0.002 * 2000^att
  rel:k = Control("rel", 19)
  grel = 0.02 * 300^rel
  cho:k = Control("cho", 20)
  gcho = cho
  del:k = Control("del", 21)
  gdel = del
  dtime:k = Control("dtime", 22)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 23)
  grev = rev
endin

instr 95                                                  // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)                                 // tanh keeps a full chord from clipping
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
