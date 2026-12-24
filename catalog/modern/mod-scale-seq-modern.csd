<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scale-seq-modern.csd: Sines That Follow the Chord
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .2)  // .2
Tab2@global:i = ftgen(2, 0, 64, -2, 52, 60, 62, 67, 71)
Tab3@global:i = ftgen(3, 0, 64, -2, 51, 60, 62, 67, 71)
Tab20@global:i = ftgen(20, 0, 64, -2, 0, 4, 8)

gOutL@global:a init 0
gOutR@global:a init 0

// alwayson "metronome"
alwayson "sequence"
alwayson "Verb"
seed 0

gtranspose@global:i = 0

// instr  metronome

// ktrig  metro 10
// schedkwhennamed ktrig, 0, 0, "sequence", 0, 48

// endin

event_i "i", "letsStart", 0, 500
instr 1999  // the end
  event_i "e", 0, 45
endin

instr letsStart
  chordChange:k = metro(0.2)
  schedkwhen chordChange, 0, 0, "thisThing", 0, 1
endin

instr thisThing
  ifn:i = 20
  chrdndx:i = random:i(0, 3)
  // kchrdndx phasor 2
  chrd:i = table:i(chrdndx, ifn)
  gtranspose = chrd
  // print gitranspose
endin

instr sequence

  note:i = random:i(40, 100)
  cps:i = cpsmidinn(int(note))
  amp:i = random:i(0, 127)

  // ktrig_out seqtime 2, 2, 2, 0, giseq
  trig_out:k = metro(10)
  dur:k = random:k(0.001, 0.15)

  schedkwhennamed trig_out, 0, 0, "sine", 0, dur, cps, 0.5

endin

instr sine

  ipan:i = random:i(0, 1)

  // scale
  ifn:i = 2
  pchndx:i = random:i(0, 5)
  pch:i = table:i(pchndx, ifn)

  chance:i = random:i(0, 100)

  if chance < 33 then

  note0:i = table:i(0, ifn)
  note1:i = table:i(1, ifn)
  note2:i = table:i(2, ifn)
  note3:i = table:i(3, ifn)

  amp1:i = random:i(0, 100)
  amp1 = amp1 / 100

  amp2:i = random:i(0, 100)
  amp2 = amp2 / 100

  amp3:i = random:i(0, 100)
  amp3 = amp3 / 100

  amp0:i = random:i(0, 100)
  amp0 = amp0 / 100

  elseif chance > 66 then

  note0 = table:i(1, ifn)
  note1 = table:i(2, ifn)
  note2 = table:i(3, ifn)
  note3 = table:i(4, ifn)

  amp1 = random:i(0, 100)
  amp1 = amp1 / 100

  amp2 = random:i(0, 100)
  amp2 = amp2 / 100

  amp3 = random:i(0, 100)
  amp3 = amp3 / 100

  amp0 = random:i(0, 100)
  amp0 = amp0 / 100

  else
  note0 = table:i(0, ifn)
  note1 = table:i(1, ifn)
  note2 = table:i(2, ifn)
  note3 = table:i(3, ifn)

  note0 = note0 - 12
  endif

  // chord roman numeral

  ifn = 20
  chrdndx:i = random:i(0, 2)
  // kchrdndx phasor 2
  chrd:i = table:i(chrdndx, ifn)

  amp:i = p5 / 127

  aRV:a = rspline:a(0.001, 2, 0.2, 1)

  Env:a = linsegr:a(0, 0.01, 0.7, 0.2, 0.01, 0.1, 0)
  aSine:a = oscili:a(Env / 8, cpsmidinn(pch + gtranspose), 1)

  Sine0:a = oscili:a(amp0 * Env / 8, cpsmidinn(note0 + gtranspose), 1)

  Sine1:a = oscili:a(amp1 * Env / 8, cpsmidinn(note1 + gtranspose), 1)

  Sine2:a = oscili:a(amp2 * Env / 8, cpsmidinn(note2 + gtranspose), 1)

  Sine3:a = oscili:a(amp3 * Env / 8, cpsmidinn(note3 + gtranspose), 1)

  outs (aSine * ipan) * 6.4, (aSine * (1 - ipan)) * 6.4

  Chord:a = Sine0 + Sine1 + Sine2 + Sine3

  outs (0.1 * (Chord)) * 6.4, (0.1 * (Chord)) * 6.4

  rvbgain:i = 0.1

  gOutL = gOutL + (aSine * rvbgain)
  gOutR = gOutR + (aSine * rvbgain)

endin

instr Verb

  // reverb

  rvbtime:i = 0.7

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL * 6.4, aR * 6.4

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
// WAVEFORMS

// SCALES

// CHORD PROGRESSIONS

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "letsStart" 0   0.66 48 100
i "letsStart" 0.6 0.66 55 80
i "letsStart" 1.2 0.66 60 90
i "letsStart" 1.8 0.66 63 85
i "letsStart" 2.4 0.66 67 95
i "letsStart" 3   0.66 72 110
i "letsStart" 3.6 0.66 70 90
i "letsStart" 4.2 1.32 67 80
i "letsStart" 5.4 3    48 85
i "letsStart" 5.4 3    60 85
i "letsStart" 5.4 3    63 85
i "letsStart" 5.4 3    67 85

i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
