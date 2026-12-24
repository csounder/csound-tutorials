<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-loudest-voice.csd: The Louder, the Richer
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                ; the end
          event_i   "e", 0, 36
          endin

          instr     SpectralExtract
aMic      diskin2   "fox.wav", 1, 0, 1  ; the live input
; settings for FFT
iFFTsize  =         512                 ; depending on the input
iOverlap  =         iFFTsize / 4
iWinSize  =         iFFTsize
iWinType  =         1                   ; von Hann
; FFT (resulting in a f-signal
fInput    pvsanal   aMic, iFFTsize, iOverlap, iWinSize, iWinType
; doing anything here: extract a number of loudest bins
kRms      rms       aMic
kNumBins  =         dbamp(kRms)+20
kNumBins  limit     kNumBins, 1, 20

fExtract  pvstrace  fInput, kNumBins
; and then back to time domain
aOut      pvsynth   fExtract
; apply volume and output
          outs      aOut*ampdb(+1), aOut*ampdb(+1)
          endin

          schedule  "SpectralExtract", 0, 99999
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
