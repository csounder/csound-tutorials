<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// phase-2-modern.csd: An envelope for the bend
// Step 2 of 5: Build a phase distortion synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.8, "bend"
chnset 22, "cc_bend"
chnset 0.568, "btime"
chnset 23, "cc_btime"
chnset 0.2, "bsus"
chnset 24, "cc_bsus"
chnset 0.333, "peak"
chnset 25, "cc_peak"
chnset 1, "learn"                            // 1 = not learning

gaL@global:a init 0                          // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                         // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                 // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
bend:i = chnget:i("bend")
gbend@global:k init bend
btime:i = chnget:i("btime")
gbtime@global:k init 0.02 * 400^btime
bsus:i = chnget:i("bsus")
gbsus@global:k init bsus
ipeak:i = chnget:i("peak")
gpeak@global:k init 1 + ipeak * 15

// the function tables
gcos@global:i = ftgen(1, 0, 16384, 11, 1)    // one period of a cosine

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

// one line of a phase distortion synthesizer
opcode Line(kcps:k, kbend:k, iwave:i):a
  aph:a = phasor:a(kcps)
  if iwave == 0 then      // saw
  bent:a = pdhalf(aph, -kbend * 0.96)
  aout:a = tablei:a(bent, 1, 1, 0, 1)
  elseif iwave == 1 then  // pulse: fast, wait, fast, wait
  bent = pdclip(aph, kbend * 0.96, 0)
  aout = tablei:a(bent, 1, 1, 0, 1)
  else                    // resonant: a faster cosine that fades in every period
  res:a = cos(aph * 6.28318 * (1 + kbend * (gpeak - 1)))
  aout = 1 - (1 - res) * (1 - aph)
  endif
  aout = dcblock2(aout)
  xout aout
endop

instr 1                                      // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                       // from -1 to 1
  kcps:k = icps * semitone(bend * 2)         // two semitones up or down
  kb:k = expsegr:k(1, i(gbtime), 0.001, 0.1, 0.001)
  bend = gbend * (gbsus + (1 - gbsus) * kb)  // the bend falls like a filter envelope
  sig:a = Line(kcps, bend, 0)
  env:k = madsr:k(0.01, 0.2, 0.8, 0.3)
  gaL = gaL + sig * env * amp
  gaR = gaR + sig * env * amp
endin

instr 90                                     // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  bend:k = Control("bend", 4)
  gbend = bend
  btime:k = Control("btime", 5)
  gbtime = 0.02 * 400^btime
  bsus:k = Control("bsus", 6)
  gbsus = bsus
  kpeak:k = Control("peak", 7)
  gpeak = 1 + kpeak * 15
endin

instr 95                                     // the output for all notes together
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
