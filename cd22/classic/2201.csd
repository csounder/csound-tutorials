<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2201.csd: Risset's Pulsating Harmonics
; Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SIMPLE OSCILLATOR WITH ENVELOPE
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
f1   0  8192  10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ; 20 equal harmonics

; ins  strt  dur  amp  fund    att  dec  func
i 1    0     25   .06  70      0.1  3.5  1
i 1    0     25   .06  70.025  0.1  3.5  1
i 1    0     25   .06  70.05   0.1  3.5  1
i 1    0     25   .06  70.075  0.1  3.5  1
i 1    0     25   .06  70.1    0.1  3.5  1
i 1    0     25   .06  70.125  0.1  3.5  1
i 1    0     25   .06  69.975  0.1  3.5  1
i 1    0     25   .06  69.95   0.1  3.5  1
i 1    0     25   .06  69.925  0.1  3.5  1
i 1    0     25   .06  69.9    0.1  3.5  1
i 1    0     25   .06  69.875  0.1  3.5  1
</CsScore>
</CsoundSynthesizer>
