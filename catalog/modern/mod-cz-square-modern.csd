<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-cz-square-modern.csd: The Square Wave of a Casio CZ
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine

gDblPhaseTbl@global:i = ftgen(0, 0, 16385, 7, 0.0, 8193, 1.0, 0, 0.0, 8192, 1.0)
gSqrOffsetTbl@global:i = ftgen(0, 0, 16385, -7, 0.0, 8193, 0.0, 0, 0.5, 8192, 0.5)

// Shows how to obtain the "square" waveform
// of the Casio CZ-series synthesizers by doubling
// the frequency of the phasor, passing it through
// pdclip to shape it and then adding an offset to
// the second half before reading the cosine table.
// There is a glitch half-way through the phase
// output due to rounding errors (?).
instr 4

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = linseg:k(1.0, 0.1, 0.9, 1.0, 0.0)
  dbl:a = tablei:a(osc, gDblPhaseTbl, 1)        // double phasor
  apd:a = pdclip(dbl, amount, -amount, 0, 1.0)  // shape each half
  off:a = tablei:a(osc, gSqrOffsetTbl, 1)       // get offset
  phase:a = (0.5 * apd) + off                   // calculate final phase
  aout:a = tablei:a(phase, itable, 1)

  outall env * aout * amp
endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

// the CZ-series "square" waveform
t 0 100
i 4 0 .333 .854 512    3
i . + .    .    448
i . + .    .    384
i . + .    .    360
i . + .    .    341.33
i . + .    .    298.67
i . + 2    .    256
e
</CsScore>
</CsoundSynthesizer>
