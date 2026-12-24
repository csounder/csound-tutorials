<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-biquad-modern.csd: A Resonant Filter, Built from Six Numbers
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// biquad.orc

// Initialize the global variables.

// Instrument #1.

instr 1

  // Get the values from the score.

  dur:i = p3

  amp:i = p4

  cps:i = cpspch(p5)

  fco:k = p6

  rez:k = p7

  // Calculate the biquadratic filter's coefficients

  fcon:k = 2 * 3.14159265 * fco / sr

  alpha:k = 1 - 2 * rez * cos(fcon) * cos(fcon) + rez * rez * cos(2 * fcon)

  beta:k = rez * rez * sin(2 * fcon) - 2 * rez * cos(fcon) * sin(fcon)

  gama:k = 1 + cos(fcon)

  km1:k = alpha * gama + beta * sin(fcon)

  km2:k = alpha * gama - beta * sin(fcon)

  den:k = sqrt(km1 * km1 + km2 * km2)

  kb0:k = 1.5 * (alpha * alpha + beta * beta) / den

  kb1:k = kb0

  kb2:k = 0

  ka0:k = 1

  ka1:k = -2 * rez * cos(fcon)

  ka2:k = rez * rez

  // Generate an input signal.

  axn:a = vco(1, cps, 1)

  // Filter the input signal.

  ayn:a = biquad(axn, kb0, kb1, kb2, ka0, ka1, ka2)

  outs ayn * amp / 2, ayn * amp / 2

endin

// biquad.orc
</CsInstruments>
<CsScore>
// biquad.sco

// Table #1, a sine wave.

//     Sta  Dur  Amp    Pitch Fco   Rez

i 1 0.0 1.0 .61 6.00 1000 .8

i 1 1.0 1.0 .61 6.03 2000 .95

e

// biquad.sco
</CsScore>
</CsoundSynthesizer>
