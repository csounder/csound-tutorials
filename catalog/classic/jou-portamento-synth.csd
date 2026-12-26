<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-portamento-synth.csd: Basic Analog Synth 3: Portamento
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; VCO
gk1       init      .732      ; Amplitude, 0.001 to 20000
ired1     =         128
igreen1   =         255
iblue1    =         255

gk2       init      200       ; Frequency, 20 to 8000
ired1     =         255
igreen1   =         0
iblue1    =         0

gk3       init      0.5       ; Pulse width, 0.0001 to 1
ired1     =         255
igreen1   =         128
iblue1    =         0

; PORTAMENTO

gk4       init      0.001     ; Time, .001 to 1
ired1     =         0
igreen1   =         255
iblue1    =         0

; Check box, Portamento On/Off
gkbut1    init      0         ; Portamento

          zakinit   3, 5
          instr     1
; VCO
; if portamento unchecked use freq dial without glide
          if (gkbut1==0) then
a1        vco2      gk1, gk2, 2, gk3, 0, .5
          zawm      a1, 1, 1  ; write vco to zak space
          endif
; if portamento checked use glide
          if (gkbut1==1) then
kval      portk     gk2, gk4
a1        vco2      gk1, kval, 2, gk3, 0, .5
          zawm      a1, 1, 1  ; write vco to zak space
          endif
          endin

          instr     2
; AUDIO outs
asig      zarg      1, 1      ; read a-rate from zak space w/no extra gain
          outs      asig, asig
          zacl      0, 1      ; clear a-rate variables or they will increase and clip
          endin
</CsInstruments>
<CsScore>
i 1 0 40
i 2 0 40
e
</CsScore>
</CsoundSynthesizer>
