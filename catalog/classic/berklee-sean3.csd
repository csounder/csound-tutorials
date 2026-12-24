<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-sean3.csd: Pitch Dive
; Sean Meagher. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot1.orc

          instr     1
iscale    =         p4 * .333
irate     =         p8
k1        linseg    p6, irate, p7, irate, p6
a1        oscil     iscale, p5 * k1, 1
a2        oscil     iscale, p5 * k1 * 1.003, 1
a3        oscil     iscale, p5 * k1 * .996, 1
a4        =         a1 + a2 + a3
          outall    a4
          endin
</CsInstruments>
<CsScore>
; toot1.sco
f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE

; instr start dur amp  freq frqscale1 frqscale2 pitchrate
i 1     0     8   .854 440  1         .1        4
e  ; INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
