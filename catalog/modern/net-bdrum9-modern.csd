<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-bdrum9-modern.csd: Bass Drum with a Click
// Radu Grigorovici. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)

// orc
instr 1  // BASS DRUM coded by Radu Grigorovici
  setksmps 1
  dur:i = p3
  amp:i = p4
  amp1:k = linseg:k(p4 / 8, p3 / 16, 2 * p4 / 3, 3 * p3 / 16, 5 * p4 / 6, p3 / 4, p4, p3 / 4, 5 * p4 / 6, 3 * p3 / 16, p4 / 2, p3 / 16, 0)
  amp2:k = linseg:k(0, p3 / 16, p4 / 2, 3 * p3 / 16, p4 / 4, p3 / 4, p4 / 8, p3 / 4, p4 / 16, 3 * p3 / 16, p4 / 32, p3 / 16, 0)
  fre:k = linseg:k(4000, p3 / 32, 220, p3 - p3 / 16, 55, 3 * p3 / 32, 20)
  cut:k = expseg:k(1, p3, 0.1)
  a11:a = oscili:a(amp1, fre, 1)
  a21:a = rand:a(amp2)
  a22:a = butterlp(a21, 1000 * cut)
  a31:a = oscili:a(amp1, 35, 1)
  a32:a = a31 / 8
  a4:a = a11 + a22 + a32
  a5:a = balance(a4, a11)
  outs a5, a5
endin
</CsInstruments>
<CsScore>
// SCO

t 0 130

i 1 0    0.25 .916
i 1 1    .    .
i 1 2    .    .
i 1 3    .    .
i 1 3.50 .    .
i 1 3.75 .    .
</CsScore>
</CsoundSynthesizer>
