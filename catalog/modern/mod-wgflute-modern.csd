<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-wgflute-modern.csd: One Flute Note
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  amp:k = 0.95
  freq:k = 440
  jet:k = 0.32
  att:i = 0.1
  detk:i = 0.1
  ngain:k = 0.15
  vibf:k = 5.925
  vamp:k = 0.05
  ifn:i = 1

  a1:a = wgflute(amp, freq, jet, att, detk, ngain, vibf, vamp, ifn)
  outall a1

endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

// Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
