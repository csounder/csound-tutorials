<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-granular.csd: Granular Scenes
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ims       =         100
ifr       =         2*1.3113
a1        linseg    2000, 5, 100, p3 - 5, 100
k1        linseg    .0005, 5, .3, p3 -  5, .3
a3        grain     4000, ifr, a1, 0, 0, k1, 3, 2, .4
          outall    a3/36818
gafx1     =         a3
          endin

          instr     2
a1        line      100, p3, 0
k1        line      20000, p3, 0
a2        grain     k1, 4000+p4, a1, 0, 100, .005, 1, 2, .005
          outall    a2/36818
gafx2     =         a2
          endin

          instr     3
a1        linseg    0, p3/2, 50, p3/2, 0
k1        line      1000, p3, 20000
a2        grain     k1, 3000, a1, 1000, 1000, .01, 1, 4, .01
          outall    a2/36818
gafx3     =         a2
          endin

          instr     4
k1        line      .01, p3, .0001
a1        line      100, p3, 0
a2        grain     15000, 3000, a1, 1000, 10, k1, 1, 2, .01
          outall    a2/36818
gafx4     =         a2
          endin

          instr     5
ifr       =         4*1.3113
a1        =         4
a2        grain     3000, p4*ifr, a1, 3000, ifr / 2, .3, 3, 4, .3
          outall    a2/36818
gafx5     =         a2
          endin

          instr     6
k1        line      .001, p3, .01
a1        line      10, p3, 100
a2        grain     15000, 3000+p4, a1, 1000, 10, k1, 1, 2, .01
          outall    a2/36818
gafx6     =         a2
          endin

          instr     99
afx       =         (gafx1+gafx2+gafx3+gafx4+gafx5+gafx6)/12
a1        reverb    afx, 2
          outall    a1/36818
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 20 6
f 3 0 65536 1 "dl_break1.aif" 0 4 0
f 4 0 8192 7 0 192 1 8000 0
f 5 0 8192 8 0.010000 3822 0.810000 4370 0.000000
f 6 0 8192 8 0.930000 3770 0.010000 4422 0.960000
f 7 0 8192 8 0.930000 8192 0.010000
f 8 0 8192 8 0.000000 8192 1.000000

t 0 30

; i99 0 12
; i2 0 2 0

i 2 0   1.5 0
i 2 2   1.5 -1000
i 3 3.5 2.5
i 2 4   1.5 2000
s
f 0 1
s
t 0 30
i 2 0   2 0
i 2 1.5 2 -500
i 2 2.5 2 500
i 3 2.2 2
i 2 4   1 0
i 4 0   2
s
f 0 .5
s
t 0 30
i 2 0   2 0
i 2 1.5 2 -500
i 2 2.5 2 500
i 3 2.2 2
i 2 4   1 0
i 4 0   2
s
f 0 2
s
i 1 0  12
i 5 4  6  1
i 5 8  4  1
i 5 10 2  2

; i6 11 .4 0
; i6 11.75 .4 -500
; i6 12.75 .4 -1000
; i4 13.5  1.5
; i4 15 .5
; i6 15.75 .4 -1000
; i4 16.75 .5
; i6 17.5 1.5 -500
</CsScore>
</CsoundSynthesizer>
