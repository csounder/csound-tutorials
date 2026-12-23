<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// pinball-1-modern.csd: A bumper and a bell
// Step 1 of 3: Build a pinball machine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "year"
chnset 23, "cc_year"
chnset 0.8, "bump"
chnset 24, "cc_bump"
chnset 0.6, "bell"
chnset 25, "cc_bell"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
year:i = chnget:i("year")
gyear@global:k init int(year * 1 + 0.5)
bump:i = chnget:i("bump")
gbump@global:k init bump
bell:i = chnget:i("bell")
gbell@global:k init bell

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

// a coil pulls: bumper or flipper. p4 level, p5 size, p6 place
instr 10
  acl:a = linseg:a(0, 0.0005, 1, 0.003, 0, 0.012, 0, 0.0005, 0.6, 0.002, 0, 1, 0)
  noi:a = rand:a(1, 2)
  aen:a = expon:a(1, 0.09, 0.001)
  ath:a = poscil:a(aen, 95 / p5)
  a1:a = mode(acl, 230 / p5, 12)
  a2:a = mode(acl, 610 / p5, 18)
  a3:a = mode(acl, 1750 / p5, 22)
  aout:a = (ath * 0.6 + (a1 + a2 + a3) * 0.02 + acl * noi * 0.4) * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// a bell or a chip. p4 level, p5 frequency, p6 place
instr 11
  if i(gyear) == 0 then
  acl:a = mpulse(1, 0)
  a1:a = mode(acl, p5, 420)
  a2:a = mode(acl, p5 * 2.76, 500)
  aout:a = (a1 + a2 * 0.7) * p5 / sr * 5
  else
  kst:k = int(line:k(0, 1, 1) * 22)
  kfr:k = p5 * (kst % 3 == 0 ? 1 : (kst % 3 == 1 ? 1.26 : 1.5))
  a1 = vco2(0.5, kfr, 10)
  aen:a = expon:a(1, p3, 0.01)
  aout = a1 * aen
  endif
  en2:a = linseg:a(1, p3 - 0.03, 1, 0.03, 0)
  aout = aout * en2 * p4 * 0.6
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.6)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  event_i "i", 10, 0, 0.3, amp * i(gbump), 1, 0.5
  event_i "i", 11, 0.012, 0.7, amp * i(gbell), 1050 * icps / 261.626, 0.6
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  year:k = Control("year", 5)
  gyear = int(year * 1 + 0.5)
  bump:k = Control("bump", 6)
  gbump = bump
  bell:k = Control("bell", 7)
  gbell = bell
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
