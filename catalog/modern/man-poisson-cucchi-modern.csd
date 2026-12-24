<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-poisson-cucchi-modern.csd: Poisson, a Musical Example
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 0, 1, 1)
Tab10@global:i = ftgen(10, 0, 24, -2, 8.00, 8.01, 8.02, 8.03, 8.04, 8.05, 8.06, 8.07, 8.08, 8.09, 8.10, 8.11, 9.00, 9.01, 9.02, 9.03, 9.04, 9.05, 9.06, 9.07, 9.08, 9.09, 9.10, 9.11)

instr 1

  lambda1:k = linseg:k(p4, p3, p5)
  index:k = poisson:k(lambda1)

  lambda2:k = linseg:k(p6, p3, p7)
  trigfreq:k = poisson:k(lambda2)

  sig:k = poscil:k(1, trigfreq)
  trig:k = trigger(sig, 0, 0)

  schedkwhen trig, 0, 20, 10, 0, 0.2, index, 10

endin

instr 10

  cnt:k = p4
  kpc:k = table:k(cnt, p5)
  cps:k = cpspch(kpc)

  sig1:a = oscil:a(0.5, cps, 1)

  envelope:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)

  sig1 = sig1 * envelope
  outs sig1, sig1

endin
</CsInstruments>
<CsScore>
i 1 0 30 0 23 2 17

e
</CsScore>
</CsoundSynthesizer>
