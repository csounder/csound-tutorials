<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-boulanger-genbell-3.csd: Generative Bell 3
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
asig      foscili   .1+rnd(.3), 5+rnd(800), 1, 11/4, kindx, gisin
kpan1     linseg    0, 4, 1                    ; panning for first sound
kpan2     linseg    1, 4, 0                    ; panning for second sound ...
kpan2     delayk    kpan2, 2                   ; delayed by two seconds
a1        =         asig * kenv1
a2        =         asig * kenv2

aL1, aR1  pan2      a1, kpan1
aL2, aR2  pan2      a2, kpan2

          outs      (aL1+aL2)*.84, (aR1+aR2)*.84

gaL       +=        a1 * .7
gaR       +=        a1 * .7
          endin

          instr     verb
          denorm    gaL, gaR
aL, aR    reverbsc  gaL, gaR, .95, sr/2
          outs      aL*.84, aR*.84
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
i "verb" 0       59.98
i 1      0.0000  0.4681
i 1      0.4681  5.0885
i 1      5.5566  0.1015
i 1      5.6582  0.4939
i 1      6.1521  1.9970
i 1      8.1490  4.1184
i 1      12.2675 2.7221
i 1      14.9896 0.1885
i 1      15.1781 1.1925
i 1      16.3706 1.4260
i 1      17.7966 1.0602
i 1      18.8568 3.0181
i 1      21.8748 1.8278
i 1      23.7026 4.3168
i 1      28.0194 3.0546
i 1      31.0739 1.1052
i 1      32.1792 4.9989
i 1      37.1781 1.3976
i 1      38.5756 1.5632
i 1      40.1388 1.2797
i 1      41.4185 3.8530
i 1      45.2716 4.3139
i 1      49.5855 2.4791
i 1      52.0646 1.9188
</CsScore>
</CsoundSynthesizer>
