<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-sixteen-spectral-echoes-modern.csd: Psychodelay
// Giorgio Zucco. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Psychodelay 1.0 by Giorgio Zucco (2011-2012)
// Csound5 plugin M4L
// Copyright (c) 2012 Giorgio Zucco,some rights reserved.
// www.csoundforlive.com

instr 1

  left:a = diskin2:a("fox.wav", 1, 0, 1)                  // the sound that goes in
  right:a = left

  fftsize:i = 1024

  fftin1:f = pvsanal(left, fftsize, 256, fftsize, 0)      // fft-analisi,left e right separati
  fftin2:f = pvsanal(right, fftsize, 256, fftsize, 0)

  buf1:i, kt1:k pvsbuffer fftin1, 3.5                     // 4-sec buffer
  buf2:i, kt2:k pvsbuffer fftin2, 4                       // 3-sec buffer

  rate1:k init 0.85
  rate2:k init 1.2
  rate3:k init 1.55
  rate4:k init 1.9
  rate5:k init 2.25
  rate6:k init 2.6
  rate7:k init 2.95
  rate8:k init 3.3
  rate9:k init 3.65
  rate10:k init 4.0
  rate11:k init 4.35
  rate12:k init 4.7
  rate13:k init 5.05
  rate14:k init 5.4
  rate15:k init 5.75
  rate16:k init 6.1

  maxdel1:k init 0.18
  maxdel2:k init 0.4
  maxdel3:k init 0.54
  maxdel4:k init 0.8
  maxdel5:k init 0.9
  maxdel6:k init 1.2
  maxdel7:k init 1.26
  maxdel8:k init 1.6
  maxdel9:k init 1.62
  maxdel10:k init 2.0
  maxdel11:k init 1.98
  maxdel12:k init 2.4
  maxdel13:k init 2.34
  maxdel14:k init 2.8
  maxdel15:k init 2.7
  maxdel16:k init 3.2

  iminrnd:k init 300                                      // Lowest band, 50 to 2000
  // valori random per range di frequenza massimo per pvsbufread
  // valore massimo = (sample rate) / 2

  hi1:k = randomi:k(iminrnd, (sr) / 8, rate1)
  hi2:k = randomi:k(iminrnd, (sr) / 8, rate2)
  hi3:k = randomi:k(iminrnd, (sr) / 8, rate3)
  hi4:k = randomi:k(iminrnd, (sr) / 8, rate4)
  hi5:k = randomi:k(iminrnd, (sr) / 8, rate5)
  hi6:k = randomi:k(iminrnd, (sr) / 8, rate6)
  hi7:k = randomi:k(iminrnd, (sr) / 8, rate7)
  hi8:k = randomi:k(iminrnd, (sr) / 8, rate8)
  hi9:k = randomi:k(iminrnd, (sr) / 8, rate9)
  hi10:k = randomi:k(iminrnd, (sr) / 8, rate10)
  hi11:k = randomi:k(iminrnd, (sr) / 8, rate11)
  hi12:k = randomi:k(iminrnd, (sr) / 8, rate12)
  hi13:k = randomi:k(iminrnd, (sr) / 8, rate13)
  hi14:k = randomi:k(iminrnd, (sr) / 8, rate14)
  hi15:k = randomi:k(iminrnd, (sr) / 8, rate15)
  hi16:k = randomi:k(iminrnd, (sr) / 8, rate16)

  fread1:f = pvsbufread(kt1 - maxdel1, buf1, 100 + iminrnd * 0.5, hi1) // 8 punti di lettura diversi
  fread2:f = pvsbufread(kt2 - maxdel2, buf2, 100 + iminrnd * 0.5, hi2)
  fread3:f = pvsbufread(kt1 - maxdel3, buf1, 100 + iminrnd * 0.5, hi3)
  fread4:f = pvsbufread(kt2 - maxdel4, buf2, 100 + iminrnd * 0.5, hi4)
  fread5:f = pvsbufread(kt1 - maxdel5, buf1, 100 + iminrnd * 0.5, hi5)
  fread6:f = pvsbufread(kt2 - maxdel6, buf2, 100 + iminrnd * 0.5, hi6)
  fread7:f = pvsbufread(kt1 - maxdel7, buf1, 100 + iminrnd * 0.5, hi7)
  fread8:f = pvsbufread(kt2 - maxdel8, buf2, 100 + iminrnd * 0.5, hi8)
  fread9:f = pvsbufread(kt1 - maxdel9, buf1, 100 + iminrnd * 0.5, hi9) // 8 punti di lettura diversi
  fread10:f = pvsbufread(kt2 - maxdel10, buf2, 100 + iminrnd * 0.5, hi10)
  fread11:f = pvsbufread(kt1 - maxdel11, buf1, 100 + iminrnd * 0.5, hi11)
  fread12:f = pvsbufread(kt2 - maxdel12, buf2, 100 + iminrnd * 0.5, hi12)
  fread13:f = pvsbufread(kt1 - maxdel13, buf1, 100 + iminrnd * 0.5, hi13)
  fread14:f = pvsbufread(kt2 - maxdel14, buf2, 100 + iminrnd * 0.5, hi14)
  fread15:f = pvsbufread(kt1 - maxdel15, buf1, 100 + iminrnd * 0.5, hi15)
  fread16:f = pvsbufread(kt2 - maxdel16, buf2, 100 + iminrnd * 0.5, hi16)

  fsall1:f = pvsmix(fread1, fread2)                       // mixa due componenti spettrali
  fsall2:f = pvsmix(fread3, fread4)
  fsall3:f = pvsmix(fread5, fread6)
  fsall4:f = pvsmix(fread7, fread8)
  fsall5:f = pvsmix(fread9, fread10)
  fsall6:f = pvsmix(fread11, fread12)
  fsall7:f = pvsmix(fread13, fread14)
  fsall8:f = pvsmix(fread15, fread16)

  out1:a = pvsynth(fsall1)                                // risintesi
  out2:a = pvsynth(fsall2)
  out3:a = pvsynth(fsall3)
  out4:a = pvsynth(fsall4)
  out5:a = pvsynth(fsall5)
  out6:a = pvsynth(fsall6)
  out7:a = pvsynth(fsall7)
  out8:a = pvsynth(fsall8)

  aL:a = sum:a(out1, out2, out3, out4)
  aR:a = sum:a(out5, out6, out7, out8)

  filter:k init 150                                       // High-pass, 20 to 2000

  cutoff:k = tonek(filter, 10)

  filt1:a = butterhp(aL, cutoff)
  filt2:a = butterhp(aR, cutoff)

  dry:k init 0.75                                         // Mix, 0 to 1
  drywet:k = tonek(dry, 10)
  onoff:k init 1

  if onoff=1 then
  busL:a = (filt1 * drywet) * 0.5 + left * (1 - drywet)
  busR:a = (filt2 * drywet) * 0.5 + right * (1 - drywet)

  elseif onoff=0 then
  busL = left
  busR = right
  endif

  outs busL, busR
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
