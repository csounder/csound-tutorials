<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gendy-2-modern.csd: Gendy through a Resonator
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, 0, .8, 0, 0, .3, 0, 0, 0, .1)

instr 1

  env:k = expseg:k(0.01, p3 * 0.1, 1, p3 * 0.8, 1, p3 * 0.1, 0.001)
  osc:k = oscil:k(0.1, 3 / p3, 1)
  seed 20120123
  dis:k = bexprnd:k(osc)
  num:k = linseg:k(3, p3 * 0.75, 10, p3 * 0.20, 12, p3 * 0.05, 5)
  sig:a = gendy:a(0.2, osc * 60, 6, 0.7, dis, 500 * env, 4800, 0.23, 0.3, 12, num)
  flt:a = resonz(sig, 1400, 400)
  aout:a = comb(env * flt * 0.1, 0.9, 0.1)
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
