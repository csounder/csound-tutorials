<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-band.csd: Band
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; BAND

          instr     1
bassguitarpastorioso:

kamp      line      .193, p3, .133
a1        oscil     kamp, cpspch(p4), 1
a2        buzz      kamp, cpspch(p4), 6, 1
a3        pluck     kamp, cpspch(p4), 440, 0, 1
          outall    a1+a2+a3
          endin

          instr     2
flutenpoopensker:

a1        oscil     .241, cpspch(p4), 2
          outall    a1
          endin

          instr     3
glockenschpeeel1:

kamp      line      .0723, p3, .0121
a1        oscil     kamp, cpspch(p4), 1
a2        buzz      kamp*.81, cpspch(p4), 8, 1
a3        pluck     kamp, cpspch(p4), 880, 0, 3, .5
          outall    a1+a2+a3
          endin

          instr     4
glockenklinkinzerklanker2:

kamp      line      .0964, p3, .0121
a1        oscil     kamp, cpspch(p4), 3
a2        buzz      kamp, cpspch(p4), 6, 3
a3        pluck     kamp, cpspch(p4), 660, 0, 1
          outall    a1+a2+a3
          endin

          instr     5
snareonabadhairday:
itablesize =         6
kindx     phasor    p5*p6
kpch      table     kindx*itablesize, 4
kamp      line      .241, p3, .0265
a1        pluck     kamp*1.5, cpspch(kpch), p4, 0, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; sco
f 1 0 8192 10 1
f 2 0 512 10 -1
f 3 0 256 10 1
f 4 0 8192 2 6.00 6.05 7.00 7.05 8.00 8.05
t 0 70
i 1 0    .12  6.00
i 1 .13  .12  6.03
i 1 .26  .15  6.00
i 1 .42  .12  6.05
i 1 .55  .15  6.00
i 1 .71  .12  6.07
i 1 .84  .15  6.00
i 1 1    .12  6.09
i 1 1.13 .15  6.11
i 1 1.29 .12  6.00
i 1 1.41 .12  5.03
i 1 1.54 .12  6.00
i 1 1.67 .12  5.05
i 1 1.80 .12  6.00
i 1 1.93 .12  5.07
i 1 2.05 .12  6.00
i 1 2.18 .12  5.09
i 1 2.30 .12  6.00
i 1 2.42 .12  5.11
i 1 2.55 .12  6.00
i 1 2.67 .24  6.00
i 1 2.92 .24  6.00
i 1 3    0.12 6.00
i 1 3.13 .12  6.03
i 1 3.26 .15  6.00
i 1 3.42 .12  6.05
i 1 3.55 .15  6.00
i 1 3.71 .12  6.07
i 1 3.84 .15  6.00
i 1 4    .12  6.09
i 1 4.13 .15  6.11
i 1 4.29 .12  6.00
i 1 4.41 .12  5.03
i 1 4.54 .12  6.00
i 1 4.67 .12  5.05
i 1 4.80 .12  6.00
i 1 4.93 .12  5.07
i 1 5.05 .12  6.00
i 1 5.18 .12  5.09
i 1 5.30 .12  6.00
i 1 5.42 .12  5.11
i 1 5.55 .12  6.00
i 1 5.67 .33  6.00
i 2 0    .48  9.00
i 2 .49  .96  9.03
i 2 1.46 .48  9.00
i 2 1.95 .97  9.03
i 2 3    .48  9.00
i 2 3.49 .96  9.03
i 2 4.46 .48  9.00
i 2 5    1    9.00
i 3 0    .24  10.00
i 3 .25  .24  11.03
i 3 .50  .24  10.07
i 3 .75  .24  10.00
i 3 1    .24  10.03
i 3 1.25 .24  11.03
i 3 1.50 .24  10.07
i 3 1.75 .24  10.00
i 3 2    .24  10.07
i 3 2.25 .24  11.03
i 3 2.50 .24  10.07
i 3 2.75 .24  10.00
i 3 3    .24  10.05
i 3 3.25 .24  11.03
i 3 3.50 .24  10.07
i 3 3.75 .24  10.00
i 3 4    .24  10.09
i 3 4.25 .24  11.03
i 3 4.50 .24  10.07
i 3 4.75 .24  10.00
i 3 5    .24  10.11
i 3 5.25 .24  11.03
i 3 5.50 .24  10.07
i 3 5.75 .24  10.00
i 4 0    .18  11.00
i 4 .19  .18  10.09
i 4 .38  .18  10.07
i 4 .57  .18  10.05
i 4 .76  .24  10.03
i 4 1    .18  10.00
i 4 1.19 .18  10.03
i 4 1.38 .18  10.05
i 4 1.57 .18  10.07
i 4 1.76 .24  10.09
i 4 2    .18  11.00
i 4 2.19 .18  10.09
i 4 2.38 .18  10.07
i 4 2.57 .18  10.05
i 4 2.76 .24  10.03
i 4 3    .18  10.00
i 4 3.19 .18  10.07
i 4 3.38 .18  10.07
i 4 3.57 .18  10.05
i 4 3.76 .24  10.05
i 4 4    .18  10.00
i 4 4.19 .18  10.01
i 4 4.38 .18  10.07
i 4 4.57 .18  10.05
i 4 4.76 .24  10.03
i 4 5    .18  11.00
i 4 5.19 .18  10.09
i 4 5.38 .18  10.07
i 4 5.57 .18  10.05
i 4 5.76 .24  10.03
i 5 0    1.5  6.00  4 1
i 5 1.51 1.5  7.00  4 .97
i 5 3    1.5  8.00  6 .95
i 5 4.51 1.5  7.00  8 .89
</CsScore>
</CsoundSynthesizer>
