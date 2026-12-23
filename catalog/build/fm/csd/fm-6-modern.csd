<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// fm-6-modern.csd: Two of everything, and space
// Step 6 of 6: Build an FM synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.037, "ratio"
chnset 21, "cc_ratio"
chnset 0.5, "fine"
chnset 22, "cc_fine"
chnset 0.333, "index"
chnset 23, "cc_index"
chnset 0.683, "md"
chnset 24, "cc_md"
chnset 0.2, "ms"
chnset 25, "cc_ms"
chnset 0.7, "touch"
chnset 26, "cc_touch"
chnset 0, "fb"
chnset 27, "cc_fb"
chnset 0, "algo"
chnset 28, "cc_algo"
chnset 0, "ratio3"
chnset 14, "cc_ratio3"
chnset 1, "ratio4"
chnset 15, "cc_ratio4"
chnset 0.188, "index4"
chnset 16, "cc_index4"
chnset 0.422, "d4"
chnset 17, "cc_d4"
chnset 0.1, "att"
chnset 18, "cc_att"
chnset 0.827, "dec"
chnset 19, "cc_dec"
chnset 0.3, "sus"
chnset 70, "cc_sus"
chnset 0.565, "rel"
chnset 71, "cc_rel"
chnset 0.1, "vib"
chnset 72, "cc_vib"
chnset 0.25, "det"
chnset 73, "cc_det"
chnset 0.3, "cho"
chnset 74, "cc_cho"
chnset 0.15, "del"
chnset 75, "cc_del"
chnset 0.368, "dtime"
chnset 76, "cc_dtime"
chnset 0.25, "rev"
chnset 77, "cc_rev"
chnset 1, "learn"                            // 1 = not learning

gaL@global:a init 0                          // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                         // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                 // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ratio:i = chnget:i("ratio")
gkratio@global:k init 0.5 + ratio * 13.5
fine:i = chnget:i("fine")
gfine@global:k init -0.05 + fine * 0.1
index:i = chnget:i("index")
gindex@global:k init index * 12
imd:i = chnget:i("md")
gkmd@global:k init 0.02 * 400^imd
ims:i = chnget:i("ms")
gkms@global:k init ims
touch:i = chnget:i("touch")
gtouch@global:k init touch
ifb:i = chnget:i("fb")
gkfb@global:k init ifb
algo:i = chnget:i("algo")
galgo@global:k init int(algo * 3 + 0.5)
ratio3:i = chnget:i("ratio3")
gratio3@global:k init int(ratio3 * 7 + 0.5)
ratio4:i = chnget:i("ratio4")
gratio4@global:k init int(ratio4 * 7 + 0.5)
index4:i = chnget:i("index4")
gindex4@global:k init index4 * 8
id4:i = chnget:i("d4")
gkd4@global:k init 0.02 * 400^id4
att:i = chnget:i("att")
gatt@global:k init 0.002 * 1000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.05 * 200^dec
sus:i = chnget:i("sus")
gsus@global:k init sus
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel
vib:i = chnget:i("vib")
gvib@global:k init vib * 40
det:i = chnget:i("det")
gdet@global:k init det * 12
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

// the function tables
gsine@global:i = ftgen(1, 0, 16384, 10, 1)   // sine
giratio@global:i = ftgen(2, 0, 8, -2, 1, 2, 3, 4, 5, 7, 9, 14) // the ratios of operators 3 and 4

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

// one operator: a sine whose phase is moved by another sound, and by itself
opcode Oper(kcps:k, apm:a, kfb:k):a
  setksmps 1
  prev:a init 0
  prev2:a init 0
  aphs:a = phasor:a(kcps)
  aout:a = tablei:a(aphs + (apm + (prev + prev2) * 0.5 * kfb) / 6.28319, 1, 1, 0, 1)
  prev2 = prev  // the feedback uses the mean of the last two samples
  prev = aout
  xout aout
endop

// four operators in four algorithms
opcode Four(kcps:k, kr2:k, kr3:k, kr4:k, kidx:k, kidx4:k, kfb:k, ialg:i):a
  none:a = a(0)
  a4:a = Oper(kcps * kr4, none, kfb * 1.5)
  if ialg == 0 then      // two pairs: 2 into 1, 4 into 3
  a2:a = Oper(kcps * kr2, none, 0)
  a1:a = Oper(kcps, a2 * kidx, 0)
  a3:a = Oper(kcps * kr3, a4 * kidx4, 0)
  aout:a = a1 * 0.65 + a3 * 0.45
  elseif ialg == 1 then  // a stack: 4 into 3 into 2 into 1
  a3 = Oper(kcps * kr3, a4 * kidx4, 0)
  a2 = Oper(kcps * kr2, a3 * kidx4 * 0.5, 0)
  aout = Oper(kcps, a2 * kidx, 0)
  elseif ialg == 2 then  // three into one
  a2 = Oper(kcps * kr2, none, 0)
  a3 = Oper(kcps * kr3, none, 0)
  aout = Oper(kcps, a2 * kidx + a3 * kidx * 0.3 + a4 * kidx4 * 0.5, 0)
  else                   // one into three
  a1 = Oper(kcps, a4 * kidx4, 0)
  a2 = Oper(kcps * kr2, a4 * kidx4, 0)
  a3 = Oper(kcps * kr3, a4 * kidx4, 0)
  aout = (a1 + a2 * 0.6 + a3 * 0.5) * 0.6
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

instr 1                                      // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                       // from -1 to 1
  kcps:k = icps * semitone(bend * 2)         // two semitones up or down
  vel:i = amp / 0.3
  kr3:k = table:k(gratio3, 2)
  kr4:k = table:k(gratio4, 2)
  vib:k = poscil:k(gvib, 5)
  del:k = linseg:k(0, 0.3, 0, 0.6, 1, 1, 1)  // the vibrato waits a little
  frq:k = kcps * cent(vib * del)
  idx:k = madsr:k(0.002, i(gkmd), i(gkms), 0.3)
  idx = idx * gindex * (1 - gtouch * (1 - vel))
  idx4:k = expsegr:k(1, i(gkd4), 0.01, 1, 0.005, 0.1, 0.001)
  idx4 = idx4 * gindex4 * (1 - gtouch * (1 - vel))
  aL:a = Four(frq * cent(gdet), gkratio + gfine, kr3, kr4, idx, idx4, gkfb, i(galgo))
  aR:a = Four(frq * cent(-gdet), gkratio + gfine, kr3, kr4, idx, idx4, gkfb, i(galgo))
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  gaL = gaL + aL * env * amp
  gaR = gaR + aR * env * amp
endin

instr 90                                     // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  ratio:k = Control("ratio", 3)
  gkratio = 0.5 + ratio * 13.5
  fine:k = Control("fine", 4)
  gfine = -0.05 + fine * 0.1
  index:k = Control("index", 5)
  gindex = index * 12
  kmd:k = Control("md", 6)
  gkmd = 0.02 * 400^kmd
  kms:k = Control("ms", 7)
  gkms = kms
  touch:k = Control("touch", 8)
  gtouch = touch
  kfb:k = Control("fb", 9)
  gkfb = kfb
  algo:k = Control("algo", 10)
  galgo = int(algo * 3 + 0.5)
  ratio3:k = Control("ratio3", 11)
  gratio3 = int(ratio3 * 7 + 0.5)
  ratio4:k = Control("ratio4", 12)
  gratio4 = int(ratio4 * 7 + 0.5)
  index4:k = Control("index4", 13)
  gindex4 = index4 * 8
  kd4:k = Control("d4", 14)
  gkd4 = 0.02 * 400^kd4
  att:k = Control("att", 15)
  gatt = 0.002 * 1000^att
  dec:k = Control("dec", 16)
  gdec = 0.05 * 200^dec
  sus:k = Control("sus", 17)
  gsus = sus
  rel:k = Control("rel", 18)
  grel = 0.02 * 200^rel
  vib:k = Control("vib", 19)
  gvib = vib * 40
  det:k = Control("det", 20)
  gdet = det * 12
  cho:k = Control("cho", 21)
  gcho = cho
  del:k = Control("del", 22)
  gdel = del
  dtime:k = Control("dtime", 23)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 24)
  grev = rev
endin

instr 95                                     // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)                    // tanh keeps a full chord from clipping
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
