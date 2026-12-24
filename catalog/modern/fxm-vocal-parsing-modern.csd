<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-vocal-parsing-modern.csd: Vowels Here, Consonants There
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  fftsize:i = 2048
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  ain:a = soundin("sp_hellorcb.aif")
  fftin:f = pvsanal(ain, fftsize, overlap, winsize, winshape) // fft-analysis of the audio-signal
  center:k = pvscent:k(fftin)                             // spectral center

  CentroidPitchedThresh:i = 1200.
  CentroidNoiseThresh:i = 3000.

  if center != 0 then
  CentClip:k = limit:k(center, CentroidPitchedThresh, CentroidNoiseThresh)
  CentScalar:k = (CentClip - CentroidPitchedThresh) / (CentroidNoiseThresh - CentroidPitchedThresh)
  kNoiseMix:k = pow:k(CentScalar, 2)
  kVoiceMix:k = pow:k((1 - CentScalar), 2)
  endif

  aNoiseMix:a = interp(kNoiseMix)
  aVoiceMix:a = interp(kVoiceMix)

  outs (ain * aNoiseMix) * 0.85, (ain * aVoiceMix) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 18.411
</CsScore>
</CsoundSynthesizer>
