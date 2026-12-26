<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// midi-varo-35pluckbass-modern.csd: DX pluck bass, MIDI instrument
// After Jonathan Varo and Russell Pinkston. From The Csound Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "pan"
chnset 10, "cc_pan"
chnset 0.85, "cutoff"
chnset 23, "cc_cutoff"
chnset 0.1, "feedback"
chnset 24, "cc_feedback"
chnset 0.15, "delaysend"
chnset 25, "cc_delaysend"
chnset 0.4, "delaytime"
chnset 26, "cc_delaytime"
chnset 0.35, "delayfb"
chnset 12, "cc_delayfb"
chnset 0.3, "chorussend"
chnset 27, "cc_chorussend"
chnset 0.25, "reverbsend"
chnset 28, "cc_reverbsend"
chnset 0.6, "reverbtime"
chnset 16, "cc_reverbtime"
chnset 0.5, "attack"
chnset 21, "cc_attack"
chnset 0.5, "release"
chnset 22, "cc_release"
chnset 1, "learn"                    // 1 = not learning

gaL@global:a init 0                  // every note adds its sound to these two
gaR@global:a init 0
gChoL@global:a init 0                // the sends to the effects
gChoR@global:a init 0
gDelL@global:a init 0
gDelR@global:a init 0
gRevL@global:a init 0
gRevR@global:a init 0
gkcc@global:k init 0                 // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                         // all MIDI channels play instr 1
gOutL@global:a init 0
gOutR@global:a init 0

// the function tables
gsine@global:i = ftgen(1, 0, 8192, 10, 1) // sine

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

// the design
opcode Voice(iamp:i, kcps:k, icps:i, iside:i):a
  vel:i = veloc()
  ibr:i = 0.5 + vel / 127  // velocity makes it brighter
  k6:k = expseg:k(1, 0.18, 0.02, 1, 0.02)
  ph6:a = phasor:a(kcps * 4)
  mo6:a = tablei:a(ph6, 1, 1, 0, 1)
  mo6 = mo6 * k6 * 0.545 * ibr
  k5:k = expseg:k(1, 1, 0.2, 1, 0.2)
  ph5:a = phasor:a(kcps * 0.5)
  mo5:a = tablei:a(ph5 + mo6, 1, 1, 0, 1)
  mo5 = mo5 * k5 * 0.0682 * ibr
  k4:k = expseg:k(1, 0.35, 0.05, 1, 0.05)
  ph4:a = phasor:a(kcps * 0.5)
  mo4:a = tablei:a(ph4, 1, 1, 0, 1)
  mo4 = mo4 * k4 * 1.09 * ibr
  k3:k = expseg:k(1, 0.8, 0.2, 1, 0.2)
  ph3:a = phasor:a(kcps * 1)
  mo3:a = tablei:a(ph3 + mo4, 1, 1, 0, 1)
  mo3 = mo3 * k3 * 0.0682 * ibr
  k2:k = expseg:k(1, 1.4, 0.3, 1, 0.3)
  mo2:a init 0
  ph2:a = phasor:a(kcps * 0.5)
  mo2 = tablei:a(ph2 + mo2 * 0.1, 1, 1, 0, 1)
  mo2 = mo2 * k2 * 0.273 * ibr
  ph1:a = phasor:a(kcps * 0.5)
  cr1:a = tablei:a(ph1 + mo5 + mo3 + mo2, 1, 1, 0, 1)
  aout:a = (cr1) * iamp
  xout aout
endop

instr 1                              // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.22)
  bend:k = pchbend:k()               // -1 TO 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  att:i = chnget:i("attack")      // a fader in the middle: as designed
  rls:i = chnget:i("release")
  env:k = madsr:k(limit(0.003*300^(2*att-1), 0, 6), 2, 0.3, limit(0.12*30^(2*rls-1), 0, 12)) // attack, decay, sustain, release
  // the design, twice: a little flat on the left, a little sharp on the right
  aL:a = Voice(amp, kcps * 0.9984, icps * 0.9984, 0)
  aR:a = Voice(amp, kcps * 1.0016, icps * 1.0016, 1)
  gaL = gaL + aL * env
  gaR = gaR + aR * env
endin

instr 90                             // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  gvol@global:k = Control("volume", 2)
  gpan@global:k = Control("pan", 3)
  gcut@global:k = Control("cutoff", 4)
  gkfb@global:k = Control("feedback", 5)
  gdsend@global:k = Control("delaysend", 6)
  gdtime@global:k = Control("delaytime", 7)
  gdfb@global:k = Control("delayfb", 8)
  gcsend@global:k = Control("chorussend", 9)
  grsend@global:k = Control("reverbsend", 10)
  grtime@global:k = Control("reverbtime", 11)
  gkatt@global:k = Control("attack", 12)
  gkrel@global:k = Control("release", 13)
endin

instr 91                             // warmth, moog filter, volume, pan and sends
  drive:i = 1.8
  aL:a = dcblock2(gaL)               // takes away any DC offset
  aR:a = dcblock2(gaR)
  aL = tanh(aL * drive) / drive      // a little tanh distortion
  aR = tanh(aR * drive) / drive
  kcf:k = 40 * powoftwo(gcut * 8.9)  // 40 HZ TO 19000 HZ
  aL = moogladder(aL, kcf, gkfb * 0.95)
  aR = moogladder(aR, kcf, gkfb * 0.95)
  vol:k = gvol * gvol * 3            // a curve that feels even
  aL = aL * vol * sqrt(2 * (1 - gpan))
  aR = aR * vol * sqrt(2 * gpan)
  gChoL = gChoL + aL * gcsend
  gChoR = gChoR + aR * gcsend
  gDelL = gDelL + aL * gdsend
  gDelR = gDelR + aR * gdsend
  gRevL = gRevL + aL * grsend
  gRevR = gRevR + aR * grsend
  gOutL = aL
  gOutR = aR
  gaL = 0
  gaR = 0
endin

instr 92                             // global chorus: four moving delays
  lfo1:a = poscil:a(2.5, 0.31)       // milliseconds
  lfo2:a = poscil:a(2.5, 0.43, -1, 0.25)
  lfo3:a = poscil:a(2.1, 0.37, -1, 0.5)
  lfo4:a = poscil:a(2.1, 0.53, -1, 0.75)
  a1:a = vdelay3(gChoL, 12 + lfo1, 50)
  a2:a = vdelay3(gChoL, 19 + lfo2, 50)
  a3:a = vdelay3(gChoR, 14 + lfo3, 50)
  a4:a = vdelay3(gChoR, 22 + lfo4, 50)
  aL:a = (a1 + a2 * 0.7 + a4 * 0.4) * 0.7
  aR:a = (a3 + a4 * 0.7 + a2 * 0.4) * 0.7
  gOutL = gOutL + aL
  gOutR = gOutR + aR
  gDelL = gDelL + aL * gdsend        // the chorus goes to the delay
  gDelR = gDelR + aR * gdsend
  gRevL = gRevL + aL * grsend        // and to the reverb
  gRevR = gRevR + aR * grsend
  gChoL = 0
  gChoR = 0
endin

instr 93                             // global stereo delay with feedback
  time:a = interp(0.02 + gdtime * 1.2) // 20 ms to 1.22 seconds
  aL:a init 0
  aR:a init 0
  bufL:a delayr 2
  Lold:a = deltap3(time)
  delayw gDelL + aR * gdfb * 0.95    // the sides cross on each repeat
  bufR:a delayr 2
  Rold:a = deltap3(time)
  delayw gDelR + aL * gdfb * 0.95
  aL = tone(Lold, 5000)              // each repeat is a little darker
  aR = tone(Rold, 5000)
  gOutL = gOutL + aL
  gOutR = gOutR + aR
  gRevL = gRevL + aL * grsend
  gRevR = gRevR + aR * grsend
  gDelL = 0
  gDelR = 0
endin

instr 94                             // global reverb
  aL:a, aR:a reverbsc gRevL, gRevR, 0.5 + grtime * 0.48, 9000
  gOutL = gOutL + aL
  gOutR = gOutR + aR
  gRevL = 0
  gRevR = 0
endin

instr 95                             // output
  outs tanh(gOutL), tanh(gOutR)      // tanh again: chords never clip
endin

</CsInstruments>
<CsScore>
// THE CONTROLS AND THE EFFECTS ARE ALWAYS ON
i 90 0 z
i 91 0 z
i 92 0 z
i 93 0 z
i 94 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
