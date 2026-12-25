<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-hunkins-et-vitam.csd: Et Vitam Venturi III
; Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ET VITAM VENTURI III ARTHUR B. HUNKINS 1995
; PROGRAMMED IN CSOUND, WITH SCORE11 PREPROCESSING OF SCOREFILE

; And I look for the resurrection of the dead.
; And the life of the world to come.
; Apostles' Creed

; And Jesus said to him, "Verily I say to you,
; today you will be with me in paradise."
; Luke 23:43

gifreq    =         400  ; select between 350-500

; if      0, random selection

gicar     =         1

; 1       =         little mod
; 2       =         var, little
; 3       =         a lot
; 4       =         var, a lot

gicar1    =         (gicar == 1? .38: 1.1)
gifreq1   =         (gifreq > 0? gifreq: p4)

          instr     1

          tigoto    skip
ifreq     =         gifreq1
          if p4 == 2 igoto over
iamp      =         8500
ipan      =         1
icamp     =         (gicar > 2? .3: 0)
          igoto skip
over:
iamp      =         13500
ipan      =         2
icamp     =         (gicar > 2? .7: .2)
skip:
kamp      linen     1, p6, p3, p7
kamp      table     kamp * 511, 2
kamp2     linseg    0, p6, 1, p3 - p6 - p7, 1, p7, icamp * .5
kamp2     table     kamp2 * 511, 2
krand     randi     kamp * ifreq * .0086, 500, -.5
a1        foscil    iamp*kamp, ifreq+krand, 1, 1, kamp2*icamp, 1, -1
kpan      =         (ipan = 1? kamp2 * .5: 1 - (kamp2 * .5))
a2, a3, a4, a5 pan       a1, kpan, 1, 4, 1
          outs      a2/32768, a3/32768
          if p3 < 99 goto fin
          ihold
fin:
          endin

          instr     2, 3

          tigoto    skip
ifreq     =         gifreq1
ipan      =         (p4 < 20? 1: 2)
icamp     =         (int(gicar * .5) == (gicar * .5)? p8: gicar1)
icamp     =         (gicar == 2? icamp * .4: icamp)
idiv      =         int(p4/8)
ifac      =         p4 - (idiv * 8)
icfreq    table     ifac, 3
icfreq2   =         (p4 > 23? -icfreq: icfreq)
ifreq2    =         gifreq1 * icfreq2
ifreq3    =         gifreq1 + ifreq2
ifreq3    =         (ifreq3 > 1050? gifreq1 - ifreq2: ifreq3)
gifreq1   =         (ifreq3 < 260? gifreq1 - ifreq2: ifreq3)
skip:
kamp      linen     1, p6, p3, p7
kamp      table     kamp * 511, 2
kamp2     linseg    0, p6, 1, p3 - p6 - p7, 1, p7, .5
kamp2     table     kamp2 * 511, 2
krand     randi     kamp * ifreq * .0028, 500, -.5
a1        foscil    15000*kamp, ifreq+krand, 1, icfreq, kamp2*icamp, 1, -1
kpan      =         (ipan = 1? .5 - (kamp2 * .5): (kamp2 * .5) + .5)
a2, a3, a4, a5 pan       a1, kpan, 1, 4, 1
          outs      a2/32768, a3/32768
          if p3 < 99 goto fin
          ihold
fin:
          endin
</CsInstruments>
<CsScore>
; Et vitam venturi iii arthur b. hunkins 1995
; PROGRAMMED IN CSOUND
; Representative score preprocessed with score11
; (OUTPUT OF vitam.s11)

f 1 0 2048 10 1
f 2 0 512 8 0 256 .3 256 1 256 2
; F3 0 8 -2 .435 .39 .355 .348 .312 .284 .26 .2367
f 3 0 8 -2 .44 .42 .39 .37 .31 .29 .24 .22
f 4 0 8193 -9 .25 1 0
i 0 0.000   1.000  381
i 1 0.000   14.573 1   0 5 3
i 1 14.573  99.000 2   0 6 0
i 1 33      3      0   0 0 3
i 2 36.000  99.000 0   0 7 0   0.845
i 3 57.365  99.000 6   0 7 0   0.832
i 2 70.000  6.000  0   0 0 6   0
i 2 85.190  99.000 23  0 7 6   0.948
i 3 103.000 6.000  0   0 0 6   0
i 3 114.525 99.000 18  0 7 6   0.903
i 2 136.000 6.000  0   0 0 6   0
i 2 152.736 99.000 22  0 7 6   1.165
i 3 169.000 6.000  0   0 0 6   0
i 3 181.962 99.000 39  0 7 6   1.022
i 2 202.000 6.000  0   0 0 6   0
i 2 219.473 99.000 0   0 7 6   1.191
i 3 235.000 6.000  0   0 0 6   0
i 3 254.420 99.000 34  0 7 6   1.084
i 2 268.000 6.000  0   0 0 6   0
i 2 286.632 99.000 17  0 7 6   0.891
i 3 301.000 6.000  0   0 0 6   0
i 3 315.553 99.000 19  0 7 6   0.777
i 2 334.000 6.000  0   0 0 6   0
i 2 349.975 99.000 15  0 7 6   1.072
i 3 367.000 6.000  0   0 0 6   0
i 3 381.669 99.000 10  0 7 6   1.013
i 2 400     6      0   0 0 6   0
i 1 412.694 99.000 2   0 6 0
i 3 432     6      0   0 0 6   0
i 1 432.000 18.120 0   0 0 3
i 1 450.120 99.000 1   0 5 0
i 1 461     4.5    0   0 0 4.5
</CsScore>
</CsoundSynthesizer>
