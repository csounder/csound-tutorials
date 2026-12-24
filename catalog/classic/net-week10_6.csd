<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week10_6.csd: Lesson 10: Bell with Echo
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kenv      expon     1, p3, .0001                         ; EXPON ENVELOPE
asig      foscil    p4*kenv, cpspch(p5), 1, 1.414, 2, 1  ; AN FM BELL
adel      delay     asig, .5                             ; DELAY .5 SECONDS
          outall    asig+adel

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp        pitch

i 1 0 2 .793 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
