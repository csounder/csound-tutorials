<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week4_1.csd: Lesson 4: Two Envelopes
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

k1        expseg    .0001, .01, 1, .01, .5, p3-.02, .001  ; DECAYING EXPSEG
k2        linseg    1, .02, 1, p3-.02, 2.5                ; RISING LINSEG
k3        =         k1*k2
asig      oscil     k3*p4, cpspch(p5), 1                  ; AMP ARGUMENT MULTIPLIED BY MAX AMPLITUDE (p4)

          outall    asig

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp        pitch

i 1 0 2 .854 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
