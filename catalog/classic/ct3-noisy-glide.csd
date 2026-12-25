<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-noisy-glide.csd: An Octave with a Rough Edge
; Keith Hamel. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

ist       =         cpspch(p5)            ; START PITCH
iend      =         cpspch(p5+1.00)       ; END PITCH
kpitch    line      ist, p3, iend         ; GLISS FROM START TO END
kenv      linseg    0, p3/2, p4, p3/2, 0  ; UP-DOWN ENVELOPE
krand     randi     kpitch*.03, kr        ; A BAND OF FREQUENCIES
aindex    phasor    kpitch+krand          ; READ TABLE AT PITCH RATE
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
