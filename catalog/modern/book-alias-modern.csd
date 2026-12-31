<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-alias-modern.csd: Aliasing in Four Waves
// Erik Spjut. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 16384, 10, 1000, 0, 333, 0, 200, 0, 143, 0, 111, 0, 91, 0, 77, 0, 67, 0, 59, 0, 53, 0)  // SQUARE
Tab3@global:i = ftgen(3, 0, 16384, 10, 1000, 500, 333, 250, 200, 167, 143, 125, 111, 100, 91, 83, 77, 71, 67, 63, 59, 56, 53, 50)  // SAWTOOTH
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // IMPULSE-LIKE

instr 5
  a1:a = linseg:a(0, 0.01, 0.61, p3 - 0.01, 0.61, 0.01, 0, 1, 0)
  a2:a = expon:a(20, p3, 176400)
  a3:a = oscil:a(a1, a2, p4)
  outall a3*0.243
endin
</CsInstruments>
<CsScore>
// TBL
i 5 0  30 1
i 5 31 30 2
i 5 62 30 3
i 5 93 30 4
</CsScore>
</CsoundSynthesizer>
