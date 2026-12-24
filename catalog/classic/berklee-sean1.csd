<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-sean1.csd: Three Oscillators Cross the Room
; Sean Meagher. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot1.orc

          instr     1
ibalance  =         p6
irate     =         p8
iscale    =         p4 * .333
k1        linseg    p6, irate/2, p7, irate/2, p6
k2        linen     iscale, p9, p3, p10
a1        oscil     k2, p5, 1
a2        oscil     k2, p5 * 1.003, 1
a3        oscil     k2, p5 * .996, 1
a4        =         a1+a2+a3
          outs      a4 * k1, a4 * (1 - k1)
          endin
</CsInstruments>
<CsScore>
; toot1.sco
f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE

;     p1        p2        p3        p4        p5        p6             p7        p8        p9        p10
; instr start dur amp  freq panstart panend panrate attack release
i 1     0     5   .946 440  1        0      5       1      1
i 1     6     5   .946 440  0        1      5       1      1
e  ; INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
