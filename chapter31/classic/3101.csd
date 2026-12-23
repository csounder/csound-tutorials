<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3101.csd: CPSXPCH: Other Equal-Tempered Scales
; New in this edition, for chapter 31 of The Csound Book. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3101              ; STEPS OF ANY EQUAL-TEMPERED SCALE
ipch      =         p4                ; REPEAT.STEP
iequal    =         p5                ; STEPS IN ONE REPEAT
irepeat   =         p6                ; RATIO OF THE REPEAT: 2 IS AN OCTAVE
ibase     =         p7                ; FREQUENCY OF 0.00
icps      cpsxpch   ipch, iequal, irepeat, ibase
kenv      expseg    .001, .01, .3, p3-.01, .001
asig      vco2      kenv, icps, 12
alow      butterlp  asig, icps*4
          outall    alow
          endin
</CsInstruments>
<CsScore>
; A MAJOR SCALE IN 12 EQUAL STEPS
; ins   strt  dur  pch   equal  repeat  base
i 3101  0     .5   0.00  12     2       261.626
i 3101  0.25  .5   0.02  12     2       261.626
i 3101  0.5   .5   0.04  12     2       261.626
i 3101  0.75  .5   0.05  12     2       261.626
i 3101  1     .5   0.07  12     2       261.626
i 3101  1.25  .5   0.09  12     2       261.626
i 3101  1.5   .5   0.11  12     2       261.626
i 3101  1.75  .5   1.00  12     2       261.626

; THE SAME SCALE IN 19 EQUAL STEPS
; ins   strt  dur  pch   equal  repeat  base
i 3101  3     .5   0.00  19     2       261.626
i 3101  3.25  .5   0.03  19     2       261.626
i 3101  3.5   .5   0.06  19     2       261.626
i 3101  3.75  .5   0.08  19     2       261.626
i 3101  4     .5   0.11  19     2       261.626
i 3101  4.25  .5   0.14  19     2       261.626
i 3101  4.5   .5   0.17  19     2       261.626
i 3101  4.75  .5   1.00  19     2       261.626

; BOHLEN-PIERCE: 13 EQUAL STEPS IN A TWELFTH
; ins   strt  dur  pch   equal  repeat  base
i 3101  6     .5   0.00  13     3       261.626
i 3101  6.25  .5   0.01  13     3       261.626
i 3101  6.5   .5   0.03  13     3       261.626
i 3101  6.75  .5   0.04  13     3       261.626
i 3101  7     .5   0.06  13     3       261.626
i 3101  7.25  .5   0.07  13     3       261.626
i 3101  7.5   .5   0.09  13     3       261.626
i 3101  7.75  .5   0.10  13     3       261.626
i 3101  8     .5   0.12  13     3       261.626
i 3101  8.25  .5   1.00  13     3       261.626
</CsScore>
</CsoundSynthesizer>
