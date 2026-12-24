<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-jspline-modern.csd: A Random Curve
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:k init p4
  cpsmin:k init 2
  cpsmax:k init 20

  ksp:k = jspline:k(amp, cpsmin, cpsmax)
  aout:a = pluck(1, 200 + ksp, 1000, 0, 1)
  aout = dcblock(aout)  // remove DC
  outs aout * 0.87, aout * 0.87

endin
</CsInstruments>
<CsScore>
i 1 0  10 2  // a bit jitter
i 1 8  10 10  // some more
i 1 16 10 20  // lots more
e
</CsScore>
</CsoundSynthesizer>
