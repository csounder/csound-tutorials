<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-flanger-basic.csd: Virtual Sound: The First Flanger
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; flanger.orc
          instr     1
idel      =         .008                      ; delay time
a1        soundin   "virtualsound_voice.wav"  ; input sound
k1        oscil     idel/2, .2, 1             ; oscillator to control the delay time

; variable delay
a0        delayr    idel
ar1       deltapi   idel/2+k1
          delayw    a1
; fixed delay
ar        delayr    idel/2
          delayw    a1
; variable+fixed
aout      =         ar+ar1
          outall    (aout/2)*2.7
          endin
</CsInstruments>
<CsScore>
; flanger.sco
f 1 0 4096 10 1
i 1 0 5
</CsScore>
</CsoundSynthesizer>
