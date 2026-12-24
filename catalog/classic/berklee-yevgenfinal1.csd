<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-yevgenfinal1.csd: Moving Pans, Final Project
; Yevgen Stupka. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
k5        line      3, p3, 50
k4        line      0, p3, 20
k3        oscil     k4, k5/p3, 2
k2        linen     p4, p8, p3, p9
k1        oscil     k2, k3, 1
a1        oscil     k1, p6, 1
          outs2     a1
          endin

          instr     2

k4        line      p8, p3, p9
k3        line      p10, p3, p11
k2        oscil     p5, k3/p3, 2            ; p5 = FREQ MOD DEPTH
k1        oscil     1, k3/p3, 4             ; p6 = MOD FREQ
kpanr     linseg    0, p13, p15, p17, 0     ; p7 = AUDIO FREQ
kpanl     linseg    0, p14, p16, p18, 0     ; p10 = FROM HOWFAST?
a2        oscil     k2, k4, 1               ; p11 = TO HOWFAST?
a1        oscil     kpanr * k1, a2 + p7, 1  ; p12 =
a3        oscil     kpanl * (1 - k1), a2 + p7, 1
          outs      a1, a3
          endin

          instr     3

ibalance  =         p11
kamp      linen     p4, p8, p3, p9
koscil    oscil     p5, p6, 1
a1        oscil     p4, koscil + p7, p10
a2        oscil     p4, koscil + p7, p10
          outs      a1 * ibalance, a2 * (1 - ibalance)
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 256 7 1 126 1 2 .2 126 .2 2 1
f 3 0 256 7 0 40 1 216 0
f 4 0 256 7 0 128 1 128 0
f 5 0 4096 10 1 .9 .8 .7 .6 .5 .4 .3 .2 .1
f 6 0 4096 10 1 .5 .3 .25 .2 .167 .14 .125 .111
f 7 0 4096 10 1 0 .3 0 .3 0 .14 0 .111
f 8 0 4096 10 1 1 1 1 .7 .5 .3 .1
f 9 0 4096 10 0 1 .1 .9 .2 .8 .3 .7 .4 .6 .5 .5
f 10 0 4096 10 .2 .4 .6 .8 1
f 11 0 4096 10 1 0 0 0 .2 1 .1 0 0 .4 1 0 0.6

; p1                  p5
i 1 0  32 .000137
i 1 6  6  .282    10  440 261 2   4
i 1 17 22 .282    10  185 555 5   12
i 2 0  14 2100    100 333 220 111 333 40 20 . 4 6 .854 .854 10 8
i 2 10 12 2100    80  552 420 552 69  60 60 . 3 3 .684 .684 7  7

i 3 15 .25 0    89  562  165 .1 .1 6  0
i 3 +  .25 <    <   <    330 .  .  11 <
i 3 +  .25 <    200 <    494 .  .  1  <
i 3 +  .25 <    <   893  82  .  .  7  <
i 3 +  .25 <    150 <    247 .  .  9  <
i 3 +  .25 <    <   <    587 .  .  4  <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    <   <    330 .  .  10 <
i 3 +  .25 <    99  <    131 .  .  1  <
i 3 +  .25 <    250 287  247 .  .  5  <
i 3 +  .25 <    <   <    587 .  .  8  <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    89  562  165 .  .  4  <
i 3 +  .25 <    <   <    330 .  .  9  <
i 3 +  .25 <    200 <    494 .  .  1  <
i 3 +  .25 <    <   893  82  .  .  5  <
i 3 +  .25 <    150 <    247 .  .  8  <
i 3 +  .25 <    <   <    587 .  .  4  <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    <   <    330 .  .  10 <
i 3 +  .25 <    99  <    131 .  .  1  <
i 3 +  .25 <    250 287  247 .  .  5  <
i 3 +  .25 <    <   <    587 .  .  11 <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    89  562  165 .  .  8  <
i 3 +  .25 <    <   <    330 .  .  5  <
i 3 +  .25 <    200 <    494 .  .  1  <
i 3 +  .25 <    <   893  82  .  .  4  <
i 3 +  .25 <    150 <    247 .  .  8  <
i 3 +  .25 <    <   <    587 .  .  10 <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    <   <    330 .  .  4  <
i 3 +  .25 <    99  <    131 .  .  1  <
i 3 +  .25 <    250 287  247 .  .  5  <
i 3 +  .25 <    <   <    587 .  .  9  <
i 3 +  .25 .854 260 2058 494 .  .  6  1
e
</CsScore>
</CsoundSynthesizer>
