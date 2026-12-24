<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gendyx-2-modern.csd: Gendy with Moving Curves
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  setksmps 1
  env:k = expseg:k(0.001, p3 * 0.05, 0.5, p3 * 0.9, 0.5, p3 * 0.05, 0.001)
  kc1:k = linseg:k(1, p3 / 2, 12, p3 / 2, 3)
  kc2:k = random:k(0, 4)
  seed 20120124
  sig:a = gendyx:a(env, 1, 3, 0.7, 0.8, 120, 4300, 0.2, 0.7, kc1, kc2, 12, kc1)
  aout:a = dcblock(sig)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
