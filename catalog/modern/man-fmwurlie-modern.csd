<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmwurlie-modern.csd: FM Wurlitzer
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 1, "fwavblnk.aiff", 0, 0, 0)

instr 1

  freq:k = 440
  kc1:k = p4
  kc2:k = 1
  vdepth:k = 0.05
  vrate:k = 6
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 2
  vfn:i = 1

  sig:a = fmwurlie(0.5, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outs sig * 2.7, sig * 2.7

endin
</CsInstruments>
<CsScore>
// sine wave
// audio file

i 1 0 3 6
i 1 + 3 30
i 1 + 2 60
e
</CsScore>
</CsoundSynthesizer>
