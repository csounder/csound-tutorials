<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-march6-modern.csd: March 6
// Tavano. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 9, 1, 6, 0, 1, -6, 0)  // CURIOUS NOISE
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 256, 1, 0, 0, 256, 0, 0)  // SQUARE WAVE
Tab3@global:i = ftgen(3, 0, 512, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // WAVE
Tab4@global:i = ftgen(4, 0, 512, 10, 1)  // SINE

// march6.orc

instr 1

  pch:i = cpspch(p4)
  amp:i = 0.256
  cps:i = pch / 100

  ampmod:k = linen:k(amp, p3 / 4, p3, p3 / 4)
  frqmod:k = linseg:k(cps, p3 / 2, cps + cps / 2, p3 / 2, cps)

  k1:k = oscil:k(ampmod, frqmod, 2)

  a1:a = oscil:a(k1, pch, 1)
  a2:a = oscil:a(ampmod * 2, pch, 1)

  klfo:k = oscil:k(1 + frqmod, 5, 4)
  a3:a = oscil:a(ampmod, (pch + klfo) / 2, 3)
  a4:a = oscil:a(ampmod * 2, (pch + klfo) / 4, 3, 0.33)
  a5:a = oscil:a(ampmod, ((pch + klfo) * 0.997) / 2, 3, 0.66)

  outall a1 + a2 + a3 + a4 + a5

endin
</CsInstruments>
<CsScore>
// march6.sco

i 1 0  3 9.10
i 1 2  . 9.09
i 1 4  5 9.00
i 1 8  3 10.00
i 1 10 . 9.10
i 1 12 5 9.00
i 1 16 3 9.08
i 1 18 . 9.07
i 1 20 6 9.00

e
</CsScore>
</CsoundSynthesizer>
