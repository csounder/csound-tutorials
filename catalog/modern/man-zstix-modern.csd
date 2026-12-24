<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zstix-modern.csd: Stix: a Handful of Sticks
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  damp:i = p4  // vary damping amount
  sig:a = stix(0.5, 0.01, 30, damp)
  outs sig * 0.42, sig * 0.42

endin
</CsInstruments>
<CsScore>
i 1 0 1 .3
i 1 + 1 >
i 1 + 1 >
i 1 + 1 .95

e
</CsScore>
</CsoundSynthesizer>
