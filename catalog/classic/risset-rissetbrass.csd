<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; risset-rissetbrass.csd: Brass 200, Longer Version
; after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RISSET INSTRUMENT #200.orc
; BRASS-LIKE SOUNDS THROUGH INDEPENDENT CONTROL OF HARMONICS

          instr     1     ; RANDOM FREQUENCY MODULATION
i1        =         .1*p4*p5
gk1       randi     i1, p6
          endin

          instr     2     ; INSTRUMENTS 2-6 = PARTIALS 1-5 WITH
i1        =         1/p3  ; DIFFERENT ENVELOPES f2-f6
k1        oscil     p4, i1, 2
a1        oscili    k1, p5+gk1, 1
          outall    a1 * 8

gk1       =         0
gk1       init      0
          endin

          instr     3
i1        =         1/p3
k1        oscil     p4, i1, 3
a1        oscili    k1, p5+gk1, 1
          outall    a1 * 8

gk1       =         0
gk1       init      0
          endin

          instr     4
i1        =         1/p3
k1        oscil     p4, i1, 4
a1        oscili    k1, p5+gk1, 1
          outall    a1 * 8

gk1       =         0
gk1       init      0
          endin

          instr     5
i1        =         1/p3
k1        oscil     p4, i1, 5
a1        oscili    k1, p5+gk1, 1
          outall    a1 * 8

gk1       =         0
gk1       init      0
          endin

          instr     6
i1        =         1/p3
k1        oscil     p4, i1, 6
a1        oscili    k1, p5+gk1, 1
          outall    a1 * 8

gk1       =         0
gk1       init      0
          endin

          instr     7
i1        =         p6/12500
i2        =         p7/12500

a1        linen     p4, i1, p3, i2
a2        oscili    a1, p5+gk1, 1
          outall    a2*8

gk1       =         0
gk1       init      0
          endin
</CsInstruments>
<CsScore>
; #200.sco Brass-like Sounds through independent control of harmonics

f 1 0 512 9 1 1 0
f 2 0 512 7 0 10 .001 16 .282 14 .112 389 .178 44 .159 27 .008 12 .001
f 3 0 512 7 0 19 .001 415 .5 20 .355 36 .016 22 .001
f 4 0 512 7 0 23 .001 412 .56 77 .001
f 5 0 512 7 0 10 .001 9 .005 399 .224 13 .224 27 .178 54 .001
f 6 0 512 7 0 10 .001 11 .009 12 .089 12 .022 28 .022 153 .112 38 .178 81 .071 123 .062 44 .001

i 1 0 .17 .6     554  10
i 7 0 .17 .0061  554  7.5 140
i 7 0 .17 .00488 1108 7.5 110
i 7 0 .17 .0107  1662 12  85
i 7 0 .15 .00946 2216 14  80
i 7 0 .14 .00488 2770 24  65
i 7 0 .14 .0061  3324 27  60
i 7 0 .14 .00302 3878 32  60
i 7 0 .14 .0061  4432 30  60
i 7 0 .14 .00244 4986 35  60

i 1 2    .15 .6      293  10
i 7 2    .15 .00153  293  10 140
i 7 2    .15 .00244  586  10 110
i 7 2    .15 .00305  879  12 85
i 7 2    .15 .00534  1172 17 80
i 7 2    .15 .00549  1465 25 65
i 7 2.01 .15 .00458  1758 30 60
i 7 2.01 .15 .00305  2051 35 60
i 7 2.01 .13 .00244  2344 35 60
i 7 2.01 .14 .00153  2637 40 100
i 7 2.01 .14 .00244  2930 45 100
i 7 2.01 .14 .00427  3223 45 100
i 7 2.01 .13 .00275  3516 45 100
i 7 2.01 .13 .00137  3809 40 100
i 7 2.01 .13 .000763 4102 45 90

i 1 4 .4 .4    784  20
i 2 4 .4 .0244 784
i 3 4 .4 .0244 1568
i 4 4 .4 .0244 2352
i 5 4 .4 .0244 3136
i 6 4 .4 .0244 3920

i 1 5 .7 .4    830  20
i 2 5 .7 .0427 830
i 3 5 .7 .0305 1660
i 4 5 .7 .0305 2490
i 5 5 .7 .0305 3320
i 6 5 .7 .0305 4150

e
</CsScore>
</CsoundSynthesizer>
