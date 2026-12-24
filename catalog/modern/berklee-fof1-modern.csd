<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-fof1-modern.csd: Fourteen Formants
// Jean-Luc Cohen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// Jean-Luc Cohen

instr 14
  dur:i = p3
  k1:k = linseg:k(2, p3, 6)  // vib rate
  k2:k = oscil:k(2, k1, 1)   // vib

  k3:k = linseg:k(8.1, 2, 8.1, 0.1, 8.2, 0.5, 8.2, 0.1, 8.15, 1, 8.15, 0.1, 8.13, 0.5, 8.13, 0.1, 8.15, 1, 8.15, 0.1, 8.13, 1, 8.13)

  a1:a = fof(0.137, cpspch(k3) + k2, 500, 2, 60, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a2:a = fof(0.0488, cpspch(k3) + k2, 1050, 2, 70, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a3:a = fof(0.0381, cpspch(k3) + k2, 2250, 2, 110, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a4:a = fof(0.0259, cpspch(k3) + k2, 2450, 2, 120, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a5:a = fof(0.0183, cpspch(k3) + k2, 2750, 2, 130, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a6:a = fof(0.00916, cpspch(k3) + k2, 3500, 2, 140, 0.0001, 0.07, 0.107, 1120, 1, 19, dur)
  a7:a = fof(0.137, cpspch(k3) + k2, 500, 1, 150, 0.001, 0.07, 0.107, 1120, 1, 19, dur)

  a8:a = a1 + a2 + a3 + a4 + a5 + a6 + a7
  outall a8
endin

instr 15
  dur:i = p3
  k1:k = linseg:k(2, p3, 6)  // vib rate
  k2:k = oscil:k(2, k1, 1)   // vib

  k3:k = linseg:k(8.17, 2, 8.17, 0.1, 8.27, 0.5, 8.27, 0.1, 8.22, 1, 8.22, 0.1, 8.2, 0.5, 8.2, 0.1, 8.22, 1, 8.22, 0.1, 8.2, 1, 8.2)

  a1:a = fof(0.137, cpspch(k3) + k2, 500, 2, 60, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a2:a = fof(0.0488, cpspch(k3) + k2, 1050, 2, 70, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a3:a = fof(0.0381, cpspch(k3) + k2, 2250, 2, 110, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a4:a = fof(0.0259, cpspch(k3) + k2, 2450, 2, 120, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a5:a = fof(0.0183, cpspch(k3) + k2, 2750, 2, 130, 0.001, 0.07, 0.107, 1120, 1, 19, dur)
  a6:a = fof(0.00916, cpspch(k3) + k2, 3500, 2, 140, 0.0001, 0.07, 0.107, 1120, 1, 19, dur)
  a7:a = fof(0.137, cpspch(k3) + k2, 500, 1, 150, 0.001, 0.07, 0.107, 1120, 1, 19, dur)

  a8:a = a1 + a2 + a3 + a4 + a5 + a6 + a7
  outall a8
endin
</CsInstruments>
<CsScore>
f 0 1
f 0 2
f 0 3
f 0 4
f 0 5
f 0 6
f 0 7

i 14 0 7
i 15 0 7

e
</CsScore>
</CsoundSynthesizer>
