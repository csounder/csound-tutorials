<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2202.csd: Pulsating Harmonics, High Partials
; Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2                 ; SIMPLE OSCILLATOR WITH ENVELOPE
; BLOCK INITIALIZATION
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifreq     =         p5                ; FREQUENCY
iatt      =         p6                ; ATTACK
idec      =         p7                ; DECAY
ifunc     =         p8                ; FUNCTION TABLE
kenv      linen     iamp,iatt,idur,idec ; ENVELOPE
aout      oscili    kenv,ifreq,ifunc  ; OSCILLATOR
          outall    aout
          endin
</CsInstruments>
<CsScore>
f2   0  8192  10 .05 .1 .15 .2 .25 .3 .35 .4 .45 .5 .55 .6 .65 .7 .75 .8 .85 .9 .95 1 ; 20 harmonics, the higher ones stronger

; ins  strt  dur  amp  fund    att  dec  func
i 2    0     25   .06  70      0.1  3.5  2
i 2    0     25   .06  70.025  0.1  3.5  2
i 2    0     25   .06  70.05   0.1  3.5  2
i 2    0     25   .06  70.075  0.1  3.5  2
i 2    0     25   .06  70.1    0.1  3.5  2
i 2    0     25   .06  70.125  0.1  3.5  2
i 2    0     25   .06  69.975  0.1  3.5  2
i 2    0     25   .06  69.95   0.1  3.5  2
i 2    0     25   .06  69.925  0.1  3.5  2
i 2    0     25   .06  69.9    0.1  3.5  2
i 2    0     25   .06  69.875  0.1  3.5  2
</CsScore>
</CsoundSynthesizer>
