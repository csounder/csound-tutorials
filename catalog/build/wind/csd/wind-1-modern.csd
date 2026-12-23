<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// wind-1-modern.csd: Air that moves
// Step 1 of 4: Build the wind. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "force"
chnset 21, "cc_force"
chnset 0.6, "gust"
chnset 22, "cc_gust"
chnset 0.436, "grate"
chnset 23, "cc_grate"
chnset 0.664, "att"
chnset 28, "cc_att"
chnset 0.735, "rel"
chnset 14, "cc_rel"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
force:i = chnget:i("force")
gforce@global:k init force
gust:i = chnget:i("gust")
ggust@global:k init gust
grate:i = chnget:i("grate")
ggrate@global:k init 0.05 * 40^grate
att:i = chnget:i("att")
gatt@global:k init 0.05 * 120^att
rel:i = chnget:i("rel")
grel@global:k init 0.1 * 80^rel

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

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  slow:k = jspline:k(1, ggrate * 0.5, ggrate * 1.5)
  fast:k = jspline:k(0.35, ggrate * 3, ggrate * 7)
  wind:k = limit:k(gforce * (1 + (slow + fast) * ggust), 0, 1.6) // how hard it blows now
  noi:a = pinker()
  noi = noi * 1.7
  body:a = butterbp(noi, 250 + 900 * wind, 300 + 500 * wind)
  aout:a = body * wind * 2.2
  env:a = linsegr:a(0, i(gatt), 1, 1, 1, i(grel), 0)
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  force:k = Control("force", 3)
  gforce = force
  gust:k = Control("gust", 4)
  ggust = gust
  grate:k = Control("grate", 5)
  ggrate = 0.05 * 40^grate
  att:k = Control("att", 10)
  gatt = 0.05 * 120^att
  rel:k = Control("rel", 11)
  grel = 0.1 * 80^rel
endin

instr 95                                                  // the output for all notes together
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
