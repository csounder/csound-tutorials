<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cz-pulse-modern.csd: The Pulse Wave of a Casio CZ
// Anthony Kozar. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine

// Shows how to obtain the "pulse" waveform
// of the Casio CZ-series synthesizers by using
// the pdclip opcode to read the entire cosine
// table in less than one period specified by
// the frequency.

// The achieved effect is probably more extreme
// than in the CZs and could perhaps be "softened"
// if the horizontal portion of the phase distorion
// pattern was slightly angled instead.
instr 4

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = linseg:k(1.0, 0.1, 0.9, 1.0, 0.0)
  apd:a = pdclip(osc, amount, -amount)
  aout:a = tablei:a(apd, itable, 1)

  outall env * aout * amp
endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

// the CZ-series "pulse" waveform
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
