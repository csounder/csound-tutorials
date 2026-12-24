<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-combinv-modern.csd: Inverse Comb
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  cps:k = expon:k(p5, p3, p4)
  sig:a = oscil3:a(0.3, cps)
  rvt:k = 3.5
  lpt:i = 0.1
  left:a = combinv(sig, rvt, lpt)
  outs left, sig

endin
</CsInstruments>
<CsScore>
i 1 0 3 20 2000
e
</CsScore>
</CsoundSynthesizer>
