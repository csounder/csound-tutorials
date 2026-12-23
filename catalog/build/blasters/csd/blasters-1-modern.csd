<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// blasters-1-modern.csd: A wire on a tower
// Step 1 of 3: Build lasers, laser cannons and light sabers. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.667, "act"
chnset 21, "cc_act"
chnset 0.398, "size"
chnset 22, "cc_size"
chnset 0.5, "zap"
chnset 23, "cc_zap"
chnset 0.507, "time"
chnset 24, "cc_time"
chnset 1, "learn"                         // 1 = not learning

gaL@global:a init 0                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
act:i = chnget:i("act")
gact@global:k init int(act * 3 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 10^size
zap:i = chnget:i("zap")
gzap@global:k init 1 + zap * 6
time:i = chnget:i("time")
gtime@global:k init 0.05 * 30^time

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

// a laser. p4 level, p5 size, p6 place, p7 pitch
instr 10
  iln:i = p3 - 0.25
  kx:k = linseg:k(0, iln, 1, 1, 1)
  itp:i = 5200 * p7 / p5^0.5
  kf:k = itp * powoftwo(-gzap * kx^0.45)  // high tones run faster along a wire, so they arrive first
  kf = limit:k(kf, 25, 15000)
  a1:a = poscil:a(1, kf)
  a2:a = vco2(0.35, kf * 1.5)
  a3:a = poscil:a(0.4, kf * 0.5)
  aen:a = expon:a(1, iln, 0.01)
  acl:a = linseg:a(0, 0.0004, 1, 0.003, 0, 1, 0)
  noi:a = rand:a(1, 2)
  ast:a = linseg:a(0, 0.001, 0.4, 0.02, 0, 1, 0)
  abd:a = expon:a(1, iln * 1.4, 0.001)
  kbf:k = expon:k(180 / p5, iln, 38 / p5)
  asb:a = poscil:a(abd, kbf)
  ans:a = butterlp(noi * abd, 2600 / p5)
  ihv:i = (p5 > 1.6 ? 1 : (p5 - 0.4) * 0.5)
  aout:a = tanh(((a1 + a2 + a3) * aen * 0.6 + ast * noi + (asb * 1.3 + ans * 0.9) * ihv) * 1.7)
  aeo:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  aout = aout * aeo * p4 * 0.8
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)      // two semitones up or down
  event_i "i", 10, 0, i(gtime) * i(gsize)^0.6 * (i(gact) == 1 ? 2.2 : 1) + 0.25, amp, i(gsize) * (i(gact) == 1 ? 2.6 : 1), 0.5, icps / 261.626
endin

instr 90                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  act:k = Control("act", 3)
  gact = int(act * 3 + 0.5)
  size:k = Control("size", 4)
  gsize = 0.4 * 10^size
  zap:k = Control("zap", 5)
  gzap = 1 + zap * 6
  time:k = Control("time", 6)
  gtime = 0.05 * 30^time
endin

instr 95                                  // the output for all notes together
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
