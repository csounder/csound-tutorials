<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsarp2-modern.csd: Spectral Arpeggio, Second Example
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009
// additions by Menno Knevel 2021
instr 1
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1  // von-Hann window
  Sfile1:S = "fox.wav"
  in1:a = soundin(Sfile1)
  fftin:f = pvsanal(in1, fftsize, overlap, winsize, winshape)
  // make 3 independently moving accentuations in the spectrum
  bin1:k = linseg:k(0.05, p3 / 2, 0.05, p3 / 2, 0.05)
  farp1:f = pvsarp(fftin, bin1, 0.9, 10)
  bin2:k = linseg:k(0.075, p3 / 2, 0.1, p3 / 2, 0.075)
  farp2:f = pvsarp(fftin, bin2, 0.9, 10)
  bin3:k = linseg:k(0.02, p3 / 2, 0.03, p3 / 2, 0.04)
  farp3:f = pvsarp(fftin, bin3, 0.9, 10)
  // resynthesize and add them
  out1:a = pvsynth(farp1)
  out2:a = pvsynth(farp2)
  out3:a = pvsynth(farp3)
  // aout  =  aout1*.3 + aout2*.3 + aout3*.3
  outs out1 * 1 + out2 * 0.5, out2 * 0.5 + out3 * 0.3
endin
</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
