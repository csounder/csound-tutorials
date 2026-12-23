<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// waveguide-1-modern.csd: A burst of noise in a loop
// Step 1 of 5: Build a waveguide synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "learn"                                       // 1 = not learning

gaL@global:a init 0                                     // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                    // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                            // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume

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

// a string: a delay line as long as one period, with a filter in the loop
opcode String(aex:a, kcps:k, kdark:k, kdec:k, ksign:k):a
  setksmps 1                                 // the loop must work sample by sample
  last:a init 0
  kfb:k = 0.001^(1 / (kcps * kdec))          // what is left after one round
  buf:a delayr 0.06
  end:a = deltap3(1 / kcps - kdark / sr)     // the filter takes a part of a sample too
  loop:a = end * (1 - kdark) + last * kdark  // the mean of two samples
  last = end
  delayw aex + loop * kfb * ksign
  xout end
endop

instr 1                                                 // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                                  // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                    // two semitones up or down
  aburst:a = rand:a(1, 2)
  kburst:k = linseg:k(1, 1 / icps, 1, 0.0001, 0, 1, 0)  // one period of noise
  astr:a = String(aburst * kburst * 0.5, kcps, 0, 2, 1)
  env:k = madsr:k(0.001, 0.1, 1, 0.2)
  gaL = gaL + astr * env * amp
  gaR = gaR + astr * env * amp
endin

instr 90                                                // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
endin

instr 95                                                // the output for all notes together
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
