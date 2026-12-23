<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// generative-3-modern.csd: Seasons
// Step 3 of 3: Build generative music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "loops"
chnset 21, "cc_loops"
chnset 0.559, "slow"
chnset 22, "cc_slow"
chnset 0.75, "chance"
chnset 23, "cc_chance"
chnset 0, "mode"
chnset 24, "cc_mode"
chnset 0.4, "drift"
chnset 25, "cc_drift"
chnset 0.7, "soft"
chnset 26, "cc_soft"
chnset 0.3, "bright"
chnset 27, "cc_bright"
chnset 0.4, "pad"
chnset 28, "cc_pad"
chnset 0.3, "cho"
chnset 14, "cc_cho"
chnset 0.4, "del"
chnset 15, "cc_del"
chnset 0.724, "dtime"
chnset 16, "cc_dtime"
chnset 0.6, "rev"
chnset 17, "cc_rev"
chnset 1, "learn"          // 1 = not learning

gaL@global:a init 0        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
loops:i = chnget:i("loops")
gloops@global:k init 1 + loops * 6
slow:i = chnget:i("slow")
gslow@global:k init 0.3 * 20^slow
chance:i = chnget:i("chance")
gchance@global:k init chance
imode:i = chnget:i("mode")
gmode@global:k init int(imode * 3 + 0.5)
drift:i = chnget:i("drift")
gdrift@global:k init drift
soft:i = chnget:i("soft")
gsoft@global:k init soft
bright:i = chnget:i("bright")
gbright@global:k init bright
pad:i = chnget:i("pad")
gpad@global:k init pad
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

// the function tables
// loop lengths in seconds: they have no common measure. then four sets of notes
gloop@global:i = ftgen(20, 0, 8, -2, 4.7, 5.9, 7.3, 8.9, 10.7, 13.1, 16.3, 20.1)
gnote@global:i = ftgen(21, 0, 32, -2,
  12, 7, 16, 19, 4, 24, 14, 26, 12, 7, 18, 19, 11, 23, 4, 26,
  12, 7, 15, 19, 3, 21, 14, 26, 12, 7, 19, 24, 0, 31, 7, 36)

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

// one note of the garden. p4 level, p5 key, p6 place
instr 10
  ifr:i = cpsmidinn(p5)
  att:i = 0.005 + i(gsoft)^2 * 1.2
  env:a = linseg:a(0, att, 1, p3 * 0.3, 0.5, p3 * 0.7 - att, 0)
  amd:a = poscil:a(ifr * 2 * (0.1 + gbright * 2.2) * env, ifr * 2)
  a1:a = poscil:a(env, ifr + amd)
  a2:a = poscil:a(env * 0.5, ifr * 1.003)
  aout:a = (a1 + a2) * 0.5 * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// one loop, which starts the next one
opcode Loop(iroot:i, ilev:i, inum:i):void
  per:i = table:i(inum, 20)
  tick:k = metro(1 / (per * gslow), frac(inum * 0.382))
  kon:k = limit:k(gloops - inum, 0, 1)
  dice:k = random:k(0, 1)
  first:k init 1
  if tick == 1 && kon > 0.5 && (dice < gchance || first == 1) then
  first = 0
  kn:k = table:k(gmode * 8 + inum, 21)
  krd:k = random:k(0, 1)
  add:k = (krd < gdrift * 0.25 ? 12 : (krd > 1 - gdrift * 0.2 ? -12 : 0))
  kv:k = random:k(0.5, 1)
  event "i", 10, 0, 3 + per * 0.5, ilev * kv * kon, iroot + kn + add, frac(inum * 0.382 + 0.3)
  endif
  if inum < 6 then
  Loop(iroot, ilev, inum + 1)
  endif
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
  amp:i = ampmidi(0.4)
  bend:k = pchbend:k()     // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  root:i = int(12 * (octcps(icps) - 8) + 60.5)
  Loop(root, amp, 0)
  env:k = linsegr:k(0, 4, 1, 1, 1, 4, 0)
  ks1:k = jspline:k(1, 0.05, 0.15)
  ks2:k = jspline:k(1, 0.05, 0.15)
  ap1:a = vco2(0.25, cpsmidinn(root - 12) * 1.002)
  ap2:a = vco2(0.25, cpsmidinn(root - 5) * 0.998)
  noi:a = pinker()
  apL:a = butterlp(ap1 + ap2 + noi * 0.3, 260 + 160 * ks1 + gbright * 500)
  apR:a = butterlp(ap1 + ap2 + noi * 0.3, 260 + 160 * ks2 + gbright * 500)
  gaL = gaL + apL * gpad * env * amp * (0.8 + 0.3 * ks1)
  gaR = gaR + apR * gpad * env * amp * (0.8 + 0.3 * ks2)
endin

instr 90                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  loops:k = Control("loops", 3)
  gloops = 1 + loops * 6
  slow:k = Control("slow", 4)
  gslow = 0.3 * 20^slow
  chance:k = Control("chance", 5)
  gchance = chance
  kmode:k = Control("mode", 6)
  gmode = int(kmode * 3 + 0.5)
  drift:k = Control("drift", 7)
  gdrift = drift
  soft:k = Control("soft", 8)
  gsoft = soft
  bright:k = Control("bright", 9)
  gbright = bright
  pad:k = Control("pad", 10)
  gpad = pad
  cho:k = Control("cho", 11)
  gcho = cho
  del:k = Control("del", 12)
  gdel = del
  dtime:k = Control("dtime", 13)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 14)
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
