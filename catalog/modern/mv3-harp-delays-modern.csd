<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-harp-delays-modern.csd: A Harp in Many Delays
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.11.9_spectral delay2

instr 1

  left:a, right:a diskin2 "slowharp.wav", 1, 0, 1

  fftin1:f = pvsanal(left, 4092, 256, 4092, 0)       // fft-analisi,left e right separati
  fftin2:f = pvsanal(right, 4092, 256, 4092, 0)

  buf1:i, kt1:k pvsbuffer fftin1, 4                  // 4-sec buffer
  buf2:i, kt2:k pvsbuffer fftin2, 3                  // 3-sec buffer

  // ksig randomh kmin,kmax,rate
  del1:k = randomh:k(0.05, 1, 1)                     // valori random per ritardi
  del2:k = randomh:k(0.1, 1.2, 2)
  del3:k = randomh:k(0.5, 1.4, 3)
  del4:k = randomh:k(0.1, 2, 4)
  del5:k = randomh:k(0.1, 2.2, 5)
  del6:k = randomh:k(0.1, 2.4, 6)
  del7:k = randomh:k(0.1, 2.5, 7)
  del8:k = randomh:k(0.1, 2.6, 8)

  iminrnd:k = 2000                                   // valore base range
  // valori random per range di frequenza massimo per pvsbufread
  // valore massimo = (sample rate) / 2

  hi1:k = randomi:k(iminrnd, (sr) / 2, 1)
  hi2:k = randomi:k(iminrnd, (sr) / 2, 2)
  hi3:k = randomi:k(iminrnd, (sr) / 2, 3)
  hi4:k = randomi:k(iminrnd, (sr) / 2, 4)
  hi5:k = randomi:k(iminrnd, (sr) / 2, 5)
  hi6:k = randomi:k(iminrnd, (sr) / 2, 6)
  hi7:k = randomi:k(iminrnd, (sr) / 2, 7)
  hi8:k = randomi:k(iminrnd, (sr) / 2, 8)

  fread1:f = pvsbufread(kt1 - del1, buf1, 500, hi1)  // 8 punti di lettura diversi
  fread2:f = pvsbufread(kt2 - del2, buf2, 500, hi2)
  fread3:f = pvsbufread(kt1 - del3, buf1, 500, hi3)
  fread4:f = pvsbufread(kt2 - del4, buf2, 500, hi4)
  fread5:f = pvsbufread(kt1 - del5, buf1, 500, hi5)
  fread6:f = pvsbufread(kt2 - del6, buf2, 500, hi6)
  fread7:f = pvsbufread(kt1 - del7, buf1, 500, hi7)
  fread8:f = pvsbufread(kt2 - del8, buf2, 500, hi8)

  fsall1:f = pvsmix(fread1, fread2)                  // mixa due componenti spettrali
  fsall2:f = pvsmix(fread3, fread4)
  fsall3:f = pvsmix(fread5, fread6)
  fsall4:f = pvsmix(fread7, fread8)

  out1:a = pvsynth(fsall1)                           // risintesi
  out2:a = pvsynth(fsall2)
  out3:a = pvsynth(fsall3)
  out4:a = pvsynth(fsall4)

  aL:a = sum:a(out1, out2)
  aR:a = sum:a(out3, out4)

  outs (aL * 0.6 + left * 0.6) * 0.7, (aR * 0.6 + right * 0.6) * 0.7 // segnale iniziale + spectral delay
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
