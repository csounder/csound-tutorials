<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsblur-modern.csd: Blur
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009

instr 1
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  Sfile:S = "fox.wav"
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, fftsize, overlap, winsize, winshape) // fft-analysis of the audio-signal
  fftblur:f = pvsblur(fftin, p4, 1)                       // blur
  aout:a = pvsynth(fftblur)                               // resynthesis
  outs aout * 0.85, aout * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 3   0
i 1 3 3   .1
i 1 6 3.5 .5
e
</CsScore>
</CsoundSynthesizer>
