<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-2wgclar-modern.csd: Clarinet
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave

instr 1

  freq:k = 330
  stiff:k = -0.3
  att:i = 0.1
  detk:i = 0.1
  ngain:k init p4  // vary breath
  vibf:k = 5.735
  vamp:k = 0.1

  sig:a = wgclar(0.9, freq, stiff, att, detk, ngain, vibf, vamp, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 2 0.2
i 1 + 2 0.5  // more breath
i 1 + 2 0.85  // more breath
e
</CsScore>
</CsoundSynthesizer>
