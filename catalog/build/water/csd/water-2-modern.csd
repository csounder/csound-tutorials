<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// water-2-modern.csd: A brook
// Step 2 of 4: Build a brook and the rain. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.731, "flow"
chnset 22, "cc_flow"
chnset 0.259, "size"
chnset 23, "cc_size"
chnset 0.4, "rise"
chnset 24, "cc_rise"
chnset 0.259, "ring"
chnset 25, "cc_ring"
chnset 0.5, "drift"
chnset 27, "cc_drift"
chnset 0.54, "rel"
chnset 28, "cc_rel"
chnset 1, "learn"                         // 1 = not learning

gaL@global:a init 0                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
flow:i = chnget:i("flow")
gflow@global:k init 0.5 * 400^flow
size:i = chnget:i("size")
gsize@global:k init 0.3 + size * 2.7
rise:i = chnget:i("rise")
grise@global:k init rise
ring:i = chnget:i("ring")
gring@global:k init 0.3 + ring * 2.7
drift:i = chnget:i("drift")
gdrift@global:k init drift
rel:i = chnget:i("rel")
grel@global:k init 0.05 * 100^rel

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

// many bubbles at random times
opcode Bubbles(krate:k, klev:k, ksize:k, kspread:k):void
  wait:k init 0
  wait = wait - ksmps / sr
  if wait <= 0 then
  ku:k = random:k(0.0001, 1)
  wait = -log(ku) / krate  // the pauses of anything that happens by chance
  ks:k = random:k(-1, 1)
  ksz:k = ksize * powoftwo(ks * kspread)
  kv:k = random:k(0.2, 1)
  kpan:k = random:k(0.05, 0.95)
  event "i", 10, 0, 0.05 * ksz * gring, klev * kv * kv * sqrt(ksz), 1300 / ksz, kpan, grise
  endif
endop

instr 1                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)      // two semitones up or down
  flow:k = jspline:k(gdrift * 0.7, 0.2, 0.9)
  env:k = madsr:k(0.3, 0.1, 1, i(grel))
  Bubbles(gflow * (1 + flow) + 0.1, amp * 0.4 * env, gsize * 261.626 / kcps, 1.1)
endin

instr 90                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  flow:k = Control("flow", 4)
  gflow = 0.5 * 400^flow
  size:k = Control("size", 5)
  gsize = 0.3 + size * 2.7
  rise:k = Control("rise", 6)
  grise = rise
  ring:k = Control("ring", 7)
  gring = 0.3 + ring * 2.7
  drift:k = Control("drift", 9)
  gdrift = drift
  rel:k = Control("rel", 10)
  grel = 0.05 * 100^rel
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
