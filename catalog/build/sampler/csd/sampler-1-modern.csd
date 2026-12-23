<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// sampler-1-modern.csd: One recording, every key
// Step 1 of 6: Build a sampler. Modern (Csound 7) style.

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
gsam@global:i = ftgen(1, 0, 4, -2, 2, 3, 4, 5)            // the numbers of the samples
gmar@global:i = ftgen(2, 0, 0, 1, "marimba.aif", 0, 0, 0)
gbas@global:i = ftgen(3, 0, 0, 1, "pluckbas.aif", 0, 0, 0)
gflu@global:i = ftgen(4, 0, 0, 1, "stoneflute.aif", 0, 0, 0)
gsan@global:i = ftgen(5, 0, 0, 1, "santur1.aiff", 0, 0, 0)
gbase@global:i = ftgen(6, 0, 4, -2, 264, 65, 455, 221.6)  // the pitch of each sample, in HZ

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
  sig:a loscil3 1, kcps, 2, 264, 0                     // table 2, recorded at 264 HZ
  env:k = madsr:k(0.001, 0.1, 1, 0.3)
  gaL = gaL + sig * env * amp
  gaR = gaR + sig * env * amp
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
