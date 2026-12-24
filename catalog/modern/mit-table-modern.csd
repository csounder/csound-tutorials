<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-table-modern.csd: Table Studies
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 8.00, 8.02, 8.04, 8.05, 8.07, 8.09, 8.11, 9.00)

instr 1
  amp:k = linseg:k(0, p3 * 0.1, 0.61, p3 * 0.9, 0)
  pch:k = table:k(p4, 2)      // index an 8-note pitch table via note list
  a1:a = oscil:a(amp, cpspch(pch), 1)
  outall a1
endin

instr 2
  amp:k = linseg:k(0, p3 * 0.1, 0.61, p3 * 0.9, 0)
  k1:k = phasor:k(1)          // cycle once per second
  pch:k = table:k(k1 * 8, 2)  // through an 8-note pitch table (F2)
  a1:a = oscil:a(amp, cpspch(pch), 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// TABLE STUDIES 12/16/89

// #1 DIRECT INDEXING FROM THE NOTE LIST
// p4=table index

i 1 0 .25 7
i . + .   6
i . + .   5
i . + .   4
i . + .   3
i . + .   2
i . + .   1
i . + .   0
s

// #2 DYNAMIC INDEX OF TABLE VIA PHASOR
// THE CPS OF PHASOR IS 1 CYCLE PER SECOND
// Thus, duration determines the number of times the scale is repeated

i 2 0   1
i . 1.5 2
i . 4   4
e
</CsScore>
</CsoundSynthesizer>
