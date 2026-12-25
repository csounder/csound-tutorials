<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-harmonized-modern.csd: Four Violas from One
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.11.5_harmonizer

instr 1

  sample:a = diskin2:a("BratscheMono.wav", 1, 0, 1)
  wintype:i = 1                                        // 0 = Hanning window
  fftin:f = pvsanal(sample, 4096, 256, 4096, wintype)  // fft-analysis of file

  // harmonizer
  fsig1:f = pvscale(fftin, 0.5)
  fsig2:f = pvscale(fftin, 1.2)
  fsig3:f = pvscale(fftin, 1.6)
  fsig4:f = pvscale(fftin, 3)

  out1:a = pvsynth(fsig1)                              // risintesi
  out2:a = pvsynth(fsig2)
  out3:a = pvsynth(fsig3)
  out4:a = pvsynth(fsig4)

  aharmon:a = sum:a(out1, out2, out3, out4)

  outall aharmon * 0.59
endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
