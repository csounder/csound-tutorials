<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-harmonizer-modern.csd: A Voice in Triads
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                               // the end
  event_i "e", 0, 36
endin

instr Transpose
  Mic:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // settings for FFT
  FFTsize:i = 512                        // depending on the input
  Overlap:i = FFTsize / 4
  WinSize:i = FFTsize
  WinType:i = 1                          // von Hann
  // FFT (resulting in a f-signal
  fInput:f = pvsanal(Mic, FFTsize, Overlap, WinSize, WinType)
  // doing anything here: transpose
  fTransp1:f = pvscale(fInput, cent(-300))
  fTransp2:f = pvscale(fInput, cent(300))
  fTransp3:f = pvscale(fInput, cent(600))
  // and then back to time domain
  Out1:a = pvsynth(fTransp1)
  Out2:a = pvsynth(fTransp2)
  Out3:a = pvsynth(fTransp3)
  aOut:a = Out1 + Out2 + Out3
  outs aOut * ampdb(-6), aOut * ampdb(-6)
endin

schedule "Transpose", 0, 99999
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
