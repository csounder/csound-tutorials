<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1306.csd: Granular Synthesis with the Grain Opcode
; Allan S. C. Lee. From The Csound Book, chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1306                 ; SIMPLE GRANULAR WITH GRAIN OPCODE
;                   AMP, PITCH, DENS, AMPOFF, PITCHOFF, GDUR, GFN, WFN, MGDUR
a1        grain     .06, 220,   1000, 0,      20000,    .05,  1,   2,   1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1   ; sine
f2   0  1025  20 2 1 ; envelope of one grain

; ins   strt  dur
i 1306  0     10
</CsScore>
</CsoundSynthesizer>
