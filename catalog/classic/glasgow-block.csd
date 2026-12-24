<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-block.csd: Block
; Neal Wade. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: NEAL WADE
; INSTRUMENT: BLOCK.ORC

garev     init      0

          instr     1
kenv      linseg    0, 0.01, 1, p3-0.02, 1, 0.01, 0
krat1     oscili    300, 50, 1
krat2     oscili    5, 2, 1
krat3     oscili    1, 15+krat2, 1
k1        oscili    300, krat1*krat3, 1
a1        oscili    p4, p5+k1, 1
          outall    a1*kenv
          endin

          instr     2
kenv      linseg    0, 0.01, 1, p3-0.02, 1, 0.01, 0
krat1     oscili    300, 50, 1
krat2     oscili    5, 2, 1
krat3     oscili    1, 15+krat2, 1
k1        oscili    300, krat1*krat3, 1
a1        oscili    p4, p5+k1, 1
a2        =         a1*kenv
          outall    a2
garev     =         a2
          endin

          instr     3  ; REVERB
a1        comb      garev, p4, p5
          outall    a1/2
garev     =         0
          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: NEAL WADE
; SCORE FOR: BLOCK.ORC
f 1 0 4096 10 1
; PFIELDS:
; p4 = AMPLITUDE
; p5 = FREQUENCY
i 1 0   6   .854 1200
i 2 6.5 0.3 .854 1200
; PFIELDS:
; p4 = REVERB TIME
;   p5  = ECHO DENSITY
i 3 6.5 5 4    0.7
e
</CsScore>
</CsoundSynthesizer>
