<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-xadsr-modern.csd: ADSR with Exponential Curves
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  att:i = p5
  dec:i = p6
  slev:i = p7
  rel:i = p8

  env:k = xadsr:k(att, dec, slev, rel)
  cps:k = cpspch(p4)  // frequency

  sig:a = vco2(env * 0.8, cps)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 1 7.00 .0001 1  .01 .001  // short attack
i 1 2 1 7.02 1     .5 .01 .001  // long attack
i 1 4 2 6.09 .0001 1  .1  .7  // long release

e
</CsScore>
</CsoundSynthesizer>
