<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fm-wurlie-modern.csd: A Wurlitzer Note with fmwurlie
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // GEN10
Tab2@global:i = ftgen(2, 0, 256, 1, "fwavblnk.aiff", 0, 0, 0)  // GEN1

instr 1

  amp:k = 30000
  freq:k = 440
  kc1:k = 6
  kc2:k = 1
  vdepth:k = 0.005
  vrate:k = 6
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 2
  vfn:i = 1

  a1:a = fmwurlie(amp, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outall a1 / 32768

endin
</CsInstruments>
<CsScore>
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
