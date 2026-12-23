<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// noise-3-modern.csd: Give it a pitch
// Step 3 of 6: Build a noise synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.593, "dens"
chnset 22, "cc_dens"
chnset 0.647, "nrate"
chnset 23, "cc_nrate"
chnset 0.515, "width"
chnset 24, "cc_width"
chnset 1, "follow"
chnset 26, "cc_follow"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
dens:i = chnget:i("dens")
gdens@global:k init 5 * 1000^dens
nrate:i = chnget:i("nrate")
gnrate@global:k init 100 * 300^nrate
width:i = chnget:i("width")
gwidth@global:k init 0.002 * 2000^width
ifollow:i = chnget:i("follow")
gfollow@global:k init int(ifollow * 1 + 0.5)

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

// five kinds of noise
opcode Noise():a
  if gkind == 0 then
  aout:a = rand:a(0.6, 2, 1)          // white
  elseif gkind == 1 then
  aout = pinker()                     // pink: each octave has the same energy
  aout = aout * 1.5
  elseif gkind == 2 then
  awh:a = rand:a(1, 2, 1)
  aout = tone(awh, 60)                // brown: a low rumble
  aout = aout * 12
  elseif gkind == 3 then
  aout = dust2:a(1, gdens)           // crackle: single clicks at random times
  aout = aout * 1.5
  else
  aout = randh:a(0.6, gnrate, 2, 1)  // digital: each number stays for a while
  endif
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  anoise:a = Noise()
  kfc:k = (gfollow == 1 ? kcps : 1000)
  kq:k = 1 / gwidth                   // the width is a part of the center
  flt:a = butterbp(anoise, kfc, kfc * gwidth)
  flt = butterbp(flt, kfc, kfc * gwidth)
  flt = flt * sqrt(1 + kq * 0.8) * 4  // a narrow band is soft: make it louder
  env:k = madsr:k(0.01, 0.2, 0.8, 0.3)
  gaL = gaL + flt * env * amp
  gaR = gaR + flt * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  dens:k = Control("dens", 4)
  gdens = 5 * 1000^dens
  nrate:k = Control("nrate", 5)
  gnrate = 100 * 300^nrate
  width:k = Control("width", 6)
  gwidth = 0.002 * 2000^width
  kfollow:k = Control("follow", 8)
  gfollow = int(kfollow * 1 + 0.5)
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
