<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-clfilt-row-modern.csd: Butterworth, Chebyshev, Elliptic
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.6.15_clfilt

instr 1

  a1:a, a2:a diskin2 "loop2.wav", 1, 0, 1

  freq:k = p4  // frequenza di taglio
  type:i = p5  // 0 = lowpass,1 = highpass
  npol:i = p6  // numero di poli (2 a 80)

  // 0 for Butterworth
  // 1 for Chebyshev Type I
  // 2 for Chebyshev Type II

  kind:i = p7  // tipo di filtro

  filt1:a = clfilt(a1, freq, type, npol, kind)
  filt2:a = clfilt(a2, freq, type, npol, kind)

  outs filt1, filt2

endin
</CsInstruments>
<CsScore>
// lowpass Butterworth (10 poli)
i 1 0 4 2000 0 10 0
s
// lowpass Chebyshev Type I
i 1 0 4 2000 0 10 1
s
// lowpass Chebyshev Type II
i 1 0 4 2000 0 10 2
s
// highpass Butterworth (10 poli)
i 1 0 4 1000 1 10 0
s
// highpass Chebyshev Type I
i 1 0 4 1000 1 10 1
s
// highpass Chebyshev Type II
i 1 0 4 1000 1 10 2
s
</CsScore>
</CsoundSynthesizer>
