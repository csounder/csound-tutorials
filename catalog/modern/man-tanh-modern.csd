<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tanh-modern.csd: Tanh
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // sine

instr 1

  sig1:a = vco(1, 440, 2, 0.4, 1)
  sig2:a = vco(1, 800, 3, 0.5, 1)
  sig:a = sig1 + sig2                          // will go out of range
  outs (tanh(sig)) * 0.85, (tanh(sig)) * 0.85  // but tanh is a limiter

endin
</CsInstruments>
<CsScore>
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
