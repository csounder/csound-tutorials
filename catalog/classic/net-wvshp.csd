<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-wvshp.csd: Waveshaping, a Simple Example
; Norris. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; SIMPLE WAVESHAPING EXAMPLE.
; P3 - DURATION.
; P4 - AMPLITUDE, BETWEEN 0 (OFF) AND 1 (FULL SCALE).
; P5 - PITCH (8.00 = MIDDLE C)
inot      =         cpspch(p5)
k1        linen     p4*0.5, p3, p3, 0
k2        linen     p4*0.5, 0, p3, p3
k3        linen     2.01, .1, p3, 3
a1        oscili    k1, inot, 2
a2        tablei    a1, 1, 1, .5
a4        oscili    k2, inot, 2
a5        tablei    a4, 4, 1, .5

a3        oscili    1, inot/4, 3
          outall    (a2+a5) * a3 *k3

          endin
</CsInstruments>
<CsScore>
f 1 0 1025 13 1 1 0 1 0 1 0 1 0 1 0
f 2 0 8193 10 1
f 3 0 8193 9 1 1 90
f 4 0 1025 13 1 1 0 0 1 0 1 0 1 0 1
; 1111111111111111111111111

i 1 0.0 8 .95 8.00
</CsScore>
</CsoundSynthesizer>
