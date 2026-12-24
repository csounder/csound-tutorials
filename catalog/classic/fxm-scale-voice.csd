<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-scale-voice.csd: A Voice Pushed Up in Steps
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                ; the end
          event_i   "e", 0, 36
          endin

          instr     SpectralShift
aMic      diskin2   "fox.wav", 1, 0, 1  ; the live input
; settings for FFT
iFFTsize  =         512                 ; depending on the input
iOverlap  =         iFFTsize / 4
iWinSize  =         iFFTsize
iWinType  =         1                   ; von Hann
; FFT (resulting in a f-signal
fInput    pvsanal   aMic, iFFTsize, iOverlap, iWinSize, iWinType
; doing anything here: shift
kShiftFreq randomh   50, 150, 100, 3
kLowestFreq randomi   200, 1000, 1/5

fShift    pvshift   fInput, kShiftFreq, kLowestFreq
; and then back to time domain
aOut      pvsynth   fShift
          outs      (aOut*ampdb(+2))*.85, (aOut*ampdb(+2))*.85
          endin

          schedule  "SpectralShift", 0, 99999
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
