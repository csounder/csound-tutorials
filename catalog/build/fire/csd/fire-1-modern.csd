<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// fire-1-modern.csd: Cracks
// Step 1 of 3: Build fire, crackle and popcorn. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.595, "crackle"
chnset 23, "cc_crackle"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
crackle:i = chnget:i("crackle")
gcrackle@global:k init 0.3 * 200^crackle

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

// one crack. p4 level, p5 pitch, p6 place
instr 10
  acl:a = linseg:a(0, 0.0002, 1, 0.0012, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aen:a = expon:a(1, p3, 0.001)
  aex:a = acl + noi * aen * 0.35
  a1:a = reson(aex, p5, p5 * 0.25, 1)
  a2:a = reson(aex, p5 * 2.3, p5 * 0.6, 1)
  aout:a = (aex * 0.5 + a1 * 5 + a2 * 3) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  wait:k init 0
  wait = wait - ksmps / sr
  if wait <= 0 then
  ku:k = random:k(0.001, 1)
  kv:k = random:k(0, 1)
  kf:k = random:k(900, 5200)
  kp:k = random:k(0.1, 0.9)
  event "i", 10, 0, 0.03, amp * (0.12 + kv^5), kf * kcps / 261.626, kp
  kb:k = random:k(0, 1)
  wait = -log(ku) / gcrackle * (kb < 0.35 ? 0.08 : 1.3)
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  crackle:k = Control("crackle", 5)
  gcrackle = 0.3 * 200^crackle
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
