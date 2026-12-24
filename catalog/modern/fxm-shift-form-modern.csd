<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-shift-form-modern.csd: Higher without Mickey Mouse
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  Sfile:S = "fox.wav"
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, fftsize, overlap, winsize, winshape) // fft-analysis of the audio-signal
  fftblur:f = pvscale(fftin, p4, p5, p6)                  // scale
  aout:a = pvsynth(fftblur)                               // resynthesis
  outall aout * 0.35

endin
</CsInstruments>
<CsScore>
i 1 0 3 1   0 1  // original sound
i 1 3 3 1.5 0 2  // fifth higher without ...
i 1 6 3 1.5 1 2  // ... and with different ...
i 1 9 3 1.5 2 5  // ... kinds of formant preservation
e
</CsScore>
</CsoundSynthesizer>
