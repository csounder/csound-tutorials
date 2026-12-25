<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-boulanger-genthunder.csd: Generative Thunder
; Richard Boulanger, René Nyffenegger. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; based on Thunder by ReneÌ Nyffenegger

gaL       init      0
gaR       init      0
          instr     1

ilen      =         p3
iamp      =         ampdb (p4)
ifrq      =         cpspch(p5)

k_feedback init      0

; FM C
; kfrqC   = 15
kfrqC     expseg    4.0, ilen, 1.0
kampC     =         0.09
kC_Cin    expseg    9.0, ilen, 4.0
kC_Min    =         1.41
kC_Iin    expseg    40.0, ilen, 20.0

aCout     foscili   kampC + k_feedback * 3, kfrqC+rnd(2), kC_Cin, kC_Min, kC_Iin, 1
kCout     downsamp  aCout

; FM M
; kfrqM      expseg   1.4, ilen,  1.0
kfrqM     =         1
kampM     expseg    9.0, ilen, 4.0
kM_Cin    expseg    14.0, ilen, 7.0
kM_Min    =         1
kM_Iin    =         10

aMout     foscili   kampM + k_feedback * 5, kfrqM+rnd(10), kM_Cin, kM_Min, kM_Iin, 1
kMout     downsamp  aMout

; FM I
kfrqI     =         750
kampI     expseg    55.0, ilen, 15.0
kI_Cin    =         1
kI_Min    expseg    10.0, ilen, 7.0
; kI_Iin    expseg 14.0, ilen,  2.0
kI_Iin    =         7 + k_feedback * 7

aIout     foscili   kampI, kfrqI+rnd(100), kI_Cin, kI_Min, kI_Iin, 1
kIout     downsamp  aIout

; FM out
kO_Cin    =         1
kO_Min    =         3
kO_Iin    =         7

afmout    foscili   1, ifrq+rnd(33), kO_Cin+kCout, kO_Min+kMout, kO_Iin+kIout, 1

; afmout_  rezzy  afmout, 90 , 90
; afmout   balance afmout_,afmout

afmout_   butterbp  afmout, ifrq, ifrq/10
afmoutf1  balance   afmout_, afmout

afmout_   butterlp  afmout, ifrq  ; , ifrq/20
afmoutf2  balance   afmout_, afmout

afmout    =         afmoutf2-afmoutf1

kfmout_   downsamp  afmout
k_feedback =         kfmout_

afmout_   delay     afmout, 0.009

kenv      linseg    0, 0.02, iamp, 0.5, iamp*0.5, ilen-0.52, 0
          outs      (kenv*afmout*.6)/166335, (kenv*afmout_*.6)/166335

gaL       +=        afmout*(rnd(.2)) * .6
gaR       +=        afmout_*(rnd(.2)) * .6
          endin

          instr     verb
          denorm    gaL, gaR
aL, aR    reverbsc  gaL, gaR, .95, sr/2
          outs      aL/166335, aR/166335
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i "verb" 0        117.23
i 1      0.0000   8.2453  81.7469 1.5723
i 1      2.3568   6.7762  94.3300 1.3196
i 1      9.1330   5.1031  77.1035 2.1170
i 1      10.2693  3.6512  96.6474 2.8651
i 1      14.2361  10.7736 77.9498 3.3647
i 1      16.3535  5.1646  92.2563 2.3194
i 1      25.0097  11.9088 86.9070 1.5047
i 1      27.2136  6.5703  94.5359 3.9744
i 1      36.9184  5.0725  81.7901 2.1550
i 1      38.2526  3.9016  95.7496 2.7935
i 1      42.1542  5.2707  75.0485 2.1846
i 1      43.5004  3.3963  87.4818 2.6050
i 1      47.4249  13.9664 76.3825 2.3973
i 1      50.3356  7.6509  89.4087 3.7804
i 1      61.3913  12.0189 76.0366 3.3782
i 1      63.5154  5.6880  94.8633 1.7457
i 1      73.4102  5.0396  82.8179 3.2029
i 1      74.9025  4.1105  91.3091 2.5790
i 1      79.0130  6.4197  75.6556 3.5837
i 1      80.8833  5.3294  90.0388 1.0807
i 1      86.2127  15.3362 80.5726 3.1235
i 1      89.0133  8.3056  92.5149 3.3844
i 1      101.5489 9.6788  82.1252 1.4862
i 1      103.2025 5.2110  92.4803 3.5634
</CsScore>
</CsoundSynthesizer>
