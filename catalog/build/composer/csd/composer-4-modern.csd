<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// composer-4-modern.csd: Two voices in a room
// Step 4 of 4: Build an algorithmic composer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.35, "bpm"
chnset 21, "cc_bpm"
chnset 0.25, "scale"
chnset 22, "cc_scale"
chnset 0.389, "range"
chnset 23, "cc_range"
chnset 0.25, "leap"
chnset 24, "cc_leap"
chnset 0.2, "rest"
chnset 25, "cc_rest"
chnset 0.4, "rhythm"
chnset 26, "cc_rhythm"
chnset 0.7, "memory"
chnset 27, "cc_memory"
chnset 1, "trick"
chnset 28, "cc_trick"
chnset 0.6, "bass"
chnset 14, "cc_bass"
chnset 0, "inst"
chnset 15, "cc_inst"
chnset 0.3, "cho"
chnset 16, "cc_cho"
chnset 0.15, "del"
chnset 17, "cc_del"
chnset 0.368, "dtime"
chnset 18, "cc_dtime"
chnset 0.25, "rev"
chnset 19, "cc_rev"
chnset 1, "learn"                         // 1 = not learning

gaL@global:a init 0                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
bpm:i = chnget:i("bpm")
gbpm@global:k init 40 + bpm * 160
iscale:i = chnget:i("scale")
gscale@global:k init int(iscale * 4 + 0.5)
range:i = chnget:i("range")
grange@global:k init 3 + range * 18
leap:i = chnget:i("leap")
gleap@global:k init leap
rest:i = chnget:i("rest")
grest@global:k init rest
rhythm:i = chnget:i("rhythm")
grhythm@global:k init rhythm
memory:i = chnget:i("memory")
gmemory@global:k init memory
trick:i = chnget:i("trick")
gtrick@global:k init int(trick * 3 + 0.5)
bass:i = chnget:i("bass")
gbass@global:k init bass
inst:i = chnget:i("inst")
ginst@global:k init int(inst * 3 + 0.5)
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

// the function tables
gsca@global:i = ftgen(20, 0, 128, -2,
  0, 2, 4, 5, 7, 9, 11, 0, 7, 0, 0, 0, 0, 0, 0, 0,
  0, 2, 3, 5, 7, 8, 10, 0, 7, 0, 0, 0, 0, 0, 0, 0,
  0, 2, 4, 7, 9, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0,
  0, 2, 4, 6, 8, 10, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0,
  0, 1, 2, 3, 4, 5, 6, 7, 8, 8, 9, 10, 11, 0, 0, 0) // the notes, and how many there are
gmem1@global:i = ftgen(30, 0, 16, -2, 0)  // the memory: pitches, lengths, rests
gmem2@global:i = ftgen(31, 0, 16, -2, 0.5)
gmem3@global:i = ftgen(32, 0, 16, -2, 1)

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

// one note. p4 level, p5 number of the key, p6 place
instr 10
  ifr:i = cpsmidinn(p5)
  iin:i = i(ginst)
  if iin == 0 then                        // piano: a soft hammer on two sines and their harmonics
  env:a = expon:a(1, 1.2 + 200 / ifr * 2, 0.01)
  a1:a = poscil:a(env, ifr)
  a2:a = poscil:a(env * env * 0.5, ifr * 2.002)
  a3:a = poscil:a(env * env * env * 0.3, ifr * 3.006)
  a4:a = poscil:a(env * env * env * 0.15, ifr * 5.02)
  aout:a = (a1 + a2 + a3 + a4) * 0.6
  elseif iin == 1 then                    // flute
  env = linseg:a(0, 0.06, 1, p3 - 0.16, 0.8, 0.1, 0)
  vib:k = linseg:k(0, 0.3, 0, 0.4, 1, 1, 1)
  vib = poscil:k(vib * 0.006, 5)
  a1 = poscil:a(env, ifr * (1 + vib))
  a2 = poscil:a(env * 0.25, ifr * 2 * (1 + vib))
  noi:a = rand:a(env * 0.3, 2)
  abr:a = reson(noi, ifr * 2, 200, 1)
  aout = (a1 + a2 + abr * 0.4) * 0.55
  elseif iin == 2 then                    // pluck
  aout = pluck(0.8, ifr, ifr, 0, 1)
  else                                    // glass
  env = expon:a(1, 2.5, 0.005)
  a1 = poscil:a(env, ifr)
  a2 = poscil:a(env * env * 0.4, ifr * 2.76)
  a3 = poscil:a(env * env * env * 0.2, ifr * 5.4)
  aout = (a1 + a2 + a3) * 0.6
  endif
  end:a = linseg:a(1, p3 - 0.03, 1, 0.03, 0)
  aout = aout * end * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// the note of the scale with this number, in any octave
opcode Degree(kdeg:k):k
  num:k = table:k(gscale * 16 + 8, 20)
  kdg:k = kdeg + num * 20
  oct:k = int(kdg / num) - 20
  kin:k = kdg % num
  kst:k = table:k(gscale * 16 + kin, 20)
  note:k = oct * 12 + kst
  xout note
endop

// a phrase of 16 notes that can come back
opcode Memory(kpos:k, kfresh:k):(k,k,k)
  deg:k init 3
  if kfresh == 1 then  // invent a new note and write it down
  kd1:k = random:k(0, 1)
  kd2:k = random:k(0, 1)
  kd3:k = random:k(0, 1)
  kd4:k = random:k(0, 1)
  kd5:k = random:k(0, 1)
  stp:k = (kd1 < gleap ? 2 + int(kd2 * 4) : 1)
  dir:k = (kd3 < 0.5 + (grange * 0.45 - deg) / grange ? 1 : -1)
  deg = limit:k(deg + stp * dir, 0, grange)
  len:k = (kd4 > grhythm ? 0.5 : (kd2 < 0.4 ? 0.25 : (kd2 < 0.75 ? 1 : 1.5)))
  tablew int(deg), kpos, 30
  tablew len, kpos, 31
  tablew (kd5 > grest ? 1 : 0), kpos, 32
  endif
  kout:k = table:k(kpos, 30)
  kol:k = table:k(kpos, 31)
  kon:k = table:k(kpos, 32)
  xout kout, kol, kon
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

instr 1                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)      // two semitones up or down
  root:i = int(12 * (octcps(icps) - 8) + 60.5)
  pos:k init 0
  fresh:k init 1
  way:k init 0
  shift:k init 0
  phr:k init 0
  wait:k init 0
  wait = wait - ksmps / sr * gbpm / 60
  if wait <= 0 then
  krd:k = (way == 1 ? 7 - pos : pos)
  kd:k, len:k, kon:k Memory krd, fresh
  kdg:k = (way == 2 ? grange - kd : kd) + shift
  if pos == 7 then                        // the end of a phrase: go to the root or the fifth, and breathe
  kdg = (phr % 2 == 1 ? 0 : 4)
  len = 2
  kon = 1
  endif
  kn:k = Degree(int(kdg))
  kv:k = random:k(0.65, 1)
  if kon == 1 then
  event "i", 10, 0, len * 60 / gbpm * 1.6 + 0.15, amp * kv, root + kn, 0.42
  endif
  if pos % 4 == 0 && gbass > 0.02 then    // the second voice moves against the first
  kbd:k = (phr % 2 == 1 && pos == 4 ? 4 : (pos == 0 ? 0 : 3)) - 7
  kbn:k = Degree(kbd + shift)
  event "i", 10, 0, 180 / gbpm, amp * gbass * 0.8, root + kbn, 0.6
  kbn = Degree(kbd + shift + 4)
  event "i", 10, 30 / gbpm, 150 / gbpm, amp * gbass * 0.5, root + kbn, 0.7
  endif
  wait = wait + len
  pos = pos + 1
  if pos > 7 then                         // what comes next?
  pos = 0
  phr = phr + 1
  kr1:k = random:k(0, 1)
  kr2:k = random:k(0, 1)
  kr3:k = random:k(0, 1)
  fresh = (kr1 < gmemory ? 0 : 1)
  way = (gtrick == 3 ? (kr2 < 0.5 ? 0 : (kr2 < 0.75 ? 1 : 2)) : gtrick)
  way = (fresh == 1 ? 0 : way)
  shift = (fresh == 1 ? 0 : int(kr3 * 4) - 1) // higher or lower
  endif
  endif
endin

instr 90                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  bpm:k = Control("bpm", 3)
  gbpm = 40 + bpm * 160
  kscale:k = Control("scale", 4)
  gscale = int(kscale * 4 + 0.5)
  range:k = Control("range", 5)
  grange = 3 + range * 18
  leap:k = Control("leap", 6)
  gleap = leap
  rest:k = Control("rest", 7)
  grest = rest
  rhythm:k = Control("rhythm", 8)
  grhythm = rhythm
  memory:k = Control("memory", 9)
  gmemory = memory
  trick:k = Control("trick", 10)
  gtrick = int(trick * 3 + 0.5)
  bass:k = Control("bass", 11)
  gbass = bass
  inst:k = Control("inst", 12)
  ginst = int(inst * 3 + 0.5)
  cho:k = Control("cho", 13)
  gcho = cho
  del:k = Control("del", 14)
  gdel = del
  dtime:k = Control("dtime", 15)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 16)
  grev = rev
endin

instr 95                                  // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)                 // tanh keeps a full chord from clipping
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
