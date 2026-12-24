<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-waveshape-modern.csd: One Note of Waveshaping
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 13, 1, 1, 0, 5, -2, -3, 0, 8, -9, 0, 2, 0, -3, 0, 2)
Tab3@global:i = ftgen(3, 0, 513, 7, 0, 513, 1)

instr 1
  k1:k = envlpx:k(0.5, 0.01, p3, 0.03, 3, -0.2, 0.01)
  a1:a = oscili:a(k1, cpspch(p5), 1)
  a2:a = tablei:a(a1, 2, 1, 0.5)
  a3:a = a2 * p6
  outall a3
endin
</CsInstruments>
<CsScore>
i 1 0 2 0 8.00 .854
e
</CsScore>
</CsoundSynthesizer>
