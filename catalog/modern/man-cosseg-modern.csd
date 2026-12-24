<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-cosseg-modern.csd: Cosine Segments
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1

  cps:k = cpspch(p4)
  env:k = cosseg:k(0, 0.25, 1, 0.75, 0)  // together = 1 sec
  sig:a = poscil:a(env, cps, gSine)
  outs sig * 0.85, sig * 0.85

endin

instr 2                                  // scaling to duration

  cps:k = cpspch(p4)
  env:k = cosseg:k(0, p3 * 0.25, 1, p3 * 0.75, 0)
  sig:a = poscil:a(env, cps, gSine)
  outs sig * 0.85, sig * 0.85

endin

instr 3                                  // with negative value

  cps:k = cpspch(p4)
  env:a = cosseg:a(0, 0.1, 1, 0.5, -0.9, 0.4, 0)
  sig:a = poscil:a(env, cps, gSine)
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 1 7.00  // 1 sec, p3 fits exactly
i 1 2 2 7.00  // 2 sec, p3 truncated at 1 sec

i 2 4 1 7.00  // scales to duration
i 2 6 2 7.00  // of p3

i 3 9 2 7.00
e
</CsScore>
</CsoundSynthesizer>
