<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-trickmusic.csd: Trick Music
; Tavano. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TRICKMUSIC.ORC
; TAKES 9 MINUTES TO RUN ON A MACINTOSH IICI
; TAKES 8 SECONDS ON A POWER MACINTOSH G3/300 :)

          instr     1

ipch      =         cpspch(p4)

k1        line      100, p3, 0
a1        oscil     k1, ipch + 1000, 1
a2        oscil     a1, ipch, 1

          outall    (a1*a2)/51200

          endin

          instr     2

ipch      =         cpspch(p4)

kamp      linseg    0, .35, 5000, p3, 1000
a1        oscil     kamp, ipch, 2
a2        oscil     kamp, ipch*.995, 2
a3        oscil     kamp, ipch*1.005, 2

          outall    (a1+a2+a3)/51200

          endin

; THIS WAS AN ATTEMPT TO MAKE RISSET'S ENDLESS GLISSANDO
; INSTRUMENT, ONLY THIS VERSION HAS MUCH LESS PITCH MOD

          instr     3

idepth    =         100  ; SET TO 3900 FOR ORIGINAL RISSET
ipch      =         cpspch(p4)
kampenv   linen     1500, 1, p3, 1

klin1     oscil     idepth, .5, 3
kenv1     oscil     kampenv, .5, 4
a1        oscil     kenv1, ipch+klin1, 1

klin2     oscil     idepth, .5, 3, .142
kenv2     oscil     kampenv, .5, 4, .142
a2        oscil     kenv2, ipch+klin2, 1

klin3     oscil     idepth, .5, 3, .284
kenv3     oscil     kampenv, .5, 4, .284
a3        oscil     kenv3, ipch+klin3, 1

klin4     oscil     idepth, .5, 3, .427
kenv4     oscil     kampenv, .5, 4, .427
a4        oscil     kenv4, ipch+klin4, 1

klin5     oscil     idepth, .5, 3, .569
kenv5     oscil     kampenv, .5, 4, .569
a5        oscil     kenv5, ipch+klin5, 1

klin6     oscil     idepth, .5, 3, .711
kenv6     oscil     kampenv, .5, 4, .711
a6        oscil     kenv6, ipch+klin6, 1

klin7     oscil     idepth, .5, 3, .853
kenv7     oscil     kampenv, .5, 4, .853
a7        oscil     kenv7, ipch+klin7, 1

klin8     oscil     idepth, .5, 3, .996
kenv8     oscil     kampenv, .5, 4, .996
a8        oscil     kenv8, ipch+klin8, 1

klin9     oscil     idepth, .5, 3, .879
kenv9     oscil     kampenv, .5, 4, .879
a9        oscil     kenv9, ipch+klin9, 1

klin10    oscil     idepth, .5, 3, .781
kenv10    oscil     kampenv, .5, 4, .781
a10       oscil     kenv10, ipch+klin10, 1

asig      =         a1+a2+a3+a4+a5+a6+a7+a8+a9+a10
          outall    asig/51200

          endin
</CsInstruments>
<CsScore>
; trickmusic.sco

f 1 0 2048 10 1
f 2 0 2048 10 1 .5 .3 .25 .2 .167 .14 .125 .111
f 3 0 4096 7 1 4096 0  ; glissando line
f 4 0 4096 7 0 1024 1 2048 1 1024 0  ; glissando env

t 0 80

i 1 0    1.5 9.08
i 1 1.5  2.5 9.07
i 1 4    1.5 9.03
i 1 5.5  2.5 9.01
i 1 8    1.5 9.03
i 1 9.5  2.5 9.04
i 1 12   1.5 9.01
i 1 13.5 1.5 9.04
i 1 15   2   9.03
i 1 16   1.5 8.08
i 1 17.5 5.5 8.07

i 2 0    1.5 9.05
i 2 1.5  2.5 9.04
i 2 4    1.5 9.00
i 2 5.5  2.5 8.10
i 2 8    1.5 9.00
i 2 9.5  2.5 9.01
i 2 12   1.5 8.10
i 2 13.5 1.5 9.01
i 2 15   2   9.00
i 2 16   1.5 8.04
i 2 17.5 5.5 8.03

i 3 0 24 10.04

i 2 23.5 .5 5.05

s

t 0 80

i 1 0    1.5 9.05
i 1 1.5  2.5 9.04
i 1 4    1.5 9.00
i 1 5.5  2.5 8.10
i 1 8    1.5 9.00
i 1 9.5  2.5 9.01
i 1 12   1.5 8.10
i 1 13.5 1.5 9.01
i 1 15   2   9.00
i 1 16   4   8.05
i 1 20   4   8.08
i 1 24   4   8.05
i 1 28   4   8.08

i 2 0    1.5 8.08
i 2 1.5  2.5 8.07
i 2 4    1.5 8.03
i 2 5.5  2.5 8.01
i 2 8    1.5 8.03
i 2 9.5  2.5 8.04
i 2 12   1.5 8.01
i 2 13.5 1.5 8.04
i 2 15   2   8.03
i 2 16   4   8.05
i 2 20   4   8.01
i 2 20   12  8.05
i 2 28   4   8.01

i 3 0 34 10.04
i 3 0 34 8.04

i 2 0   9.5 5.05
i 2 9.5 5.5 5.01
i 2 15  5   5.05
i 2 20  4   5.06
i 2 24  4   5.05
i 2 28  4   5.06
e
</CsScore>
</CsoundSynthesizer>
