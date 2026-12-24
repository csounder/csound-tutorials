<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week12_4.csd: Lesson 12: Five Noisy Oscillators
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ist       =         cpspch(p5)       ; START PITCH
iend      =         cpspch(p5+1.00)  ; END PITCH

kpitch    line      ist, p3, iend    ; GLISS FROM START TO END
kenv      linseg    0, p3/2, p4, p3/2, 0 ; UP-DOWN ENVELOPE
krand     randi     kpitch*.03, kr   ; A BAND OF FREQUENCIES
aindex1   phasor    kpitch
aindex2   phasor    kpitch+2
aindex3   phasor    kpitch-2
aindex4   phasor    kpitch+5
aindex5   phasor    kpitch-5
asig1     table     aindex1*1024, 1  ;
asig2     table     aindex2*1024, 1  ;
asig3     table     aindex3*1024, 1  ;
asig4     table     aindex4*1024, 1  ;
asig5     table     aindex5*1024, 1  ;
asig      =         (asig1+asig2+asig3+asig4+asig5)*.2

          outall    asig * kenv      ; OUTPUT SIGNAL

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 7 0 16 1 224 1 16 0 16 -1 224 -1 16 0 512 0  ; GEN 7 FUNCTION TABLE

;       st      dur     amp        pitch

i 1 0 2 .854 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
