<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-james.csd: Pluck: Noise or Table
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2
a1        pluck     .856, cpspch(p5), cpspch(p5), p6, p7
          outall    a1*0.468
          endin

; P6 = FUNCTION TABLE INITIALIZING PLUCK DECAY BUFFER
; (0 - RANDOM, OR 7 ONLY POSSIBLE VALUES)
; P7 = TYPE OF PLUCK (1, 2, 3, OR 4)
; NOTE: IN ORDER TO SLUR PITCHES TOGETHER, EACH NOTE (INCLUD
; ING THE FIRST, BUT NOT THE LAST) SHOULD EXTEND 25% BEYOND
; THE BEGINNING OF THE NEXT NOTE
</CsInstruments>
<CsScore>
f 7 0 1024 7 0 1024 1
i 2 0 4 0 6.04 0 1
i 2 + . . .    7 1
i 2 + . . .    0 1
i 2 + . . .    7 1
i 2 + . . .    0 1
i 2 + . . .    7 1
i 2 + . . .    0 1
i 2 + . . .    7 1
s
i 2 0 1 0 6.04 0 1
i 2 + . . >    7 1
i 2 + . . >    0 1
i 2 + . . >    7 1
i 2 + . . >    0 1
i 2 + . . >    7 1
i 2 + . . >    0 1
i 2 + . . 9.04 7 1
e
</CsScore>
</CsoundSynthesizer>
