<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmmetal-modern.csd: FM Heavy Metal
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 1, "twopeaks.aiff", 0, 0, 0)

instr 1

  freq:k = 440
  vdepth:k = 0
  vrate:k = 0
  fn1:i = 1
  fn2:i = 2
  fn3:i = 2
  fn4:i = 1
  vfn:i = 1
  kc2:k = p5

  kc1:k = line:k(p4, p3, 1)
  sig:a = fmmetal(0.5, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outs (sig * 2.8)*0.155, (sig * 2.8)*0.155

endin
</CsInstruments>
<CsScore>
// sine wave.
// the "twopeaks.aiff" audio file.

i 1 0 4 6  5
i 1 5 4 .2 10
e
</CsScore>
</CsoundSynthesizer>
