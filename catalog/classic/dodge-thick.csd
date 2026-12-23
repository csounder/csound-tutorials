<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-thick.csd: Thick Sines
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THICK.O

; THIS INSTRUMENT PRODUCES "THICKENED" SINE TONES BY ADDING TOGETHER
; FIVE CLOSELY-TUNED SINE TONES.
; TO CREATE A BEATING EFFECT BETWEEN THE FREQUENCIES OF THE COMPONENT
; OSCILLATORS, ADD OR SUBTRACT A SMALL FREQUENCY DEPENDANT NUMBER TO P4.

          instr     1, 2, 3

; P4 = FREQUENCY IN OCTAVE.DECIMAL NOTATION
; P5 = AMPLITUDE

i1        =         cpsoct(p4)                   ; CONVERTS FREQ FROM OCTAVE.DECIMAL TO HZ

; CREATE TWO FREQUENCY COMPONENTS ABOVE THE NOTE
; INDICATED BY MULTIPLYING THE OCTAVE.DECIMAL
; SPECIFICATION OF THE NOTE BY SMALL CONSTANTS
; AND ADDING THE RESULT TO THE HZ VALUE OF I1.

i2        =         i1+(p4*.13)
i3        =         i1+(p4*.23)

; CREATE TWO BEATING COMPONENTS BELOW THE NOTE
; IN THE SAME WAY
i4        =         i1-(p4*.19)
i5        =         i1-(p4*.11)

a1        oscili    p5, i1, 1                    ; F1 IS A SINE FUNCTION
a2        oscili    p5, i2, 1
a3        oscili    p5, i3, 1
a4        oscili    p5, i4, 1
a5        oscili    p5, i5, 1

aout      =         a1+a2+a3+a4+a5

aenv      linseg    0, p3/2, 1, p3/2, 0, .01, 0  ; THE "TEEPEE" ENVELOPE FOR THE TONE

          outall    aenv*aout
          endin
</CsInstruments>
<CsScore>
; Thick.s

f 1 0 1024 9 1 1 0

;   start dur freq amp
i 1 1     3   6.1  .0763
i . +     .   7.2
i . +     .   8.3
i . +     .   9.4
s
i 1 1 4 6.3 .0458
i 2 1 4 2.1 .0458
i 3 1 4 9.9 .0458
e
</CsScore>
</CsoundSynthesizer>
