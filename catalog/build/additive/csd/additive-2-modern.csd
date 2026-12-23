<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// additive-2-modern.csd: A stack of harmonics
// Step 2 of 6: Build an additive synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.652, "num"
chnset 21, "cc_num"
chnset 0.4, "slope"
chnset 22, "cc_slope"
chnset 1, "even"
chnset 23, "cc_even"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
num:i = chnget:i("num")
gnum@global:k init 1 + num * 23
slope:i = chnget:i("slope")
gslope@global:k init slope * 3
even:i = chnget:i("even")
geven@global:k init even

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

// one partial, which calls the next one until all are playing
opcode Partials(kcps:k, inum:i, imax:i):a
  amp:k = inum^(-gslope)                          // the higher, the softer
  amp = (int(inum) % 2 == 0 ? amp * geven : amp)  // even harmonics have their own level
  frq:k = kcps * inum
  amp = (frq > 17000 ? 0 : amp)                    // nothing above the range
  sig:a = poscil:a(amp, frq)
  next:a init 0
  if inum < imax then
  next = Partials(kcps, inum + 1, imax)
  endif
  asum:a = sig + next
  xout asum
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.25)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  sig:a = Partials(kcps, 1, int(i(gnum)))
  env:k = madsr:k(0.01, 0.1, 0.8, 0.4)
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
  num:k = Control("num", 3)
  gnum = 1 + num * 23
  slope:k = Control("slope", 4)
  gslope = slope * 3
  even:k = Control("even", 5)
  geven = even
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
