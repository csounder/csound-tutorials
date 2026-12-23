<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// wavetable-5-modern.csd: Three voices, a filter and space
// Step 5 of 5: Build a wavetable and scanned synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.2, "pos"
chnset 21, "cc_pos"
chnset 0.8, "eamt"
chnset 22, "cc_eamt"
chnset 0.659, "etime"
chnset 23, "cc_etime"
chnset 0.15, "lamt"
chnset 24, "cc_lamt"
chnset 0.379, "lrate"
chnset 25, "cc_lrate"
chnset 0.3, "uni"
chnset 26, "cc_uni"
chnset 0, "kind"
chnset 27, "cc_kind"
chnset 0.4, "stiff"
chnset 28, "cc_stiff"
chnset 0.3, "damp"
chnset 14, "cc_damp"
chnset 0.278, "hit"
chnset 15, "cc_hit"
chnset 0.837, "cut"
chnset 16, "cc_cut"
chnset 0.2, "res"
chnset 17, "cc_res"
chnset 0.278, "att"
chnset 18, "cc_att"
chnset 0.596, "dec"
chnset 19, "cc_dec"
chnset 0.6, "sus"
chnset 70, "cc_sus"
chnset 0.525, "rel"
chnset 71, "cc_rel"
chnset 0.3, "cho"
chnset 72, "cc_cho"
chnset 0.15, "del"
chnset 73, "cc_del"
chnset 0.368, "dtime"
chnset 74, "cc_dtime"
chnset 0.25, "rev"
chnset 75, "cc_rev"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
pos:i = chnget:i("pos")
gpos@global:k init pos
eamt:i = chnget:i("eamt")
geamt@global:k init -1 + eamt * 2
etime:i = chnget:i("etime")
getime@global:k init 0.02 * 500^etime
lamt:i = chnget:i("lamt")
glamt@global:k init lamt
lrate:i = chnget:i("lrate")
glrate@global:k init 0.05 * 240^lrate
uni:i = chnget:i("uni")
guni@global:k init uni * 40
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 1 + 0.5)
stiff:i = chnget:i("stiff")
gstiff@global:k init stiff
damp:i = chnget:i("damp")
gdamp@global:k init damp
hit:i = chnget:i("hit")
ghit@global:k init 0.05 + hit * 0.9
cut:i = chnget:i("cut")
gcut@global:k init 100 * 160^cut
res:i = chnget:i("res")
gres@global:k init res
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
// eight frames of one wavetable, from soft to wild
giw1@global:i = ftgen(1, 0, 4096, 10, 1)
giw2@global:i = ftgen(2, 0, 4096, 10, 1, 0.5, 0.2, 0.1)
giw3@global:i = ftgen(3, 0, 4096, 10, 1, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1)
giw4@global:i = ftgen(4, 0, 4096, 10, 1, 0.2, 0.8, 0.1, 0.6, 0.1, 0.4, 0.1, 0.3)
giw5@global:i = ftgen(5, 0, 4096, 10, 0.8, 0.1, 0.2, 0.9, 0.7, 0.2, 0.1, 0.3, 0.5, 0.3)
giw6@global:i = ftgen(6, 0, 4096, 10, 0.6, 0, 0, 0.3, 0.2, 0.8, 0.9, 0.6, 0.2, 0.1, 0.3, 0.4)
giw7@global:i = ftgen(7, 0, 4096, 10, 0.5, 0, 0.2, 0, 0, 0.1, 0.3, 0.5, 0.8, 0.9, 0.7, 0.4, 0.2)
giw8@global:i = ftgen(8, 0, 4096, 10, 0.4, 0, 0, 0.3, 0, 0, 0, 0.4, 0, 0, 0.5, 0.6, 0.7, 0.8, 0.7, 0.6)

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

// reads between two frames of the wavetable
opcode Frames(kcps:k, kpos:k):a
  kf:k = limit:k(kpos * 7, 0, 6.999)
  keven:k = 2 * int((kf + 1) / 2)  // the nearest frame with an even number
  kodd:k = 2 * int(kf / 2) + 1     // and the nearest odd one
  mix:k = abs(kf - keven)          // how far we are from the even one
  aeven:a = oscilikt:a(1, kcps, keven + 1)
  aodd:a = oscilikt:a(1, kcps, kodd + 1)
  aout:a = aeven * (1 - mix) + aodd * mix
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
  amp:i = ampmidi(0.35)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  if i(gkind) == 1 then
  hit:i = int(i(ghit) * 127)
  ipos:i = ftgentmp(0, 0, 128, -7, 0, hit, 1, 128 - hit, 0)
  mass:i = ftgentmp(0, 0, 128, -7, 1, 128, 1)
  stif:i = ftgentmp(0, 0, 128, -7, 0, 64, 0.02 + i(gstiff)^2 * 0.6, 64, 0)
  damp:i = ftgentmp(0, 0, 128, -7, 1 - i(gdamp)^2 * 0.02, 128, 1 - i(gdamp)^2 * 0.02)
  vel:i = ftgentmp(0, 0, 128, -7, 0, 128, 0)
  aL:a = scantable(1, kcps, ipos, mass, stif, damp, vel)
  aL = dcblock2(aL)
  aR:a = delay(aL, 0.009)
  else
  penv:k = expsegr:k(1, i(getime), 0.01, 0.1, 0.01)
  klfo:k = poscil:k(glamt * 0.5, glrate)
  kpos:k = gpos + geamt * penv + klfo // knob, envelope and LFO
  kpos = mirror:k(kpos, 0, 1)         // turn around at the ends
  a1:a = Frames(kcps, kpos)
  a2:a = Frames(kcps * cent(guni), kpos * 0.93)
  a3:a = Frames(kcps * cent(-guni), 1 - (1 - kpos) * 0.93)
  aL = a1 + a2 * 0.9
  aR = a1 + a3 * 0.9
  endif
  aL = moogladder(aL, gcut, gres * 0.9)
  aR = moogladder(aR, gcut, gres * 0.9)
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  gaL = gaL + aL * env * amp * 0.8
  gaR = gaR + aR * env * amp * 0.8
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  pos:k = Control("pos", 3)
  gpos = pos
  eamt:k = Control("eamt", 4)
  geamt = -1 + eamt * 2
  etime:k = Control("etime", 5)
  getime = 0.02 * 500^etime
  lamt:k = Control("lamt", 6)
  glamt = lamt
  lrate:k = Control("lrate", 7)
  glrate = 0.05 * 240^lrate
  uni:k = Control("uni", 8)
  guni = uni * 40
  kind:k = Control("kind", 9)
  gkind = int(kind * 1 + 0.5)
  stiff:k = Control("stiff", 10)
  gstiff = stiff
  damp:k = Control("damp", 11)
  gdamp = damp
  hit:k = Control("hit", 12)
  ghit = 0.05 + hit * 0.9
  cut:k = Control("cut", 13)
  gcut = 100 * 160^cut
  res:k = Control("res", 14)
  gres = res
  att:k = Control("att", 15)
  gatt = 0.001 * 4000^att
  dec:k = Control("dec", 16)
  gdec = 0.02 * 300^dec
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
