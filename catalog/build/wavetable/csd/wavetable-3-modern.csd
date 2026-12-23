<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// wavetable-3-modern.csd: Let it move
// Step 3 of 5: Build a wavetable and scanned synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.2, "pos"
chnset 21, "cc_pos"
chnset 0.8, "eamt"
chnset 22, "cc_eamt"
chnset 0.659, "etime"
chnset 23, "cc_etime"
chnset 0.15, "lamt"
chnset 24, "cc_lamt"
chnset 0.379, "lrate"
chnset 25, "cc_lrate"
chnset 0.278, "att"
chnset 18, "cc_att"
chnset 0.596, "dec"
chnset 19, "cc_dec"
chnset 0.6, "sus"
chnset 70, "cc_sus"
chnset 0.525, "rel"
chnset 71, "cc_rel"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
pos:i = chnget:i("pos")
gpos@global:k init pos
eamt:i = chnget:i("eamt")
geamt@global:k init -1 + eamt * 2
etime:i = chnget:i("etime")
getime@global:k init 0.02 * 500^etime
lamt:i = chnget:i("lamt")
glamt@global:k init lamt
lrate:i = chnget:i("lrate")
glrate@global:k init 0.05 * 240^lrate
att:i = chnget:i("att")
gatt@global:k init 0.001 * 4000^att
dec:i = chnget:i("dec")
gdec@global:k init 0.02 * 300^dec
sus:i = chnget:i("sus")
gsus@global:k init sus
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 300^rel

// the function tables
// eight frames of one wavetable, from soft to wild
giw1@global:i = ftgen(1, 0, 4096, 10, 1)
giw2@global:i = ftgen(2, 0, 4096, 10, 1, 0.5, 0.2, 0.1)
giw3@global:i = ftgen(3, 0, 4096, 10, 1, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1)
giw4@global:i = ftgen(4, 0, 4096, 10, 1, 0.2, 0.8, 0.1, 0.6, 0.1, 0.4, 0.1, 0.3)
giw5@global:i = ftgen(5, 0, 4096, 10, 0.8, 0.1, 0.2, 0.9, 0.7, 0.2, 0.1, 0.3, 0.5, 0.3)
giw6@global:i = ftgen(6, 0, 4096, 10, 0.6, 0, 0, 0.3, 0.2, 0.8, 0.9, 0.6, 0.2, 0.1, 0.3, 0.4)
giw7@global:i = ftgen(7, 0, 4096, 10, 0.5, 0, 0.2, 0, 0, 0.1, 0.3, 0.5, 0.8, 0.9, 0.7, 0.4, 0.2)
giw8@global:i = ftgen(8, 0, 4096, 10, 0.4, 0, 0, 0.3, 0, 0, 0, 0.4, 0, 0, 0.5, 0.6, 0.7, 0.8, 0.7, 0.6)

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

// reads between two frames of the wavetable
opcode Frames(kcps:k, kpos:k):a
  kf:k = limit:k(kpos * 7, 0, 6.999)
  keven:k = 2 * int((kf + 1) / 2)  // the nearest frame with an even number
  kodd:k = 2 * int(kf / 2) + 1     // and the nearest odd one
  mix:k = abs(kf - keven)          // how far we are from the even one
  aeven:a = oscilikt:a(1, kcps, keven + 1)
  aodd:a = oscilikt:a(1, kcps, kodd + 1)
  aout:a = aeven * (1 - mix) + aodd * mix
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.35)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  penv:k = expsegr:k(1, i(getime), 0.01, 0.1, 0.01)
  klfo:k = poscil:k(glamt * 0.5, glrate)
  pos:k = gpos + geamt * penv + klfo  // knob, envelope and LFO
  pos = mirror:k(pos, 0, 1)           // turn around at the ends
  sig:a = Frames(kcps, pos)
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  gaL = gaL + sig * env * amp * 0.6
  gaR = gaR + sig * env * amp * 0.6
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  pos:k = Control("pos", 3)
  gpos = pos
  eamt:k = Control("eamt", 4)
  geamt = -1 + eamt * 2
  etime:k = Control("etime", 5)
  getime = 0.02 * 500^etime
  lamt:k = Control("lamt", 6)
  glamt = lamt
  lrate:k = Control("lrate", 7)
  glrate = 0.05 * 240^lrate
  att:k = Control("att", 15)
  gatt = 0.001 * 4000^att
  dec:k = Control("dec", 16)
  gdec = 0.02 * 300^dec
  sus:k = Control("sus", 17)
  gsus = sus
  rel:k = Control("rel", 18)
  grel = 0.02 * 300^rel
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
