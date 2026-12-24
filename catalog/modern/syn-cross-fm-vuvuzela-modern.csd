<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-cross-fm-vuvuzela-modern.csd: A Single Vuvuzela
// François Pinot. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  dur:i = p3
  amp:i = p4
  cps:i = p5
  frq1:i = p6
  frq2:i = p7
  ndx1:i = p8
  ndx2:i = p9
  fn1:i = p10
  fn2:i = p11
  env:k = linen:k(amp, 0.05, dur, 0.5)
  a1:a, a2:a crossfm frq1, frq2, ndx1, ndx2, cps, fn1, fn2
  outs a1 * env, a2 * env
endin
</CsInstruments>
<CsScore>
// sine wave

i 1 0 10 0.9 1 468.106 466.349 1.008 1.003 1 1
e
</CsScore>
</CsoundSynthesizer>
