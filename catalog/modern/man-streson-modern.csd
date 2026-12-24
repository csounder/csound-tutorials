<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-streson-modern.csd: String Resonator
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  sig:a = diskin2:a("fox.wav", 1, 0, 1)

  kfr:k = p4
  fdbgain:i = 0.90

  astr:a = streson(sig, kfr, fdbgain)
  sig = clip(astr, 0, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 1 20
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . 1000
e
</CsScore>
</CsoundSynthesizer>
