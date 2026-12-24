<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-exciter-modern.csd: Exciter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                    // excited sound + original sound

  a1:a = diskin2:a("fox.wav", 1)
  a2:a = exciter(a1, 3000, 20000, 10, 10)  // generate uneven harmonics at maximum setting
  outs (a2 + a1) * 0.85, (a2 + a1) * 0.85
endin

instr 2                                    // original sound for comparison

  a1:a = diskin2:a("fox.wav", 1)
  outs a1 * 0.85, a1 * 0.85
endin

instr 3                                    // the effect of the excited sound only

  a1:a = diskin2:a("fox.wav", 1)
  a2:a = exciter(a1, 3000, 20000, 10, 10)  // generate uneven harmonics at maximum setting
  outs a2 * 0.85, a2 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 3
i 2 3 3
i 3 6 3
e
</CsScore>
</CsoundSynthesizer>
