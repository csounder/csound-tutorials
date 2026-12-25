<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-chorus-voices.csd: Virtual Sound: Chorus in Two Ways
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; chorus.orc
          instr     1
idel      =         .02  ; delay in seconds
a1        soundin   "virtualsound_voice.wav"
ar0       delayr    idel
; delayw stands after the taps
; randi/deltapi pair n.1
k1        randi     idel/2, 3, 1
ar1       deltapi   idel/2+k1
; randi/deltapi pair  n.2
k2        randi     idel/2, 3.5, .5
ar2       deltapi   idel/2+k2
; randi/deltapi pair  n.3
k3        randi     idel/2, 2.9, .3
ar3       deltapi   idel/2+k3
; randi/deltapi pair  n.4
k4        randi     idel/2, 2.1, .1
ar4       deltapi   idel/2+k4
          delayw    a1
; final mix
aout      =         ar1+ar2+ar3+ar4
          outall    (aout/4)*2.4
          endin

          instr     2
idel      =         20   ; delay in milliseconds
a1        soundin   "virtualsound_voice.wav"
; randi/deltapi pair n.1
k1        randi     idel/2, 3, 1
ar1       vdelay    a1, idel/2+k1, 1000
; randi/deltapi pair n.2
k2        randi     idel/2, 3.5, .5
ar2       vdelay    a1, idel/2+k2, 1000
; randi/deltapi pair n.3
k3        randi     idel/2, 2.9, .3
ar3       vdelay    a1, idel/2+k3, 1000
; randi/deltapi pair n.4
k4        randi     idel/2, 2.1, .1
ar4       vdelay    a1, idel/2+k4, 1000
; final mix
aout      =         ar1+ar2+ar3+ar4
          outall    (aout/4)*2.4
          endin
</CsInstruments>
<CsScore>
; chorus.sco
f 1 0 4096 10 1
i 1 0 5
i 2 6 5
</CsScore>
</CsoundSynthesizer>
