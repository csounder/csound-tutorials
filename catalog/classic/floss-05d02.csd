<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05d02.csd: Echoes of Echoes
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1                        ; a sine wave

          instr     1
; create an input signal
kEnv      loopseg   0.5, 0, 0, 0, 0.0005, 1, 0.1, 0, 1.9, 0  ; repeating envelope
kCps      randomh   400, 600, 0.5                            ; 'held' random values
aEnv      interp    kEnv                                     ; interpolate kEnv to create a-rate version
aSig      poscil    aEnv, kCps, giSine                       ; generate audio

; create a delay buffer
iFdback   =         0.5                                      ; this value defines the amount of delayed signal fed back into the delay buffer
aBufOut   delayr    0.3                                      ; read audio from end of 0.3s buffer
          delayw    aSig + (aBufOut*iFdback)                 ; write audio into buffer (mix in feedback signal)

; send audio to ther output (mix the input signal with the delayed signal)
          outall    (aSig + (aBufOut*0.2))*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
