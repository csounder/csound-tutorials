<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tambourine-modern.csd: Tambourine
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  damp:i = p4
  sig:a = tambourine(0.8, 0.01, 30, damp, 0.4)
  outs sig * 0.33, sig * 0.33

endin
</CsInstruments>
<CsScore>
i 1 0 .2 0
i 1 + .2 >
i 1 + 1  .7
e
</CsScore>
</CsoundSynthesizer>
