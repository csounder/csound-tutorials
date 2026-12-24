<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-glide-voice-modern.csd: A Voice Pushed Up Smoothly
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                               // the end
  event_i "e", 0, 36
endin

instr SpectralShift
  Mic:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // settings for FFT
  FFTsize:i = 512                        // depending on the input
  Overlap:i = FFTsize / 4
  WinSize:i = FFTsize
  WinType:i = 1                          // von Hann
  // FFT (resulting in a f-signal
  fInput:f = pvsanal(Mic, FFTsize, Overlap, WinSize, WinType)
  // doing anything here: shift
  ShiftFreq:k = randomi:k(50, 150, 1, 3)
  LowestFreq:k = randomi:k(200, 1000, 1 / 5)

  fShift:f = pvshift(fInput, ShiftFreq, LowestFreq)
  // and then back to time domain
  aOut:a = pvsynth(fShift)
  outs (aOut * ampdb(+3)) * 0.68, (aOut * ampdb(+3)) * 0.68
endin

schedule "SpectralShift", 0, 99999
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
