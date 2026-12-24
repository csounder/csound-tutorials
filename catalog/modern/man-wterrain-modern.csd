<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wterrain-modern.csd: A Walk over a Landscape
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, 0, 0.33, 0, 0.2, 0, 0.14, 0, 0.11)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)

instr 1

  dclk:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  kcx:k = line:k(0.1, p3, 1.9)
  krx:k = linseg:k(0.1, p3 / 2, 0.5, p3 / 2, 0.1)
  pch:k = line:k(cpspch(p4), p3, p5 * cpspch(p4))
  a1:a = wterrain(0.5, pch, kcx, kcx, -krx, krx, p6, p7)
  a1 = dcblock(a1)
  outs a1 * dclk, a1 * dclk

endin
</CsInstruments>
<CsScore>
i 1 0 4 7.00 1 1 1
i 1 4 4 6.07 1 1 2
i 1 8 8 6.00 1 2 2
e
</CsScore>
</CsoundSynthesizer>
