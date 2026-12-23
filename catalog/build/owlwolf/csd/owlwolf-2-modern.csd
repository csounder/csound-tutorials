<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// owlwolf-2-modern.csd: The rhythm
// Step 2 of 4: Build an owl and a wolf. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.25, "breath"
chnset 22, "cc_breath"
chnset 0.5, "dark"
chnset 23, "cc_dark"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
breath:i = chnget:i("breath")
gbreath@global:k init breath
dark:i = chnget:i("dark")
gdark@global:k init dark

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

// one hoot. p4 level, p5 pitch, p6 place
instr 10
  move:k = linseg:k(0.94, 0.06, 1.02, p3 - 0.06, 0.95)
  env:a = linseg:a(0, 0.05, 1, p3 - 0.15, 0.8, 0.1, 0)
  a1:a = poscil:a(1, p5 * move)
  a2:a = poscil:a(0.12 * (1.2 - gdark), p5 * move * 2)
  a3:a = poscil:a(0.1 * (1.2 - gdark), p5 * move * 3)
  noi:a = pinker()
  abr:a = reson(noi, p5 * move, 60, 1)
  aout:a = (a1 + a2 + a3) * 0.6 + abr * gbreath * 1.4
  aout = aout * env * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  iow:i = 350 * icps / 261.626
  event_i "i", 10, 0, 0.18, amp * 0.7, iow, 0.5
  event_i "i", 10, 0.25, 0.16, amp * 0.7, iow, 0.5
  event_i "i", 10, 0.7, 0.5, amp, iow, 0.5
  event_i "i", 10, 1.55, 0.38, amp * 0.85, iow * 0.99, 0.5
  event_i "i", 10, 2.2, 0.38, amp * 0.8, iow * 0.99, 0.5
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  breath:k = Control("breath", 4)
  gbreath = breath
  dark:k = Control("dark", 5)
  gdark = dark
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
