<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// subtractive-2-modern.csd: Choose the wave
// Step 2 of 9: Build a subtractive synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "wave"
chnset 21, "cc_wave"
chnset 1, "pw"
chnset 22, "cc_pw"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
wave:i = chnget:i("wave")
gwave@global:k init int(wave * 3 + 0.5)
ipw:i = chnget:i("pw")
gkpw@global:k init 0.05 + ipw * 0.45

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

// one oscillator with a choice of four waves
opcode Wave(kcps:k, kpw:k, iwave:i):a
  if iwave == 0 then
  aout:a = vco2(1, kcps)        // sawtooth: all harmonics
  elseif iwave == 1 then
  aout = vco2(1, kcps, 2, kpw)  // pulse: the width changes the harmonics
  elseif iwave == 2 then
  aout = vco2(1.6, kcps, 12)    // triangle: soft, odd harmonics only
  else
  aout = poscil:a(1.2, kcps)    // sine: no harmonics to filter
  endif
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  wave:i = i(gwave)
  osc:a = Wave(kcps, gkpw, wave)
  env:k = madsr:k(0.005, 0.1, 0.8, 0.2)
  aout:a = osc * env * amp
  gaL = gaL + aout
  gaR = gaR + aout
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  wave:k = Control("wave", 3)
  gwave = int(wave * 3 + 0.5)
  kpw:k = Control("pw", 4)
  gkpw = 0.05 + kpw * 0.45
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
