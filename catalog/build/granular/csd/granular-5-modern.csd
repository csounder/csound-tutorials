<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// granular-5-modern.csd: Fill the room
// Step 5 of 5: Build a granular synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "smp"
chnset 21, "cc_smp"
chnset 0.2, "pos"
chnset 22, "cc_pos"
chnset 0.367, "scan"
chnset 23, "cc_scan"
chnset 0.661, "dens"
chnset 24, "cc_dens"
chnset 0.66, "gsize"
chnset 25, "cc_gsize"
chnset 0, "shape"
chnset 26, "cc_shape"
chnset 0.619, "jpos"
chnset 27, "cc_jpos"
chnset 0.004, "jpit"
chnset 28, "cc_jpit"
chnset 0.5, "jtim"
chnset 14, "cc_jtim"
chnset 0.8, "width"
chnset 15, "cc_width"
chnset 0, "rprob"
chnset 16, "cc_rprob"
chnset 0.344, "att"
chnset 17, "cc_att"
chnset 0.596, "rel"
chnset 18, "cc_rel"
chnset 0.3, "cho"
chnset 19, "cc_cho"
chnset 0.15, "del"
chnset 70, "cc_del"
chnset 0.368, "dtime"
chnset 71, "cc_dtime"
chnset 0.25, "rev"
chnset 72, "cc_rev"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
smp:i = chnget:i("smp")
gsmp@global:k init int(smp * 3 + 0.5)
pos:i = chnget:i("pos")
gpos@global:k init pos
scan:i = chnget:i("scan")
gscan@global:k init -1 + scan * 3
dens:i = chnget:i("dens")
gdens@global:k init 2 * 60^dens
gsize:i = chnget:i("gsize")
ggsize@global:k init 5 * 80^gsize
shape:i = chnget:i("shape")
gshape@global:k init int(shape * 3 + 0.5)
jpos:i = chnget:i("jpos")
gjpos@global:k init 0.1 * 10000^jpos
jpit:i = chnget:i("jpit")
gjpit@global:k init jpit * 12
jtim:i = chnget:i("jtim")
gjtim@global:k init jtim
width:i = chnget:i("width")
gwidth@global:k init width
rprob:i = chnget:i("rprob")
grprob@global:k init rprob
att:i = chnget:i("att")
gatt@global:k init 0.005 * 800^att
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
gsam@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)            // the numbers of the samples
gsan@global:i = ftgen(2, 0, 0, 1, "santur1.aiff", 0, 0, 0)
gspe@global:i = ftgen(3, 0, 0, 1, "speech1.aiff", 0, 0, 0)
gper@global:i = ftgen(4, 0, 0, 1, "perotin.aif", 0, 0, 0)
gflu@global:i = ftgen(5, 0, 0, 1, "stoneflute.aif", 0, 0, 0)
gwin@global:i = ftgen(6, 0, 4, -2, 7, 8, 9, 10)           // the numbers of the shapes
gbell@global:i = ftgen(7, 0, 1024, 20, 6, 1)              // bell
gsoft@global:i = ftgen(8, 0, 1024, 20, 2, 1)              // soft
gfall@global:i = ftgen(9, 0, 1024, 7, 0, 20, 1, 1004, 0)  // falling
grise@global:i = ftgen(10, 0, 1024, 7, 0, 1004, 1, 20, 0) // rising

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

// one grain is one very short note
instr 10
  ifn:i = p4
  pos:i = p5
  rat:i = p6
  ipan:i = p7
  iwin:i = p8
  len:i = ftlen(ifn)
  awin:a = poscil:a(p9, 1 / p3, iwin)                     // the shape of the grain
  read:a = line:a(pos * ftsr(ifn), 1, (pos + rat) * ftsr(ifn))
  agr:a = table3:a(read, ifn, 0, 0, 1)
  gaL = gaL + agr * awin * sqrt(1 - ipan)
  gaR = gaR + agr * awin * sqrt(ipan)
endin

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
  ifn:i = table:i(i(gsmp), 1)
  len:i = ftlen(ifn) / ftsr(ifn)
  rat:k = kcps / 261.6
  walk:k init 0
  walk = walk + gscan * ksmps / sr                        // scan 1 is the normal speed, 0 stands still
  pos:k = gpos * len + walk
  pos = wrap:k(pos, 0, len)
  win:k = table:k(gshape, 6)
  env:k = madsr:k(i(gatt), 0.1, 1, i(grel))
  tick:k = metro(gdens)
  kp:k = random:k(-gjpos / 1000, gjpos / 1000)
  kp = wrap:k(pos + kp, 0, len)
  kt:k = random:k(-gjpit, gjpit)
  kd:k = random:k(0, gjtim / gdens)
  kpr:k = random:k(0, 1)
  ks:k = random:k(0.5 - gwidth * 0.5, 0.5 + gwidth * 0.5) // a place for each grain
  dir:k = (kpr < grprob ? -1 : 1)
  schedkwhen tick, 0, 0, 10, kd, ggsize / 1000, ifn, kp, rat * semitone(kt) * dir, ks, win, env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  smp:k = Control("smp", 3)
  gsmp = int(smp * 3 + 0.5)
  pos:k = Control("pos", 4)
  gpos = pos
  scan:k = Control("scan", 5)
  gscan = -1 + scan * 3
  dens:k = Control("dens", 6)
  gdens = 2 * 60^dens
  gsize:k = Control("gsize", 7)
  ggsize = 5 * 80^gsize
  shape:k = Control("shape", 8)
  gshape = int(shape * 3 + 0.5)
  jpos:k = Control("jpos", 9)
  gjpos = 0.1 * 10000^jpos
  jpit:k = Control("jpit", 10)
  gjpit = jpit * 12
  jtim:k = Control("jtim", 11)
  gjtim = jtim
  width:k = Control("width", 12)
  gwidth = width
  rprob:k = Control("rprob", 13)
  grprob = rprob
  att:k = Control("att", 14)
  gatt = 0.005 * 800^att
  rel:k = Control("rel", 15)
  grel = 0.02 * 300^rel
  cho:k = Control("cho", 16)
  gcho = cho
  del:k = Control("del", 17)
  gdel = del
  dtime:k = Control("dtime", 18)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 19)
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
