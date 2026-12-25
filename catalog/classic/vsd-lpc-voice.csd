<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-lpc-voice.csd: Virtual Sound: Linear Prediction
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; lpc1.orc
          instr     1
ktimpnt   line      0, p3, 3          ; read the entire analysis file through
krmsr, krmso, kerr, kcps lpread    ktimpnt, "sing.lpc"
; if kerr < 0.3 then we should use a voiced (harmonic) sound     ; source, else we should use an unvoiced sound source (white     ; noise)
          if kerr < .3 kgoto vocal    ; if true jump to "vocal"
aecc      rand      krmso             ; else generate noise excitation
          kgoto okecc                 ; and jump to the "okecc"
vocal:
aecc      oscil     krmso, kcps, 2    ; voiced (harmonic) excitation
okecc:
aout      lpreson   aecc              ; resynthesis
          outall    (aout*.01)/50412  ; it is useful to scale the output to avoid possible ;saturation
          endin
</CsInstruments>
<CsScore>
; lpc1.sco
; create a function table with 20 harmonic components (for voiced excitation)
f 2 0 4096 10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
i 1 0   3
i 1 3.2 6
</CsScore>
</CsoundSynthesizer>
