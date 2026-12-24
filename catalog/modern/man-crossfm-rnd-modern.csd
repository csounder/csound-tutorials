<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-crossfm-rnd-modern.csd: Cross FM with Random Indexes
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 0.5, 0, 0.2)

instr 1
  // Generate a random number from 0 to 5
  rand1:i = rnd(5)
  // Generate a random number from 0 to 13
  rand2:i = rnd(13)

  a1:a, a2:a crossfm 200, 250, rand1, rand2, 1, 1, 1
  declick:k = linseg:k(0, 0.2, 0.5, p3 - 0.4, 0.5, 0.2, 0)

  outch 1, a1 * declick
  outch 2, a2 * declick

endin
</CsInstruments>
<CsScore>
i 1 0 1
i 1 + 1
i 1 + 1
i 1 + 1

e
</CsScore>
</CsoundSynthesizer>
