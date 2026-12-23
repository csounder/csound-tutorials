<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// robots-1-modern.csd: Motors
// Step 1 of 3: Build a robot. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.465, "size"
chnset 22, "cc_size"
chnset 0.5, "gear"
chnset 23, "cc_gear"
chnset 0.465, "speed"
chnset 24, "cc_speed"
chnset 0.6, "stop"
chnset 25, "cc_stop"
chnset 1, "learn"                                 // 1 = not learning

gaL@global:a init 0                               // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                              // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                      // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.3 * 13.3333^size
gear:i = chnget:i("gear")
ggear@global:k init gear
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 13.3333^speed
stop:i = chnget:i("stop")
gstop@global:k init stop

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
  agr:a = butterbp(atk * 8, 1900 / p5^0.3, 1500)  // the teeth of the gears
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

instr 1                                           // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                            // from -1 to 1
  kcps:k = icps * semitone(bend * 2)              // two semitones up or down
  event_i "i", 10, 0, 0.5 / i(gspeed), amp, i(gsize), (icps / 261.626)^0.6
  event_i "i", 10, 0.62 / i(gspeed), 0.28 / i(gspeed), amp * 0.8, i(gsize), 0.7 * (icps / 261.626)^0.6
endin

instr 90                                          // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 4)
  gsize = 0.3 * 13.3333^size
  gear:k = Control("gear", 5)
  ggear = gear
  speed:k = Control("speed", 6)
  gspeed = 0.3 * 13.3333^speed
  stop:k = Control("stop", 7)
  gstop = stop
endin

instr 95                                          // the output for all notes together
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
