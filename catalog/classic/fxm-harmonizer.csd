<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-harmonizer.csd: A Voice in Triads
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                ; the end
          event_i   "e", 0, 36
          endin

          instr     Transpose
aMic      diskin2   "fox.wav", 1, 0, 1  ; the live input
; settings for FFT
iFFTsize  =         512                 ; depending on the input
iOverlap  =         iFFTsize / 4
iWinSize  =         iFFTsize
iWinType  =         1                   ; von Hann
; FFT (resulting in a f-signal
fInput    pvsanal   aMic, iFFTsize, iOverlap, iWinSize, iWinType
; doing anything here: transpose
fTransp1  pvscale   fInput, cent(-300)
fTransp2  pvscale   fInput, cent(300)
fTransp3  pvscale   fInput, cent(600)
; and then back to time domain
aOut1     pvsynth   fTransp1
aOut2     pvsynth   fTransp2
aOut3     pvsynth   fTransp3
aOut      =         aOut1 + aOut2 + aOut3
          outs      aOut*ampdb(-6), aOut*ampdb(-6)
          endin

          schedule  "Transpose", 0, 99999
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
