<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-loopseg-traject.csd: From One Note Value to Another
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1           ; use macros for rates
kdclick   linen     1, .01, p3, .1
kfreq     expon     p6, p3, p7
klp       loopseg   kfreq, 0, 0, 0, 0.01, p4, 1, 0
a1        oscil     klp, p5, 1
          outall    (a1*kdclick)/5851
          endin

          instr     2           ; use frequencies for rates
kdclick   linen     1, .01, p3, .1
kfreq     expon     p6, p3, p7  ; p6 = start rate - p7 = end rate
klp       loopseg   kfreq, 0, 0, 0, 0.01, p4, 1, 0
a1        oscil     klp, p5, 1
          outall    (a1*kdclick)/5851
          endin
</CsInstruments>
<CsScore>
; ENTER BPM HERE!

; ENTER BEATS PER MEASURE HERE!

f 1 0 16384 10 1 1 1 1 1 1 1 0 0 0 0 0 0 1 1 1 1 1

i 1 0 4 5000 440 3  6  ; 1 bar of eighthNote trips morphing to sixteenth trips
i 2 4 4 5000 440 56 4
i 2 8 4 5000 440 1  100
e
</CsScore>
</CsoundSynthesizer>
