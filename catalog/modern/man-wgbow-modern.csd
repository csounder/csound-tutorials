<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wgbow-modern.csd: Bowed String
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // sine wave

instr 1

  pres:k = p4                                     // pressure value
  rat:k = p5                                      // position along string
  vibf:k = 6.12723

  vib:k = linseg:k(0, 0.5, 0, 1, 1, p3 - 0.5, 1)  // amplitude envelope for the vibrato.
  vamp:k = vib * 0.01
  sig:a = wgbow(0.7, 55, pres, rat, vibf, vamp, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 3 3 0.127236
i 1 + 3 5 0.127236
i 1 + 3 5 0.23

e
</CsScore>
</CsoundSynthesizer>
