<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-class5.csd: Class 5: Sweeping a Filter
; Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ksweep    expon     100, 3, 5000
a1        rand      .0305
afilt     reson     a1*.05, ksweep, 100
asig      =         a1+afilt
          outall    asig
          endin

; THIS IS A SIMPLE EXAMPLE DEMONSTRATING THE USE OF SWEEPING A
; FILTER THROUGH A NOISE GENERATOR.
</CsInstruments>
<CsScore>
; Class5.sco
f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE

; instr(p1) start(p2) dur(p3)
i 1 0 3
e  ; INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
