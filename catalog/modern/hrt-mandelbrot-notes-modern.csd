<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-mandelbrot-notes-modern.csd: Notes from the Mandelbrot Set
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 1, 0, 1)

instr 1

  ksig:k = oscil:k(1, 4)

  trig:k = trigger(ksig, 0, 2)

  kx:k = linseg:k(p9, p3, p10)  // in the range -1 1
  ky:k = linseg:k(p7, p3, p8)   // in the range -1 1
  maxIter:k = linseg:k(p5, p3 * 0.5, p6, p3 * 0.5, p5)

  iter:k, outrig:k mandel trig, kx, ky, maxIter

  asig:a = foscili(0.3, 1, p4, iter, 10, 1)
  outs (asig * 2.8)*0.195, (asig * 2.8)*0.195

endin
</CsInstruments>
<CsScore>
i 1 0 10 440 110 2000 -1 1 -1 1

e
</CsScore>
</CsoundSynthesizer>
