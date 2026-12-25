<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-three-eq-modern.csd: Boost Three Bands
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.6.13_eqfil

instr 1         // suono originale

  a1:a, a2:a diskin2 "loop2.wav", 1, 0, 1
  outs a1 * 0.7, a1 * 0.7

endin

instr 2         // suono equalizzato

  a1:a, a2:a diskin2 "loop2.wav", 1, 0, 1

  kcf:k = p4    // frequenza centrale
  kbw:k = p5    // notch banda
  kgain:k = p6  // notch gain

  aeq:a = eqfil(a1, kcf, kbw, kgain)
  outs aeq * 0.7, aeq * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 4  // suono originale
s
i 2 0 4 200 200 3
s
i 2 0 4 600 100 6
s
i 2 0 4 1200 2000 3
s
i 2 0 4 100 50 4
s
</CsScore>
</CsoundSynthesizer>
