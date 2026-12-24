<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lpshold-modern.csd: A Loop of Steps
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)

instr 1
  frq:k init p4                            // frequency of the loop
  ifrac:i = p5                             // fraction of frequency at which to force retrigger
  ipan:i = p6                              // pan position
  trig:k = metro(frq * ifrac)              // trigger to force restart the loop
  iphs:i = 0                               // initial phase of the loop
  // a loop of midi note numbers:   note duration etc...
  note:k = lpshold(frq, trig, iphs, 61, 0.0625, 60, 0.9375, 61, 1, 58, 1, 63, 2, 65, 3)
  env:a = linseg:a(0, 0.01, 1, p3 - 0.11, 1, 0.1, 0) // amplitude envelope
  krnd:k = rspline:k(-0.05, 0.05, 0.5, 1)  // random detune
  sig:a = gbuzz(0.2 * env, cpsmidinn(note + krnd), 30, 1, 0.5, 1)
  outs (sig * ipan) * 2.8, (sig * (1 - ipan)) * 2.8
endin
</CsInstruments>
<CsScore>
// cosine wave.

// 3 layers of the loop are played, each at a different speed,
// with different retriggering rate, and pan location.
i 1 0 30 0.5   0.8      0.5
i 1 0 30 0.375 0.727273 0.1
i 1 0 30 0.25  0.615385 0.9
e
</CsScore>
</CsoundSynthesizer>
