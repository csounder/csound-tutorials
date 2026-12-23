<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// thunder-1-modern.csd: The crack
// Step 1 of 3: Build a thunderstorm. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "km"
chnset 21, "cc_km"
chnset 0.7, "crack"
chnset 22, "cc_crack"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ikm:i = chnget:i("km")
gkkm@global:k init 0.1 * 100^ikm
crack:i = chnget:i("crack")
gcrack@global:k init crack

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

// the crack: a shock, and smaller ones right after it
instr 10
  kn:k = linseg:k(900, p3, 60)
  noi:a = rand:a(1, 2)
  acl:a = dust2:a(1, kn)
  snap:a = expon:a(1, 0.05, 0.001)
  tear:a = expon:a(1, p3, 0.001)
  aout:a = (noi * snap * 2.6 + acl * tear * 3) * p4
  aout = butterlp(aout, p5)
  gaL = gaL + aout * 0.8
  gaR = gaR + aout
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  event_i "i", 10, 0, 0.7, amp * i(gcrack) / (0.6 + i(gkkm)), 16000 / (1 + i(gkkm) * 2.5)
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kkm:k = Control("km", 3)
  gkkm = 0.1 * 100^kkm
  crack:k = Control("crack", 4)
  gcrack = crack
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
