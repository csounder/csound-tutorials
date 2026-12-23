<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3007.csd: Noise-Band Glissando
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB

          instr     7                 ; NOISE-BAND GLISSANDO
kamp      linen     10000/2731,p3*.08,p3,p3*.02 ; ENVELOPE OF THE NOISE
arnd      randi     kamp,15           ; THE NOISE BAND, 30 HZ WIDE
kfr       linseg    p4,p3,p5          ; THIS CONTROLS THE SWEEP OF THE OSCIL
kpan      oscil     .5,.33,11         ; A SLOW PAN
kpan      =         kpan+.5
agliss    oscil     arnd,kfr,11       ; THIS IS THE RING MODULATION
agliss    =         agliss*p6
          outch     1, agliss*kpan, 2, agliss*(1-kpan)
garvbsig  =         garvbsig+(agliss*.099)
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f11  0  2048  10 1 ; SINE

; ins  strt   dur   freq1  freq2  gain
i 7    0      3     500    100    0.05
i 7    1      5.5   25     175    0.05
i 7    1.33   2     200    135    0.01
i 7    1.84   1.75  100    700    0.01
i 7    2      2.55  1000   500    0.01
i 7    2.56   3     100    200    0.05
i 7    3      0.35  2000   100    0.01
i 7    3.98   0.55  200    1500   0.01
i 7    4.25   0.85  2000   100    0.01
i 7    4.55   2     100    1600   0.06
i 7    4.6    1     550    20     0.05
i 7    5.5    0.55  50     1300   0.01
i 7    5.9    0.75  1350   100    0.01
i 7    6.33   3     300    100    0.05
i 7    6.64   0.75  75     300    0.01
i 7    7      5     350    1000   0.05
i 7    7.66   2     125    1350   0.05
i 7    7.77   0.75  200    350    0.02
i 7    7.88   0.35  125    1350   0.02
i 7    7.99   3     785    75     0.03
i 7    8.11   5     1350   125    0.05
i 7    8.33   2     850    1250   0.03
i 7    8.44   0.5   1250   600    0.02
i 7    8.55   0.5   2350   800    0.01
i 7    8.66   0.75  1350   100    0.01
i 7    8.77   0.5   1350   450    0.01
i 7    8.88   0.5   450    1250   0.01
i 7    8.99   3     1350   185    0.05
i 7    9.11   1.5   550    135    0.03
i 7    9.52   0.75  585    75     0.01
i 7    9.83   1.5   2000   100    0.03
i 7    10.24  0.5   235    3500   0.006
i 7    10.55  0.5   1200   135    0.004
i 7    10.66  0.75  330    1435   0.003
i 7    10.77  0.5   155    1250   0.002
i 7    10.88  5     1250   120    0.001
; ins  strt  dur    time  hfdiff
i 99   0     19.88  6     .2
</CsScore>
</CsoundSynthesizer>
