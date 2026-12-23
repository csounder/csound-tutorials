<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// woodshop-1-modern.csd: The axe
// Step 1 of 3: Build an axe, a saw and a drill. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "mat"
chnset 22, "cc_mat"
chnset 0.455, "size"
chnset 23, "cc_size"
chnset 0.6, "force"
chnset 24, "cc_force"
chnset 0.5, "chips"
chnset 26, "cc_chips"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
mat:i = chnget:i("mat")
gmat@global:k init int(mat * 1 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.4 * 7.5^size
force:i = chnget:i("force")
gforce@global:k init force
chips:i = chnget:i("chips")
gchips@global:k init chips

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

// the axe. p4 level, p5 size, p6 place
instr 10
  acl:a = linseg:a(0, 0.0004, 1, 0.0025, 0, 1, 0)
  noi:a = rand:a(1, 2)
  if i(gmat) == 0 then
  a1:a = mode(acl, 118 / p5^0.6, 9)   // the trunk
  a2:a = mode(acl, 265 / p5^0.6, 11)
  a3:a = mode(acl, 590 / p5^0.5, 12)
  a4:a = mode(acl, 1320 / p5^0.4, 12)
  arg:a = (a1 * 0.012 + a2 * 0.014 + a3 * 0.014 + a4 * 0.01) * 2
  else
  a1 = mode(acl, 890 / p5^0.6, 210)
  a2 = mode(acl, 2370 / p5^0.6, 260)
  a3 = mode(acl, 4150 / p5^0.5, 260)
  arg = (a1 + a2 + a3) * 0.035
  endif
  aen:a = expon:a(1, 0.06, 0.001)
  asp:a = expon:a(1, 0.22, 0.001)
  acr:a = dust2:a(1, 500)             // fibers tear
  acr = acr * asp
  acr = butterbp(acr, 2300, 2600)
  aout:a = (arg + acl * noi * 0.7 + noi * aen * 0.12 + acr * gchips * 2.2 * (1 - gmat)) * p4
  aout = tanh(aout * 1.5)
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  isz:i = 261.626 / icps
  isz = isz * i(gsize)
  event_i "i", 10, 0, 0.9, amp * (0.4 + i(gforce) * 0.6), isz, 0.5
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  mat:k = Control("mat", 4)
  gmat = int(mat * 1 + 0.5)
  size:k = Control("size", 5)
  gsize = 0.4 * 7.5^size
  force:k = Control("force", 6)
  gforce = force
  chips:k = Control("chips", 8)
  gchips = chips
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
