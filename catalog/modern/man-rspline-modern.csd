<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-rspline-modern.csd: A Random Curve between Two Limits
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  rangeMin:k init p4
  rangeMax:k init p5
  cpsmin:k init 2
  cpsmax:k init 3

  ksp:k = rspline:k(rangeMin, rangeMax, cpsmin, cpsmax)
  aout:a = pluck(1, 200 + ksp, 1000, 0, 1)
  aout = dcblock(aout)  // remove DC
  outs aout * 0.85, aout * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0  10 2  5  // a bit jitter
i 1 8  10 10 20  // some more
i 1 16 10 20 50  // lots more
e
</CsScore>
</CsoundSynthesizer>
