<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-linsegb-modern.csd: Line Segments with Absolute Times
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1

  cps:k = cpspch(p4)
  env:k = linsegb:k(0, 0.25, 1, 1, 0)
  sig:a = poscil:a(env, cps, gSine)
  outs sig * 0.85, sig * 0.85

endin

instr 2  // scaling to duration

  cps:k = cpspch(p4)
  env:k = linseg:k(0, p3 * 0.25, 1, p3, 0)
  sig:a = poscil:a(env, cps, gSine)
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 1 7.00  // 1 sec, p3 fits exactly
i 1 2 2 7.00  // 2 sec, p3 truncated at 1 sec

i 2 4 1 7.00  // scales to duration
i 2 6 2 7.00  // of p3

e
</CsScore>
</CsoundSynthesizer>
