<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-centroid.csd: The Center of a Spectrum
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

giSine    ftgen     0, 0, 4096, 10, 1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

irefrtm   =         p4                                          ; time for generating new values for the spectral centroid
ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window
; Sfile =  "flute-C-octave0.wav"
Sfile     =         "fox.wav"
ain       soundin   Sfile
fftin     pvsanal   ain, ifftsize, ioverlap, iwinsize, iwinshape ; fft-analysis of the audio-signal
ktrig     metro     1 / irefrtm

          if ktrig == 1 then
kcenter   pvscent   fftin                                       ; spectral center
          endif

aout      oscil     .2, kcenter, giSine
          outall    aout*4.2

          endin
</CsInstruments>
<CsScore>
i 1 0 2.757 .3
i 1 3 2.757 .05
i 1 6 2.757 .005
i 1 9 2.757 .001
e
</CsScore>
</CsoundSynthesizer>
