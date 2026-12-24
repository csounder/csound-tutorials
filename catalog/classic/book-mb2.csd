<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-mb2.csd: Pulsating Harmonics, the High Ones
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MB2.ORC       Simple oscillator with envelope
; Produces RISSET'S pulsating harmonics
; (c) Rajmil Fischman, 1997

          instr     2
; ; PARAMETER LIST
; p4: AMPLITUDE
; p5: FUNDAMENTAL
; p6: ATTACK
; p7: DECAY
; p8: FUNCTION
; ; BLOCK INITIALIZATION
idur      =         p3                      ; DURATION
iamp      =         p4                      ; AMPLITUDE
ifreq     =         p5                      ; FREQUENCY
iatt      =         p6                      ; ATTACK
idec      =         p7                      ; DECAY
ifunc     =         p8                      ; FUNCTION TABLE
kenv      linen     iamp, iatt, idur, idec  ; ENVELOPE
aout      oscili    kenv, ifreq, ifunc      ; OSCILLATOR
          outall    aout
          endin
</CsInstruments>
<CsScore>
;  MB2.SC   Produces pulsating harmonics with emphasis on high frequencies.
; (c) Rajmil Fischman, 1997
; Generating function
f 2 0 8192 10 .05 .1 .15 .2 .25 .3 .35 .4 .45 .5 .55 .6 .65 .7 .75 .8 .85 .9 .95 1
;             p3   p4    p5      p6     p7     p8
; instr start dur amp   fund   attack decay function
i 2     0     25  .0916 70     0.1    3.5   2
i 2     .     .   .     70.025 .      .     .
i 2     .     .   .     70.05  .      .     .
i 2     .     .   .     70.075 .      .     .
i 2     .     .   .     70.1   .      .     .
i 2     .     .   .     70.125 .      .     .
i 2     .     .   .     69.975 .      .     .
i 2     .     .   .     69.95  .      .     .
i 2     .     .   .     69.925 .      .     .
i 2     .     .   .     69.9   .      .     .
i 2     .     .   .     69.875 .      .     .
e
</CsScore>
</CsoundSynthesizer>
