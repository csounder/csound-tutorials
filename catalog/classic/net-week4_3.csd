<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week4_3.csd: Lesson 4: Glissando
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

istart    =         cpspch(p5)        ; STARTING PITCH
ifin      =         cpspch(p5-1.00)   ; END PITCH OCTAVE DOWN
kgliss    line      istart, p3, ifin  ; LINE FROM 1200 TO 400
asig      oscil     p4, kgliss, 1     ; OSCILLATOR

          outall    asig

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp        pitch

i 1 0 2 .854 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
