<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// explosions-1-modern.csd: The blast
// Step 1 of 3: Build explosions and bombs. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "size"
chnset 21, "cc_size"
chnset 0.7, "sub"
chnset 22, "cc_sub"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
size:i = chnget:i("size")
gsize@global:k init 0.2 * 25^size
sub:i = chnget:i("sub")
gsub@global:k init sub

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

// the blast. p4 level, p5 size
instr 10
  len:i = 1.1 * p5^0.7
  noi:a = rand:a(1, 2)
  no2:a = rand:a(1, 2)
  hit:a = linseg:a(0, 0.001, 1, 0.02 * p5^0.5, 0.35, 0.1, 0.3, 1, 0.3)
  env:a = expon:a(1, len, 0.002)
  kcf:k = expseg:k(9000, 0.06, 2200 / p5^0.3, len, 90)
  a1:a = butterlp(noi, kcf)
  a2:a = butterlp(no2, kcf)
  kfs:k = expon:k(95 / p5^0.35, len * 0.8, 20)
  sub:a = poscil:a(1, kfs)
  aeS:a = expon:a(1, len * 1.1, 0.002)
  afr:a = a(0)
  aL:a = tanh((a1 * hit * 3.4 * env + sub * aeS * gsub * 1.5 + afr) * 1.6) * p4
  aR:a = tanh((a2 * hit * 3.4 * env + sub * aeS * gsub * 1.5 + afr) * 1.6) * p4
  end:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0)
  gaL = gaL + aL * end
  gaR = gaR + aR * end
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.9)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  event_i "i", 10, 0, 1.4 * i(gsize)^0.7, amp, i(gsize) * 261.626 / icps
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  size:k = Control("size", 3)
  gsize = 0.2 * 25^size
  sub:k = Control("sub", 4)
  gsub = sub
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
