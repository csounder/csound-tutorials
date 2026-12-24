<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-wgclar-modern.csd: One Clarinet Note
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // GEN10

instr 1

  amp:k init 0.95
  freq:k = 440
  stiff:k = -0.3
  att:i = 0.1
  detk:i = 0.1
  ngain:k = 0.2
  vibf:k = 5.735
  vamp:k = 0.1
  ifn:i = 1

  a1:a = wgclar(amp, freq, stiff, att, detk, ngain, vibf, vamp, ifn)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
