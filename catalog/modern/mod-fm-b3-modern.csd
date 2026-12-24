<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fm-b3-modern.csd: A Hammond Note with fmb3
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // GEN10

instr 1

  amp:k = 15000
  freq:k = 220
  kc1:k = 5
  kc2:k = 5
  vdepth:k = 0.005
  vrate:k = 6
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 1
  vfn:i = 1

  a1:a = fmb3(amp, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outall a1 / 37664

endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
