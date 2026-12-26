<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-pitch-wheel-synth.csd: Basic Analog Synth 2: Pitch Wheel and Filter Wheel
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Roller, pitch
gkpitch   init      4                   ; , 2 to 6
ired1     =         128
igreen1   =         255
iblue1    =         255

; Check box, pitch

gkbut1    init      0                   ; pitch

; Roller, mod
gkmod     init      6000                ; , 20 to 8000
ired1     =         0
igreen1   =         255
iblue1    =         0

; Check box, mod

gkbut2    init      0                   ; mod

; VCO

gk5       init      1.14                ; Amplitude, 0.001 to 1

ired1     =         128
igreen1   =         255
iblue1    =         255

; gk6,ih6  FLknob  "Freq", 0.001, sr/2, -1, 1, -1,55, 135, 45
gk6       init      200                 ; Frequency, 20 to 8000
ired1     =         255
igreen1   =         0
iblue1    =         0

gk7       init      0.5                 ; Pulse width, 0.0001 to 1

ired1     =         0
igreen1   =         255
iblue1    =         0

; VCF Moogvcf

gk9       init      .7                  ; Resonance, 0.0001 to 1

ired1     =         255
igreen1   =         255
iblue1    =         0

          zakinit   3, 5

          instr     1
; VCO w/PITCH wheel

gkpitch2  init      0
gkoct     =         octcps(gk6)         ; convert cps to octptdecimal

; if pitch wheel unchecked use reg freq dial
          if (gkbut1==0) then
a1        vco2      gk5, gk6, 2, gk7, 0, .5
          zawm      a1, 1, 1            ; write vco to zak space
          endif
; if mod wheel checked use 2-octave pitch variation
          if (gkbut1==1) then
          if (gkpitch >= 4) then
gkpitch2  =         (gkpitch % 4) * -1  ; invert pitch wheel
          elseif (gkpitch < 4) then
gkpitch2  =         4 - (gkpitch % 4)
          endif
a1        vco2      gk5, cpsoct(gkoct + gkpitch2), 2, gk7, 0, .5
          zawm      a1, 1, 1            ; write vco + lfo to zak space
          endif
          endin

          instr     2
; VCF w/MOD wheel
; filter-cutoff frequency
ifco      =         2000

gkmod2    init      0
a2        zar       1                   ; read za variable 1

; if mod wheel unchecked use set i-rate cutoff freq
          if (gkbut2==0) then
a3        moogvcf2  a2, ifco, gk9       ; gk9 is resonance
          zawm      a3, 2, 0            ; write VCF a-rate output to zak space
          endif
; if mod wheel checked use mod wheel k-rate cutoff freq
          if (gkbut2==1) then
gkmod2    =         (gkmod * -1) + (8200) ; invert mod wheel
a3        moogvcf2  a2, gkmod2, gk9
          zawm      a3, 2, 0
          endif
          endin

          instr     3
; AUDIO outs

asig      zarg      2, 1                ; read a-rate from zak space w/no extra gain
          outs      asig, asig

          zacl      0, 1                ; clear a-rate variables or they will increase and clip

          endin
</CsInstruments>
<CsScore>
i 1 0 36
i 2 0 36
i 3 0 36
e
</CsScore>
</CsoundSynthesizer>
