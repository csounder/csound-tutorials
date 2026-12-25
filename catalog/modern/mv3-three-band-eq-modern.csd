<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-three-band-eq-modern.csd: Three Bands at Once
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.6.14_eq_3band

instr 1         // suono equalizzato

  a1:a, a2:a diskin2 "loop2.wav", 1, 0, 1

  kcf:k = p4    // frequenza centrale
  kbw:k = p5    // notch banda
  kgain:k = p6  // notch gain

  cf2:k = p7
  bw2:k = p8
  gain2:k = p9

  cf3:k = p10
  bw3:k = p11
  gain3:k = p12

  eq1:a = eqfil(a1, kcf, kbw, kgain)
  eq2:a = eqfil(a1, cf2, bw2, gain2)
  eq3:a = eqfil(a1, cf3, bw3, gain3)

  aeq:a = sum:a(eq1, eq2, eq3)

  outs aeq * 0.2, aeq * 0.2

endin
</CsInstruments>
<CsScore>
i 1 0 4 3200 1000 3 100 1000 3 1400 1000 3
s
i 1 0 4 400 1000 3 1000 100 5 200 1000 4
s
i 1 0 4 2400 1000 3 1000 2000 6 100 1000 4
s
</CsScore>
</CsoundSynthesizer>
