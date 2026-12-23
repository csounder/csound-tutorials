<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// whisper-1-modern.csd: Air through a mouth
// Step 1 of 3: Build a whisper. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.477, "speed"
chnset 22, "cc_speed"
chnset 0.417, "size"
chnset 24, "cc_size"
chnset 0.438, "rel"
chnset 28, "cc_rel"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 10^speed
size:i = chnget:i("size")
gsize@global:k init 0.8 + size * 0.6
rel:i = chnget:i("rel")
grel@global:k init 0.05 * 60^rel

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

// a mouth for air
opcode Airmouth(ain:a, k1:k, k2:k, k3:k):a
  a1:a = reson(ain, k1 * gsize, 110, 1)
  a2:a = reson(ain, k2 * gsize, 130, 1)
  a3:a = reson(ain, k3 * gsize, 190, 1)
  aout:a = a1 * 0.6 + a2 + a3 * 0.8
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  noi:a = rand:a(1, 2)
  km:k = poscil:k(0.5, 0.5 * gspeed)
  km = 0.5 + km
  mouth:a = Airmouth(noi, 640 - 340 * km, 1190 - 320 * km, 2390 - 150 * km)
  env:k = madsr:k(0.08, 0.1, 1, i(grel))
  gaL = gaL + mouth * env * 2.2 * amp
  gaR = gaR + mouth * env * 2.2 * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  speed:k = Control("speed", 4)
  gspeed = 0.3 * 10^speed
  size:k = Control("size", 6)
  gsize = 0.8 + size * 0.6
  rel:k = Control("rel", 10)
  grel = 0.05 * 60^rel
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
