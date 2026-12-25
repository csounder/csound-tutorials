<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-model-with-wheel-modern.csd: A MIDI Model with Bend and Wheel
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, -1, 96, 1, 4000, -1)

instr 1
  // a semitone 2^(1/12)
  sem:i = 0.059463094

  // get MIDI note
  note:i = cpsmidinn(p4)

  // get pitch bend and find the 2 semitone bend CPS
  pbend:k init 0

  // mod wheel
  modw:k = midictrl:k(1)

  // ctl 6 for pan scaled to 1
  ctl6:k = midictrl:k(16)
  ctl6 = ctl6 / 127

  // ctl 4 for vibrato speed
  ctl4:k = midictrl:k(17)
  ctl4 = ctl4 / 127

  // ctl 5 for mod index
  ctl5:k = midictrl:k(18)
  ctl5 = ctl5 / 127

  // after touch scaled to 1
  after:k init 0

  // Velocity
  vel:i = p5

  // Keyboard gate
  gate:k = linenr:k(vel / 127, 0, 0.5, 0.01)

  // LFO oscilator
  klfo:k = oscil:k(modw * note / 2400, 10 * ctl4, 1)

  // audio oscilator
  oscm:a = oscil:a(1000 * ctl5, note + pbend, 1)
  osc:a = oscil:a(0.022, note + pbend + klfo + oscm, 1)

  // set up and execute a lowpass filter
  lofr:i = 100
  hifr:i = sr / 2 - lofr
  after = port(after, 2 / kr)
  filt:a = tone(osc, (after * hifr) + lofr)
  aq:a = reson(osc, (after * hifr) + lofr, 100)

  // mixer and output
  aout:a = (filt + aq / 10) / 10
  outs aout * gate * ctl6, aout * gate * (1 - ctl6)
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
