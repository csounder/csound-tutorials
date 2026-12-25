<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-guitar-two-delays-modern.csd: Two Bands, Two Delays
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Esempio Cap.11.8_spectral delay1

instr 1

  sample:a = diskin2:a("guitar.wav", 1, 0, 1)

  fftin:f = pvsanal(sample, 1024, 256, 1024, 1)      // fft-analisi

  buf1:i, kt1:k pvsbuffer fftin, 1                   // quattro buffer di fftin

  fread1:f = pvsbufread(kt1 - 0.2, buf1, 100, 2000)  // lettura buffer con tempi diversi
  fread2:f = pvsbufread(kt1 - 0.3, buf1, 300, 5000)

  out1:a = pvsynth(fread1)                           // risintesi
  out2:a = pvsynth(fread2)

  outs out1 + sample * 0.5, out2 + sample * 0.5      // suono iniziale + buffer
endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
