<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// subtractive-4-modern.csd: A sub oscillator and noise in three colors
// Step 4 of 9: Build a subtractive synthesizer. Modern (Csound 7) style.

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
chnset 0, "wave2"
chnset 23, "cc_wave2"
chnset 0.25, "oct2"
chnset 24, "cc_oct2"
chnset 0.57, "det"
chnset 25, "cc_det"
chnset 0.7, "mix1"
chnset 26, "cc_mix1"
chnset 0.6, "mix2"
chnset 27, "cc_mix2"
chnset 0.3, "sub"
chnset 28, "cc_sub"
chnset 0, "noi"
chnset 14, "cc_noi"
chnset 0.5, "color"
chnset 15, "cc_color"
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
wave2:i = chnget:i("wave2")
gwave2@global:k init int(wave2 * 3 + 0.5)
oct2:i = chnget:i("oct2")
goct2@global:k init int(oct2 * 4 + 0.5)
det:i = chnget:i("det")
gdet@global:k init -50 + det * 100
mix1:i = chnget:i("mix1")
gmix1@global:k init mix1
mix2:i = chnget:i("mix2")
gmix2@global:k init mix2
sub:i = chnget:i("sub")
gsub@global:k init sub
noi:i = chnget:i("noi")
gnoi@global:k init noi
color:i = chnget:i("color")
gcolor@global:k init int(color * 2 + 0.5)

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

// noise in three colors
opcode Noise(icolor:i):a
  white:a = rand:a(1, 2, 1)
  if icolor == 0 then
  aout:a = white
  elseif icolor == 1 then
  aout = pinker()         // 3 db softer with every octave
  else
  aout = tone(white, 60)  // 6 db softer with every octave
  aout = aout * 12
  endif
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  wave:i = i(gwave)
  wave2:i = i(gwave2)
  cps2:k = kcps * powoftwo(goct2 - 2) * cent(gdet)
  osc1:a = Wave(kcps, gkpw, wave)
  osc2:a = Wave(cps2, gkpw, wave2)
  sub:a = vco2(1, kcps * 0.5, 10)     // a square, one octave down
  anoise:a = Noise(i(gcolor))
  mix:a = osc1 * gmix1 + osc2 * gmix2 + sub * gsub + anoise * gnoi
  env:k = madsr:k(0.005, 0.1, 0.8, 0.2)
  aout:a = mix * env * amp * 0.6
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
  wave2:k = Control("wave2", 5)
  gwave2 = int(wave2 * 3 + 0.5)
  oct2:k = Control("oct2", 6)
  goct2 = int(oct2 * 4 + 0.5)
  det:k = Control("det", 7)
  gdet = -50 + det * 100
  mix1:k = Control("mix1", 8)
  gmix1 = mix1
  mix2:k = Control("mix2", 9)
  gmix2 = mix2
  sub:k = Control("sub", 10)
  gsub = sub
  noi:k = Control("noi", 11)
  gnoi = noi
  color:k = Control("color", 12)
  gcolor = int(color * 2 + 0.5)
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
