<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-polynomial-modern.csd: Polynomial
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)  // sine wave

// The polynomial y=x^n where n is odd always produces a curve
// that traverses the range [-1, 1] when the input is within
// the same range.  Therefore, we can use one of these curves
// to make a nonlinear phasor that repeatedly reads a table
// from beginning to end like a linear phasor (maintaining
// continuity) but that distorts the waveform in the table.

instr 4                                                   // This instrument demonstrates phase distortion with x^3

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0) // declicking envelope
  osc:a = phasor:a(freq)                                  // create a linear phasor
  apd:a = polynomial(osc, 0, 0, 0, 1)                     // distort the phasor with x^3
  aout:a = tablei:a(apd, itable, 1)                       // read a sine table with the nonlinear phasor
  outs env * aout * amp, env * aout * amp

endin

instr 5                                                   // This instrument demonstrates phase distortion with x^11

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0) // declicking envelope
  osc:a = phasor:a(freq)                                  // create a linear phasor
  apd:a = polynomial(osc, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1) // distort the phasor with x^11
  aout:a = tablei:a(apd, itable, 1)                       // read a sine table with the nonlinear phasor
  outs env * aout * amp, env * aout * amp

endin

instr 6                                                   // This instrument crossfades between a pure sine and one distorted with x^11

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0) // declicking envelope
  osc:a = phasor:a(freq)                                  // create a linear phasor
  out3:a = tablei:a(osc, itable, 1)                       // read a sine table without the linear phasor
  pd11:a = polynomial(osc, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1) // distort the phasor with x^11
  out11:a = tablei:a(pd11, itable, 1)                     // read a sine table with the nonlinear phasor
  amount:k = linseg:k(1.0, 0.05, 0.9, 1.0, 0.0)           // crossfade between two outputs
  aout:a = out3 * amount + out11 * (1.0 - amount)
  outs env * aout * amp, env * aout * amp

endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

t 0 100
i 4 0 .333 .7 512    1
i . + .    .  448
i . + .    .  384
i . + .    .  360
i . + .    .  341.33
i . + .    .  298.67
i . + 2    .  256
s

t 0 100
i 5 0 .333 .7 512    1
i . + .    .  448
i . + .    .  384
i . + .    .  360
i . + .    .  341.33
i . + .    .  298.67
i . + 2    .  256
s

t 0 100
i 6 0 .333 .7 512    1
i . + .    .  448
i . + .    .  384
i . + .    .  360
i . + .    .  341.33
i . + .    .  298.67
i . + 2    .  256

e
</CsScore>
</CsoundSynthesizer>
