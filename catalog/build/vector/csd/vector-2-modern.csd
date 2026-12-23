<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// vector-2-modern.csd: Four corners
// Step 2 of 5: Build a vector synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "x"
chnset 21, "cc_x"
chnset 0.5, "y"
chnset 22, "cc_y"
chnset 0, "wa"
chnset 23, "cc_wa"
chnset 0.143, "wb"
chnset 24, "cc_wb"
chnset 0.714, "wc"
chnset 25, "cc_wc"
chnset 0.571, "wd"
chnset 26, "cc_wd"
chnset 0.28, "det"
chnset 27, "cc_det"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ix:i = chnget:i("x")
gkx@global:k init ix
iy:i = chnget:i("y")
gky@global:k init iy
iwa:i = chnget:i("wa")
gkwa@global:k init int(iwa * 7 + 0.5)
iwb:i = chnget:i("wb")
gkwb@global:k init int(iwb * 7 + 0.5)
iwc:i = chnget:i("wc")
gkwc@global:k init int(iwc * 7 + 0.5)
iwd:i = chnget:i("wd")
gkwd@global:k init int(iwd * 7 + 0.5)
det:i = chnget:i("det")
gdet@global:k init det * 25

// the function tables
// eight waves
giw1@global:i = ftgen(1, 0, 8192, 10, 1)                  // sine
giw2@global:i = ftgen(2, 0, 8192, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1, 0.09, 0.083) // sawtooth
giw3@global:i = ftgen(3, 0, 8192, 10, 1, 0, 0.333, 0, 0.2, 0, 0.143, 0, 0.111, 0, 0.09) // square
giw4@global:i = ftgen(4, 0, 8192, 10, 1, 0.8, 0, 0.6, 0, 0, 0, 0.5) // organ
giw5@global:i = ftgen(5, 0, 8192, 10, 0.3, 0.5, 1, 0.6, 0.2, 0.1, 0.1, 0.3, 0.4, 0.2) // voice
giw6@global:i = ftgen(6, 0, 8192, 10, 1, 0, 0, 0.4, 0, 0, 0.3, 0, 0, 0, 0, 0.3, 0, 0, 0, 0.15) // glass
giw7@global:i = ftgen(7, 0, 8192, 10, 0.6, 0.1, 0.2, 0.1, 0.5, 0.1, 0.1, 0.6, 0.1, 0.1, 0.5, 0.1, 0.1, 0.3) // digital
giw8@global:i = ftgen(8, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1) // pulse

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

// four waves in the corners of a square
opcode Square(kcps:k, kx:k, ky:k):a
  kx = limit:k(kx, 0, 1)
  ky = limit:k(ky, 0, 1)
  aA:a = poscil:a(1, kcps * cent(-gdet), i(gkwa) + 1)
  aB:a = poscil:a(1, kcps * cent(gdet * 0.4), i(gkwb) + 1)
  aC:a = poscil:a(1, kcps * cent(-gdet * 0.3), i(gkwc) + 1)
  aD:a = poscil:a(1, kcps * cent(gdet), i(gkwd) + 1)
  aout:a = aA * sqrt((1 - kx) * (1 - ky)) + aB * sqrt(kx * (1 - ky)) + aC * sqrt((1 - kx) * ky) + aD * sqrt(kx * ky)
  xout aout
endop

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.25)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  kx:k = port(gkx, 0.02)
  ky:k = port(gky, 0.02)
  mix:a = Square(kcps, kx, ky)
  env:k = madsr:k(0.02, 0.1, 0.9, 0.3)
  gaL = gaL + mix * env * amp
  gaR = gaR + mix * env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kx:k = Control("x", 3)
  gkx = kx
  ky:k = Control("y", 4)
  gky = ky
  kwa:k = Control("wa", 5)
  gkwa = int(kwa * 7 + 0.5)
  kwb:k = Control("wb", 6)
  gkwb = int(kwb * 7 + 0.5)
  kwc:k = Control("wc", 7)
  gkwc = int(kwc * 7 + 0.5)
  kwd:k = Control("wd", 8)
  gkwd = int(kwd * 7 + 0.5)
  det:k = Control("det", 9)
  gdet = det * 25
endin

instr 95                                                  // the output for all notes together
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
