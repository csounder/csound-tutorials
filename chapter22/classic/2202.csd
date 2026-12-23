<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2202.csd: A Pluck and a Global Echo
; Russell Pinkston. From The Csound Book, chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2202             ; DRY PLUCK
gasend    init      0                ; INIT GLOBAL "SEND"
kgate     linseg    p4, .1, 0, 1, 0  ; .1 SECOND RAMP
icps      =         cpspch(p5)       ; P5 IN PCH
asig      pluck     kgate, icps, icps, 0, 1, 0, 0 ; SIMPLE PLUCK
          outall    asig             ; STRAIGHT OUT
gasend    =         gasend+asig      ; ADD TO GLOBAL VAR
          endin

          instr     2203             ; GLOBAL EFFECT INSTRUMENT
atap1     delay     gasend*p4, p6    ; USE GLOBAL VAR FOR INPUTS
atap2     delay     gasend*p5, p7
          outch     1, atap1, 2, atap2 ; STEREO ECHOES
gasend    =         0                ; CLEAR GLOBAL VAR
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  amp   pch
i 2202  0     .1   0.45  7.00
i 2202  0     .    .     7.04
i 2202  1     .    .     7.07
i 2202  1     .    .     8.05
i 2202  1.5   .    .     8.04
i 2202  1.5   .    .     8.00
i 2202  2     .    .     8.10
i 2202  2     .    .     9.02
; ins   strt  dur  fac1  fac2  echo1  echo2
i 2203  0     2.5  .7    .5    .3     .4
</CsScore>
</CsoundSynthesizer>
