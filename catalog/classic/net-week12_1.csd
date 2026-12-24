<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week12_1.csd: Lesson 12: An Oscillator by Hand
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kenv      linseg    0, p3/2, p4, p3/2, 0  ; UP-DOWN ENVELOPE
aindex    phasor    cpspch(p5)            ; READ TABLE AT PITCH RATE
asig      table     aindex*1024, 1        ; INDEX TABLE
          outall    asig*kenv             ; OUTPUT SIGNAL

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 7 0 16 1 224 1 16 0 16 -1 224 -1 16 0 512 0  ; GEN 7 FUNCTION TABLE

;       st      dur     amp        pitch

i 1 0 2 .854 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
