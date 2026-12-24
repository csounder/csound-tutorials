<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-window-size-modern.csd: What the FFT Size Does
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                                   // pvsanal has no influence when there is no transformation of original sound

  fftsize:i = p4
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  Sfile:S = "fox.wav"
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, fftsize, overlap, winsize, winshape) // fft-analysis of the audio-signal
  fftblur:f = pvscale(fftin, p5)                          // scale
  aout:a = pvsynth(fftblur)                               // resynthesis
  outs aout * 0.85, aout * 0.85
endin
</CsInstruments>
<CsScore>
s
i 1 0 3 512  1  // original sound - ifftsize of pvsanal does not have any influence
i 1 3 3 1024 1  // even with different
i 1 6 3 2048 1  // settings

s
i 1 0 3 512  1.5  // but transformation - here a fifth higher
i 1 3 3 1024 1.5  // but with different settings
i 1 6 3 2048 1.5  // for ifftsize of pvsanal

e
</CsScore>
</CsoundSynthesizer>
