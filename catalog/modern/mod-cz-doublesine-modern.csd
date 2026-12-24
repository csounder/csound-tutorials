<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-cz-doublesine-modern.csd: The Double Sine of a Casio CZ
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine

gDblPhaseTbl@global:i = ftgen(0, 0, 16385, 7, 0.0, 8192, 1.0, 0, 0.0, 8193, 1.0)

// Shows how to obtain the "double sine" waveform
// of the Casio CZ-series synthesizers by using
// the output of pdhalf to read a second phase
// distortion table with a "double phasor" shape.
// This modified phase is then used to read a
// cosine table as in the other CZ waveforms.
instr 4

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = linseg:k(-1.0, 0.1, -0.9, 1.0, 0.0)
  apd:a = pdhalf(osc, amount)
  pd2:a = tablei:a(apd, gDblPhaseTbl, 1)
  aout:a = tablei:a(pd2, itable, 1)

  outall env * aout * amp
endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

// the CZ-series "double sine" waveform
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
