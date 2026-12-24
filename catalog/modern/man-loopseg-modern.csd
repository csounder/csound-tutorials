<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-loopseg-modern.csd: A Loop of Lines
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  freq:k init p4                                  // frequency of loop repetition
  ifrac:i = p5                                    // frequency ratio of restart triggers
  trig:k = metro(freq * ifrac)                    // triggers to restart loop
  phase:i = 0                                     // initial phase
  // loop of note values (some glissandi)
  // val dur val dur etc...
  note:k = loopseg(freq, trig, phase, 40, 1, 40, 0, 43, 1, 43, 0, 49, 2, 48, 0, 47, 1, 47, 0, 46, 1, 46, 0, 46, 1, 47, 0, 49, 1, 49, 0, 43, 1, 43, 0, 46, 1, 46, 0, 40, 1, 39, 0)
  // loop of filter cutoff values (oct format). This loop, half speed of note loop.
  cfoct:k = loopseg(freq * 0.5, trig, phase, 11, 2, 4, 0, 12, 1, 4, 0, 13, 1, 4, 0, 11.5, 3, 4, 0, 12.5, 1, 4, 0, 13, 2, 4, 0, 12.5, 1, 4, 0)
  env:k = linseg:k(0, 0.01, 1, p3 - 5.01, 1, 5, 0)
  oct:i = int((rnd(0.999) * 4) - 2)               // random value either -1, 0 or 1
  sig:a = vco2(0.2 * env, cpsmidinn(note) * octave(oct), 0) // sawtooth
  sig = moogladder(sig, cpsoct(cfoct), rnd(0.6))  // filter sawtooth
  aL:a, aR:a pan2 sig, rnd(1)                     // random static pan location
  outs aL * 2.9, aR * 2.9
endin
</CsInstruments>
<CsScore>
// 4 layers, each with a different frequency of loop repetition (p4),
// frequency ratio of restart triggers (p5) and pan position (p6).
i 1 0  30 0.5   0.578947
i 1 6  24 0.25  0.846154
i 1 12 18 0.125 0.6875
i 1 18 12 1     0.916667
e
</CsScore>
</CsoundSynthesizer>
