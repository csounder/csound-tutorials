<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-chebyshevpoly-modern.csd: Chebyshev Polynomials
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // a sine wave

// time-varying mixture of first six harmonics
instr 1
  // According to the GEN13 manual entry,
  // the pattern + - - + + - - for the signs of
  // the chebyshev coefficients has nice properties.

  // these six lines control the relative powers of the harmonics
  k1:k = line:k(1.0, p3, 0.0)
  k2:k = line:k(-0.5, p3, 0.0)
  k3:k = line:k(-0.333, p3, -1.0)
  k4:k = line:k(0.0, p3, 0.5)
  k5:k = line:k(0.0, p3, 0.7)
  k6:k = line:k(0.0, p3, -1.0)

  // play the sine wave at a frequency of 256 Hz with amplitude = 1.0
  ax:a = oscili:a(1, 256, 1)

  // waveshape it
  ay:a = chebyshevpoly(ax, 0, k1, k2, k3, k4, k5, k6)

  // avoid clicks, scale final amplitude, and output
  declick:a = linseg:a(0.0, 0.05, 1.0, p3 - 0.1, 1.0, 0.05, 0.0)
  outs ay * declick * 0.305, ay * declick * 0.305
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
