<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// robots-2-modern.csd: It talks
// Step 2 of 3: Build a robot. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "act"
chnset 21, "cc_act"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.5, "gear"
chnset 23, "cc_gear"
chnset 0.465, "speed"
chnset 24, "cc_speed"
chnset 0.6, "stop"
chnset 25, "cc_stop"
chnset 0.7, "mood"
chnset 26, "cc_mood"
chnset 0.455, "chat"
chnset 27, "cc_chat"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 2 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
gear:i = chnget:i("gear")
ggear@global:k init gear
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 13.3333^speed
stop:i = chnget:i("stop")
gstop@global:k init stop
mood:i = chnget:i("mood")
gmood@global:k init -1 + mood * 2
chat:i = chnget:i("chat")
gchat@global:k init 1 + chat * 11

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

// one movement of a motor. p4 level, p5 size, p6 how far
instr 10
  kv:k = transeg:k(0, 0.08, -2, 1, p3 - 0.14, 0, 0.95 + p6 * 0.2, 0.06, 3, 0)
  kf:k = (140 + 430 * kv * p6) / p5^0.6
  a1:a = vco2(0.35, kf * 2, 2, 0.3)
  a2:a = vco2(0.3, kf * 7.13 * (1 + 0.01 * kv), 12)
  atk:a = mpulse(1, 1 / (kf * 0.5))
  agr:a = butterbp(atk * 8, 1900 / p5^0.3, 1500) // the teeth of the gears
  aout:a = (a1 * 0.5 + a2 * 0.6) * kv + agr * ggear * kv
  aout = butterhp(aout, 180)
  acl:a = linseg:a(0, p3 - 0.05, 0, 0.001, 1, 0.01, 0, 1, 0)
  am1:a = mode(acl, 340 / p5^0.5, 18)
  am2:a = mode(acl, 1270 / p5^0.5, 30)
  noi:a = rand:a(1, 2)
  aout = aout + (am1 * 0.02 + am2 * 0.02 + acl * noi * 0.4) * gstop * 1.6
  aout = aout * p4 * 0.8
  gaL = gaL + aout * 0.8
  gaR = gaR + aout
endin

// a robot talks. p4 level, p5 size, p6 mood
instr 11
  isl:i = random:i(-1, 1)
  iwh:i = random:i(0, 1)
  ifr:i = random:i(0.7, 1.5)
  ibs:i = (850 + p6 * 350) * ifr / p5^0.5
  ien:i = ibs * powoftwo(isl * 0.5 + p6 * 0.6)
  kf:k = expon:k(ibs, p3, ien)
  env:a = linseg:a(0, 0.008, 1, p3 - 0.02, 0.8, 0.012, 0)
  if iwh < 0.45 then                  // a whistle
  kvb:k = poscil:k(0.03, 18)
  aout:a = poscil:a(1, kf * (1 + kvb))
  elseif iwh < 0.75 then              // a warble
  kwb:k = lfo:k(0.35, 22, 2)
  aout = vco2(0.6, kf * (1 + kwb), 12)
  else                                // a grumble
  am:a = poscil:a(kf * 2, kf * 0.51)
  aout = poscil:a(0.8, kf * 0.5 + am)
  endif
  aout = aout * env * p4 * 0.6
  gaL = gaL + aout
  gaR = gaR + aout * 0.8
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  if i(gact) == 1 then
  num:i = int(i(gchat) + 0.5)
  ik:i = 0
  iwn:i = 0
  while ik < num do
  iln:i = random:i(0.05, 0.22)
  iln = iln / i(gspeed)
  event_i "i", 11, iwn, iln, amp, i(gsize), i(gmood)
  igp:i = random:i(0.005, 0.07)
  iwn = iwn + iln + igp
  ik = ik + 1
  od
  else
  event_i "i", 10, 0, 0.5 / i(gspeed), amp, i(gsize), (icps / 261.626)^0.6
  event_i "i", 10, 0.62 / i(gspeed), 0.28 / i(gspeed), amp * 0.8, i(gsize), 0.7 * (icps / 261.626)^0.6
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 2 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  gear:k = Control("gear", 5)
  ggear = gear
  speed:k = Control("speed", 6)
  gspeed = 0.3 * 13.3333^speed
  stop:k = Control("stop", 7)
  gstop = stop
  mood:k = Control("mood", 8)
  gmood = -1 + mood * 2
  chat:k = Control("chat", 9)
  gchat = 1 + chat * 11
endin

instr 95                              // the output for all notes together
  outs tanh(gaL * gvolume * gvolume * 2), tanh(gaR * gvolume * gvolume * 2) // tanh keeps a full chord from clipping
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
