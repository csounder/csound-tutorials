<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vlowres-modern.csd: A Bank of Resonant Low-Passes
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine

instr 1

  amp:k init p4
  sig:a = vco2(amp, 110)       // saw wave
  fco:k = line:k(30, p3, 300)  // vary the cutoff frequency from 30 to 300 Hz.
  res:k = 20
  sep:k = p5                   // different resonance values
  ord:i = p6                   // and different number of filters
  aout:a = vlowres(sig, fco, res, ord, sep)
  clp:a = clip(aout, 1, 1)     // avoid distortion
  outs clp * 0.85, clp * 0.85

endin
</CsInstruments>
<CsScore>
s
i 1 0 10 .1 5  2  // compensate volume and
i 1 + 10 .1 25 2  // number of filters = 2
s
i 1 0 10 .01 5 6  // compensate volume and

e
</CsScore>
</CsoundSynthesizer>
