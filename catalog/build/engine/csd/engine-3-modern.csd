<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// engine-3-modern.csd: It drives past
// Step 3 of 3: Build an engine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "kind"
chnset 21, "cc_kind"
chnset 0.25, "gas"
chnset 22, "cc_gas"
chnset 0.5, "load"
chnset 23, "cc_load"
chnset 0.4, "idle"
chnset 24, "cc_idle"
chnset 0.286, "pipe"
chnset 25, "cc_pipe"
chnset 0.5, "muff"
chnset 26, "cc_muff"
chnset 0.3, "intake"
chnset 27, "cc_intake"
chnset 0, "pass"
chnset 28, "cc_pass"
chnset 0.579, "time"
chnset 14, "cc_time"
chnset 0.304, "fast"
chnset 15, "cc_fast"
chnset 1, "learn"                    // 1 = not learning

gaL@global:a init 0                  // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                 // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                         // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
gas:i = chnget:i("gas")
ggas@global:k init gas
load:i = chnget:i("load")
gload@global:k init load
idle:i = chnget:i("idle")
gidle@global:k init idle
pipe:i = chnget:i("pipe")
gpipe@global:k init 0.4 + pipe * 2.1
muff:i = chnget:i("muff")
gmuff@global:k init muff
intake:i = chnget:i("intake")
gintake@global:k init intake
pass:i = chnget:i("pass")
gpass@global:k init int(pass * 1 + 0.5)
time:i = chnget:i("time")
gtime@global:k init 1.5 * 8^time
fast:i = chnget:i("fast")
gfast@global:k init 2 + fast * 23

// the function tables
// cylinders, idle turns per minute, highest turns, length of the pipe in meters
geng@global:i = ftgen(20, 0, 32, -2, 2, 950, 9000, 0.9, 4, 850, 6500, 1.7, 8, 650, 6200, 2.4, 6, 480, 2600, 3.6, 1, 1500, 11000, 0.45)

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

// something passes by. the phase goes from 0 to 1, and at .5 it is in front of you
opcode Pass(ain:a, kph:k, kfast:k):(a,a)
  kx:k = (kph * 2 - 1) * kfast
  dis:k = sqrt(kx * kx + 1)
  del:a = interp(dis * 18 + 1)
  aout:a = vdelay3(ain, del, 900)  // the way of the sound gets shorter, then longer
  aout = butterlp(aout, 16000 / (1 + dis * 0.35))
  kpan:k = 0.5 + 0.5 * kx / dis
  aoL:a = aout * sqrt(1 - kpan) / (0.5 + dis * 0.5)
  aoR:a = aout * sqrt(kpan) / (0.5 + dis * 0.5)
  xout aoL, aoR
endop

instr 1                              // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()               // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  cyl:k = table:k(gkind * 4, 20)
  low:k = table:k(gkind * 4 + 1, 20)
  high:k = table:k(gkind * 4 + 2, 20)
  gas:k = portk(ggas, 0.25)          // it has a flywheel
  kun:k = jspline:k(gidle * 0.035 * (1.2 - gas), 2, 9)
  rpm:k = low * ((high / low)^gas) * (1 + kun) * kcps / 261.626
  fir:k = rpm / 120 * cyl            // each cylinder fires in every second turn
  kph:k = phasor:k(rpm / 120)
  kcy:k = int(kph * cyl)
  old:k init -1
  kv:k init 1
  if kcy != old then
  kv = random:k(1 - gidle * 0.4, 1)  // every cylinder has its own mood
  old = kcy
  endif
  pls:a = mpulse(kv, 1 / fir)
  aenv:a = follow2(pls, 0.0003, 0.004 + 0.006 * (1 - gas))
  noi:a = rand:a(1, 2)
  src:a = aenv * (1 + noi * (0.3 + gload * 0.7)) * (0.6 + gas * 0.5 + gload * 0.5)
  len:k = table:k(gkind * 4 + 3, 20)
  kdl:k = len * gpipe / 340          // the way through the pipe
  afb:a init 0
  buf:a delayr 0.06
  atp:a = deltap3(limit(kdl, 0.001, 0.05))
  abk:a = butterlp(atp, 2500 * (1 - gmuff * 0.75))
  delayw src - abk * 0.72            // the open end sends it back upside down
  exh:a = butterlp(atp, 4200 * (1 - gmuff * 0.8))
  exh = dcblock2(exh)
  exh = tanh(exh * (1.5 + gload * 4) * 2) * 0.55
  kfan:k = rpm / 60 * 7
  afan:a = reson(noi, kfan * 3, 400, 2)
  box:a = butterbp(exh, 95, 60)      // the body of the car
  hiss:a = butterbp(noi, 1500 + 2500 * gas, 2000)
  aout:a = exh + box * 0.9 + (afan * 0.05 + hiss * 0.07 * gas) * gintake
  kenv:k = madsr:k(0.05, 0.1, 1, 0.3)
  kph = linseg:k(0, i(gtime), 1, 1, 1)
  aL:a, aR:a Pass aout, kph, gfast
  aL = aL * gpass + aout * 0.7 * (1 - gpass)
  aR = aR * gpass + aout * 0.7 * (1 - gpass)
  gaL = gaL + aL * kenv * 1.3 * amp
  gaR = gaR + aR * kenv * 1.3 * amp
endin

instr 90                             // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  gas:k = Control("gas", 4)
  ggas = gas
  load:k = Control("load", 5)
  gload = load
  idle:k = Control("idle", 6)
  gidle = idle
  pipe:k = Control("pipe", 7)
  gpipe = 0.4 + pipe * 2.1
  muff:k = Control("muff", 8)
  gmuff = muff
  intake:k = Control("intake", 9)
  gintake = intake
  pass:k = Control("pass", 10)
  gpass = int(pass * 1 + 0.5)
  time:k = Control("time", 11)
  gtime = 1.5 * 8^time
  fast:k = Control("fast", 12)
  gfast = 2 + fast * 23
endin

instr 95                             // the output for all notes together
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
