<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-loopseg-macros.csd: Grains That Speed Up by the Beat
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1  ; Loop Morphing Macros

kdclick   linen     1, .01, p3, .1
kfreq     expon     1, p3, 440
klp       loopseg   kfreq, 0, 0, 0, 0.01, p4, 1, 0
a1        oscil     klp, p5, 1
          outall    (a1*kdclick)/5851

          endin
</CsInstruments>
<CsScore>
; ENTER BPM HERE!

; ENTER BEATS PER MEASURE HERE!

f 1 0 16384 10 1 1 1 1 1 1 1 0 0 0 0 0 0 1 1 1 1 1  ; GEN10

i 1 0 4 5000 440 3 3  ; 1 bar of eighth note triplets
i 1 4 4 5000 440 6 798  ; 1 bar of eighth note triplets morphing to sixteenth trips
</CsScore>
</CsoundSynthesizer>
