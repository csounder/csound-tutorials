<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cz-phase-distortion-modern.csd: Phase Distortion with pdhalf
// Anthony Kozar. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine

// test instrument for pdhalf opcode
// when used with a cosine table, this instrument
// produces sounds that remind me of a Casio
// CZ-series synthesizer
instr 4

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = linseg:k(-1.0, 0.1, -0.9, 1.0, 0.0)
  apd:a = pdhalf(osc, amount)
  aout:a = tablei:a(apd, itable, 1)

  outall env * aout * amp
endin

// test instrument for pdhalfy opcode
instr 5

  dur:i = p3
  amp:i = p4
  freq:i = p5
  amtinit:i = p6
  itable:i = p7

  env:a = linseg:a(0, 0.05, 1.0, dur - 0.1, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = line:k(-amtinit, dur, 0.0)
  apd:a = pdhalfy(osc, amount)
  aout:a = tablei:a(apd, itable, 1)

  outall env * aout * amp
endin

// This instr "incorrectly" feeds a bipolar phasor
// into pdhalf which is set for unipolar mode, but
// it achieves interesting results with a sine wave
// table that are similar to those gotten from a
// cosine table with unipolar phasor.
instr 6

  dur:i = p3
  amp:i = p4
  freq:i = p5

  env:k = linseg:k(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = linseg:k(1.0, 0.1, 0.9, 1.0, 0.0)
  apd:a = pdhalf(2 * osc - 1.0, amount)
  aout:a = tablei:a(0.5 * (apd + 1.0), 1, 1)

  outall env * aout * amp
endin

// This instr "incorrectly" feeds a bipolar phasor
// into pdhalfy which is set for unipolar mode, but
// it achieves interesting results with a sine wave
// table that are similar to those gotten from a
// cosine table with unipolar phasor.
instr 7

  dur:i = p3
  amp:i = p4
  freq:i = p5
  amtinit:i = p6

  env:k = linseg:k(0, 0.05, 1.0, dur - 0.1, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = line:k(amtinit, dur, 0.0)
  apd:a = pdhalfy(2 * osc - 1.0, amount)
  aout:a = tablei:a(0.5 * (apd + 1.0), 1, 1)

  outall env * aout * amp
endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

// first with pdhalf and cosine table
// ("classic" CZ-101 sound)
t 0 100
i 4 0 .333 .854 512    3
i . + .    .    448
i . + .    .    384
i . + .    .    360
i . + .    .    341.33
i . + .    .    298.67
i . + 2    .    256
s

// with pdhalf and sine table
t 0 100
i 4 0 .333 .854 512    1
i . + .    .    448
i . + .    .    384
i . + .    .    360
i . + .    .    341.33
i . + .    .    298.67
i . + 2    .    256
s

// with incorrect bipolar phasor, pdhalf, and sine table
t 0 100
i 6 0 .333 .854 512
i . + .    .    448
i . + .    .    384
i . + .    .    360
i . + .    .    341.33
i . + .    .    298.67
i . + 2    .    256
s

// with pdhalfy and cosine table
t 0 100
i 5 0 .333 .854 512    1.0 3
i . + .    .    448    <
i . + .    .    384    <
i . + .    .    360    <
i . + .    .    341.33 <
i . + .    .    298.67 <
i . + 2    .    256    0.5
s

// with pdhalfy and sine table
t 0 100
i 5 0 .333 .854 512    1.0 1
i . + .    .    448    <
i . + .    .    384    <
i . + .    .    360    <
i . + .    .    341.33 <
i . + .    .    298.67 <
i . + 2    .    256    0.5
s

// with incorrect bipolar phasor, pdhalfy, and sine table
t 0 100
i 7 0 .333 .854 512    1.0
i . + .    .    448    <
i . + .    .    384    <
i . + .    .    360    <
i . + .    .    341.33 <
i . + .    .    298.67 <
i . + 2    .    256    0.5

e
</CsScore>
</CsoundSynthesizer>
