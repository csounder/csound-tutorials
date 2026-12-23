<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1802.csd: Tape Transform and Structured Transform
; Michael A. Casey. From The Csound Book, CD-ROM chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A SUNG VOWEL: EXCITATION E THROUGH THE FORMANTS S
iexc      =         p4                ; T1, TRANSFORMS THE EXCITATION
iform     =         p5                ; T2, TRANSFORMS THE FORMANTS
kjit      randi     .01, 3
kvib      oscil     .01, 5.2*iexc, 1
kcps      linseg    110, p3*.3, 131, p3*.3, 123, p3*.4, 98
kcps      =         kcps*iexc*(1+kvib+kjit)
aexc      buzz      1, kcps, int(8000/(kcps+20)), 1
kmorph    linseg    0, p3*.35, 0, p3*.3, 1, p3*.35, 1
; THE FORMANTS MOVE FROM A TO I
a1        reson     aexc, (700+(300-700)*kmorph)*iform, 80*iform, 1
a2        reson     aexc, (1200+(2200-1200)*kmorph)*iform, 100*iform, 1
a3        reson     aexc, (2600+(3000-2600)*kmorph)*iform, 150*iform, 1
a4        reson     aexc, 3500*iform, 200*iform, 1
asig      =         a1+a2*.5+a3*.3+a4*.15
kenv      linen     p6, .05*p3, p3, .1*p3
          outall    asig*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; THE ORIGINAL
; ins  strt  dur  excit  formant  amp
i 1    0     1.8  1      1        5

; TAPE TRANSFORM: PITCH, FORMANTS AND SPEED TOGETHER, THE MUNCHKIN EFFECT
; ins  strt  dur  excit  formant  amp
i 1    2.3   1.2  1.5    1.5      5

; STRUCTURED TRANSFORM: ONLY THE EXCITATION
; ins  strt  dur  excit  formant  amp
i 1    4     1.8  1.5    1        5

; ONLY THE FORMANTS
; ins  strt  dur  excit  formant  amp
i 1    6.3   1.8  1      1.5      5

; TAPE TRANSFORM DOWN
; ins  strt  dur  excit  formant  amp
i 1    8.6   2.7  .667   .667     5

; ONLY THE EXCITATION, DOWN
; ins  strt  dur  excit  formant  amp
i 1    11.8  1.8  .667   1        5
</CsScore>
</CsoundSynthesizer>
