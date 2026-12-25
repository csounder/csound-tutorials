<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-grain2-row-modern.csd: From Tone to Dust with grain2
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.9.2_grain2.csd

gsine@global:i = ftgen(1, 0, 8192, 10, 1, 0.6, 0.3)
hanning:i = ftgen(2, 0, 8192, -20, 2)  // Hanning
barlett:i = ftgen(3, 0, 8192, -20, 3)  // Bartlett (Triangle)

instr 1

  cps:k = p5                           // grain freq
  fmd:k = p6                           // variazione random in Hz.
  gdur:k = p7                          // durata dei grani in secondi
  ovrlp:i = 1                          // numero di grani sovrapposti
  kfn:k = 1                            // grain waveform
  wfn:i = 1                            // inviluppo a1

  a1:a = grain2(cps, fmd, gdur, ovrlp, kfn, wfn)

  // random pan
  kpan:k = jspline:k(1, 2, 10)
  aL:a, aR:a pan2 a1, kpan

  declick:a = linseg:a(0, 0.01, 1, p3 - 0.05, 1, 0.04, 0, 1, 0)

  outs ((aL * declick) * p4) * 8.5, ((aR * declick) * p4) * 8.5

endin
</CsInstruments>
<CsScore>
i 1 0 5 .1 220 1 1
s
i 1 0 5 .1 220 20 .5
s
i 1 0 5 .1 220 40 .1
s
i 1 0 5 .1 220 60 .08
s
</CsScore>
</CsoundSynthesizer>
