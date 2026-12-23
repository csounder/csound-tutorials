<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// whales-1-modern.csd: A long slide
// Step 1 of 4: Build a whale. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.618, "from"
chnset 21, "cc_from"
chnset 0.426, "to"
chnset 22, "cc_to"
chnset 0.62, "time"
chnset 23, "cc_time"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
from:i = chnget:i("from")
gfrom@global:k init 60 * 15^from
ito:i = chnget:i("to")
gkto@global:k init 60 * 15^ito
time:i = chnget:i("time")
gtime@global:k init 0.5 * 18^time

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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  len:i = i(gtime)
  kgl:k = transeg:k(i(gfrom), len * 0.35, 2, i(gfrom) + (i(gkto) - i(gfrom)) * 0.3, len * 0.65, -2, i(gkto))
  wob:k = jspline:k(0.03, 0.4, 3)
  env:a = linseg:a(0, len * 0.2, 1, len * 0.45, 0.8, len * 0.35, 0, 1, 0)
  aout:a = poscil:a(env, kgl * (1 + wob) * icps / 261.626)
  gaL = gaL + aout * amp
  gaR = gaR + aout * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  from:k = Control("from", 3)
  gfrom = 60 * 15^from
  kto:k = Control("to", 4)
  gkto = 60 * 15^kto
  time:k = Control("time", 5)
  gtime = 0.5 * 18^time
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
