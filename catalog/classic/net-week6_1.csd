<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week6_1.csd: Lesson 6: Modulation
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

amod      oscil     p4*.2, cpspch(p5), 1       ; MODULATOR
asig      oscil     p4*.8, cpspch(p5)+amod, 1  ; CARRIER

          outall    asig/9362

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp        pitch

i 1 0 2 10000 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
