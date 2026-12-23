<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// granular-2-modern.csd: Size and shape
// Step 2 of 5: Build a granular synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.661, "dens"
chnset 24, "cc_dens"
chnset 0.66, "gsize"
chnset 25, "cc_gsize"
chnset 0, "shape"
chnset 26, "cc_shape"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
dens:i = chnget:i("dens")
gdens@global:k init 2 * 60^dens
gsize:i = chnget:i("gsize")
ggsize@global:k init 5 * 80^gsize
shape:i = chnget:i("shape")
gshape@global:k init int(shape * 3 + 0.5)

// the function tables
gsam@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)            // the numbers of the samples
gsan@global:i = ftgen(2, 0, 0, 1, "santur1.aiff", 0, 0, 0)
gspe@global:i = ftgen(3, 0, 0, 1, "speech1.aiff", 0, 0, 0)
gper@global:i = ftgen(4, 0, 0, 1, "perotin.aif", 0, 0, 0)
gflu@global:i = ftgen(5, 0, 0, 1, "stoneflute.aif", 0, 0, 0)
gwin@global:i = ftgen(6, 0, 4, -2, 7, 8, 9, 10)           // the numbers of the shapes
gbell@global:i = ftgen(7, 0, 1024, 20, 6, 1)              // bell
gsoft@global:i = ftgen(8, 0, 1024, 20, 2, 1)              // soft
gfall@global:i = ftgen(9, 0, 1024, 7, 0, 20, 1, 1004, 0)  // falling
grise@global:i = ftgen(10, 0, 1024, 7, 0, 1004, 1, 20, 0) // rising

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

// one grain is one very short note
instr 10
  ifn:i = p4
  pos:i = p5
  rat:i = p6
  ipan:i = p7
  iwin:i = p8
  len:i = ftlen(ifn)
  awin:a = poscil:a(p9, 1 / p3, iwin)                     // the shape of the grain
  read:a = line:a(pos * ftsr(ifn), 1, (pos + rat) * ftsr(ifn))
  agr:a = table3:a(read, ifn, 0, 0, 1)
  gaL = gaL + agr * awin * sqrt(1 - ipan)
  gaR = gaR + agr * awin * sqrt(ipan)
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  rat:k = kcps / 261.6
  tick:k = metro(gdens)
  win:k = table:k(gshape, 6)
  env:k = madsr:k(0.05, 0.1, 1, 0.3)
  schedkwhen tick, 0, 0, 10, 0, ggsize / 1000, 2, 0.5, rat, 0.5, win, env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  dens:k = Control("dens", 6)
  gdens = 2 * 60^dens
  gsize:k = Control("gsize", 7)
  ggsize = 5 * 80^gsize
  shape:k = Control("shape", 8)
  gshape = int(shape * 3 + 0.5)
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
