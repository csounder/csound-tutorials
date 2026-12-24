<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zcabasa-modern.csd: Cabasa
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  num:i = p4
  damp:i = p5
  sig:a = cabasa(0.9, 0.01, num, damp)
  outs sig * 0.83, sig * 0.83

endin
</CsInstruments>
<CsScore>
i 1 1 1 48   .95
i 1 + 1 1000 .5

e
</CsScore>
</CsoundSynthesizer>
