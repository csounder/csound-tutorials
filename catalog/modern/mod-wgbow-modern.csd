<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-wgbow-modern.csd: One Bow Stroke
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)  // GEN 10

instr 1  // Bow

  amp:k = 0.95
  freq:k = 440
  pres:k = 3.0
  rat:k = 0.127236
  vibf:k = 6.12723
  ifn:i = 1

  kv:k = linseg:k(0, 0.5, 0, 1, 1, p3 - 0.5, 1)
  vamp:k = kv * 0.01
  a1:a = wgbow(amp, freq, pres, rat, vibf, vamp, ifn)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
