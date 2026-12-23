<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// sampler-6-modern.csd: An old machine, and space
// Step 6 of 6: Build a sampler. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "smp"
chnset 21, "cc_smp"
chnset 0, "start"
chnset 22, "cc_start"
chnset 0, "rev"
chnset 23, "cc_rev"
chnset 1, "loop"
chnset 24, "cc_loop"
chnset 0.078, "lstart"
chnset 25, "cc_lstart"
chnset 0.588, "llen"
chnset 26, "cc_llen"
chnset 0.6, "xfade"
chnset 27, "cc_xfade"
chnset 0.25, "str"
chnset 28, "cc_str"
chnset 0, "time"
chnset 15, "cc_time"
chnset 0.091, "att"
chnset 16, "cc_att"
chnset 0.616, "rel"
chnset 17, "cc_rel"
chnset 0.943, "cut"
chnset 18, "cc_cut"
chnset 0.5, "touch"
chnset 19, "cc_touch"
chnset 0.714, "bits"
chnset 70, "cc_bits"
chnset 0.875, "rate"
chnset 71, "cc_rate"
chnset 0.3, "cho"
chnset 72, "cc_cho"
chnset 0.15, "del"
chnset 73, "cc_del"
chnset 0.368, "dtime"
chnset 74, "cc_dtime"
chnset 0.25, "room"
chnset 75, "cc_room"
chnset 1, "learn"                                // 1 = not learning

gaL@global:a init 0                              // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                             // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                     // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
smp:i = chnget:i("smp")
gsmp@global:k init int(smp * 3 + 0.5)
istart:i = chnget:i("start")
gstart@global:k init istart * 0.9
rev:i = chnget:i("rev")
grev@global:k init int(rev * 1 + 0.5)
loop:i = chnget:i("loop")
gloop@global:k init int(loop * 1 + 0.5)
lstart:i = chnget:i("lstart")
glstart@global:k init lstart * 0.9
llen:i = chnget:i("llen")
gllen@global:k init 0.01 * 100^llen
xfade:i = chnget:i("xfade")
gxfade@global:k init xfade * 0.5
istr:i = chnget:i("str")
gstr@global:k init istr * 2
time:i = chnget:i("time")
gtime@global:k init int(time * 1 + 0.5)
att:i = chnget:i("att")
gatt@global:k init 0.001 * 2000^att
rel:i = chnget:i("rel")
grel@global:k init 0.01 * 400^rel
cut:i = chnget:i("cut")
gcut@global:k init 100 * 160^cut
touch:i = chnget:i("touch")
gtouch@global:k init touch
bits:i = chnget:i("bits")
gbits@global:k init 2 + bits * 14
rate:i = chnget:i("rate")
grate@global:k init 2000 * 22.05^rate
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
room:i = chnget:i("room")
groom@global:k init room

// the function tables
gsam@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)   // the numbers of the samples
gmar@global:i = ftgen(2, 0, 0, 1, "marimba.aif", 0, 0, 0)
gbas@global:i = ftgen(3, 0, 0, 1, "pluckbas.aif", 0, 0, 0)
gflu@global:i = ftgen(4, 0, 0, 1, "stoneflute.aif", 0, 0, 0)
gsan@global:i = ftgen(5, 0, 0, 1, "santur1.aiff", 0, 0, 0)
gbase@global:i = ftgen(6, 0, 4, -2, 264, 65, 455, 221.6) // the pitch of each sample, in HZ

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

// reads a sample once, from any place, in both directions
opcode Play(kratio:k, ifn:i, istart:i):a
  len:i = ftlen(ifn)
  dir:i = 1 - 2 * i(grev)
  iphs:i = (dir > 0 ? istart : 1 - istart)
  aphs:a = phasor:a(kratio * dir * ftsr(ifn) / len, iphs)
  kt:k = line:k(0, 1, 1)
  left:k = (kt * kratio * ftsr(ifn) / len < 1 - istart ? 1 : 0) // stop at the end
  left = port(left, 0.004, 1)
  aout:a = table3:a(aphs * len, ifn)
  aout = aout * left
  xout aout
endop

// a loop with two readers: while one jumps, the other one sounds
opcode Loop(kratio:k, ifn:i, istart:i):a
  ilen:i = ftlen(ifn) / ftsr(ifn)  // length in seconds
  klen:k = limit:k(gllen, 0.005, ilen * 0.95)
  lst:k = limit:k(glstart * ilen, 0, ilen - klen - 0.001)
  itrav:i = i(lst) - istart * ilen
  itrav = (itrav < 0.001 ? 0.001 : itrav)
  atrav:a = linseg:a(0, itrav * 1000, 1000 * itrav, 1, 1000 * itrav)
  aplay:a = phasor:a(0)
  apos:a init 0
  kpos:k init 0
  kpos = kpos + kratio * ksmps / sr
  kon:k = (kpos >= itrav ? 1 : 0)
  kon = port(kon, 0.01)
  pre:a = interp(kpos)
  as1:a = table3:a(limit(pre + istart * ilen, 0, ilen) * ftsr(ifn), ifn)
  aph:a = phasor:a(kratio / klen)
  ph2:a = frac(aph + 0.5)
  aw1:a = limit((1 - abs(aph * 2 - 1)) / (gxfade + 0.01), 0, 1)
  aw2:a = limit((1 - abs(ph2 * 2 - 1)) / (gxfade + 0.01), 0, 1) * gxfade * 2
  al1:a = table3:a((lst + aph * klen) * ftsr(ifn), ifn)
  al2:a = table3:a((lst + ph2 * klen) * ftsr(ifn), ifn)
  loop:a = al1 * aw1 + al2 * aw2
  aout:a = as1 * (1 - kon) + loop * kon
  xout aout
endop

// fewer bits and fewer samples
opcode Crush(ain:a):a
  step:k = 2^(1 - gbits)
  bit:a = floor(ain / step + 0.5) * step
  trig:a = mpulse(1, 1 / grate)
  aout:a = samphold:a(bit, trig)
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

instr 1                                          // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                           // from -1 to 1
  kcps:k = icps * semitone(bend * 2)             // two semitones up or down
  ism:i = i(gsmp)
  ifn:i = table:i(ism, 1)
  base:i = table:i(ism, 6)
  if i(gtime) == 1 then
  len:i = ftlen(ifn) / ftsr(ifn)
  walk:a = phasor:a(gstr / len, i(gstart))
  sig:a = mincer:a(walk * len, 1, kcps / base, ifn, 1, 2048, 8)
  elseif i(gloop) == 1 then
  sig = Loop(kcps / base, ifn, i(gstart))
  else
  sig = Play(kcps / base, ifn, i(gstart))
  endif
  vel:i = amp / 0.5
  kcf:k = gcut * (1 - gtouch * (1 - vel) * 0.9)  // a soft touch is darker
  sig = butterlp(sig, kcf)
  env:k = madsr:k(i(gatt), 0.1, 1, i(grel))
  gaL = gaL + sig * env * amp
  gaR = gaR + sig * env * amp
endin

instr 90                                         // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  smp:k = Control("smp", 3)
  gsmp = int(smp * 3 + 0.5)
  kstart:k = Control("start", 4)
  gstart = kstart * 0.9
  rev:k = Control("rev", 5)
  grev = int(rev * 1 + 0.5)
  loop:k = Control("loop", 6)
  gloop = int(loop * 1 + 0.5)
  lstart:k = Control("lstart", 7)
  glstart = lstart * 0.9
  llen:k = Control("llen", 8)
  gllen = 0.01 * 100^llen
  xfade:k = Control("xfade", 9)
  gxfade = xfade * 0.5
  kstr:k = Control("str", 10)
  gstr = kstr * 2
  time:k = Control("time", 12)
  gtime = int(time * 1 + 0.5)
  att:k = Control("att", 13)
  gatt = 0.001 * 2000^att
  rel:k = Control("rel", 14)
  grel = 0.01 * 400^rel
  cut:k = Control("cut", 15)
  gcut = 100 * 160^cut
  touch:k = Control("touch", 16)
  gtouch = touch
  bits:k = Control("bits", 17)
  gbits = 2 + bits * 14
  rate:k = Control("rate", 18)
  grate = 2000 * 22.05^rate
  cho:k = Control("cho", 19)
  gcho = cho
  del:k = Control("del", 20)
  gdel = del
  dtime:k = Control("dtime", 21)
  gdtime = 30 + dtime * 870
  room:k = Control("room", 22)
  groom = room
endin

instr 95                                         // the output for all notes together
  aL:a = Crush(gaL * gvolume * gvolume * 2)
  aR:a = Crush(gaR * gvolume * gvolume * 2)
  aL, aR Space aL, aR, gcho, gdel, gdtime, groom
  outs tanh(aL), tanh(aR)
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
