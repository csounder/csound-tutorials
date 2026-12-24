<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-wgpluck-bright-modern.csd: A Brighter wgpluck
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // GEN10

instr 1

  cps:i = 220
  amp:i = 20000
  pick:k = 0.5
  plk:i = 0
  damp:i = 30
  filt:i = 10

  xcite:a = oscil:a(1, 1, 1)
  apluck:a = wgpluck(cps, amp, pick, plk, damp, filt, xcite)
  outall apluck / 14895

endin
</CsInstruments>
<CsScore>
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
