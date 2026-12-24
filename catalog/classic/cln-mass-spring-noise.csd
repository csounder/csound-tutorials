<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-mass-spring-noise.csd: A Mass and a Spring, Shaken by Noise
; Hans Mikelson. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Mass Spring Model
; Coded by Hans Mikelson April, 2000
; Mass Spring with Noise
          instr     1
idur      =         p3                  ; Duration
iamp      =         p4                  ; Amplitude
iks       =         p5                  ; Spring/Mass constant
idmp      =         p6                  ; Damping factor
ih        =         p7                  ; Diff eq step size

axs       init      0                   ; Mass spring starts at zero
avxs      init      0                   ; Not moving either

kdclck    linseg    0, .02, 1, idur-.04, 1, .02, 0 ; Declick envelope

arnd      rand      2, .5, 1            ; Generate noise

aaxs      =         -iks*axs+(arnd-1)   ; Update acceleration
avxs      =         idmp*avxs+aaxs*ih   ; Update velocity
axs       =         axs+avxs*ih         ; Update X location

aout      =         axs*iamp*kdclck*10  ; Apply amp envelope and declick

          outs      aout, aout          ; Output the sound
          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1
; Waveguide Flute with Mass Spring Fipple
;   Sta Dur Amp  K/Mass Damp   Step
i 1 0   2   .732 90     .99999 .005
i 1 +   .   .    100    .      .
i 1 .   .   .    120    .      .
i 1 .   .   .    150    .      .
</CsScore>
</CsoundSynthesizer>
