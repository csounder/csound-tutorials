<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmrhode-modern.csd: FM Electric Piano
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 1, "fwavblnk.aiff", 0, 0, 0)

instr 1

  freq:k = 220
  kc1:k = p4
  kc2:k = p5
  vdepth:k = 0.01
  vrate:k = 3
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 2
  vfn:i = 1

  sig:a = fmrhode(0.5, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// sine wave.
// audio file.

i 1 0 3 6  0
i 1 + . 6  3
i 1 + . 20 0
e
</CsScore>
</CsoundSynthesizer>
