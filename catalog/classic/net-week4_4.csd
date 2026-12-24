<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week4_4.csd: Lesson 4: Two Partials
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

ifund     =         cpspch(p5)                              ; FUNDAMENTAL

kenv1     expseg    .0001, .01, 1, .01, .5, p3-.02, .0001   ; ENVELOPE 1
asig1     oscil     p4*kenv1, ifund, 1                      ; OSCILLATOR 1

kenv2     expseg    .0001, .01, .7, .03, .4, p3-.04, .0001  ; ENVELOPE 2
asig2     oscil     p4*kenv2, ifund*2, 1                    ; OSCILLATOR 2

          outall    (asig1+asig2)/2                         ; OUTPUT MIX

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; A SINE WAVE

;       st      dur     amp        pitch

i 1 0 2 1.16 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
