<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-schedule-patterns.csd: Notes That Start Patterns
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Simple Oscillator + Envelope

kgate     linen     p4, .1, p3, .1
asig      oscil     kgate, p5, 1
          outall    asig/49648

          endin

          instr     2  ; Simple Oscillator + Envelope

kgate     linen     p4, .1, p3, .1
asig      oscil     kgate, p5, 2
          outall    asig/49648

          endin

          instr     MyPat1

          schedule  1, 0, .5, 10000, 1400
          schedule  1, .5, .5, 12000, 500
          schedule  1, 1, .5, 14000, 600

          endin

          instr     MyPat2

          schedule  1, 0, .5, 10000, 1400
          schedule  1, .5, .5, 12000, 500
          schedule  1, 1, .5, 14000, 600
          schedule  2, 1.5, .5, 10000, 110
          schedule  2, 2, .5, 20000, 3000

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; GEN10
f 2 0 8192 10 1 0 1 0 1 0 1 0 0 0 1  ; GEN10

; score
i "MyPat1" 0 4
i "MyPat1" 3 4
i "MyPat2" 3 4
i "MyPat2" 3 4
</CsScore>
</CsoundSynthesizer>
