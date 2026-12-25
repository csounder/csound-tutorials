<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-narrow-band.csd: A Whistle out of Noise
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.8_Bandpass filter

gk1       init      0     ; Play
gk2       init      0     ; Stop
gk3       init      0     ; Exit

; flbox value for FLslider

gkfreq    init      4000  ; filter freq, 100 to 20000
gkband    init      10    ; bandpass, 1 to 400

; valori iniziali

; rumore bianco filtrato
          instr     1

a1        rand      1
afilt     butterbp  a1, gkfreq, gkband
          outall    afilt*17

          endin

          instr     2
          exitnow
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
