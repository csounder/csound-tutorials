<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3201.csd: IMPULSE: The First Opcode of the Chapter
; New in this edition, for chapter 32 of The Csound Book. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE OPCODE impulse, WRITTEN IN CSOUND ITSELF. impulse.c IS THE SAME IN C.
          opcode    impulse, a, i
iamp      xin
aout      init      0                 ; EVERYTHING IS ZERO...
kfirst    init      1                 ; THE INTERNAL STATE
aout      =         0
          if kfirst == 1 then
aout[0]   =         iamp              ; ...EXCEPT THE FIRST SAMPLE OF THE NOTE
kfirst    =         0
          endif
          xout      aout
          endop

          instr     3201              ; AN IMPULSE RINGS THREE FILTERS
asig      impulse   p4
a1        mode      asig, p5, 400
a2        mode      asig, p5*2.76, 300
a3        mode      asig, p5*5.4, 200
kenv      linseg    1, p3-.05, 1, .05, 0
          outall    (asig+(a1+a2*.5+a3*.25)*p6)*kenv
          endin
</CsInstruments>
<CsScore>
; THE IMPULSE ALONE
; ins   strt  dur  amp  freq  ring
i 3201  0     .5   .5   440   0
i 3201  .5    .5   .5   440   0

; THE SAME IMPULSE AS A MALLET
; ins   strt  dur  amp  freq  ring
i 3201  1.5   2    .5   440   .6
i 3201  2     2    .5   550   .6
i 3201  2.5   2    .5   660   .6
i 3201  3     3    .5   880   .6
</CsScore>
</CsoundSynthesizer>
