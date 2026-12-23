<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// physical-1-modern.csd: One mode
// Step 1 of 5: Build a physical model. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume

// the function tables
// five materials: the ratios of ten modes
gimt@global:i = ftgen(1, 0, 8, -2, 2, 3, 4, 5, 6)         // the numbers of the tables
gwood@global:i = ftgen(2, 0, 16, -2, 1, 2.756, 5.404, 8.933, 13.34, 18.64, 24.8, 31.9, 39.9, 48.8) // a bar
gglas@global:i = ftgen(3, 0, 16, -2, 1, 2.32, 4.25, 6.63, 9.38, 12.22, 15.2, 18.4, 21.9, 25.7) // a glass
gplat@global:i = ftgen(4, 0, 16, -2, 1, 1.47, 2.09, 2.56, 3.39, 4.12, 5.07, 5.92, 6.7, 7.93) // a plate
gskin@global:i = ftgen(5, 0, 16, -2, 1, 1.594, 2.136, 2.296, 2.653, 2.918, 3.156, 3.501, 3.6, 3.652) // a drum skin
gstri@global:i = ftgen(6, 0, 16, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10) // a string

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
  hit:a = mpulse(1, 0)
  amode:a = mode(hit, kcps, 400)                          // frequency and quality: the higher the q, the longer it rings
  aout:a = amode * icps / sr * 40
  env:k = madsr:k(0.0001, 0.1, 1, 0.5)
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
