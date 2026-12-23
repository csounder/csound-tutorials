<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// physical-5-modern.csd: A tube under the bar, and space
// Step 5 of 5: Build a physical model. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "mat"
chnset 21, "cc_mat"
chnset 0.596, "ring"
chnset 22, "cc_ring"
chnset 0.467, "high"
chnset 23, "cc_high"
chnset 0, "how"
chnset 24, "cc_how"
chnset 0.6, "hardx"
chnset 25, "cc_hardx"
chnset 0.583, "pos"
chnset 26, "cc_pos"
chnset 0.6, "force"
chnset 27, "cc_force"
chnset 0.4, "tube"
chnset 28, "cc_tube"
chnset 0.5, "tlen"
chnset 14, "cc_tlen"
chnset 0.686, "rel"
chnset 15, "cc_rel"
chnset 0.3, "cho"
chnset 16, "cc_cho"
chnset 0.15, "del"
chnset 17, "cc_del"
chnset 0.368, "dtime"
chnset 18, "cc_dtime"
chnset 0.25, "rev"
chnset 19, "cc_rev"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
mat:i = chnget:i("mat")
gmat@global:k init int(mat * 4 + 0.5)
ring:i = chnget:i("ring")
gring@global:k init 0.05 * 300^ring
high:i = chnget:i("high")
ghigh@global:k init high * 1.5
how:i = chnget:i("how")
ghow@global:k init int(how * 3 + 0.5)
hardx:i = chnget:i("hardx")
ghardx@global:k init hardx
pos:i = chnget:i("pos")
gpos@global:k init 0.02 + pos * 0.48
force:i = chnget:i("force")
gforce@global:k init force
tube:i = chnget:i("tube")
gtube@global:k init tube
tlen:i = chnget:i("tlen")
gtlen@global:k init -1 + tlen * 2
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
// five materials: the ratios of ten modes
gimt@global:i = ftgen(1, 0, 8, -2, 2, 3, 4, 5, 6)         // the numbers of the tables
gwood@global:i = ftgen(2, 0, 16, -2, 1, 2.756, 5.404, 8.933, 13.34, 18.64, 24.8, 31.9, 39.9, 48.8) // a bar
gglas@global:i = ftgen(3, 0, 16, -2, 1, 2.32, 4.25, 6.63, 9.38, 12.22, 15.2, 18.4, 21.9, 25.7) // a glass
gplat@global:i = ftgen(4, 0, 16, -2, 1, 1.47, 2.09, 2.56, 3.39, 4.12, 5.07, 5.92, 6.7, 7.93) // a plate
gskin@global:i = ftgen(5, 0, 16, -2, 1, 1.594, 2.136, 2.296, 2.653, 2.918, 3.156, 3.501, 3.6, 3.652) // a drum skin
gstri@global:i = ftgen(6, 0, 16, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10) // a string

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

// one mode of the object, which calls the next one
opcode Modes(aex:a, kcps:k, inum:i, imax:i, itab:i):a
  rat:i = table:i(inum, itab)
  frq:k = kcps * rat
  frq = limit:k(frq, 20, 14000)
  ring:i = i(gring) / rat^i(ghigh)           // high modes stop earlier
  qual:k = frq * ring * 0.4546                 // from seconds to q
  place:k = sin((inum + 1) * 3.14159 * gpos)  // where you hit it
  amode:a = mode(aex, frq, qual)
  aout:a = amode * frq / sr * 6.28 * place / (1 + inum * 0.15)
  next:a init 0
  if inum < imax - 1 then
  next = Modes(aex, kcps, inum + 1, imax, itab)
  endif
  asum:a = aout + next
  xout asum
endop

// four ways to play it
opcode Touch(ivel:i):a
  if i(ghow) == 0 then      // mallet
  con:i = 0.0003 + 0.008 * (1 - i(ghardx) * (0.3 + 0.7 * ivel))^2
  aout:a = linseg:a(0, con * 0.5, 1, con * 0.5, 0, 1, 0)
  aout = aout * aout * (0.0006 / con) * 1.5
  elseif i(ghow) == 1 then  // rub: a steady, soft noise
  noi:a = rand:a(1, 2)
  noi = tone(noi, 500 + 8000 * ghardx)
  rub:k = linsegr:k(0, 0.4, 1, 1, 1, 0.2, 0)
  aout = noi * rub * gforce * 0.012
  elseif i(ghow) == 2 then  // scrape: many small hits, one after another
  spd:k = linsegr:k(0.3, 0.3, 1, 1, 0.6, 0.2, 0)
  aout = mpulse(0.35, 1 / (8 + 90 * gforce * spd))
  else                       // rain: hits at random times
  aout = dust:a(0.6, 3 + 60 * gforce)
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

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  vel:i = amp / 0.5
  itab:i = table:i(i(gmat), 1)
  aex:a = Touch(vel)
  aL:a = Modes(aex, kcps, 0, 10, itab)
  aR:a = Modes(aex, kcps * 1.002, 0, 10, itab)
  tun:k = kcps * semitone(gtlen)
  tube:a = reson((aL + aR) * 0.5, tun, tun * 0.06, 1)     // the tube answers to the lowest mode
  aL = aL + tube * gtube * 0.8
  aR = aR + tube * gtube * 0.8
  env:k = madsr:k(0.0001, 0.1, 1, i(grel))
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
  mat:k = Control("mat", 3)
  gmat = int(mat * 4 + 0.5)
  ring:k = Control("ring", 4)
  gring = 0.05 * 300^ring
  high:k = Control("high", 5)
  ghigh = high * 1.5
  how:k = Control("how", 6)
  ghow = int(how * 3 + 0.5)
  hardx:k = Control("hardx", 7)
  ghardx = hardx
  pos:k = Control("pos", 8)
  gpos = 0.02 + pos * 0.48
  force:k = Control("force", 9)
  gforce = force
  tube:k = Control("tube", 10)
  gtube = tube
  tlen:k = Control("tlen", 11)
  gtlen = -1 + tlen * 2
  rel:k = Control("rel", 12)
  grel = 0.02 * 300^rel
  cho:k = Control("cho", 13)
  gcho = cho
  del:k = Control("del", 14)
  gdel = del
  dtime:k = Control("dtime", 15)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 16)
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
