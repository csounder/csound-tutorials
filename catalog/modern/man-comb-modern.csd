<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-comb-modern.csd: Comb
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gmix@global:a init 0

instr 1

  cps:k = expon:k(p5, p3, p4)
  sig:a = vco2(0.3, cps)
  outs sig * 0.36, sig * 0.36

  gmix = gmix + sig

endin

instr 99

  rvt:k = 3.5
  lpt:i = 0.1
  left:a = comb(gmix, rvt, lpt)
  right:a = comb(gmix, rvt, lpt * 0.2)
  outs left * 0.36, right * 0.36

  clear gmix  // clear mixer

endin
</CsInstruments>
<CsScore>
i 1 0 3   20  2000
i 1 5 .01 440 440

i 99 0 8
e
</CsScore>
</CsoundSynthesizer>
