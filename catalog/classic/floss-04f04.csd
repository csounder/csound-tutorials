<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04f04.csd: Clouds from grain3
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by Iain McCurdy

; waveforms used for granulation
giSaw     ftgen     1, 0, 4096, 7, 0, 4096, 1
giSq      ftgen     2, 0, 4096, 7, 0, 2046, 0, 0, 1, 2046, 1
giTri     ftgen     3, 0, 4096, 7, 0, 2046, 1, 2046, 0
giPls     ftgen     4, 0, 4096, 7, 1, 200, 1, 0, 0, 4096-200, 0
giBuzz    ftgen     5, 0, 4096, 11, 20, 1, 1

; window function - used as an amplitude envelope for each grain
; (hanning window)
giWFn     ftgen     7, 0, 16384, 20, 2, 1

          instr     1
; random spline generates formant values in oct format
kOct      rspline   4, 8, 0.1, 0.5
; oct format values converted to cps format
kCPS      =         cpsoct(kOct)
; phase location is left at 0 (the beginning of the waveform)
kPhs      =         0
; formant(frequency) randomization and phase randomization are not used
kFmd      =         0
kPmd      =         1
; grain duration and density (rate of grain generation) created as random spline functions
kGDur     rspline   0.01, 0.2, 0.05, 0.2
kDens     rspline   10, 200, 0.05, 0.5
; maximum number of grain overlaps allowed. This is used as a CPU brake
iMaxOvr   =         1000
; function table for source waveform for content of the grain is randomized
; kFn will choose a different wavefrom from the five provided once every 10 seconds
kFn       randomh   1, 5.99, 0.1
; print info. to the terminal
aSig      grain3    kCPS, kPhs, kFmd, kPmd, kGDur, kDens, iMaxOvr, kFn, giWFn, 0, 0
          outall    aSig*0.06
          endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
