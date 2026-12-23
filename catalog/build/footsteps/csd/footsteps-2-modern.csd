<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// footsteps-2-modern.csd: Gravel, snow, leaves and mud
// Step 2 of 3: Build footsteps. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "floor"
chnset 21, "cc_floor"
chnset 0.6, "shoe"
chnset 22, "cc_shoe"
chnset 0.5, "weight"
chnset 23, "cc_weight"
chnset 0.597, "toe"
chnset 24, "cc_toe"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ifloor:i = chnget:i("floor")
gfloor@global:k init int(ifloor * 5 + 0.5)
shoe:i = chnget:i("shoe")
gshoe@global:k init shoe
weight:i = chnget:i("weight")
gweight@global:k init weight
toe:i = chnget:i("toe")
gtoe@global:k init 30 * 11.6667^toe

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

// heel or toe. p4 level, p5 1 = heel, 0 = toe, p6 place
instr 10
  ifl:i = i(gfloor)
  hard:i = i(gshoe)
  clk:a = linseg:a(0, 0.0004 + 0.004 * (1 - hard), 1, 0.0006 + 0.006 * (1 - hard), 0, 1, 0)
  noi:a = rand:a(1, 2)
  thud:a = expon:a(1, 0.09, 0.001)
  body:a = poscil:a(thud, (p5 == 1 ? 75 : 105) * (1.3 - 0.5 * i(gweight)))
  if ifl == 0 then                    // wood: a box that answers
  a1:a = mode(clk, 180, 14)
  a2:a = mode(clk, 415, 18)
  a3:a = mode(clk, 1120, 16)
  surf:a = (a1 * 0.0035 + a2 * 0.005 + a3 * 0.004) * (0.6 + hard) + clk * noi * 0.4 * hard
  elseif ifl == 1 then                // stone: only the shoe
  a2 = mode(clk, 1450, 12)
  surf = clk * noi * 1.2 * hard + a2 * 0.006 * hard
  else                                // loose ground: many small grains that collide
  dens:i = (ifl == 2 ? 900 : (ifl == 3 ? 2500 : (ifl == 4 ? 420 : 160)))
  frq:i = (ifl == 2 ? 2600 : (ifl == 3 ? 1900 : (ifl == 4 ? 4200 : 480)))
  wid:i = (ifl == 2 ? 1800 : (ifl == 3 ? 1500 : (ifl == 4 ? 3500 : 260)))
  press:k = linseg:k(0, p3 * 0.18, 1, p3 * 0.25, 0.5, p3 * 0.57, 0) // the foot presses them together
  grn:a = dust2:a(press, dens * press + 1)
  flt:a = butterbp(grn, frq, wid)
  flt = flt * (ifl == 3 ? 2 : (ifl == 5 ? 7 : 3))
  if ifl == 3 then                    // snow creaks
  creak:a = mpulse(press, 1 / (90 + 120 * press))
  creak = butterbp(creak, 1300, 500)
  flt = flt + creak * 3
  endif
  surf = flt
  endif
  aout:a = (body * (0.25 + i(gweight) * 0.6) * (ifl > 1 ? 0.5 : 1) + surf) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  dur:i = (i(gfloor) > 1 ? 0.28 : 0.2)
  ipan:i = random:i(0.42, 0.58)
  event_i "i", 10, 0, dur, amp, 1, ipan
  event_i "i", 10, i(gtoe) / 1000, dur * 0.8, amp * 0.5, 0, ipan
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kfloor:k = Control("floor", 3)
  gfloor = int(kfloor * 5 + 0.5)
  shoe:k = Control("shoe", 4)
  gshoe = shoe
  weight:k = Control("weight", 5)
  gweight = weight
  toe:k = Control("toe", 6)
  gtoe = 30 * 11.6667^toe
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
