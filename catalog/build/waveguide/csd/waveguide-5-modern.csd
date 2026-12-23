<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// waveguide-5-modern.csd: Two strings and a body
// Step 5 of 5: Build a waveguide synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "how"
chnset 21, "cc_how"
chnset 0.6, "hardx"
chnset 22, "cc_hardx"
chnset 0.375, "pos"
chnset 23, "cc_pos"
chnset 0.738, "dec"
chnset 24, "cc_dec"
chnset 0.6, "dark"
chnset 25, "cc_dark"
chnset 0, "body"
chnset 26, "cc_body"
chnset 0.6, "two"
chnset 27, "cc_two"
chnset 0.2, "det"
chnset 28, "cc_det"
chnset 0.4, "box"
chnset 14, "cc_box"
chnset 0.4, "bsize"
chnset 15, "cc_bsize"
chnset 0.477, "rel"
chnset 16, "cc_rel"
chnset 0.3, "cho"
chnset 17, "cc_cho"
chnset 0.15, "del"
chnset 18, "cc_del"
chnset 0.368, "dtime"
chnset 19, "cc_dtime"
chnset 0.25, "rev"
chnset 70, "cc_rev"
chnset 1, "learn"          // 1 = not learning

gaL@global:a init 0        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
how:i = chnget:i("how")
ghow@global:k init int(how * 3 + 0.5)
hardx:i = chnget:i("hardx")
ghardx@global:k init hardx
pos:i = chnget:i("pos")
gpos@global:k init 0.02 + pos * 0.48
dec:i = chnget:i("dec")
gdec@global:k init 0.1 * 200^dec
dark:i = chnget:i("dark")
gdark@global:k init dark * 0.5
body:i = chnget:i("body")
gbody@global:k init int(body * 1 + 0.5)
two:i = chnget:i("two")
gtwo@global:k init two
det:i = chnget:i("det")
gdet@global:k init det * 15
box:i = chnget:i("box")
gbox@global:k init box
bsize:i = chnget:i("bsize")
gbsize@global:k init 0.6 + bsize * 1
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 200^rel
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

// a string: a delay line as long as one period, with a filter in the loop
opcode String(aex:a, kcps:k, kdark:k, kdec:k, ksign:k):a
  setksmps 1                                 // the loop must work sample by sample
  last:a init 0
  kfb:k = 0.001^(1 / (kcps * kdec))          // what is left after one round
  buf:a delayr 0.06
  end:a = deltap3(1 / kcps - kdark / sr)     // the filter takes a part of a sample too
  loop:a = end * (1 - kdark) + last * kdark  // the mean of two samples
  last = end
  delayw aex + loop * kfb * ksign
  xout end
endop

// four ways to wake a string or a tube
opcode Excite(icps:i, ivel:i, ihow:i):a
  anoise:a = rand:a(1, 2)
  if ihow == 0 then      // pick: one period of noise
  anoise = tone(anoise, 300 + 14000 * i(ghardx)^2 * ivel)
  burst:k = linseg:k(1, 1 / icps, 1, 0.0001, 0, 1, 0)
  aex:a = anoise * burst * (1 + (1 - ghardx) * 2)
  elseif ihow == 1 then  // hammer: a short bump
  touch:i = 0.0002 + 0.006 * (1 - i(ghardx) * ivel)
  aex = linseg:a(0, touch * 0.5, 1, touch * 0.5, 0, 1, 0)
  elseif ihow == 2 then  // breath: soft noise that does not stop
  anoise = tone(anoise, 800 + 5000 * ghardx)
  blow:k = linsegr:k(0, 0.08, 1, 1, 0.8, 0.1, 0)
  aex = anoise * blow * 0.12
  else                   // bow: noise in little jerks
  jerk:a = vco2(1, icps, 0)
  bow:k = linsegr:k(0, 0.15, 1, 1, 1, 0.1, 0)
  aex = (jerk * 0.06 + anoise * 0.02 * ghardx) * bow
  endif
  xout aex
endop

// the wooden box: five resonances that stay where they are
opcode Box(ain:a):a
  a1:a = reson(ain, 105 * gbsize, 25, 1)
  a2:a = reson(ain, 205 * gbsize, 40, 1)
  a3:a = reson(ain, 390 * gbsize, 60, 1)
  a4:a = reson(ain, 620 * gbsize, 90, 1)
  a5:a = reson(ain, 1100 * gbsize, 200, 1)
  aout:a = ain * (1 - gbox * 0.5) + (a1 + a2 + a3 * 0.7 + a4 * 0.6 + a5 * 0.5) * gbox * 2.5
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
  vel:i = amp / 0.5
  pick:a = Excite(icps, vel, i(ghow))
  gone:a = vdelay3(pick, 1000 * gpos / icps, 60)
  pick = (pick - gone) * 0.5
  sign:k = 1 - 2 * gbody
  one:a = String(pick, kcps, gdark, gdec, sign)
  two:a = String(pick, kcps * cent(gdet), gdark, gdec * 0.8, sign)
  aL:a = Box(one + two * gtwo * 0.4)
  aR:a = Box(one * 0.6 + two * gtwo)
  env:k = madsr:k(0.001, 0.1, 1, i(grel))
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
  how:k = Control("how", 3)
  ghow = int(how * 3 + 0.5)
  hardx:k = Control("hardx", 4)
  ghardx = hardx
  pos:k = Control("pos", 5)
  gpos = 0.02 + pos * 0.48
  dec:k = Control("dec", 6)
  gdec = 0.1 * 200^dec
  dark:k = Control("dark", 7)
  gdark = dark * 0.5
  body:k = Control("body", 8)
  gbody = int(body * 1 + 0.5)
  two:k = Control("two", 9)
  gtwo = two
  det:k = Control("det", 10)
  gdet = det * 15
  box:k = Control("box", 11)
  gbox = box
  bsize:k = Control("bsize", 12)
  gbsize = 0.6 + bsize * 1
  rel:k = Control("rel", 13)
  grel = 0.02 * 200^rel
  cho:k = Control("cho", 14)
  gcho = cho
  del:k = Control("del", 15)
  gdel = del
  dtime:k = Control("dtime", 16)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 17)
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
