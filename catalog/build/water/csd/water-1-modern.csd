<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// water-1-modern.csd: One drop
// Step 1 of 4: Build a brook and the rain. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.259, "size"
chnset 23, "cc_size"
chnset 0.4, "rise"
chnset 24, "cc_rise"
chnset 0.259, "ring"
chnset 25, "cc_ring"
chnset 1, "learn"                         // 1 = not learning

gaL@global:a init 0                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.3 + size * 2.7
rise:i = chnget:i("rise")
grise@global:k init rise
ring:i = chnget:i("ring")
gring@global:k init 0.3 + ring * 2.7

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

// one bubble. p4 level, p5 frequency, p6 place, p7 rise
instr 10
  env:a = expon:a(1, p3, 0.001)
  kf:k = linseg:k(p5, p3, p5 * (1 + p7))  // it comes closer to the surface, and the pitch rises
  att:a = linseg:a(0, 0.0015, 1, 1, 1)
  aout:a = poscil:a(env * att * p4, kf)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)      // two semitones up or down
  isz:i = i(gsize) * 261.626 / icps
  event_i "i", 10, 0, 0.06 * isz * i(gring), amp, 1100 / isz, 0.5, i(grise)
endin

instr 90                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 5)
  gsize = 0.3 + size * 2.7
  rise:k = Control("rise", 6)
  grise = rise
  ring:k = Control("ring", 7)
  gring = 0.3 + ring * 2.7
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
