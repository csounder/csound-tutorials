<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-gensond.csd: A Bell Read by Two Oscillators
; Dennis Miller. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TEST OF GEN 1 CALLING SOUNDIN.5
; 4/21/89

          instr     1
; k1            randh     .3,10          ;AMP CONSTITUTES RANGE
k1        linseg    p5, p3, p6  ; SPEED OF SOUNDFILE READING
a1        oscil     p4, k1, 1
          outall    a1
          endin

          instr     2
k1        linseg    p5, p3, p6
a1        oscil     p4, k1, 2
          outall    a1
          endin
</CsInstruments>
<CsScore>
; TEST OF GEN 1 WITH SOUNDIN.5

f 1 0 32769 1 5 0 4 0

i 1 0  15 .33 3.5 2  ; GIVES METALLIC DESCENT
i 1 9  14 .33 2   .2  ; DESCENDING THROUGH CLAR SOUND TO BASS
i 1 15 10 .33 .2  .2  ; CLOSE TO REAL THING
i 1 30 10 .33 5   .1
i 1 40 10 .33 6   1
i 1 50 5  .33 50  1
i 1 55 3  .33 10  .1
i 1 60 20 .33 3   2
i 1 0  10 .33 1   20
i 1 9  5  .33 .1  10
i 1 13 60 .33 .1  100
i 1 24 30 .33 .2  50
i 1 40 25 .33 .1  25
i 1 55 20 .33 .15 20
i 1 65 15 .33 .1  10
i 1 78 8  .33 .01 100

s

; This part uses soundin.5 and write d:\temp.sf

f 2 0 65537 1 5 0 4 0  ; THIS VERSION NOW USES SOUNDIN.5

i 1 0  20  .165 .15 .2
i 2 0  20  .165 1   .2
i 2 13 5   .165 1   .2
i 2 20 3   .165 1   .2
i 2 23 2   .165 .1  2
i 2 25 15  .165 1   .2
i 2 35 17  .165 .1  1
i 2 46 9   .165 1.  .5
i 2 15 39  .165 .2  .3
i 2 64 13  .    .5  1.5
i 2 73 6.5 .    2.5 .2
i 2 78 30  .    1.  2.
i 2 89 12  .    2.  .2

; i2 30 5 2000 .2 .2
; i2 35 30 2000 .01 .25

e
</CsScore>
</CsoundSynthesizer>
