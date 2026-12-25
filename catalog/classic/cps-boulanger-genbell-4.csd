<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-boulanger-genbell-4.csd: Generative Bell 4
; Richard Boulanger. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; based on the manual example shows "delayk" for fm index and
; a second "delayk" for panning

gaL       init      0
gaR       init      0

gisin     ftgen     0, 0, 2^10, 10, 1
          instr     1

kenv1     transeg   0, .02, 0, 1, 3.98, -6, 0  ; envelope
kenv2     delayk    kenv1, 2                   ; delayed by two seconds
kindx     expon     5, p3, 1                   ; fm index decreasing over p3
asig      foscili   .3*rnd(.5), 200+rnd(2000), 1, 11/4, kindx*rnd(1), gisin
kpan1     linseg    0, 4, 1                    ; panning for first sound
kpan2     linseg    1, 4, 0                    ; panning for second sound ...
kpan2     delayk    kpan2, 2                   ; delayed by two seconds
a1        =         asig * kenv1
a2        =         asig * kenv2

aL1, aR1  pan2      a1, kpan1
aL2, aR2  pan2      a2, kpan2

          outs      ((aL1+aL2)*.8)*6.4, ((aR1+aR2)*.8)*6.4

gaL       +=        a1*(rnd(.6)) * .6
gaR       +=        a2*(rnd(.6)) * .6
          endin

          instr     verb
          denorm    gaL, gaR
aL, aR    reverbsc  gaL, gaR, .95, sr/2
          outs      aL*6.4, aR*6.4
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
i "verb" 0        159.34
i 1      0.0000   6.5434
i 1      6.5434   9.9050
i 1      16.4484  5.8138
i 1      22.2622  3.0366
i 1      25.2988  6.6094
i 1      31.9082  1.7986
i 1      33.7068  6.0309
i 1      39.7376  9.0812
i 1      48.8188  3.7830
i 1      52.6018  3.9797
i 1      56.5816  5.0420
i 1      61.6236  4.5213
i 1      66.1449  15.4886
i 1      81.6335  7.0363
i 1      88.6698  0.6669
i 1      89.3367  2.7749
i 1      92.1116  12.9185
i 1      105.0301 1.7794
i 1      106.8095 5.8849
i 1      112.6945 8.1475
i 1      120.8419 6.8324
i 1      127.6743 18.3003
i 1      145.9747 1.1059
i 1      147.0806 6.2599
</CsScore>
</CsoundSynthesizer>
