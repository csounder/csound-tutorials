<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// submarine-1-modern.csd: Sonar
// Step 1 of 4: Build sonar, torpedoes, depth charges and scuba. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.465, "ping"
chnset 22, "cc_ping"
chnset 0.6, "echo"
chnset 23, "cc_echo"
chnset 0.5, "depth"
chnset 25, "cc_depth"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ping:i = chnget:i("ping")
gping@global:k init 500 * 6^ping
echo:i = chnget:i("echo")
gecho@global:k init echo
depth:i = chnget:i("depth")
gdepth@global:k init depth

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

// a ping. p4 level, p5 frequency, p6 place
instr 10
  aen:a = linseg:a(0, 0.004, 1, 0.09, 0.8, p3 - 0.094, 0)
  aen = aen * aen
  kf:k = linseg:k(p5 * 1.004, p3, p5 * 0.996)
  a1:a = poscil:a(aen, kf)
  a2:a = poscil:a(aen * 0.25, kf * 1.007)
  aout:a = (a1 + a2) * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  event_i "i", 10, 0, 1.6, amp, i(gping) * icps / 261.626, 0.5
  event_i "i", 10, 0.9 + i(gdepth) * 1.5, 1.4, amp * i(gecho) * 0.35, i(gping) * icps / 261.626 * 0.985, 0.75
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  ping:k = Control("ping", 4)
  gping = 500 * 6^ping
  echo:k = Control("echo", 5)
  gecho = echo
  depth:k = Control("depth", 7)
  gdepth = depth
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
