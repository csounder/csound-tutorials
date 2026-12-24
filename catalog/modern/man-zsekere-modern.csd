<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zsekere-modern.csd: Sekere
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  damp:i = p4  // vary damping amount
  sig:a = sekere(1, 0.01, 64, damp)
  outs sig * 0.55, sig * 0.55

endin
</CsInstruments>
<CsScore>
i 1 0 1 .1
i 1 + 1 .9
e
</CsScore>
</CsoundSynthesizer>
