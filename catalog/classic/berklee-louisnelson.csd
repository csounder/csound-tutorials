<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-louisnelson.csd: Three Instruments and a Reverb
; Louis Nelson. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        expseg    0.005, (p3)/2, 440, (p3)/2, 0.005
k2        linseg    0, (p3)*.1, 1, (p3)*.2, .8, (p3)*.4, .6, (p3)*.3, 0
a1        oscil     .192*k2, 440+k1, 1
gar1      =         a1
          outall    a1
          endin

; P3: DURATION
; P4: CARRIER AMPLITUDE
; P5: CARRIER FREQUENCY
; P6: CARRIER ENVELOPE
; P7: MODULATOR AMPLITUDE
; P8: MODULATOR/CARRIER FREQUENCY RATIO
; P9: MODULATOR ENVELOPE

          instr     2
kamp2     oscil     p7, 1/p3, p9
asig2     oscil     kamp2, p8*p5, 1
kamp1     oscil     p4, 1/p3, p6
asig1     oscil     kamp1, p5+asig2, 1
gar2      =         asig1
          outall    asig1
          endin

          instr     3
kvrate    linseg    .005, p3/4, .005, p3/2, 1, p3/4, .005
kvdpth    linseg    .005, p3/4, .005, p3/2, 1, p3/4, .005
kvib      oscil     p5*kvdpth, p6*kvrate, 1
kport     phasor    1/p3
kenv      expseg    1, p3/2, .5, p3/2, 1
arngmod   foscil    ampdbfs(p7), p8, p9, p10, p11, 1
asig      oscil     arngmod*kenv, cpsoct(p4+kvib+(p12*kport)), 1
gar3      =         asig
          outall    asig
end:
          endin

          instr     4
gir1      =         0
gir2      =         0
gir3      =         0
kr1       phasor    .2
amix      =         .2*kr1*(gar1+gar2+gar3)
arev      reverb    amix, 1
          outall    arev
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1024 7 0 24 1 300 .2 700 0
f 3 0 1024 7 0 24 .7 10 .5 290 .2 700 0
f 4 0 1024 7 1 1024 1

i 4 0 70
; instr st dur
i 1 0 4
i 1 4 .1
i 1 + .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .

; instr st dur camp pitch ceg mamp rat meg
i 2     5  3   .192 440   2   6000 12  3
i 2     5  3   .192 440   2   7000 1   4

i 1 11 4
i 1 15 .1
i 1 +  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .
i 1 .  .

i 2 16 3 .192 550 2 5000 12 3
i 2 16 3 .192 550 2 7000 1  4

;     p1   p2   p3   p4   p5   p6   p7   p8   p9   p10  p11  p12
; ins str dur pch vwd vrt rmp rcp rcr rmd rdx prt
i 3   15  4   8.0 .1  10  -18 220 1   1   1   0
i 3   19  .   8.0 <   <   <   <   <   <   <   .9
i 3   23  .   9.0 .2  5   -24 200 .5  1.5 2   0

i 2 23 4 .0961 660 2 7000 1 4

i 3 27 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 2 28 3 .192 660 2 4000 12 3

i 3 31 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 2 32 3 .192 550 2 5000 12 3
i 2 32 3 .192 550 2 7000 1  4
i 2 32 3 .192 880 2 3000 12 3
i 2 32 3 .192 880 2 7000 1  4

i 3 40 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

;     p1   p2   p3   p4   p5   p6   p7   p8   p9   p10  p11  p12
; ins str dur pch vwd vrt rmp rcp rcr rmd rdx prt
i 3   40  4   8.0 .1  10  -18 220 1   1   1   0
i 3   44  .   8.0 <   <   <   <   <   <   <   .9
i 3   48  .   9.0 .2  5   -24 200 .5  1.5 2   0

i 3 52 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 3 53 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 3 54 .1 14.0 .2 0 -12 200 .5 1.5 2 0
i 3 +  .  13.0 .  . .   .   .  .   .
i 3 .  .  12.0 .  . .   .   .  .   .
i 3 .  .  11.0 .  . .   .   .  .   .
i 3 .  .  10.0 .  . .   .   .  .   .
i 3 .  .  9.0  .  . .   .   .  .   . .
i 3 .  .  8.0  .  . .   .   .  .   . .
i 3 .  .  7.7  .  . .   .   .  .   . .
i 3 .  .  7.0  .  . .   .   .  .   . .
i 3 .  .  6.7  .  . .   .   .  .   . .
i 3 .  .  6.0  .2 0 -12 200 .5 1.5 2 0

i 2 55 5 .192 220 2 4000 12 3

e
</CsScore>
</CsoundSynthesizer>
