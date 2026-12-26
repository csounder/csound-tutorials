<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// midi-2403-modern.csd: A medium room, MIDI instrument
// After Hans Mikelson. From The Csound Book, Chapter 24. Modern (Csound 7) style.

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
  strike:k = expseg:k(1, 0.2, 0.001, 1, 0.001)
  ain:a = vco2(strike, kcps, 2, 0.4)
  ain = butterlp(ain, 6000)
  isz:i = 1 + iside * 0.03  // the right side is 3 percent larger

  loop:a init 0
  d11:a init 0
  d12:a init 0
  d13:a init 0
  d31:a init 0
  d61:a init 0
  d62:a init 0
  abp:a = butterbp(0.4 * loop, 1000, 500)
  sum1:a = ain + 0.5 * abp
  s11:a = d12 - 0.35 * d11
  s12:a = d13 - 0.45 * s11
  o11:a = s12 - 0.25 * sum1
  d11 = delay(sum1 + 0.25 * o11, 0.0047 * isz)
  d12 = delay(d11 + 0.35 * s11, 0.0083 * isz)
  d13 = delay(s11 + 0.45 * s12, 0.022 * isz)
  d21:a = delay(o11, 0.005 * isz)
  b31:a = d31 - 0.45 * d21
  d31 = delay(d21 + 0.45 * b31, 0.030 * isz)
  d41:a = delay(b31, 0.067 * isz)
  d51:a = delay(0.4 * d41, 0.015 * isz)
  o51:a = ain + d41
  s61:a = d62 - 0.35 * d61
  o61:a = s61 - 0.25 * o51
  d61 = delay(o51 + 0.25 * o61, 0.0292 * isz)
  d62 = delay(d61 + 0.35 * s61, 0.0098 * isz)
  loop = delay(o61, 0.108 * isz)
  aout:a = (ain * 0.3 + 0.5 * o11 + 0.5 * d51 + 0.5 * loop) * iamp * 1.5
  xout aout
endop

instr 1                              // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.52)
  bend:k = pchbend:k()               // -1 TO 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  att:i = chnget:i("attack")      // a fader in the middle: as designed
  rls:i = chnget:i("release")
  env:k = madsr:k(limit(0.002*300^(2*att-1), 0, 6), 0.1, 1, limit(2*30^(2*rls-1), 0, 12))  // attack, decay, sustain, release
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
