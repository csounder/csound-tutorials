<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// noise-6-modern.csd: Two noises and space
// Step 6 of 6: Build a noise synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.593, "dens"
chnset 22, "cc_dens"
chnset 0.647, "nrate"
chnset 23, "cc_nrate"
chnset 0.515, "width"
chnset 24, "cc_width"
chnset 0, "ftype"
chnset 25, "cc_ftype"
chnset 1, "follow"
chnset 26, "cc_follow"
chnset 0.5, "sweep"
chnset 27, "cc_sweep"
chnset 0.537, "stime"
chnset 28, "cc_stime"
chnset 0, "ring"
chnset 14, "cc_ring"
chnset 0.286, "rfreq"
chnset 15, "cc_rfreq"
chnset 0.3, "gust"
chnset 16, "cc_gust"
chnset 0.41, "grate"
chnset 17, "cc_grate"
chnset 0.361, "att"
chnset 18, "cc_att"
chnset 0.653, "dec"
chnset 19, "cc_dec"
chnset 0.8, "sus"
chnset 70, "cc_sus"
chnset 0.564, "rel"
chnset 71, "cc_rel"
chnset 0.3, "cho"
chnset 72, "cc_cho"
chnset 0.15, "del"
chnset 73, "cc_del"
chnset 0.368, "dtime"
chnset 74, "cc_dtime"
chnset 0.25, "rev"
chnset 75, "cc_rev"
chnset 1, "learn"          // 1 = not learning

gaL@global:a init 0        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
dens:i = chnget:i("dens")
gdens@global:k init 5 * 1000^dens
nrate:i = chnget:i("nrate")
gnrate@global:k init 100 * 300^nrate
width:i = chnget:i("width")
gwidth@global:k init 0.002 * 2000^width
ftype:i = chnget:i("ftype")
gftype@global:k init int(ftype * 3 + 0.5)
ifollow:i = chnget:i("follow")
gfollow@global:k init int(ifollow * 1 + 0.5)
sweep:i = chnget:i("sweep")
gsweep@global:k init -4 + sweep * 8
stime:i = chnget:i("stime")
gstime@global:k init 0.02 * 400^stime
ring:i = chnget:i("ring")
gring@global:k init ring
rfreq:i = chnget:i("rfreq")
grfreq@global:k init 0.1 + rfreq * 4.9
gust:i = chnget:i("gust")
ggust@global:k init gust
grate:i = chnget:i("grate")
ggrate@global:k init 0.05 * 160^grate
att:i = chnget:i("att")
gatt@global:k init 0.001 * 4000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.02 * 400^dec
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

// five kinds of noise
opcode Noise():a
  if gkind == 0 then
  aout:a = rand:a(0.6, 2, 1)          // white
  elseif gkind == 1 then
  aout = pinker()                     // pink: each octave has the same energy
  aout = aout * 1.5
  elseif gkind == 2 then
  awh:a = rand:a(1, 2, 1)
  aout = tone(awh, 60)                // brown: a low rumble
  aout = aout * 12
  elseif gkind == 3 then
  aout = dust2:a(1, gdens)           // crackle: single clicks at random times
  aout = aout * 1.5
  else
  aout = randh:a(0.6, gnrate, 2, 1)  // digital: each number stays for a while
  endif
  xout aout
endop

// the filters for the noise
opcode Band(ain:a, kfc:k):a
  kfc = limit:k(kfc, 30, 16000)
  kbw:k = kfc * gwidth
  lev:k = sqrt(1 + 0.8 / gwidth) * 4
  if gftype == 0 then
  aout:a = butterbp(ain, kfc, kbw)
  aout = butterbp(aout, kfc, kbw)
  aout = aout * lev
  elseif gftype == 1 then  // a second band, one fifth above
  a1:a = butterbp(ain, kfc, kbw)
  a2:a = butterbp(ain, kfc * 1.5, kbw * 1.5)
  aout = (a1 + a2) * lev * 0.7
  elseif gftype == 2 then
  aout = moogladder(ain, kfc, 0.3)
  aout = aout * 2
  else
  aout = butterhp(ain, kfc)
  endif
  xout aout
endop

// the last step as one opcode: call it twice and get two different noises
opcode Storm(kcps:k):a
  anoise:a = Noise()
  gst:k = randi:k(1, ggrate, 2)
  ksw:k = expsegr:k(1, i(gstime), 0.001, 0.1, 0.001)
  kfc:k = (gfollow == 1 ? kcps : 1000) * powoftwo(ksw * gsweep + gst * ggust * 0.5)
  flt:a = Band(anoise, kfc)
  mod:a = poscil:a(1, kfc * grfreq)
  flt = flt * (1 - gring) + flt * mod * gring * 1.4
  aout:a = flt * (1 - ggust * 0.6 * (1 - gst) * 0.5)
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

instr 1                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()     // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  aL:a = Storm(kcps)
  aR:a = Storm(kcps * 1.003)
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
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
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  dens:k = Control("dens", 4)
  gdens = 5 * 1000^dens
  nrate:k = Control("nrate", 5)
  gnrate = 100 * 300^nrate
  width:k = Control("width", 6)
  gwidth = 0.002 * 2000^width
  ftype:k = Control("ftype", 7)
  gftype = int(ftype * 3 + 0.5)
  kfollow:k = Control("follow", 8)
  gfollow = int(kfollow * 1 + 0.5)
  sweep:k = Control("sweep", 9)
  gsweep = -4 + sweep * 8
  stime:k = Control("stime", 10)
  gstime = 0.02 * 400^stime
  ring:k = Control("ring", 11)
  gring = ring
  rfreq:k = Control("rfreq", 12)
  grfreq = 0.1 + rfreq * 4.9
  gust:k = Control("gust", 13)
  ggust = gust
  grate:k = Control("grate", 14)
  ggrate = 0.05 * 160^grate
  att:k = Control("att", 15)
  gatt = 0.001 * 4000^att
  dec:k = Control("dec", 16)
  gdec = 0.02 * 400^dec
  sus:k = Control("sus", 17)
  gsus = sus
  rel:k = Control("rel", 18)
  grel = 0.02 * 300^rel
  cho:k = Control("cho", 19)
  gcho = cho
  del:k = Control("del", 20)
  gdel = del
  dtime:k = Control("dtime", 21)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 22)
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
