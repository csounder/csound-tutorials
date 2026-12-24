<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-loudest-voice-modern.csd: The Louder, the Richer
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                               // the end
  event_i "e", 0, 36
endin

instr SpectralExtract
  Mic:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // settings for FFT
  FFTsize:i = 512                        // depending on the input
  Overlap:i = FFTsize / 4
  WinSize:i = FFTsize
  WinType:i = 1                          // von Hann
  // FFT (resulting in a f-signal
  fInput:f = pvsanal(Mic, FFTsize, Overlap, WinSize, WinType)
  // doing anything here: extract a number of loudest bins
  kRms:k = rms(Mic)
  NumBins:k = dbamp(kRms) + 20
  NumBins = limit:k(NumBins, 1, 20)

  fExtract:f = pvstrace(fInput, NumBins)
  // and then back to time domain
  aOut:a = pvsynth(fExtract)
  // apply volume and output
  outs aOut * ampdb(+1), aOut * ampdb(+1)
endin

schedule "SpectralExtract", 0, 99999
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
