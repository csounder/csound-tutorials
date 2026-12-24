<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-spline-plunks-modern.csd: Spline Plunks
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
alwayson "chordchange"
alwayson "trigger"
seed 0

gtranspose@global:i = 0
instr 1999                                         // the end
  event_i "e", 0, 23
endin

instr trigger

  chordChange:k = metro(0.4)
  schedkwhen chordChange, 0, 0, "chordchange", 0, 1

endin

instr chordchange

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

  spline:k = rspline:k(0, 4, 0.3, 15)
  trig_out:k = trigger(spline, 2, 2)

  gdur@global:k = rspline:k(0.001, 4, 0.3, 10)

  schedkwhennamed trig_out, 0, 0, "sine", 0, gdur  // , icps, 0.5

endin

instr sine

  ipan:i = random:i(0, 1)

  // scale
  ifn:i = 3
  pchndx:i = random:i(0, 5)
  pch:i = table:i(pchndx, ifn)

  dur:i = i(gdur)

  Env:a = expsegr:a(0.01, 0.01, 0.7, dur, 0.01, 0.1, 0.01)
  aSine:a = oscili:a(Env / 8, cpsmidinn(pch + gtranspose), 1)

  outs (aSine * ipan) * 4.4, (aSine * (1 - ipan)) * 4.4

  rvbgain:i = 0.1

  gOutL = gOutL + (aSine * rvbgain)
  gOutR = gOutR + (aSine * rvbgain)

endin

instr Verb

  // reverb

  rvbtime:i = 0.7

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL * 4.4, aR * 4.4

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
i 1999 0 23  // stops after 23 seconds
// WAVEFORMS

// SCALES

// CHORD PROGRESSIONS

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "trigger" 0   0.66 48 100
i "trigger" 0.6 0.66 55 80
i "trigger" 1.2 0.66 60 90
i "trigger" 1.8 0.66 63 85
i "trigger" 2.4 0.66 67 95
i "trigger" 3   0.66 72 110
i "trigger" 3.6 0.66 70 90
i "trigger" 4.2 1.32 67 80
i "trigger" 5.4 3    48 85
i "trigger" 5.4 3    60 85
i "trigger" 5.4 3    63 85
i "trigger" 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
