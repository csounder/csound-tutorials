<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-pvsfilter-modern.csd: Filter One Spectrum with Another
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0.5, 0.7, 0.1, 0.8, 0.2)

instr 1

  fftsize:i = 1024
  wtype:i = 1                                    // cleaner with hanning window
  kfr:k = line:k(500, p3, 1000)                  // oscil frequency
  depth:k = linseg:k(1, p3 / 2, 0.5, p3 / 2, 1)  // filter depth
  amp:i = 5                                      // oscil amp

  sig1:a, sig2:a soundin "hamlet-stereo.aif"
  fill:a = oscil:a(amp, kfr, 1, 0)
  filr:a = oscil:a(amp, kfr, 1, 0.5)

  fsigl:f = pvsanal(sig1, fftsize, fftsize / 4, fftsize, wtype)
  ffill:f = pvsanal(fill, fftsize, fftsize / 4, fftsize, wtype)
  ftpsl:f = pvsfilter(fsigl, ffill, depth)
  tpsl:a = pvsynth(ftpsl)

  fsigr:f = pvsanal(sig2, fftsize, fftsize / 4, fftsize, wtype)
  ffilr:f = pvsanal(filr, fftsize, fftsize / 4, fftsize, wtype)
  ftpsr:f = pvsfilter(fsigr, ffilr, depth)
  tpsr:a = pvsynth(ftpsr)

  outs tpsl * 2.8, tpsr * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 7
</CsScore>
</CsoundSynthesizer>
