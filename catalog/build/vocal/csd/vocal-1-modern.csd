<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vocal-1-modern.csd: The vocal cords
// Step 1 of 5: Build a vocal synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "learn"                          // 1 = not learning

gaL@global:a init 0                        // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                       // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                               // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume

// the function tables
// formants of five vowels (a e i o u): frequency, level in db and width, for a tenor
gif1@global:i = ftgen(11, 0, 8, -2, 650, 400, 290, 400, 350)
gif2@global:i = ftgen(12, 0, 8, -2, 1080, 1700, 1870, 800, 600)
gif3@global:i = ftgen(13, 0, 8, -2, 2650, 2600, 2800, 2600, 2700)
gif4@global:i = ftgen(14, 0, 8, -2, 2900, 3200, 3250, 2800, 2900)
gia2@global:i = ftgen(22, 0, 8, -2, -6, -14, -15, -10, -20)
gia3@global:i = ftgen(23, 0, 8, -2, -7, -12, -18, -12, -17)
gia4@global:i = ftgen(24, 0, 8, -2, -8, -14, -20, -12, -14)
gcos@global:i = ftgen(3, 0, 16384, 11, 1)  // cosine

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

instr 1                                    // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                     // from -1 to 1
  kcps:k = icps * semitone(bend * 2)       // two semitones up or down
  abuzz:a = gbuzz(amp, kcps, 40, 1, 0.8, 3)
  env:k = madsr:k(0.05, 0.1, 0.9, 0.2)
  gaL = gaL + abuzz * env
  gaR = gaR + abuzz * env
endin

instr 90                                   // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
endin

instr 95                                   // the output for all notes together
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
