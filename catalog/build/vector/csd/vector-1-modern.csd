<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vector-1-modern.csd: Walk between two waves
// Step 1 of 5: Build a vector synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "x"
chnset 21, "cc_x"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ix:i = chnget:i("x")
gkx@global:k init ix

// the function tables
// eight waves
giw1@global:i = ftgen(1, 0, 8192, 10, 1)                  // sine
giw2@global:i = ftgen(2, 0, 8192, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1, 0.09, 0.083) // sawtooth
giw3@global:i = ftgen(3, 0, 8192, 10, 1, 0, 0.333, 0, 0.2, 0, 0.143, 0, 0.111, 0, 0.09) // square
giw4@global:i = ftgen(4, 0, 8192, 10, 1, 0.8, 0, 0.6, 0, 0, 0, 0.5) // organ
giw5@global:i = ftgen(5, 0, 8192, 10, 0.3, 0.5, 1, 0.6, 0.2, 0.1, 0.1, 0.3, 0.4, 0.2) // voice
giw6@global:i = ftgen(6, 0, 8192, 10, 1, 0, 0, 0.4, 0, 0, 0.3, 0, 0, 0, 0, 0.3, 0, 0, 0, 0.15) // glass
giw7@global:i = ftgen(7, 0, 8192, 10, 0.6, 0.1, 0.2, 0.1, 0.5, 0.1, 0.1, 0.6, 0.1, 0.1, 0.5, 0.1, 0.1, 0.3) // digital
giw8@global:i = ftgen(8, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1) // pulse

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
  amp:i = ampmidi(0.25)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  aA:a = poscil:a(1, kcps, 1)
  aB:a = poscil:a(1, kcps, 2)
  kx:k = port(gkx, 0.02)
  mix:a = aA * sqrt(1 - kx) + aB * sqrt(kx)
  env:k = madsr:k(0.02, 0.1, 0.9, 0.3)
  gaL = gaL + mix * env * amp
  gaR = gaR + mix * env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kx:k = Control("x", 3)
  gkx = kx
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
