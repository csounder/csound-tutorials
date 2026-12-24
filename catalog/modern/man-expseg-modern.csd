<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-expseg-modern.csd: Exponential Segments
// Kevin Conder. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Kevin Conder, additions by Menno Knevel 2021

instr 1

  cps:k = cpspch(p4)                                      // p4 = frequency in pitch-class notation.
  env:k = expseg:k(0.01, p3 * 0.25, 1, p3 * 0.75, 0.001)  // amplitude envelope.
  amp:k = env
  a1:a = oscili:a(amp, cps)
  outs a1 * 0.85, a1 * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 0.5 8.00
i 1 1 0.5 8.01
i 1 2 0.5 8.02
i 1 3 2.0 8.03
e
</CsScore>
</CsoundSynthesizer>
