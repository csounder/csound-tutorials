<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3408.csd: Stalactite
; John ffitch. From The Csound Book, CD-ROM chapter 34. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

          instr     1, 2, 3, 4, 5, 6  ; PLUCKED STRINGS, TWICE
il        =         p6*p6
ir        =         1-p6*p6
ipch      table     p4, 2             ; CONVERT PARAMETER TO CPS
ishft     gauss     ipch/50           ; SHIFT BY RELATIVE AMOUNT
aenv      linseg    1, p3-.05, 1, .05, 0, .01, 0
ag        wgpluck2  0.3, p5/3, (ipch), 0.3, 0.3
agleft    repluck   0.35, p5/4, (ipch+ishft), 0.25, 0.25, ag
agg       butterhp  agleft, 100
agh       balance   agg, agleft
all       =         2.95*agh*aenv
          outch     1, all*il, 2, all*ir
ga1       =         ga1+all
          endin

          instr     7                 ; NOISE AT A PITCH
; WHITE NOISE AT PITCH WITH AMPLITUDE MODIFICATIONS
ipch      table     p4, 2             ; CONVERT PARAMETER TO CPS
kband     line      195.094106, p3, 5
kenv      linseg    7000/32768, p3-.05, 7000/32768, .05, 0, .01, 0
a1        rand      kenv
a2        butterbp  a1, ipch, kband
          outch     1, a2, 2, a2
          endin

          instr     8                 ; SHAKER, LEFT
          if        p3<0.2 goto sil
ae        expseg    1,p3*0.7,1,p3*0.3,0.01
a0        =         0
a1        shaker    p4, 292.987041, 3, 0.99, 100, 0
          outch     1, ae*a1, 2, a0
ga1       =         ga1+a1
sil:
          endin

          instr     9                 ; PULSE
idur      =         p3
iamp2     =         p4*.4
iamp4     =         p4*.15
a5        randi     p4, 1500
a5        oscili    a5, 1/idur, 5
a5        oscili    a5, 4000, 1
a3        oscili    iamp4, 1/idur, 5
a3        oscili    a3, 33.1, 3
a1        oscili    iamp2, 1/idur, 4
a1        oscili    a1, 324.339228, 1
all       =         a1+a3+a5
          outch     1, all, 2, all
ga1       =         ga1+all
          endin

          instr     10                ; SHAKER, RIGHT
          if        p3<0.2 goto sil
ae        expseg    1,p3*0.7,1,p3*0.3,0.01
a0        =         0
a1        shaker    p4, 418.193370, 2, 0.99, 100, 0
          outch     1, a0, 2, a1*ae
ga1       =         ga1+a1
sil:
          endin

          instr     11                ; THE LORENZ EQUATIONS AS TIMBRE
p3        =         p3*5
il        =         p6*p6
ir        =         1-p6*p6
p5        =         p5*1.3
ax,ay,az  lorenz    10, 28, 2.667, 0.01, 0.6, 0.6, 0.6, 1
ipch      table     p4, 2             ; CONVERT PARAMETER TO CPS
kshft     gauss     ipch/50           ; SHIFT BY RELATIVE AMOUNT
aamp      oscil     p5/1.5, 1/p3, 11
al        oscil3    1, ipch, 1
ar        oscil3    1, ipch+kshft, 1
a2        oscil3    ax, ipch*2, 1
a3        oscil3    ay, ipch*3, 1
a5        oscil3    az, ipch*5, 1
a2        balance   a2, al/9
a3        balance   a3, al/25
a5        balance   a5, al/49
as        =         a2+a3+a5
at        alpass    as, 0.25, 2
          outch     1, aamp*il*(at+as+al), 2, aamp*ir*(ar+at+as)
ga1       =         ga1+as
          endin

          instr     99                ; REVERB
a1        reverb2   0.1*ga1, 1, 0.9
          outch     1, a1, 2, a1
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1                                                                       ; SINE
f2   0  128   -2 136.683288 143.810617 151.309600 159.199616 167.501056 176.235373 185.425140 195.094106 205.267258 215.970888 227.232657 239.081670 251.548547 264.665508 278.466451 292.987041 308.264806 324.339228 341.251848 359.046373 377.768792 397.467488 418.193370 440.000000 462.943733 487.083864 512.482778 539.206115 567.322936 596.905904 628.031472 660.780078 695.236354 731.489349 769.632750 809.765133 851.990212 896.417113 943.160647 992.341616 1044.087119 1098.530883 1155.813609 1216.083334 1279.495815 1346.214930 1416.413103 1490.271750 1567.981744 1649.743914 1735.769560 1826.281000 1921.512146 2021.709105 2127.130819 2238.049733 2354.752496 2477.540708 2606.731692 2742.659320 2885.674874 3036.147953 3194.467427 3361.042446 3536.303494 3720.703503 3914.719022 4118.851451 4333.628335 4559.604727 4797.364623 5047.522473 5310.724766 5587.651703 5879.018953 6185.579504 6508.125608 6847.490830 7204.552200 7580.232480 7975.502552 8391.383922 8828.951363 9289.335692 9773.726691 10283.376186 10819.601276 11383.787742 11977.393626 12601.952999 13259.079925 13950.472635 14677.917913 15443.295714 16248.584025 17095.863972 17987.325204 18925.271546 19912.126958 20950.441796 22042.899403 23192.323046 24401.683211 25674.105278 27012.877600 28421.460002 29903.492720 31462.805808 33103.429041 34829.602323 36645.786649 38556.675631 40567.207629 42682.578513 44908.255090 47249.989235 49713.832751 52306.153013 55033.649422 57903.370717 60922.733194 64099.539868 67442.000644 70958.753530 74658.886961 78551.963289 82648.043490 ; A SCALE IN STEPS OF 88 CENTS
f3   0  512   9 10 1 0 16 1.5 0 22 2 0 23 1.5 0                                          ; INHARMONIC PARTIALS
f4   0  513   5 256 512 1                                                                ; DECAY
f5   0  513   5 4096 512 1                                                               ; STEEPER DECAY

; ins  strt     dur     key  amp     pan
i 2    0        0.9     42   0.2136  0.5
; ins  strt     dur     amp
i 9    0        0.15    0.2747
; ins  strt  dur
i 99   0     181.5
; ins  strt     dur     key  amp      pan
i 1    0.012    0.3795  3    0.06104  0.218
i 1    0.0465   0.393   8    0.06104  0.562
i 1    0.1395   0.408   20   0.06104  1
; ins  strt     dur     key  amp     pan
i 3    0.318    0.4635  30   0.1068  0.746
; ins  strt     dur     amp
i 8    0.318    0.1545  0.03052
; ins  strt     dur     key  amp     pan
i 4    0.537    0.726   15   0.1221  0.892
; ins  strt     dur     key  amp      pan
i 5    0.5445   0.1845  8    0.09155  0.578
; ins  strt     dur     amp
i 10   0.5445   0.0615  0.02441
; ins  strt     dur     key  amp      pan
i 1    0.585    0.36    11   0.06104  0.755
i 1    0.696    0.399   25   0.06104  0.946
; ins  strt     dur     key  amp     pan
i 6    0.8865   0.495   28   0.1068  0.852
; ins  strt     dur     key  amp     pan
i 3    1.1145   0.795   13   0.1068  0.842
; ins  strt     dur     amp
i 8    1.1145   0.2655  0.03052
; ins  strt     dur     key  amp     pan
i 3    1.134    0.273   10   0.1068  0.686
; ins  strt     dur     amp
i 8    1.134    0.0915  0.03052
; ins  strt     dur     key  amp      pan
i 1    1.2075   0.381   18   0.06104  0.983
; ins  strt     dur     key  amp     pan
i 4    1.374    0.4335  32   0.1221  0.594
; ins  strt     dur     key  amp      pan
i 5    1.59     0.6585  18   0.09155  0.976
; ins  strt     dur     amp
i 10   1.59     0.219   0.02441
; ins  strt     dur     key  amp      pan
i 1    1.602    0.1965  10   0.06104  0.704
; ins  strt     dur     key  amp     pan
i 6    1.6545   0.3555  15   0.1068  0.9
; ins  strt     dur     key  amp      pan
i 1    1.7925   0.408   30   0.06104  0.744
; ins  strt     dur     key  amp     pan
i 3    1.995    0.5745  22   0.1068  0.996
; ins  strt     dur     amp
i 8    1.995    0.192   0.03052
; ins  strt     dur     key  amp     pan
i 4    2.2215   0.954   9    0.1221  0.649
i 4    2.232    0.2355  6    0.1221  0.441
; ins  strt     dur     key  amp      pan
i 1    2.2695   0.3675  10   0.06104  0.682
; ins  strt     dur     key  amp      pan
i 5    2.373    0.402   23   0.09155  0.982
; ins  strt     dur     amp
i 10   2.373    0.1335  0.02441
; ins  strt     dur     key  amp     pan
i 6    2.559    0.4815  29   0.1068  0.803
; ins  strt     dur     key  amp     pan
i 2    2.784    0.762   14   0.2136  0.866
; ins  strt     dur     amp
i 9    2.784    0.762   0.06104
; ins  strt     dur     key  amp      pan
i 1    2.802    0.249   10   0.06104  0.666
i 1    2.8665   0.369   17   0.06104  0.952
; ins  strt     dur     key  amp     pan
i 3    3.0225   0.4185  32   0.1068  0.64
; ins  strt     dur     amp
i 8    3.0225   0.1395  0.03052
; ins  strt     dur     key  amp     pan
i 4    3.231    0.63    19   0.1221  0.989
; ins  strt     dur     key  amp     pan
i 6    3.465    0.9675  9    0.1068  0.607
i 6    3.486    0.306   8    0.1068  0.565
; ins  strt     dur     key  amp      pan
i 1    3.5535   0.3885  16   0.06104  0.944
; ins  strt     dur     key  amp     pan
i 2    3.711    0.4275  31   0.2136  0.671
; ins  strt     dur     amp
i 9    3.711    0.4275  0.06104
; ins  strt     dur     key  amp     pan
i 3    3.9195   0.645   18   0.1068  0.978
; ins  strt     dur     amp
i 8    3.9195   0.2145  0.03052
; ins  strt     dur     key  amp      pan
i 5    4.149    1.017   8    0.09155  0.536
; ins  strt     dur     amp
i 10   4.149    0.339   0.02441
; ins  strt     dur     key  amp      pan
i 5    4.158    0.2445  5    0.09155  0.369
; ins  strt     dur     amp
i 10   4.158    0.081   0.02441
; ins  strt     dur     key  amp      pan
i 1    4.1895   0.36    9    0.06104  0.597
i 1    4.281    0.4035  20   0.06104  1
; ins  strt     dur     key  amp     pan
i 6    4.4595   0.4635  30   0.1068  0.711
; ins  strt     dur     key  amp     pan
i 3    4.68     0.729   15   0.1068  0.914
; ins  strt     dur     amp
i 8    4.68     0.243   0.03052
; ins  strt     dur     key  amp     pan
i 3    4.6935   0.2175  10   0.1068  0.66
; ins  strt     dur     amp
i 8    4.6935   0.072   0.03052
; ins  strt     dur     key  amp      pan
i 1    4.749    0.366   15   0.06104  0.906
; ins  strt     dur     key  amp     pan
i 4    4.893    0.414   30   0.1221  0.726
; ins  strt     dur     key  amp      pan
i 5    5.0955   0.5895  21   0.09155  1
; ins  strt     dur     amp
i 10   5.0955   0.1965  0.02441
; ins  strt     dur     key  amp     pan
i 6    5.322    0.9525  9    0.1068  0.606
; ins  strt     dur     key  amp      pan
i 1    5.3265   0.189   5    0.06104  0.361
i 1    5.352    0.357   7    0.06104  0.504
; ins  strt     dur     key  amp     pan
i 2    5.424    0.3915  17   0.2136  0.954
; ins  strt     dur     amp
i 9    5.424    0.3915  0.06104
; ins  strt     dur     key  amp     pan
i 3    5.586    0.4335  31   0.1068  0.683
; ins  strt     dur     amp
i 8    5.586    0.144   0.03052
; ins  strt     dur     key  amp     pan
i 4    5.796    0.6675  17   0.1221  0.959
; ins  strt     dur     key  amp      pan
i 5    6.0255   1.086   7    0.09155  0.501
; ins  strt     dur     amp
i 10   6.0255   0.3615  0.02441
; ins  strt     dur     key  amp      pan
i 1    6.0315   0.2175  5    0.06104  0.328
i 1    6.0585   0.372   7    0.06104  0.516
; ins  strt     dur     key  amp     pan
i 6    6.135    0.4035  17   0.1068  0.971
; ins  strt     dur     key  amp     pan
i 2    6.3015   0.4395  31   0.2136  0.678
; ins  strt     dur     amp
i 9    6.3015   0.4395  0.06104
; ins  strt     dur     key  amp     pan
i 3    6.5145   0.693   16   0.1068  0.946
; ins  strt     dur     amp
i 8    6.5145   0.231   0.03052
; ins  strt     dur     key  amp     pan
i 4    6.75     1.0275  8    0.1221  0.534
; ins  strt     dur     key  amp      pan
i 1    6.768    0.306   7    0.06104  0.499
i 1    6.8265   0.39    14   0.06104  0.884
; ins  strt     dur     key  amp      pan
i 5    6.972    0.417   30   0.09155  0.756
; ins  strt     dur     amp
i 10   6.972    0.1395  0.02441
; ins  strt     dur     key  amp     pan
i 6    7.173    0.6015  20   0.1068  0.997
; ins  strt     dur     key  amp     pan
i 3    7.3935   1.0665  7    0.1068  0.511
; ins  strt     dur     amp
i 8    7.3935   0.3555  0.03052
; ins  strt     dur     key  amp     pan
i 4    7.617    2.838   1    0.1221  0.078
; ins  strt     dur     key  amp      pan
i 5    7.83     0.315   77   0.9155   0.289
; ins  strt     dur     amp
i 10   7.83     0.105   0.02441
; ins  strt     dur     key  amp     pan
i 6    8.0055   0.306   68   1.068   0.829
; ins  strt     dur     key  amp     pan
i 2    8.1      0.2535  53   2.136   0.822
; ins  strt     dur     amp
i 9    8.1      0.2535  0.06104
; ins  strt     dur     key  amp     pan
i 2    8.1405   0.15    62   2.136   0.996
; ins  strt     dur     amp
i 9    8.1405   0.15    0.06104
; ins  strt     dur     key  amp      pan
i 1    8.1615   0.072   75   0.6104   0.43
i 1    8.193    0.6105  3    0.06104  0.229
i 1    8.2665   0.4185  15   0.06104  0.898
; ins  strt     dur     key  amp     pan
i 3    8.4225   0.441   29   0.1068  0.789
; ins  strt     dur     amp
i 8    8.4225   0.147   0.03052
; ins  strt     dur     key  amp     pan
i 4    8.625    0.6735  16   0.1221  0.933
; ins  strt     dur     key  amp     pan
i 6    8.835    1.3785  4    0.1068  0.254
; ins  strt     dur     key  amp     pan
i 2    9.0285   0.3045  75   2.136   0.452
; ins  strt     dur     amp
i 9    9.0285   0.3045  0.06104
; ins  strt     dur     key  amp     pan
i 2    9.165    0.2835  61   2.136   1
; ins  strt     dur     amp
i 9    9.165    0.2835  0.06104
; ins  strt     dur     key  amp     pan
i 3    9.222    0.195   54   1.068   0.865
; ins  strt     dur     amp
i 8    9.222    0.0645  0.03052
; ins  strt     dur     key  amp      pan
i 1    9.2445   0.081   69   0.6104   0.782
i 1    9.261    0.048   78   0.6104   0.199
i 1    9.288    0.4905  4    0.06104  0.287
i 1    9.354    0.4155  14   0.06104  0.879
; ins  strt     dur     key  amp     pan
i 4    9.5055   0.4335  29   0.1221  0.78
; ins  strt     dur     key  amp      pan
i 5    9.7065   0.651   17   0.09155  0.967
; ins  strt     dur     amp
i 10   9.7065   0.2175  0.02441
; ins  strt     dur     key  amp     pan
i 2    9.9195   1.239   5    0.2136  0.339
; ins  strt     dur     amp
i 9    9.9195   1.239   0.06104
; ins  strt     dur     key  amp     pan
i 3    10.1205  0.309   76   1.068   0.317
; ins  strt     dur     amp
i 8    10.1205  0.1035  0.03052
; ins  strt     dur     key  amp     pan
i 4    10.275   0.294   64   1.221   0.956
i 4    10.344   0.219   52   1.221   0.776
; ins  strt     dur     key  amp      pan
i 1    10.3725  0.1005  67   0.6104   0.89
i 1    10.389   0.054   77   0.6104   0.278
i 1    10.416   0.495   4    0.06104  0.256
; ins  strt     dur     key  amp      pan
i 5    10.4835  0.414   14   0.09155  0.869
; ins  strt     dur     amp
i 10   10.4835  0.138   0.02441
; ins  strt     dur     key  amp     pan
i 6    10.6335  0.432   29   0.1068  0.792
; ins  strt     dur     key  amp     pan
i 2    10.833   0.6495  17   0.2136  0.967
; ins  strt     dur     amp
i 9    10.833   0.6495  0.06104
; ins  strt     dur     key  amp     pan
i 3    11.0445  1.236   5    0.1068  0.324
; ins  strt     dur     amp
i 8    11.0445  0.4125  0.03052
; ins  strt     dur     key  amp     pan
i 4    11.2425  0.306   76   1.221   0.369
; ins  strt     dur     key  amp      pan
i 5    11.388   0.288   63   0.9155   0.984
; ins  strt     dur     amp
i 10   11.388   0.096   0.02441
; ins  strt     dur     key  amp      pan
i 1    11.451   0.2085  52   0.6104   0.808
i 1    11.4765  0.0885  68   0.6104   0.846
i 1    11.4915  0.048   77   0.6104   0.26
i 1    11.5155  0.5265  3    0.06104  0.21
; ins  strt     dur     key  amp     pan
i 6    11.5725  0.414   12   0.1068  0.787
; ins  strt     dur     key  amp     pan
i 2    11.7075  0.426   27   0.2136  0.861
; ins  strt     dur     amp
i 9    11.7075  0.426   0.06104
; ins  strt     dur     key  amp     pan
i 3    11.9025  0.591   20   0.1068  1
; ins  strt     dur     amp
i 8    11.9025  0.1965  0.03052
; ins  strt     dur     key  amp     pan
i 4    12.114   1.1265  6    0.1221  0.451
; ins  strt     dur     key  amp      pan
i 5    12.315   0.3075  77   0.9155   0.25
; ins  strt     dur     amp
i 10   12.315   0.102   0.02441
; ins  strt     dur     key  amp     pan
i 6    12.4725  0.2955  65   1.068   0.928
; ins  strt     dur     key  amp      pan
i 1    12.546   0.225   52   0.6104   0.788
i 1    12.5775  0.114   66   0.6104   0.902
; ins  strt     dur     key  amp     pan
i 2    12.6     0.0705  78   2.136   0.231
; ins  strt     dur     amp
i 9    12.6     0.0705  0.06104
; ins  strt     dur     key  amp      pan
i 1    12.6405  0.4875  6    0.06104  0.434
i 1    12.735   0.426   19   0.06104  0.997
; ins  strt     dur     key  amp     pan
i 3    12.912   0.477   28   0.1068  0.828
; ins  strt     dur     amp
i 8    12.912   0.159   0.03052
; ins  strt     dur     key  amp     pan
i 4    13.125   0.768   13   0.1221  0.823
; ins  strt     dur     key  amp     pan
i 6    13.3485  1.4175  4    0.1068  0.278
; ins  strt     dur     key  amp     pan
i 2    13.569   0.3165  79   2.136   0.101
; ins  strt     dur     amp
i 9    13.569   0.3165  0.06104
; ins  strt     dur     key  amp     pan
i 3    13.7655  0.312   73   1.068   0.561
; ins  strt     dur     amp
i 8    13.7655  0.1035  0.03052
; ins  strt     dur     key  amp     pan
i 4    13.902   0.2865  60   1.221   0.999
i 4    13.956   0.192   53   1.221   0.811
; ins  strt     dur     key  amp      pan
i 1    13.9725  0.0585  68   0.6104   0.844
; ins  strt     dur     key  amp      pan
i 5    14.2065  0.3375  74   0.9155   0.472
; ins  strt     dur     amp
i 10   14.2065  0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 2    14.4195  0.324   73   2.136   0.524
; ins  strt     dur     amp
i 9    14.4195  0.324   0.06104
; ins  strt     dur     key  amp     pan
i 3    14.5875  0.3045  65   1.068   0.942
; ins  strt     dur     amp
i 8    14.5875  0.102   0.03052
; ins  strt     dur     key  amp     pan
i 3    14.664   0.2355  50   1.068   0.683
; ins  strt     dur     amp
i 8    14.664   0.078   0.03052
; ins  strt     dur     key  amp      pan
i 1    14.691   0.1035  64   0.6104   0.972
i 1    14.6985  0.024   74   0.6104   0.506
; ins  strt     dur     key  amp     pan
i 4    14.931   0.33    77   1.221   0.288
; ins  strt     dur     key  amp     pan
i 6    15.1485  0.3225  75   1.068   0.391
; ins  strt     dur     key  amp     pan
i 2    15.3285  0.309   68   2.136   0.826
; ins  strt     dur     amp
i 9    15.3285  0.309   0.06104
; ins  strt     dur     key  amp     pan
i 2    15.429   0.2595  53   2.136   0.829
; ins  strt     dur     amp
i 9    15.429   0.2595  0.06104
; ins  strt     dur     key  amp      pan
i 1    15.468   0.1545  60   0.6104   1
; ins  strt     dur     key  amp     pan
i 3    15.486   0.06    73   1.068   0.531
; ins  strt     dur     amp
i 8    15.486   0.0195  0.03052
; ins  strt     dur     key  amp      pan
i 1    15.5055  0.8205  1    0.06104  0.007
i 1    15.546   0.4275  8    0.06104  0.549
i 1    15.648   0.4185  21   0.06104  0.998
; ins  strt     dur     key  amp     pan
i 4    15.8295  0.483   28   0.1221  0.847
; ins  strt     dur     key  amp     pan
i 6    16.047   0.807   12   0.1068  0.809
; ins  strt     dur     key  amp     pan
i 2    16.278   1.2915  5    0.2136  0.369
; ins  strt     dur     amp
i 9    16.278   1.2915  0.06104
; ins  strt     dur     key  amp     pan
i 2    16.2825  0.21    4    0.2136  0.24
; ins  strt     dur     amp
i 9    16.2825  0.21    0.06104
; ins  strt     dur     key  amp      pan
i 1    16.3035  0.345   6    0.06104  0.388
i 1    16.3605  0.399   13   0.06104  0.843
; ins  strt     dur     key  amp     pan
i 3    16.5     0.417   29   0.1068  0.807
; ins  strt     dur     amp
i 8    16.5     0.1395  0.03052
; ins  strt     dur     key  amp     pan
i 4    16.698   0.5955  20   0.1221  0.999
; ins  strt     dur     key  amp      pan
i 5    16.914   1.056   7    0.09155  0.49
; ins  strt     dur     amp
i 10   16.914   0.3525  0.02441
; ins  strt     dur     key  amp     pan
i 2    17.1285  0.3105  80   2.136   0.069
; ins  strt     dur     amp
i 9    17.1285  0.3105  0.06104
; ins  strt     dur     key  amp     pan
i 3    17.316   0.3075  71   1.068   0.66
; ins  strt     dur     amp
i 8    17.316   0.102   0.03052
; ins  strt     dur     key  amp     pan
i 3    17.433   0.2715  57   1.068   0.954
; ins  strt     dur     amp
i 8    17.433   0.09    0.03052
; ins  strt     dur     key  amp     pan
i 4    17.481   0.174   57   1.221   0.963
; ins  strt     dur     key  amp      pan
i 1    17.502   0.072   72   0.6104   0.64
i 1    17.5215  0.06    80   0.6104   0.04
i 1    17.5635  0.4335  8    0.06104  0.543
; ins  strt     dur     key  amp      pan
i 5    17.667   0.4215  21   0.09155  0.997
; ins  strt     dur     amp
i 10   17.667   0.141   0.02441
; ins  strt     dur     key  amp     pan
i 6    17.85    0.492   27   0.1068  0.865
; ins  strt     dur     key  amp     pan
i 2    18.066   0.8055  12   0.2136  0.788
; ins  strt     dur     amp
i 9    18.066   0.8055  0.06104
; ins  strt     dur     key  amp     pan
i 3    18.294   1.4325  4    0.1068  0.308
; ins  strt     dur     amp
i 8    18.294   0.477   0.03052
; ins  strt     dur     key  amp     pan
i 4    18.5235  2.88    1    0.1221  0.068
; ins  strt     dur     key  amp     pan
i 6    18.75    0.321   79   1.068   0.096
; ins  strt     dur     key  amp     pan
i 2    18.963   0.318   76   2.136   0.366
; ins  strt     dur     amp
i 9    18.963   0.318   0.06104
; ins  strt     dur     key  amp     pan
i 3    19.137   0.3045  67   1.068   0.873
; ins  strt     dur     amp
i 8    19.137   0.102   0.03052
; ins  strt     dur     key  amp     pan
i 3    19.2255  0.2475  52   1.068   0.774
; ins  strt     dur     amp
i 8    19.2255  0.0825  0.03052
; ins  strt     dur     key  amp     pan
i 4    19.26    0.135   63   1.221   0.987
; ins  strt     dur     key  amp      pan
i 1    19.2795  0.0615  75   0.6104   0.419
i 1    19.305   0.552   3    0.06104  0.16
i 1    19.365   0.423   12   0.06104  0.792
; ins  strt     dur     key  amp      pan
i 5    19.5045  0.4305  27   0.09155  0.856
; ins  strt     dur     amp
i 10   19.5045  0.144   0.02441
; ins  strt     dur     key  amp     pan
i 6    19.698   0.606   19   0.1068  0.995
; ins  strt     dur     key  amp     pan
i 2    19.9065  1.1205  6    0.2136  0.389
; ins  strt     dur     amp
i 9    19.9065  1.1205  0.06104
; ins  strt     dur     key  amp     pan
i 3    20.1015  0.3045  76   1.068   0.37
; ins  strt     dur     amp
i 8    20.1015  0.102   0.03052
; ins  strt     dur     key  amp     pan
i 4    20.2425  0.2865  62   1.221   0.991
; ins  strt     dur     key  amp      pan
i 1    20.304   0.204   53   0.6104   0.845
i 1    20.3295  0.09    69   0.6104   0.805
; ins  strt     dur     key  amp      pan
i 5    20.349   0.06    78   0.9155   0.173
; ins  strt     dur     amp
i 10   20.349   0.0195  0.02441
; ins  strt     dur     key  amp      pan
i 1    20.3835  0.4575  6    0.06104  0.405
i 1    20.4705  0.417   18   0.06104  0.982
; ins  strt     dur     key  amp     pan
i 6    20.643   0.462   29   0.1068  0.768
; ins  strt     dur     key  amp     pan
i 2    20.8545  0.738   14   0.2136  0.88
; ins  strt     dur     amp
i 9    20.8545  0.738   0.06104
; ins  strt     dur     key  amp     pan
i 4    21.081   1.275   5    0.1221  0.362
; ins  strt     dur     key  amp      pan
i 5    21.309   2.8665  1    0.09155  0.062
; ins  strt     dur     amp
i 10   21.309   0.9555  0.02441
; ins  strt     dur     key  amp     pan
i 6    21.531   0.3195  78   1.068   0.172
; ins  strt     dur     key  amp     pan
i 2    21.729   0.3135  73   2.136   0.569
; ins  strt     dur     amp
i 9    21.729   0.3135  0.06104
; ins  strt     dur     key  amp     pan
i 3    21.8685  0.2895  60   1.068   1
; ins  strt     dur     amp
i 8    21.8685  0.096   0.03052
; ins  strt     dur     key  amp     pan
i 3    21.924   0.195   52   1.068   0.782
; ins  strt     dur     amp
i 8    21.924   0.0645  0.03052
; ins  strt     dur     key  amp      pan
i 1    21.939   0.0555  67   0.6104   0.868
; ins  strt     dur     key  amp      pan
i 5    22.1685  0.336   73   0.9155   0.538
; ins  strt     dur     amp
i 10   22.1685  0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 6    22.371   0.3195  71   1.068   0.682
; ins  strt     dur     key  amp     pan
i 2    22.509   0.291   59   2.136   0.992
; ins  strt     dur     amp
i 9    22.509   0.291   0.06104
; ins  strt     dur     key  amp     pan
i 2    22.56    0.1905  51   2.136   0.736
; ins  strt     dur     amp
i 9    22.56    0.1905  0.06104
; ins  strt     dur     key  amp      pan
i 1    22.569   0.0315  66   0.6104   0.908
; ins  strt     dur     key  amp     pan
i 3    22.7805  0.33    70   1.068   0.759
; ins  strt     dur     amp
i 8    22.7805  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    22.9335  0.3     61   1.221   1
; ins  strt     dur     key  amp      pan
i 1    22.992   0.2085  48   0.06104  0.566
i 1    22.9995  0.0285  63   0.6104   0.974
; ins  strt     dur     key  amp      pan
i 5    23.202   0.33    67   0.9155   0.891
; ins  strt     dur     amp
i 10   23.202   0.1095  0.02441
; ins  strt     dur     key  amp     pan
i 6    23.3265  0.2865  55   1.068   0.894
; ins  strt     dur     key  amp      pan
i 1    23.367   0.168   51   0.6104   0.755
; ins  strt     dur     key  amp     pan
i 3    23.5965  0.357   65   1.068   0.944
; ins  strt     dur     amp
i 8    23.5965  0.1185  0.03052
; ins  strt     dur     key  amp     pan
i 4    23.772   0.3195  62   1.221   0.991
i 4    23.8485  0.2415  47   0.1221  0.483
; ins  strt     dur     key  amp      pan
i 1    23.8665  0.069   61   0.6104   1
; ins  strt     dur     key  amp      pan
i 5    24.081   0.3375  68   0.9155   0.853
; ins  strt     dur     amp
i 10   24.081   0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 6    24.234   0.303   60   1.068   0.997
; ins  strt     dur     key  amp      pan
i 1    24.2895  0.2055  47   0.06104  0.498
i 1    24.291   0.006   62   0.6104   0.99
; ins  strt     dur     key  amp     pan
i 2    24.4755  0.3255  63   2.136   0.982
; ins  strt     dur     amp
i 9    24.4755  0.3255  0.06104
; ins  strt     dur     key  amp     pan
i 3    24.5655  0.2595  48   0.1068  0.56
; ins  strt     dur     amp
i 8    24.5655  0.087   0.03052
; ins  strt     dur     key  amp      pan
i 1    24.591   0.1035  58   0.6104   0.987
; ins  strt     dur     key  amp     pan
i 4    24.813   0.3435  68   1.221   0.839
; ins  strt     dur     key  amp      pan
i 5    24.9855  0.312   63   0.9155   0.983
; ins  strt     dur     amp
i 10   24.9855  0.1035  0.02441
; ins  strt     dur     key  amp     pan
i 6    25.059   0.237   48   0.1068  0.538
; ins  strt     dur     key  amp      pan
i 1    25.0785  0.075   62   0.6104   0.996
; ins  strt     dur     key  amp     pan
i 2    25.3005  0.3405  69   2.136   0.776
; ins  strt     dur     amp
i 9    25.3005  0.3405  0.06104
; ins  strt     dur     key  amp     pan
i 3    25.4715  0.3105  64   1.068   0.971
; ins  strt     dur     amp
i 8    25.4715  0.1035  0.03052
; ins  strt     dur     key  amp      pan
i 1    25.5495  0.2415  48   0.06104  0.584
; ins  strt     dur     key  amp     pan
i 4    25.572   0.087   62   1.221   0.994
; ins  strt     dur     key  amp      pan
i 5    25.8015  0.3405  71   0.9155   0.703
; ins  strt     dur     amp
i 10   25.8015  0.114   0.02441
; ins  strt     dur     key  amp     pan
i 6    25.9935  0.3195  68   1.068   0.836
; ins  strt     dur     key  amp     pan
i 2    26.106   0.2745  54   2.136   0.867
; ins  strt     dur     amp
i 9    26.106   0.2745  0.06104
; ins  strt     dur     key  amp      pan
i 1    26.1465  0.1605  56   0.6104   0.928
i 1    26.1525  0.0225  69   0.6104   0.783
; ins  strt     dur     key  amp     pan
i 3    26.37    0.3285  72   1.068   0.639
; ins  strt     dur     amp
i 8    26.37    0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    26.5365  0.3075  64   1.221   0.961
; ins  strt     dur     key  amp      pan
i 1    26.613   0.2355  49   0.06104  0.634
i 1    26.637   0.0915  63   0.6104   0.981
; ins  strt     dur     key  amp     pan
i 6    26.8725  0.3435  72   1.068   0.607
; ins  strt     dur     key  amp     pan
i 2    27.0825  0.324   72   2.136   0.612
; ins  strt     dur     amp
i 9    27.0825  0.324   0.06104
; ins  strt     dur     key  amp     pan
i 3    27.2415  0.3     63   1.068   0.985
; ins  strt     dur     amp
i 8    27.2415  0.1005  0.03052
; ins  strt     dur     key  amp     pan
i 3    27.3075  0.2205  49   0.1068  0.633
; ins  strt     dur     amp
i 8    27.3075  0.0735  0.03052
; ins  strt     dur     key  amp      pan
i 1    27.3255  0.0675  64   0.6104   0.957
; ins  strt     dur     key  amp      pan
i 5    27.552   0.339   71   0.9155   0.659
; ins  strt     dur     amp
i 10   27.552   0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 6    27.741   0.3165  68   1.068   0.841
i 6    27.8505  0.273   53   1.068   0.846
; ins  strt     dur     key  amp      pan
i 1    27.891   0.1575  57   0.6104   0.957
i 1    27.8985  0.03    70   0.6104   0.732
; ins  strt     dur     key  amp     pan
i 3    28.1235  0.33    74   1.068   0.521
; ins  strt     dur     amp
i 8    28.1235  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    28.3125  0.3135  69   1.221   0.797
i 4    28.4235  0.273   54   1.221   0.884
; ins  strt     dur     key  amp      pan
i 5    28.4655  0.162   57   0.9155   0.955
; ins  strt     dur     amp
i 10   28.4655  0.054   0.02441
; ins  strt     dur     key  amp      pan
i 1    28.4775  0.0405  70   0.6104   0.713
; ins  strt     dur     key  amp     pan
i 6    28.71    0.333   75   1.068   0.404
; ins  strt     dur     key  amp     pan
i 2    28.9215  0.321   74   2.136   0.506
; ins  strt     dur     amp
i 9    28.9215  0.321   0.06104
; ins  strt     dur     key  amp     pan
i 3    29.088   0.303   65   1.068   0.943
; ins  strt     dur     amp
i 8    29.088   0.1005  0.03052
; ins  strt     dur     key  amp     pan
i 4    29.1645  0.2355  50   1.221   0.688
; ins  strt     dur     key  amp      pan
i 1    29.1915  0.102   64   0.6104   0.967
i 1    29.199   0.0255  74   0.6104   0.493
; ins  strt     dur     key  amp      pan
i 5    29.433   0.33    77   0.9155   0.261
; ins  strt     dur     amp
i 10   29.433   0.1095  0.02441
; ins  strt     dur     key  amp     pan
i 6    29.655   0.324   76   1.068   0.321
; ins  strt     dur     key  amp     pan
i 2    29.847   0.312   71   2.136   0.697
; ins  strt     dur     amp
i 9    29.847   0.312   0.06104
; ins  strt     dur     key  amp     pan
i 3    29.97    0.2775  57   1.068   0.956
; ins  strt     dur     amp
i 8    29.97    0.093   0.03052
; ins  strt     dur     key  amp      pan
i 1    30.0165  0.1755  55   0.6104   0.903
i 1    30.03    0.0495  69   0.6104   0.768
; ins  strt     dur     key  amp      pan
i 5    30.264   0.3345  75   0.9155   0.424
; ins  strt     dur     amp
i 10   30.264   0.111   0.02441
; ins  strt     dur     key  amp     pan
i 6    30.477   0.3225  74   1.068   0.491
; ins  strt     dur     key  amp     pan
i 2    30.648   0.3045  66   2.136   0.92
; ins  strt     dur     amp
i 9    30.648   0.3045  0.06104
; ins  strt     dur     key  amp     pan
i 2    30.7305  0.24    51   2.136   0.711
; ins  strt     dur     amp
i 9    30.7305  0.24    0.06104
; ins  strt     dur     key  amp      pan
i 1    30.7605  0.117   63   0.6104   0.98
i 1    30.7725  0.039   74   0.6104   0.477
i 1    30.78    0.0225  79   0.6104   0.12
; ins  strt     dur     key  amp     pan
i 3    30.792   0.4605  2    0.1068  0.115
; ins  strt     dur     amp
i 8    30.792   0.153   0.03052
; ins  strt     dur     key  amp      pan
i 1    30.822   0.393   7    0.06104  0.467
i 1    30.9015  0.402   18   0.06104  0.975
; ins  strt     dur     key  amp     pan
i 4    31.071   0.45    30   0.1221  0.709
; ins  strt     dur     key  amp      pan
i 5    31.284   0.693   16   0.09155  0.925
; ins  strt     dur     amp
i 10   31.284   0.231   0.02441
; ins  strt     dur     key  amp     pan
i 2    31.5165  1.092   7    0.2136  0.48
; ins  strt     dur     amp
i 9    31.5165  1.092   0.06104
; ins  strt     dur     key  amp     pan
i 2    31.5255  0.273   5    0.2136  0.369
; ins  strt     dur     amp
i 9    31.5255  0.273   0.06104
; ins  strt     dur     key  amp      pan
i 1    31.563   0.384   9    0.06104  0.648
i 1    31.6635  0.4065  22   0.06104  0.991
; ins  strt     dur     key  amp     pan
i 3    31.848   0.4785  29   0.1068  0.789
; ins  strt     dur     amp
i 8    31.848   0.159   0.03052
; ins  strt     dur     key  amp      pan
i 5    32.0715  0.759   14   0.09155  0.871
; ins  strt     dur     amp
i 10   32.0715  0.2535  0.02441
; ins  strt     dur     key  amp      pan
i 5    32.0865  0.24    9    0.09155  0.639
; ins  strt     dur     amp
i 10   32.0865  0.0795  0.02441
; ins  strt     dur     key  amp      pan
i 1    32.1435  0.3705  15   0.06104  0.91
; ins  strt     dur     key  amp     pan
i 6    32.289   0.417   30   0.1068  0.717
; ins  strt     dur     key  amp     pan
i 2    32.4915  0.6045  20   0.2136  1
; ins  strt     dur     amp
i 9    32.4915  0.6045  0.06104
; ins  strt     dur     key  amp     pan
i 3    32.718   1.0095  8    0.1068  0.586
; ins  strt     dur     amp
i 8    32.718   0.336   0.03052
; ins  strt     dur     key  amp      pan
i 1    32.7225  0.1605  5    0.06104  0.331
i 1    32.742   0.351   6    0.06104  0.436
; ins  strt     dur     key  amp     pan
i 4    32.8035  0.3945  14   0.1221  0.879
; ins  strt     dur     key  amp      pan
i 5    32.949   0.426   29   0.09155  0.764
; ins  strt     dur     amp
i 10   32.949   0.1425  0.02441
; ins  strt     dur     key  amp     pan
i 6    33.15    0.6165  19   0.1068  0.993
; ins  strt     dur     key  amp     pan
i 2    33.369   1.0605  7    0.2136  0.468
; ins  strt     dur     amp
i 9    33.369   1.0605  0.06104
; ins  strt     dur     key  amp     pan
i 3    33.5865  0.3135  80   1.068   0.035
; ins  strt     dur     amp
i 8    33.5865  0.105   0.03052
; ins  strt     dur     key  amp     pan
i 4    33.7815  0.3105  73   1.221   0.56
; ins  strt     dur     key  amp      pan
i 5    33.9135  0.285   59   0.9155   0.997
; ins  strt     dur     amp
i 10   33.9135  0.0945  0.02441
; ins  strt     dur     key  amp      pan
i 1    33.9675  0.1905  53   0.6104   0.847
i 1    33.9855  0.063   68   0.6104   0.81
i 1    33.9885  0.0105  75   0.6104   0.383
; ins  strt     dur     key  amp     pan
i 2    34.2165  0.327   77   2.136   0.289
; ins  strt     dur     amp
i 9    34.2165  0.327   0.06104
; ins  strt     dur     key  amp     pan
i 3    34.4235  0.318   74   1.068   0.517
; ins  strt     dur     amp
i 8    34.4235  0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    34.5795  0.2985  63   1.221   0.979
i 4    34.647   0.219   50   1.221   0.683
; ins  strt     dur     key  amp      pan
i 1    34.668   0.078   65   0.6104   0.937
; ins  strt     dur     key  amp      pan
i 5    34.902   0.3405  73   0.9155   0.545
; ins  strt     dur     amp
i 10   34.902   0.114   0.02441
; ins  strt     dur     key  amp     pan
i 2    35.115   0.324   73   2.136   0.56
; ins  strt     dur     amp
i 9    35.115   0.324   0.06104
; ins  strt     dur     key  amp     pan
i 2    35.28    0.3045  64   2.136   0.958
; ins  strt     dur     amp
i 9    35.28    0.3045  0.06104
; ins  strt     dur     key  amp     pan
i 3    35.3535  0.231   50   1.068   0.66
; ins  strt     dur     amp
i 8    35.3535  0.0765  0.03052
; ins  strt     dur     key  amp      pan
i 1    35.379   0.093   64   0.6104   0.968
i 1    35.382   0.009   73   0.6104   0.551
; ins  strt     dur     key  amp     pan
i 4    35.601   0.327   74   1.221   0.474
; ins  strt     dur     key  amp      pan
i 5    35.784   0.3105  68   0.9155   0.833
; ins  strt     dur     amp
i 10   35.784   0.1035  0.02441
; ins  strt     dur     key  amp     pan
i 6    35.886   0.2625  53   1.068   0.827
; ins  strt     dur     key  amp      pan
i 1    35.925   0.1545  59   0.6104   0.995
i 1    35.94    0.0525  72   0.6104   0.589
i 1    35.9505  0.03    79   0.6104   0.145
i 1    35.967   0.4455  3    0.06104  0.172
; ins  strt     dur     key  amp     pan
i 2    36.009   0.411   9    0.2136  0.634
; ins  strt     dur     amp
i 9    36.009   0.411   0.06104
; ins  strt     dur     key  amp      pan
i 1    36.1185  0.4125  23   0.06104  0.98
; ins  strt     dur     key  amp     pan
i 3    36.3045  0.498   27   0.1068  0.883
; ins  strt     dur     amp
i 8    36.3045  0.1665  0.03052
; ins  strt     dur     key  amp     pan
i 4    36.5235  0.8115  12   0.1221  0.78
; ins  strt     dur     key  amp     pan
i 6    36.7575  1.185   6    0.1068  0.384
i 6    36.7695  0.2925  5    0.1068  0.344
; ins  strt     dur     key  amp      pan
i 1    36.8085  0.375   10   0.06104  0.662
; ins  strt     dur     key  amp     pan
i 2    36.9135  0.405   23   0.2136  0.982
; ins  strt     dur     amp
i 9    36.9135  0.405   0.06104
; ins  strt     dur     key  amp     pan
i 3    37.0995  0.489   28   0.1068  0.83
; ins  strt     dur     amp
i 8    37.0995  0.1635  0.03052
; ins  strt     dur     key  amp     pan
i 4    37.323   0.786   13   0.1221  0.841
; ins  strt     dur     key  amp      pan
i 1    37.335   0.2235  8    0.06104  0.58
i 1    37.3815  0.363   13   0.06104  0.824
; ins  strt     dur     key  amp      pan
i 5    37.509   0.411   27   0.09155  0.856
; ins  strt     dur     amp
i 10   37.509   0.1365  0.02441
; ins  strt     dur     key  amp     pan
i 6    37.704   0.5415  24   0.1068  0.966
; ins  strt     dur     key  amp     pan
i 2    37.929   0.8985  10   0.2136  0.701
; ins  strt     dur     amp
i 9    37.929   0.8985  0.06104
; ins  strt     dur     key  amp      pan
i 1    37.9335  0.1725  6    0.06104  0.415
i 1    37.9605  0.348   8    0.06104  0.553
; ins  strt     dur     key  amp     pan
i 3    38.0385  0.396   18   0.1068  0.981
; ins  strt     dur     amp
i 8    38.0385  0.132   0.03052
; ins  strt     dur     key  amp     pan
i 4    38.208   0.4425  31   0.1221  0.664
; ins  strt     dur     key  amp      pan
i 5    38.424   0.696   16   0.09155  0.946
; ins  strt     dur     amp
i 10   38.424   0.2325  0.02441
; ins  strt     dur     key  amp      pan
i 1    38.427   0.096   9    0.06104  0.589
i 1    38.4585  0.3375  10   0.06104  0.677
; ins  strt     dur     key  amp     pan
i 6    38.5515  0.399   21   0.1068  0.998
; ins  strt     dur     key  amp     pan
i 2    38.733   0.4605  31   0.2136  0.692
; ins  strt     dur     amp
i 9    38.733   0.4605  0.06104
; ins  strt     dur     key  amp     pan
i 3    38.961   0.714   16   0.1068  0.928
; ins  strt     dur     amp
i 8    38.961   0.2385  0.03052
; ins  strt     dur     key  amp      pan
i 1    38.985   0.2745  12   0.06104  0.787
; ins  strt     dur     key  amp     pan
i 4    39.072   0.3855  21   0.1221  0.997
; ins  strt     dur     key  amp      pan
i 5    39.2535  0.4455  33   0.09155  0.573
; ins  strt     dur     amp
i 10   39.2535  0.1485  0.02441
; ins  strt     dur     key  amp     pan
i 6    39.486   0.681   18   0.1068  0.974
; ins  strt     dur     key  amp      pan
i 1    39.528   0.309   16   0.06104  0.941
; ins  strt     dur     key  amp     pan
i 2    39.657   0.393   30   0.2136  0.739
; ins  strt     dur     amp
i 9    39.657   0.393   0.06104
; ins  strt     dur     key  amp     pan
i 3    39.8595  0.54    25   0.1068  0.925
; ins  strt     dur     amp
i 8    39.8595  0.18    0.03052
; ins  strt     dur     key  amp      pan
i 1    39.8655  0.093   14   0.06104  0.857
i 1    39.915   0.3375  16   0.06104  0.933
; ins  strt     dur     key  amp     pan
i 4    40.0545  0.402   31   0.1221  0.696
; ins  strt     dur     key  amp      pan
i 5    40.2585  0.5775  22   0.09155  0.989
; ins  strt     dur     amp
i 10   40.2585  0.192   0.02441
; ins  strt     dur     key  amp     pan
i 6    40.4925  0.876   11   0.1068  0.73
; ins  strt     dur     key  amp     pan
i 2    40.521   0.3195  10   0.2136  0.706
; ins  strt     dur     amp
i 9    40.521   0.3195  0.06104
; ins  strt     dur     key  amp      pan
i 1    40.6095  0.39    21   0.06104  0.999
; ins  strt     dur     key  amp     pan
i 3    40.791   0.45    32   0.1068  0.637
; ins  strt     dur     amp
i 8    40.791   0.15    0.03052
; ins  strt     dur     key  amp     pan
i 4    41.0175  0.7155  16   0.1221  0.951
; ins  strt     dur     key  amp      pan
i 5    41.0475  0.285   13   0.09155  0.842
; ins  strt     dur     amp
i 10   41.0475  0.0945  0.02441
; ins  strt     dur     key  amp      pan
i 1    41.1465  0.3855  24   0.06104  0.962
; ins  strt     dur     key  amp     pan
i 6    41.3355  0.4695  31   0.1068  0.651
; ins  strt     dur     key  amp      pan
i 1    41.34    0.0465  17   0.06104  0.965
i 1    41.3955  0.336   18   0.06104  0.988
; ins  strt     dur     key  amp     pan
i 2    41.55    0.4035  34   0.2136  0.507
; ins  strt     dur     amp
i 9    41.55    0.4035  0.06104
; ins  strt     dur     key  amp     pan
i 4    41.7645  0.6075  21   0.1221  0.999
i 4    41.781   0.2145  13   0.1221  0.837
; ins  strt     dur     key  amp      pan
i 1    41.8545  0.363   20   0.06104  0.998
; ins  strt     dur     key  amp      pan
i 5    42.0255  0.426   34   0.09155  0.498
; ins  strt     dur     amp
i 10   42.0255  0.1425  0.02441
; ins  strt     dur     key  amp     pan
i 6    42.2505  0.6525  19   0.1068  0.991
; ins  strt     dur     key  amp      pan
i 1    42.2805  0.2805  14   0.06104  0.89
; ins  strt     dur     key  amp     pan
i 2    42.3855  0.3795  26   0.2136  0.922
; ins  strt     dur     amp
i 9    42.3855  0.3795  0.06104
; ins  strt     dur     key  amp     pan
i 3    42.579   0.474   31   0.1068  0.682
; ins  strt     dur     amp
i 8    42.579   0.1575  0.03052
; ins  strt     dur     key  amp      pan
i 1    42.5865  0.1095  17   0.06104  0.968
i 1    42.654   0.345   20   0.06104  1
; ins  strt     dur     key  amp     pan
i 4    42.822   0.417   35   0.1221  0.392
; ins  strt     dur     key  amp     pan
i 6    43.05    0.6405  20   0.1068  1
i 6    43.092   0.2955  17   0.1068  0.967
; ins  strt     dur     key  amp     pan
i 2    43.2225  0.39    31   0.2136  0.689
; ins  strt     dur     amp
i 9    43.2225  0.39    0.06104
; ins  strt     dur     key  amp     pan
i 3    43.4265  0.5325  26   0.1068  0.917
; ins  strt     dur     amp
i 8    43.4265  0.177   0.03052
; ins  strt     dur     key  amp      pan
i 1    43.437   0.159   15   0.06104  0.893
i 1    43.5015  0.3495  19   0.06104  0.991
; ins  strt     dur     key  amp     pan
i 4    43.665   0.4155  34   0.1221  0.494
; ins  strt     dur     key  amp      pan
i 5    43.884   0.6285  20   0.09155  0.998
; ins  strt     dur     amp
i 10   43.884   0.21    0.02441
; ins  strt     dur     key  amp      pan
i 1    43.905   0.243   13   0.06104  0.842
; ins  strt     dur     key  amp     pan
i 6    43.989   0.378   21   0.1068  0.997
; ins  strt     dur     key  amp     pan
i 2    44.1705  0.438   34   0.2136  0.51
; ins  strt     dur     amp
i 9    44.1705  0.438   0.06104
; ins  strt     dur     key  amp     pan
i 3    44.4045  0.684   18   0.1068  0.988
; ins  strt     dur     amp
i 8    44.4045  0.228   0.03052
; ins  strt     dur     key  amp      pan
i 1    44.4525  0.3135  18   0.06104  0.978
; ins  strt     dur     key  amp     pan
i 4    44.5965  0.396   33   0.1221  0.583
; ins  strt     dur     key  amp      pan
i 5    44.8065  0.573   23   0.09155  0.983
; ins  strt     dur     amp
i 10   44.8065  0.1905  0.02441
; ins  strt     dur     key  amp      pan
i 1    44.817   0.1725  13   0.06104  0.833
; ins  strt     dur     key  amp     pan
i 6    44.877   0.3585  17   0.1068  0.97
; ins  strt     dur     key  amp     pan
i 2    45.033   0.411   33   0.2136  0.578
; ins  strt     dur     amp
i 9    45.033   0.411   0.06104
; ins  strt     dur     key  amp     pan
i 3    45.2445  0.618   20   0.1068  0.998
; ins  strt     dur     amp
i 8    45.2445  0.2055  0.03052
; ins  strt     dur     key  amp      pan
i 1    45.252   0.1515  11   0.06104  0.727
i 1    45.2985  0.3435  14   0.06104  0.861
; ins  strt     dur     key  amp     pan
i 4    45.426   0.405   28   0.1221  0.828
; ins  strt     dur     key  amp      pan
i 5    45.6225  0.5445  24   0.09155  0.956
; ins  strt     dur     amp
i 10   45.6225  0.1815  0.02441
; ins  strt     dur     key  amp     pan
i 6    45.852   0.8655  11   0.1068  0.748
; ins  strt     dur     key  amp      pan
i 1    45.8685  0.2625  9    0.06104  0.593
; ins  strt     dur     key  amp     pan
i 2    45.93    0.3825  15   0.2136  0.919
; ins  strt     dur     amp
i 9    45.93    0.3825  0.06104
; ins  strt     dur     key  amp      pan
i 1    46.08    0.417   31   0.06104  0.701
; ins  strt     dur     key  amp     pan
i 4    46.284   0.6225  19   0.1221  0.994
; ins  strt     dur     key  amp      pan
i 5    46.5105  1.0095  8    0.09155  0.548
; ins  strt     dur     amp
i 10   46.5105  0.336   0.02441
; ins  strt     dur     key  amp      pan
i 5    46.512   0.081   4    0.09155  0.281
; ins  strt     dur     amp
i 10   46.512   0.027   0.02441
; ins  strt     dur     key  amp      pan
i 1    46.5255  0.3135  5    0.06104  0.322
i 1    46.5675  0.3885  10   0.06104  0.686
; ins  strt     dur     key  amp     pan
i 6    46.6785  0.408   24   0.1068  0.965
; ins  strt     dur     key  amp     pan
i 2    46.866   0.501   27   0.2136  0.885
; ins  strt     dur     amp
i 9    46.866   0.501   0.06104
; ins  strt     dur     key  amp     pan
i 3    47.088   0.816   12   0.1068  0.79
; ins  strt     dur     amp
i 8    47.088   0.2715  0.03052
; ins  strt     dur     key  amp      pan
i 1    47.094   0.159   7    0.06104  0.47
i 1    47.1225  0.3405  9    0.06104  0.601
; ins  strt     dur     key  amp     pan
i 4    47.2065  0.4005  19   0.1221  0.996
; ins  strt     dur     key  amp      pan
i 5    47.382   0.4515  31   0.09155  0.667
; ins  strt     dur     amp
i 10   47.382   0.15    0.02441
; ins  strt     dur     key  amp     pan
i 6    47.6025  0.705   16   0.1068  0.936
; ins  strt     dur     key  amp      pan
i 1    47.616   0.2145  10   0.06104  0.677
i 1    47.6715  0.366   15   0.06104  0.911
; ins  strt     dur     key  amp     pan
i 2    47.8155  0.4155  30   0.2136  0.718
; ins  strt     dur     amp
i 9    47.8155  0.4155  0.06104
; ins  strt     dur     key  amp     pan
i 3    48.018   0.5895  21   0.1068  1
; ins  strt     dur     amp
i 8    48.018   0.1965  0.03052
; ins  strt     dur     key  amp      pan
i 5    48.2445  0.954   9    0.09155  0.613
; ins  strt     dur     amp
i 10   48.2445  0.318   0.02441
; ins  strt     dur     key  amp      pan
i 5    48.252   0.2055  6    0.09155  0.393
; ins  strt     dur     amp
i 10   48.252   0.069   0.02441
; ins  strt     dur     key  amp      pan
i 1    48.2835  0.3495  9    0.06104  0.588
i 1    48.3705  0.396   20   0.06104  0.998
; ins  strt     dur     key  amp     pan
i 6    48.546   0.453   31   0.1068  0.689
; ins  strt     dur     key  amp     pan
i 2    48.7665  0.705   16   0.2136  0.925
; ins  strt     dur     amp
i 9    48.7665  0.705   0.06104
; ins  strt     dur     key  amp      pan
i 1    48.7785  0.207   10   0.06104  0.656
; ins  strt     dur     key  amp     pan
i 3    48.831   0.3675  14   0.1068  0.886
; ins  strt     dur     amp
i 8    48.831   0.123   0.03052
; ins  strt     dur     key  amp     pan
i 4    48.969   0.414   29   0.1221  0.765
; ins  strt     dur     key  amp      pan
i 5    49.1685  0.5715  22   0.09155  0.996
; ins  strt     dur     amp
i 10   49.1685  0.1905  0.02441
; ins  strt     dur     key  amp     pan
i 6    49.395   0.951   9    0.1068  0.634
; ins  strt     dur     key  amp      pan
i 1    49.3995  0.1785  5    0.06104  0.37
i 1    49.4235  0.351   7    0.06104  0.497
i 1    49.494   0.3975  16   0.06104  0.944
; ins  strt     dur     key  amp     pan
i 2    49.653   0.4305  31   0.2136  0.69
; ins  strt     dur     amp
i 9    49.653   0.4305  0.06104
; ins  strt     dur     key  amp     pan
i 4    49.8615  0.6645  17   0.1221  0.965
; ins  strt     dur     key  amp      pan
i 5    50.0895  1.0815  7    0.09155  0.487
; ins  strt     dur     amp
i 10   50.0895  0.36    0.02441
; ins  strt     dur     key  amp      pan
i 5    50.091   0.084   4    0.09155  0.25
; ins  strt     dur     amp
i 10   50.091   0.0285  0.02441
; ins  strt     dur     key  amp      pan
i 1    50.103   0.336   4    0.06104  0.293
i 1    50.142   0.393   9    0.06104  0.638
; ins  strt     dur     key  amp     pan
i 6    50.244   0.411   22   0.1068  0.989
; ins  strt     dur     key  amp     pan
i 2    50.43    0.4875  28   0.2136  0.819
; ins  strt     dur     amp
i 9    50.43    0.4875  0.06104
; ins  strt     dur     key  amp     pan
i 3    50.652   0.7845  13   0.1068  0.846
; ins  strt     dur     amp
i 8    50.652   0.261   0.03052
; ins  strt     dur     key  amp      pan
i 1    50.661   0.207   8    0.06104  0.565
i 1    50.7045  0.3615  12   0.06104  0.785
; ins  strt     dur     key  amp     pan
i 4    50.823   0.405   26   0.1221  0.909
; ins  strt     dur     key  amp      pan
i 5    51.0165  0.516   26   0.09155  0.917
; ins  strt     dur     amp
i 10   51.0165  0.1725  0.02441
; ins  strt     dur     key  amp     pan
i 6    51.2415  0.8235  12   0.1068  0.776
; ins  strt     dur     key  amp      pan
i 1    51.255   0.237   8    0.06104  0.554
; ins  strt     dur     key  amp     pan
i 2    51.3045  0.369   13   0.2136  0.83
; ins  strt     dur     amp
i 9    51.3045  0.369   0.06104
; ins  strt     dur     key  amp      pan
i 1    51.4335  0.408   28   0.06104  0.843
; ins  strt     dur     key  amp     pan
i 3    51.6285  0.5535  23   0.1068  0.979
; ins  strt     dur     amp
i 8    51.6285  0.1845  0.03052
; ins  strt     dur     key  amp      pan
i 5    51.852   0.897   10   0.09155  0.665
i 5    51.852   0.015   5    0.09155  0.332
; ins  strt     dur     amp
i 10   51.852   0.2985  0.02441
i 10   51.852   0.0045  0.02441
; ins  strt     dur     key  amp      pan
i 1    51.8655  0.3105  5    0.06104  0.341
i 1    51.9075  0.3885  10   0.06104  0.693
i 1    52.02    0.408   24   0.06104  0.962
; ins  strt     dur     key  amp     pan
i 2    52.2075  0.501   27   0.2136  0.886
; ins  strt     dur     amp
i 9    52.2075  0.501   0.06104
; ins  strt     dur     key  amp     pan
i 3    52.431   0.8175  12   0.1068  0.79
; ins  strt     dur     amp
i 8    52.431   0.273   0.03052
; ins  strt     dur     key  amp     pan
i 3    52.4355  0.168   7    0.1068  0.477
; ins  strt     dur     amp
i 8    52.4355  0.0555  0.03052
; ins  strt     dur     key  amp      pan
i 1    52.467   0.351   9    0.06104  0.624
i 1    52.5555  0.4005  20   0.06104  1
; ins  strt     dur     key  amp     pan
i 4    52.734   0.4545  31   0.1221  0.685
; ins  strt     dur     key  amp     pan
i 6    52.9575  0.708   16   0.1068  0.928
i 6    52.974   0.2355  11   0.1068  0.711
; ins  strt     dur     key  amp      pan
i 1    53.04    0.375   17   0.06104  0.968
; ins  strt     dur     key  amp     pan
i 2    53.2005  0.4245  32   0.2136  0.604
; ins  strt     dur     amp
i 9    53.2005  0.4245  0.06104
; ins  strt     dur     key  amp     pan
i 3    53.4135  0.6525  18   0.1068  0.987
; ins  strt     dur     amp
i 8    53.4135  0.2175  0.03052
; ins  strt     dur     key  amp      pan
i 1    53.418   0.105   10   0.06104  0.664
i 1    53.454   0.333   12   0.06104  0.762
; ins  strt     dur     key  amp     pan
i 4    53.5605  0.4005  24   0.1221  0.957
; ins  strt     dur     key  amp      pan
i 5    53.751   0.486   29   0.09155  0.801
; ins  strt     dur     amp
i 10   53.751   0.162   0.02441
; ins  strt     dur     key  amp     pan
i 6    53.9805  0.7695  14   0.1068  0.884
; ins  strt     dur     key  amp     pan
i 2    54.0105  0.2955  12   0.2136  0.794
; ins  strt     dur     amp
i 9    54.0105  0.2955  0.06104
; ins  strt     dur     key  amp      pan
i 1    54.105   0.3855  23   0.06104  0.982
; ins  strt     dur     key  amp     pan
i 3    54.2925  0.459   32   0.1068  0.645
; ins  strt     dur     amp
i 8    54.2925  0.153   0.03052
; ins  strt     dur     key  amp     pan
i 4    54.5265  0.705   17   0.1221  0.959
; ins  strt     dur     key  amp      pan
i 5    54.573   0.3135  17   0.09155  0.951
; ins  strt     dur     amp
i 10   54.573   0.105   0.02441
; ins  strt     dur     key  amp      pan
i 1    54.7095  0.3975  31   0.06104  0.682
; ins  strt     dur     key  amp     pan
i 2    54.9135  0.5535  24   0.2136  0.966
; ins  strt     dur     amp
i 9    54.9135  0.5535  0.06104
; ins  strt     dur     key  amp     pan
i 2    54.9195  0.0855  13   0.2136  0.813
; ins  strt     dur     amp
i 9    54.9195  0.0855  0.06104
; ins  strt     dur     key  amp      pan
i 1    54.9645  0.3435  14   0.06104  0.89
; ins  strt     dur     key  amp     pan
i 3    55.0935  0.4005  29   0.1068  0.793
; ins  strt     dur     amp
i 8    55.0935  0.1335  0.03052
; ins  strt     dur     key  amp     pan
i 4    55.293   0.546   24   0.1221  0.958
; ins  strt     dur     key  amp      pan
i 5    55.5255  0.834   12   0.09155  0.766
; ins  strt     dur     amp
i 10   55.5255  0.2775  0.02441
; ins  strt     dur     key  amp      pan
i 1    55.5495  0.297   10   0.06104  0.685
; ins  strt     dur     key  amp     pan
i 6    55.6305  0.39    19   0.1068  0.996
; ins  strt     dur     key  amp     pan
i 2    55.8045  0.4425  32   0.2136  0.602
; ins  strt     dur     amp
i 9    55.8045  0.4425  0.06104
; ins  strt     dur     key  amp     pan
i 3    56.0265  0.687   17   0.1068  0.963
; ins  strt     dur     amp
i 8    56.0265  0.2295  0.03052
; ins  strt     dur     key  amp      pan
i 1    56.0475  0.2475  12   0.06104  0.778
i 1    56.124   0.3735  20   0.06104  0.998
; ins  strt     dur     key  amp     pan
i 4    56.298   0.435   33   0.1221  0.538
; ins  strt     dur     key  amp     pan
i 6    56.523   0.672   18   0.1068  0.981
i 6    56.553   0.2745  14   0.1068  0.87
; ins  strt     dur     key  amp      pan
i 1    56.6535  0.381   25   0.06104  0.945
; ins  strt     dur     key  amp     pan
i 2    56.8455  0.4725  31   0.2136  0.654
; ins  strt     dur     amp
i 9    56.8455  0.4725  0.06104
; ins  strt     dur     key  amp      pan
i 1    56.8515  0.0855  17   0.06104  0.97
; ins  strt     dur     key  amp     pan
i 3    56.9145  0.336   20   0.1068  0.999
; ins  strt     dur     amp
i 8    56.9145  0.1125  0.03052
; ins  strt     dur     key  amp     pan
i 4    57.0795  0.411   35   0.1221  0.417
; ins  strt     dur     key  amp      pan
i 5    57.303   0.6195  21   0.09155  1
; ins  strt     dur     amp
i 10   57.303   0.207   0.02441
; ins  strt     dur     key  amp      pan
i 1    57.336   0.2715  16   0.06104  0.93
; ins  strt     dur     key  amp     pan
i 6    57.4485  0.387   27   0.1068  0.854
; ins  strt     dur     key  amp     pan
i 2    57.6465  0.4875  30   0.2136  0.749
; ins  strt     dur     amp
i 9    57.6465  0.4875  0.06104
; ins  strt     dur     key  amp      pan
i 1    57.657   0.153   17   0.06104  0.96
i 1    57.7305  0.3525  21   0.06104  0.998
; ins  strt     dur     key  amp     pan
i 3    57.906   0.4185  36   0.1068  0.373
; ins  strt     dur     amp
i 8    57.906   0.1395  0.03052
; ins  strt     dur     key  amp     pan
i 4    58.14    0.6495  20   0.1221  1
; ins  strt     dur     key  amp      pan
i 5    58.1955  0.315   20   0.09155  0.998
; ins  strt     dur     amp
i 10   58.1955  0.105   0.02441
; ins  strt     dur     key  amp     pan
i 6    58.3515  0.402   35   0.1068  0.419
; ins  strt     dur     key  amp     pan
i 2    58.572   0.6     22   0.2136  0.995
; ins  strt     dur     amp
i 9    58.572   0.6     0.06104
; ins  strt     dur     key  amp      pan
i 1    58.6005  0.2595  15   0.06104  0.923
; ins  strt     dur     key  amp     pan
i 3    58.7025  0.378   26   0.1068  0.912
; ins  strt     dur     amp
i 8    58.7025  0.126   0.03052
; ins  strt     dur     key  amp     pan
i 4    58.8975  0.468   32   0.1221  0.631
; ins  strt     dur     key  amp      pan
i 1    58.9095  0.1545  18   0.06104  0.985
i 1    58.989   0.351   23   0.06104  0.979
; ins  strt     dur     key  amp      pan
i 5    59.172   0.429   36   0.09155  0.321
; ins  strt     dur     amp
i 10   59.172   0.1425  0.02441
; ins  strt     dur     key  amp      pan
i 1    59.1825  0.114   21   0.06104  0.998
; ins  strt     dur     key  amp     pan
i 6    59.2665  0.3465  25   0.1068  0.927
; ins  strt     dur     key  amp     pan
i 2    59.4585  0.4275  38   0.2136  0.23
; ins  strt     dur     amp
i 9    59.4585  0.4275  0.06104
; ins  strt     dur     key  amp      pan
i 1    59.4825  0.192   24   0.06104  0.971
; ins  strt     dur     key  amp     pan
i 3    59.604   0.3615  33   0.1068  0.559
; ins  strt     dur     amp
i 8    59.604   0.12    0.03052
; ins  strt     dur     key  amp     pan
i 4    59.8155  0.489   32   0.1221  0.623
; ins  strt     dur     key  amp      pan
i 1    59.8605  0.2625  23   0.06104  0.977
; ins  strt     dur     key  amp      pan
i 5    60.0135  0.3855  37   0.09155  0.245
; ins  strt     dur     amp
i 10   60.0135  0.129   0.02441
; ins  strt     dur     key  amp     pan
i 6    60.2385  0.57    25   0.1068  0.936
; ins  strt     dur     key  amp      pan
i 1    60.288   0.291   21   0.06104  1
; ins  strt     dur     key  amp     pan
i 2    60.441   0.3915  36   0.2136  0.37
; ins  strt     dur     amp
i 9    60.441   0.3915  0.06104
; ins  strt     dur     key  amp     pan
i 4    60.6615  0.5865  23   0.1221  0.975
i 4    60.6945  0.2685  17   0.1221  0.968
; ins  strt     dur     key  amp      pan
i 1    60.8145  0.384   29   0.06104  0.77
; ins  strt     dur     key  amp      pan
i 5    61.017   0.501   29   0.09155  0.792
; ins  strt     dur     amp
i 10   61.017   0.1665  0.02441
; ins  strt     dur     key  amp     pan
i 6    61.032   0.1815  17   0.1068  0.963
; ins  strt     dur     key  amp      pan
i 1    61.1145  0.3585  23   0.06104  0.978
; ins  strt     dur     key  amp     pan
i 2    61.3005  0.4305  36   0.2136  0.377
; ins  strt     dur     amp
i 9    61.3005  0.4305  0.06104
; ins  strt     dur     key  amp      pan
i 1    61.3095  0.1095  21   0.06104  1
; ins  strt     dur     key  amp     pan
i 3    61.3905  0.3405  25   0.1068  0.949
; ins  strt     dur     amp
i 8    61.3905  0.114   0.03052
; ins  strt     dur     key  amp     pan
i 4    61.5795  0.429   37   0.1221  0.241
; ins  strt     dur     key  amp      pan
i 1    61.599   0.1755  23   0.06104  0.981
i 1    61.707   0.3555  31   0.06104  0.701
; ins  strt     dur     key  amp      pan
i 5    61.9155  0.4695  34   0.09155  0.46
; ins  strt     dur     amp
i 10   61.9155  0.156   0.02441
; ins  strt     dur     key  amp     pan
i 6    61.9575  0.252   24   0.1068  0.957
; ins  strt     dur     key  amp     pan
i 2    62.112   0.381   38   0.2136  0.189
; ins  strt     dur     amp
i 9    62.112   0.381   0.06104
; ins  strt     dur     key  amp     pan
i 3    62.3385  0.561   26   0.1068  0.918
; ins  strt     dur     amp
i 8    62.3385  0.1875  0.03052
; ins  strt     dur     key  amp      pan
i 1    62.3955  0.303   22   0.06104  0.989
; ins  strt     dur     key  amp     pan
i 4    62.5605  0.396   38   0.1221  0.222
; ins  strt     dur     key  amp      pan
i 5    62.793   0.603   23   0.09155  0.981
; ins  strt     dur     amp
i 10   62.793   0.201   0.02441
; ins  strt     dur     key  amp     pan
i 6    62.8515  0.309   22   0.1068  0.997
; ins  strt     dur     key  amp     pan
i 2    63.0165  0.402   37   0.2136  0.284
; ins  strt     dur     amp
i 9    63.0165  0.402   0.06104
; ins  strt     dur     key  amp     pan
i 3    63.246   0.6135  22   0.1068  0.991
; ins  strt     dur     amp
i 8    63.246   0.204   0.03052
; ins  strt     dur     key  amp      pan
i 1    63.297   0.3015  20   0.06104  0.998
; ins  strt     dur     key  amp     pan
i 4    63.4485  0.3945  35   0.1221  0.442
; ins  strt     dur     key  amp      pan
i 5    63.666   0.582   23   0.09155  0.984
; ins  strt     dur     amp
i 10   63.666   0.1935  0.02441
; ins  strt     dur     key  amp      pan
i 1    63.69    0.246   15   0.06104  0.923
; ins  strt     dur     key  amp     pan
i 6    63.7875  0.375   25   0.1068  0.938
; ins  strt     dur     key  amp     pan
i 2    63.981   0.459   33   0.2136  0.564
; ins  strt     dur     amp
i 9    63.981   0.459   0.06104
; ins  strt     dur     key  amp      pan
i 1    63.993   0.1485  19   0.06104  0.993
i 1    64.0725  0.3465  24   0.06104  0.968
; ins  strt     dur     key  amp     pan
i 3    64.26    0.426   37   0.1068  0.301
; ins  strt     dur     amp
i 8    64.26    0.1425  0.03052
; ins  strt     dur     key  amp     pan
i 4    64.2735  0.15    22   0.1221  0.994
; ins  strt     dur     key  amp      pan
i 1    64.3665  0.351   27   0.06104  0.86
; ins  strt     dur     key  amp      pan
i 5    64.566   0.441   37   0.09155  0.287
; ins  strt     dur     amp
i 10   64.566   0.147   0.02441
; ins  strt     dur     key  amp      pan
i 1    64.6005  0.2265  24   0.06104  0.956
; ins  strt     dur     key  amp     pan
i 6    64.74    0.3735  36   0.1068  0.322
; ins  strt     dur     key  amp     pan
i 2    64.959   0.5325  28   0.2136  0.834
; ins  strt     dur     amp
i 9    64.959   0.5325  0.06104
; ins  strt     dur     key  amp     pan
i 3    65.007   0.2805  22   0.1068  0.994
; ins  strt     dur     amp
i 8    65.007   0.093   0.03052
; ins  strt     dur     key  amp     pan
i 4    65.1615  0.387   37   0.1221  0.306
; ins  strt     dur     key  amp      pan
i 5    65.385   0.579   24   0.09155  0.963
; ins  strt     dur     amp
i 10   65.385   0.1935  0.02441
; ins  strt     dur     key  amp      pan
i 1    65.427   0.282   19   0.06104  0.993
; ins  strt     dur     key  amp     pan
i 6    65.5635  0.387   33   0.1068  0.572
; ins  strt     dur     key  amp     pan
i 2    65.7735  0.5505  25   0.2136  0.931
; ins  strt     dur     amp
i 9    65.7735  0.5505  0.06104
; ins  strt     dur     key  amp      pan
i 1    65.793   0.2055  16   0.06104  0.927
i 1    65.877   0.3645  23   0.06104  0.981
; ins  strt     dur     key  amp     pan
i 4    66.063   0.4365  35   0.1221  0.44
i 4    66.0705  0.084   20   0.1221  0.999
; ins  strt     dur     key  amp      pan
i 1    66.1425  0.336   23   0.06104  0.985
; ins  strt     dur     key  amp      pan
i 5    66.3225  0.4185  37   0.09155  0.272
; ins  strt     dur     amp
i 10   66.3225  0.1395  0.02441
; ins  strt     dur     key  amp      pan
i 1    66.33    0.075   22   0.06104  0.995
i 1    66.4065  0.3345  25   0.06104  0.949
; ins  strt     dur     key  amp     pan
i 6    66.5955  0.4215  38   0.1068  0.199
; ins  strt     dur     key  amp     pan
i 2    66.615   0.177   23   0.2136  0.975
; ins  strt     dur     amp
i 9    66.615   0.177   0.06104
; ins  strt     dur     key  amp      pan
i 1    66.7245  0.357   31   0.06104  0.673
; ins  strt     dur     key  amp     pan
i 3    66.9345  0.471   34   0.1068  0.471
; ins  strt     dur     amp
i 8    66.9345  0.1575  0.03052
; ins  strt     dur     key  amp     pan
i 4    66.9795  0.258   24   0.1221  0.953
; ins  strt     dur     key  amp      pan
i 1    67.1355  0.3795  39   0.06104  0.151
; ins  strt     dur     key  amp     pan
i 6    67.365   0.576   25   0.1068  0.925
i 6    67.4265  0.309   23   0.1068  0.978
; ins  strt     dur     key  amp     pan
i 2    67.599   0.405   38   0.2136  0.162
; ins  strt     dur     amp
i 9    67.599   0.405   0.06104
; ins  strt     dur     key  amp      pan
i 1    67.6035  0.0435  23   0.06104  0.977
i 1    67.68    0.3315  25   0.06104  0.94
; ins  strt     dur     key  amp     pan
i 4    67.8675  0.417   39   0.1221  0.147
i 4    67.89    0.183   24   0.1221  0.961
; ins  strt     dur     key  amp      pan
i 1    68.007   0.357   33   0.06104  0.581
; ins  strt     dur     key  amp      pan
i 5    68.22    0.4815  33   0.09155  0.553
; ins  strt     dur     amp
i 10   68.22    0.1605  0.02441
; ins  strt     dur     key  amp     pan
i 6    68.2665  0.2655  24   0.1068  0.957
; ins  strt     dur     key  amp     pan
i 2    68.4255  0.384   39   0.2136  0.139
; ins  strt     dur     amp
i 9    68.4255  0.384   0.06104
; ins  strt     dur     key  amp     pan
i 3    68.6565  0.5775  25   0.1068  0.937
; ins  strt     dur     amp
i 8    68.6565  0.192   0.03052
; ins  strt     dur     key  amp      pan
i 1    68.721   0.315   23   0.06104  0.973
; ins  strt     dur     key  amp     pan
i 4    68.8965  0.4035  39   0.1221  0.149
; ins  strt     dur     key  amp      pan
i 1    68.904   0.078   23   0.06104  0.976
; ins  strt     dur     key  amp      pan
i 5    68.988   0.3405  26   0.09155  0.897
; ins  strt     dur     amp
i 10   68.988   0.114   0.02441
; ins  strt     dur     key  amp     pan
i 6    69.183   0.4305  38   0.1068  0.161
; ins  strt     dur     key  amp      pan
i 1    69.2145  0.2145  25   0.06104  0.938
; ins  strt     dur     key  amp     pan
i 2    69.3525  0.3705  36   0.2136  0.313
; ins  strt     dur     amp
i 9    69.3525  0.3705  0.06104
; ins  strt     dur     key  amp     pan
i 3    69.573   0.5235  29   0.1068  0.798
; ins  strt     dur     amp
i 8    69.573   0.174   0.03052
; ins  strt     dur     key  amp      pan
i 1    69.624   0.282   23   0.06104  0.983
; ins  strt     dur     key  amp     pan
i 4    69.7845  0.39    38   0.1221  0.211
; ins  strt     dur     key  amp      pan
i 5    70.014   0.5865  24   0.09155  0.965
; ins  strt     dur     amp
i 10   70.014   0.195   0.02441
; ins  strt     dur     key  amp     pan
i 6    70.071   0.309   21   0.1068  0.997
; ins  strt     dur     key  amp     pan
i 2    70.233   0.3975  37   0.2136  0.297
; ins  strt     dur     amp
i 9    70.233   0.3975  0.06104
; ins  strt     dur     key  amp     pan
i 3    70.4595  0.5955  23   0.1068  0.988
; ins  strt     dur     amp
i 8    70.4595  0.198   0.03052
; ins  strt     dur     key  amp      pan
i 1    70.506   0.2955  19   0.06104  0.993
; ins  strt     dur     key  amp     pan
i 4    70.6485  0.3945  33   0.1221  0.527
; ins  strt     dur     key  amp      pan
i 5    70.86    0.564   24   0.09155  0.964
; ins  strt     dur     amp
i 10   70.86    0.1875  0.02441
; ins  strt     dur     key  amp      pan
i 1    70.8795  0.213   15   0.06104  0.905
; ins  strt     dur     key  amp     pan
i 6    70.962   0.369   22   0.1068  0.99
; ins  strt     dur     key  amp     pan
i 2    71.145   0.4335  35   0.2136  0.453
; ins  strt     dur     amp
i 9    71.145   0.4335  0.06104
; ins  strt     dur     key  amp      pan
i 1    71.1495  0.042   19   0.06104  0.997
i 1    71.2125  0.3285  21   0.06104  1
; ins  strt     dur     key  amp     pan
i 3    71.379   0.4095  36   0.1068  0.347
; ins  strt     dur     amp
i 8    71.379   0.1365  0.03052
; ins  strt     dur     key  amp     pan
i 4    71.6085  0.6255  21   0.1221  0.999
; ins  strt     dur     key  amp      pan
i 5    71.6535  0.3015  18   0.09155  0.985
; ins  strt     dur     amp
i 10   71.6535  0.1005  0.02441
; ins  strt     dur     key  amp      pan
i 1    71.793   0.39    33   0.06104  0.584
; ins  strt     dur     key  amp     pan
i 2    72.003   0.561   24   0.2136  0.959
; ins  strt     dur     amp
i 9    72.003   0.561   0.06104
; ins  strt     dur     key  amp     pan
i 2    72.0165  0.192   14   0.2136  0.883
; ins  strt     dur     amp
i 9    72.0165  0.192   0.06104
; ins  strt     dur     key  amp      pan
i 1    72.0885  0.3585  20   0.06104  0.999
; ins  strt     dur     key  amp     pan
i 3    72.2595  0.426   34   0.1068  0.463
; ins  strt     dur     amp
i 8    72.2595  0.1425  0.03052
; ins  strt     dur     key  amp     pan
i 4    72.486   0.6555  19   0.1221  0.995
; ins  strt     dur     key  amp      pan
i 1    72.522   0.2835  16   0.06104  0.928
; ins  strt     dur     key  amp      pan
i 5    72.639   0.387   28   0.09155  0.829
; ins  strt     dur     amp
i 10   72.639   0.129   0.02441
; ins  strt     dur     key  amp     pan
i 6    72.8385  0.5055  28   0.1068  0.81
; ins  strt     dur     key  amp      pan
i 1    72.8475  0.132   16   0.06104  0.934
; ins  strt     dur     key  amp     pan
i 2    72.912   0.3495  19   0.2136  0.996
; ins  strt     dur     amp
i 9    72.912   0.3495  0.06104
; ins  strt     dur     key  amp      pan
i 1    73.0755  0.411   35   0.06104  0.452
; ins  strt     dur     key  amp     pan
i 4    73.299   0.633   20   0.1221  0.999
i 4    73.3275  0.261   15   0.1221  0.897
; ins  strt     dur     key  amp      pan
i 1    73.428   0.381   25   0.06104  0.934
; ins  strt     dur     key  amp     pan
i 6    73.6215  0.4665  32   0.1068  0.632
i 6    73.6305  0.1185  18   0.1068  0.98
; ins  strt     dur     key  amp      pan
i 1    73.701   0.3405  22   0.06104  0.997
; ins  strt     dur     key  amp     pan
i 2    73.8765  0.4185  36   0.2136  0.342
; ins  strt     dur     amp
i 9    73.8765  0.4185  0.06104
; ins  strt     dur     key  amp     pan
i 3    74.112   0.6345  21   0.1068  1
; ins  strt     dur     amp
i 8    74.112   0.2115  0.03052
; ins  strt     dur     key  amp     pan
i 4    74.1705  0.318   21   0.1221  1
; ins  strt     dur     key  amp      pan
i 1    74.334   0.4035  36   0.06104  0.351
; ins  strt     dur     key  amp     pan
i 6    74.559   0.6075  22   0.1068  0.996
i 6    74.5995  0.2835  18   0.1068  0.973
; ins  strt     dur     key  amp     pan
i 2    74.73    0.3885  31   0.2136  0.68
; ins  strt     dur     amp
i 9    74.73    0.3885  0.06104
; ins  strt     dur     key  amp     pan
i 3    74.9355  0.534   26   0.1068  0.904
; ins  strt     dur     amp
i 8    74.9355  0.1785  0.03052
; ins  strt     dur     key  amp      pan
i 1    74.9475  0.1755  15   0.06104  0.911
i 1    75.018   0.357   20   0.06104  1
; ins  strt     dur     key  amp     pan
i 4    75.1905  0.42    35   0.1221  0.439
; ins  strt     dur     key  amp      pan
i 5    75.4185  0.6405  20   0.09155  0.997
; ins  strt     dur     amp
i 10   75.4185  0.213   0.02441
; ins  strt     dur     key  amp     pan
i 6    75.456   0.2955  16   0.1068  0.948
; ins  strt     dur     key  amp      pan
i 1    75.5805  0.393   29   0.06104  0.761
; ins  strt     dur     key  amp     pan
i 3    75.783   0.519   27   0.1068  0.876
; ins  strt     dur     amp
i 8    75.783   0.1725  0.03052
; ins  strt     dur     key  amp     pan
i 3    75.792   0.144   15   0.1068  0.907
; ins  strt     dur     amp
i 8    75.792   0.048   0.03052
; ins  strt     dur     key  amp      pan
i 1    75.8535  0.3435  19   0.06104  0.989
; ins  strt     dur     key  amp     pan
i 4    76.014   0.4125  34   0.1221  0.501
; ins  strt     dur     key  amp      pan
i 5    76.2315  0.6255  20   0.09155  0.999
; ins  strt     dur     amp
i 10   76.2315  0.2085  0.02441
; ins  strt     dur     key  amp      pan
i 1    76.251   0.228   13   0.06104  0.829
; ins  strt     dur     key  amp     pan
i 6    76.3275  0.372   20   0.1068  1
; ins  strt     dur     key  amp     pan
i 2    76.503   0.4305  34   0.2136  0.502
; ins  strt     dur     amp
i 9    76.503   0.4305  0.06104
; ins  strt     dur     key  amp     pan
i 3    76.731   0.657   19   0.1068  0.988
; ins  strt     dur     amp
i 8    76.731   0.219   0.03052
; ins  strt     dur     key  amp      pan
i 1    76.767   0.297   15   0.06104  0.924
; ins  strt     dur     key  amp     pan
i 4    76.8855  0.39    28   0.1221  0.825
; ins  strt     dur     key  amp      pan
i 5    77.085   0.5055  28   0.09155  0.83
; ins  strt     dur     amp
i 10   77.085   0.168   0.02441
; ins  strt     dur     key  amp      pan
i 1    77.0925  0.1215  15   0.06104  0.922
i 1    77.1525  0.348   18   0.06104  0.988
; ins  strt     dur     key  amp     pan
i 6    77.3115  0.4095  34   0.1068  0.505
; ins  strt     dur     key  amp     pan
i 2    77.5275  0.624   20   0.2136  1
; ins  strt     dur     amp
i 9    77.5275  0.624   0.06104
; ins  strt     dur     key  amp      pan
i 1    77.5455  0.2205  13   0.06104  0.825
; ins  strt     dur     key  amp     pan
i 3    77.619   0.3645  20   0.1068  0.998
; ins  strt     dur     amp
i 8    77.619   0.1215  0.03052
; ins  strt     dur     key  amp     pan
i 4    77.7915  0.426   34   0.1221  0.505
; ins  strt     dur     key  amp      pan
i 5    78.0165  0.654   19   0.09155  0.989
; ins  strt     dur     amp
i 10   78.0165  0.2175  0.02441
; ins  strt     dur     key  amp      pan
i 1    78.048   0.2805  14   0.06104  0.889
; ins  strt     dur     key  amp     pan
i 6    78.1515  0.381   26   0.1068  0.92
; ins  strt     dur     key  amp     pan
i 2    78.3465  0.474   31   0.2136  0.688
; ins  strt     dur     amp
i 9    78.3465  0.474   0.06104
; ins  strt     dur     key  amp      pan
i 1    78.354   0.1065  17   0.06104  0.966
i 1    78.42    0.3435  20   0.06104  1
; ins  strt     dur     key  amp     pan
i 3    78.588   0.4155  35   0.1068  0.399
; ins  strt     dur     amp
i 8    78.588   0.138   0.03052
; ins  strt     dur     key  amp     pan
i 4    78.8145  0.639   20   0.1221  1
; ins  strt     dur     key  amp      pan
i 5    78.8535  0.288   17   0.09155  0.958
; ins  strt     dur     amp
i 10   78.8535  0.096   0.02441
; ins  strt     dur     key  amp      pan
i 1    78.9795  0.3885  30   0.06104  0.736
; ins  strt     dur     key  amp     pan
i 6    79.182   0.5205  27   0.1068  0.883
; ins  strt     dur     key  amp      pan
i 1    79.1925  0.1575  15   0.06104  0.91
; ins  strt     dur     key  amp     pan
i 2    79.2585  0.3525  19   0.2136  0.995
; ins  strt     dur     amp
i 9    79.2585  0.3525  0.06104
; ins  strt     dur     key  amp     pan
i 3    79.4235  0.4185  34   0.1068  0.47
; ins  strt     dur     amp
i 8    79.4235  0.1395  0.03052
; ins  strt     dur     key  amp     pan
i 4    79.6455  0.6315  20   0.1221  0.998
; ins  strt     dur     key  amp      pan
i 1    79.671   0.261   14   0.06104  0.879
; ins  strt     dur     key  amp      pan
i 5    79.767   0.3795  24   0.09155  0.961
; ins  strt     dur     amp
i 10   79.767   0.126   0.02441
; ins  strt     dur     key  amp     pan
i 6    79.9575  0.456   33   0.1068  0.585
; ins  strt     dur     key  amp      pan
i 1    79.9635  0.0885  18   0.06104  0.984
i 1    80.031   0.339   21   0.06104  0.999
; ins  strt     dur     key  amp     pan
i 2    80.202   0.414   36   0.2136  0.356
; ins  strt     dur     amp
i 9    80.202   0.414   0.06104
; ins  strt     dur     key  amp     pan
i 3    80.4315  0.6285  21   0.1068  1
; ins  strt     dur     amp
i 8    80.4315  0.21    0.03052
; ins  strt     dur     key  amp     pan
i 4    80.481   0.3045  19   0.1221  0.991
; ins  strt     dur     key  amp      pan
i 1    80.628   0.393   34   0.06104  0.521
; ins  strt     dur     key  amp     pan
i 6    80.8395  0.5775  23   0.1068  0.98
i 6    80.8575  0.2115  14   0.1068  0.88
; ins  strt     dur     key  amp      pan
i 1    80.9355  0.3645  21   0.06104  0.999
; ins  strt     dur     key  amp     pan
i 2    81.1125  0.4335  34   0.2136  0.46
; ins  strt     dur     amp
i 9    81.1125  0.4335  0.06104
; ins  strt     dur     key  amp     pan
i 3    81.345   0.663   19   0.1068  0.994
; ins  strt     dur     amp
i 8    81.345   0.2205  0.03052
; ins  strt     dur     key  amp     pan
i 4    81.393   0.309   18   0.1221  0.978
; ins  strt     dur     key  amp      pan
i 1    81.534   0.399   32   0.06104  0.59
; ins  strt     dur     key  amp     pan
i 6    81.744   0.5715  23   0.1068  0.976
i 6    81.7545  0.177   13   0.1068  0.846
; ins  strt     dur     key  amp      pan
i 1    81.8175  0.3525  18   0.06104  0.979
; ins  strt     dur     key  amp     pan
i 2    81.975   0.4155  33   0.2136  0.551
; ins  strt     dur     amp
i 9    81.975   0.4155  0.06104
; ins  strt     dur     key  amp     pan
i 3    82.1895  0.621   20   0.1068  0.997
; ins  strt     dur     amp
i 8    82.1895  0.207   0.03052
; ins  strt     dur     key  amp      pan
i 1    82.2015  0.1905  11   0.06104  0.758
i 1    82.2585  0.357   16   0.06104  0.936
; ins  strt     dur     key  amp     pan
i 4    82.4055  0.4125  31   0.1221  0.668
; ins  strt     dur     key  amp      pan
i 5    82.611   0.609   20   0.09155  1
; ins  strt     dur     amp
i 10   82.611   0.2025  0.02441
; ins  strt     dur     key  amp     pan
i 2    82.8435  0.915   10   0.2136  0.652
; ins  strt     dur     amp
i 9    82.8435  0.915   0.06104
; ins  strt     dur     key  amp     pan
i 2    82.863   0.297   8    0.2136  0.571
; ins  strt     dur     amp
i 9    82.863   0.297   0.06104
; ins  strt     dur     key  amp      pan
i 1    82.9275  0.3825  16   0.06104  0.935
; ins  strt     dur     key  amp     pan
i 3    83.082   0.423   31   0.1068  0.681
; ins  strt     dur     amp
i 8    83.082   0.141   0.03052
; ins  strt     dur     key  amp     pan
i 4    83.289   0.6435  18   0.1221  0.985
; ins  strt     dur     key  amp      pan
i 5    83.517   1.0125  8    0.09155  0.534
; ins  strt     dur     amp
i 10   83.517   0.3375  0.02441
; ins  strt     dur     key  amp     pan
i 6    83.5215  0.18    5    0.1068  0.316
; ins  strt     dur     key  amp      pan
i 1    83.544   0.363   6    0.06104  0.448
i 1    83.607   0.3915  15   0.06104  0.903
; ins  strt     dur     key  amp     pan
i 2    83.7585  0.426   30   0.2136  0.736
; ins  strt     dur     amp
i 9    83.7585  0.426   0.06104
; ins  strt     dur     key  amp     pan
i 3    83.961   0.6375  18   0.1068  0.983
; ins  strt     dur     amp
i 8    83.961   0.213   0.03052
; ins  strt     dur     key  amp     pan
i 4    84.1815  1.1505  6    0.1221  0.452
; ins  strt     dur     key  amp      pan
i 5    84.402   0.315   80   0.9155   0.001
; ins  strt     dur     amp
i 10   84.402   0.105   0.02441
; ins  strt     dur     key  amp     pan
i 2    84.606   0.3135  74   2.136   0.454
; ins  strt     dur     amp
i 9    84.606   0.3135  0.06104
; ins  strt     dur     key  amp     pan
i 2    84.756   0.294   63   2.136   0.984
; ins  strt     dur     amp
i 9    84.756   0.294   0.06104
; ins  strt     dur     key  amp     pan
i 3    84.8205  0.213   51   1.068   0.737
; ins  strt     dur     amp
i 8    84.8205  0.0705  0.03052
; ins  strt     dur     key  amp      pan
i 1    84.8415  0.0795  66   0.6104   0.902
i 1    84.846   0.0135  75   0.6104   0.45
; ins  strt     dur     key  amp     pan
i 4    85.074   0.3285  76   1.221   0.325
; ins  strt     dur     key  amp      pan
i 5    85.278   0.318   73   0.9155   0.557
; ins  strt     dur     amp
i 10   85.278   0.1065  0.02441
; ins  strt     dur     key  amp     pan
i 6    85.4295  0.2955  62   1.068   0.994
; ins  strt     dur     key  amp      pan
i 1    85.491   0.21    50   0.6104   0.691
; ins  strt     dur     key  amp     pan
i 2    85.5075  0.063   65   2.136   0.925
; ins  strt     dur     amp
i 9    85.5075  0.063   0.06104
; ins  strt     dur     key  amp     pan
i 3    85.7355  0.3375  72   1.068   0.609
; ins  strt     dur     amp
i 8    85.7355  0.1125  0.03052
; ins  strt     dur     key  amp     pan
i 4    85.9305  0.318   69   1.221   0.779
; ins  strt     dur     key  amp      pan
i 5    86.052   0.279   56   0.9155   0.926
; ins  strt     dur     amp
i 10   86.052   0.093   0.02441
; ins  strt     dur     key  amp      pan
i 1    86.0955  0.171   54   0.6104   0.88
i 1    86.103   0.027   68   0.6104   0.821
; ins  strt     dur     key  amp     pan
i 6    86.319   0.3315  71   1.068   0.663
; ins  strt     dur     key  amp     pan
i 2    86.4855  0.306   64   2.136   0.97
; ins  strt     dur     amp
i 9    86.4855  0.306   0.06104
; ins  strt     dur     key  amp      pan
i 1    86.559   0.2325  49   0.06104  0.616
; ins  strt     dur     key  amp     pan
i 3    86.58    0.084   63   1.068   0.979
; ins  strt     dur     amp
i 8    86.58    0.0285  0.03052
; ins  strt     dur     key  amp     pan
i 4    86.8125  0.3405  72   1.221   0.643
; ins  strt     dur     key  amp      pan
i 5    87.0135  0.321   70   0.9155   0.736
; ins  strt     dur     amp
i 10   87.0135  0.1065  0.02441
; ins  strt     dur     key  amp     pan
i 6    87.147   0.288   58   1.068   0.976
; ins  strt     dur     key  amp      pan
i 1    87.195   0.183   52   0.6104   0.761
i 1    87.201   0.021   66   0.6104   0.903
; ins  strt     dur     key  amp     pan
i 2    87.4065  0.3285  69   2.136   0.809
; ins  strt     dur     amp
i 9    87.4065  0.3285  0.06104
; ins  strt     dur     key  amp     pan
i 3    87.5445  0.294   58   1.068   0.976
; ins  strt     dur     amp
i 8    87.5445  0.0975  0.03052
; ins  strt     dur     key  amp      pan
i 1    87.5925  0.186   50   0.6104   0.652
; ins  strt     dur     key  amp     pan
i 4    87.828   0.363   64   1.221   0.959
; ins  strt     dur     key  amp      pan
i 5    88.014   0.324   64   0.9155   0.964
; ins  strt     dur     amp
i 10   88.014   0.108   0.02441
; ins  strt     dur     key  amp     pan
i 6    88.1085  0.2625  49   0.1068  0.629
; ins  strt     dur     key  amp      pan
i 1    88.137   0.117   58   0.6104   0.984
; ins  strt     dur     key  amp     pan
i 2    88.3665  0.3465  69   2.136   0.8
; ins  strt     dur     amp
i 9    88.3665  0.3465  0.06104
; ins  strt     dur     key  amp     pan
i 3    88.5525  0.3195  66   1.068   0.904
; ins  strt     dur     amp
i 8    88.5525  0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    88.6545  0.267   51   1.221   0.756
; ins  strt     dur     key  amp      pan
i 1    88.689   0.144   58   0.6104   0.98
i 1    88.6935  0.015   70   0.6104   0.726
; ins  strt     dur     key  amp      pan
i 5    88.908   0.327   72   0.9155   0.623
; ins  strt     dur     amp
i 10   88.908   0.1095  0.02441
; ins  strt     dur     key  amp     pan
i 6    89.0745  0.306   64   1.068   0.965
; ins  strt     dur     key  amp     pan
i 2    89.148   0.2325  49   0.2136  0.634
; ins  strt     dur     amp
i 9    89.148   0.2325  0.06104
; ins  strt     dur     key  amp      pan
i 1    89.172   0.0885  63   0.6104   0.975
; ins  strt     dur     key  amp     pan
i 3    89.406   0.342   72   1.068   0.606
; ins  strt     dur     amp
i 8    89.406   0.114   0.03052
; ins  strt     dur     key  amp     pan
i 4    89.6145  0.3225  72   1.221   0.635
; ins  strt     dur     key  amp      pan
i 5    89.7675  0.2985  62   0.9155   0.996
; ins  strt     dur     amp
i 10   89.7675  0.099   0.02441
; ins  strt     dur     key  amp     pan
i 6    89.829   0.213   49   0.1068  0.637
; ins  strt     dur     key  amp      pan
i 1    89.844   0.0525  65   0.6104   0.95
; ins  strt     dur     key  amp     pan
i 2    90.063   0.336   70   2.136   0.721
; ins  strt     dur     amp
i 9    90.063   0.336   0.06104
; ins  strt     dur     key  amp     pan
i 3    90.234   0.3105  64   1.068   0.963
; ins  strt     dur     amp
i 8    90.234   0.1035  0.03052
; ins  strt     dur     key  amp      pan
i 1    90.312   0.24    49   0.06104  0.611
i 1    90.336   0.093   62   0.6104   0.991
; ins  strt     dur     key  amp      pan
i 5    90.5685  0.3435  71   0.9155   0.656
; ins  strt     dur     amp
i 10   90.5685  0.114   0.02441
; ins  strt     dur     key  amp     pan
i 6    90.7725  0.3225  70   1.068   0.72
; ins  strt     dur     key  amp     pan
i 2    90.9105  0.2895  59   2.136   0.988
; ins  strt     dur     amp
i 9    90.9105  0.2895  0.06104
; ins  strt     dur     key  amp     pan
i 2    90.96    0.1875  51   2.136   0.718
; ins  strt     dur     amp
i 9    90.96    0.1875  0.06104
; ins  strt     dur     key  amp      pan
i 1    90.966   0.0225  66   0.6104   0.922
; ins  strt     dur     key  amp     pan
i 3    91.1715  0.33    68   1.068   0.829
; ins  strt     dur     amp
i 8    91.1715  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    91.3065  0.2925  57   1.221   0.962
; ins  strt     dur     key  amp      pan
i 1    91.353   0.1815  50   0.6104   0.674
; ins  strt     dur     key  amp      pan
i 5    91.587   0.363   64   0.9155   0.957
; ins  strt     dur     amp
i 10   91.587   0.1215  0.02441
; ins  strt     dur     key  amp     pan
i 6    91.77    0.324   63   1.068   0.975
; ins  strt     dur     key  amp     pan
i 2    91.857   0.2565  48   0.2136  0.575
; ins  strt     dur     amp
i 9    91.857   0.2565  0.06104
; ins  strt     dur     key  amp      pan
i 1    91.8825  0.1035  59   0.6104   0.994
; ins  strt     dur     key  amp     pan
i 3    92.109   0.3435  69   1.068   0.799
; ins  strt     dur     amp
i 8    92.109   0.114   0.03052
; ins  strt     dur     key  amp     pan
i 4    92.289   0.3165  65   1.221   0.941
; ins  strt     dur     key  amp      pan
i 5    92.379   0.2535  50   0.9155   0.662
; ins  strt     dur     amp
i 10   92.379   0.084   0.02441
; ins  strt     dur     key  amp      pan
i 1    92.409   0.1185  60   0.6104   1
i 1    92.4105  0.006   71   0.6104   0.679
; ins  strt     dur     key  amp     pan
i 6    92.622   0.3255  72   1.068   0.638
; ins  strt     dur     key  amp     pan
i 2    92.7795  0.303   62   2.136   0.988
; ins  strt     dur     amp
i 9    92.7795  0.303   0.06104
; ins  strt     dur     key  amp      pan
i 1    92.8455  0.219   49   0.06104  0.62
i 1    92.862   0.0645  64   0.6104   0.961
; ins  strt     dur     key  amp     pan
i 4    93.087   0.3375  71   1.221   0.692
; ins  strt     dur     key  amp      pan
i 5    93.2685  0.315   66   0.9155   0.904
; ins  strt     dur     amp
i 10   93.2685  0.105   0.02441
; ins  strt     dur     key  amp      pan
i 5    93.363   0.2595  51   0.9155   0.734
; ins  strt     dur     amp
i 10   93.363   0.087   0.02441
; ins  strt     dur     key  amp      pan
i 1    93.3975  0.135   60   0.6104   0.998
i 1    93.405   0.027   72   0.6104   0.634
; ins  strt     dur     key  amp     pan
i 2    93.633   0.33    75   2.136   0.417
; ins  strt     dur     amp
i 9    93.633   0.33    0.06104
; ins  strt     dur     key  amp     pan
i 3    93.834   0.318   72   1.068   0.634
; ins  strt     dur     amp
i 8    93.834   0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    93.975   0.291   60   1.221   0.998
i 4    94.029   0.195   51   1.221   0.734
; ins  strt     dur     key  amp      pan
i 1    94.041   0.042   66   0.6104   0.904
; ins  strt     dur     key  amp      pan
i 5    94.2585  0.333   71   0.9155   0.692
; ins  strt     dur     amp
i 10   94.2585  0.111   0.02441
; ins  strt     dur     key  amp     pan
i 6    94.4295  0.309   64   1.068   0.961
; ins  strt     dur     key  amp     pan
i 2    94.506   0.2385  49   0.2136  0.62
; ins  strt     dur     amp
i 9    94.506   0.2385  0.06104
; ins  strt     dur     key  amp      pan
i 1    94.5315  0.0945  62   0.6104   0.988
; ins  strt     dur     key  amp     pan
i 3    94.7655  0.342   72   1.068   0.638
; ins  strt     dur     amp
i 8    94.7655  0.114   0.03052
; ins  strt     dur     key  amp     pan
i 4    94.971   0.3225  71   1.221   0.678
; ins  strt     dur     key  amp      pan
i 5    95.1165  0.2955  60   0.9155   1
; ins  strt     dur     amp
i 10   95.1165  0.099   0.02441
; ins  strt     dur     key  amp      pan
i 1    95.172   0.1995  50   0.6104   0.661
i 1    95.1825  0.0345  65   0.6104   0.941
; ins  strt     dur     key  amp     pan
i 6    95.3925  0.3315  69   1.068   0.798
; ins  strt     dur     key  amp     pan
i 2    95.541   0.3     59   2.136   0.995
; ins  strt     dur     amp
i 9    95.541   0.3     0.06104
; ins  strt     dur     key  amp     pan
i 3    95.5935  0.1995  48   0.1068  0.573
; ins  strt     dur     amp
i 8    95.5935  0.066   0.03052
; ins  strt     dur     key  amp      pan
i 1    95.595   0.009   63   0.6104   0.975
; ins  strt     dur     key  amp     pan
i 4    95.7855  0.327   64   1.221   0.955
; ins  strt     dur     key  amp      pan
i 1    95.886   0.2685  50   0.6104   0.681
i 1    95.9175  0.1305  57   0.6104   0.958
; ins  strt     dur     key  amp     pan
i 6    96.147   0.348   68   1.068   0.832
; ins  strt     dur     key  amp     pan
i 2    96.333   0.318   66   2.136   0.923
; ins  strt     dur     amp
i 9    96.333   0.318   0.06104
; ins  strt     dur     key  amp     pan
i 2    96.4305  0.2625  51   2.136   0.717
; ins  strt     dur     amp
i 9    96.4305  0.2625  0.06104
; ins  strt     dur     key  amp      pan
i 1    96.4635  0.1365  58   0.6104   0.988
i 1    96.465   0.009   70   0.6104   0.722
; ins  strt     dur     key  amp     pan
i 4    96.6765  0.327   71   1.221   0.662
i 4    96.834   0.3015  62   1.221   0.993
; ins  strt     dur     key  amp      pan
i 5    96.897   0.216   49   0.09155  0.611
; ins  strt     dur     amp
i 10   96.897   0.072   0.02441
; ins  strt     dur     key  amp      pan
i 1    96.912   0.0555  64   0.6104   0.962
; ins  strt     dur     key  amp     pan
i 6    97.131   0.336   70   1.068   0.737
; ins  strt     dur     key  amp     pan
i 2    97.3005  0.309   64   2.136   0.971
; ins  strt     dur     amp
i 9    97.3005  0.309   0.06104
; ins  strt     dur     key  amp      pan
i 1    97.377   0.2355  49   0.06104  0.592
; ins  strt     dur     key  amp     pan
i 3    97.398   0.0855  62   1.068   0.989
; ins  strt     dur     amp
i 8    97.398   0.0285  0.03052
; ins  strt     dur     key  amp     pan
i 4    97.6275  0.3405  71   1.221   0.686
; ins  strt     dur     key  amp      pan
i 5    97.821   0.3195  68   0.9155   0.816
; ins  strt     dur     amp
i 10   97.821   0.1065  0.02441
; ins  strt     dur     key  amp     pan
i 6    97.9395  0.2775  55   1.068   0.894
; ins  strt     dur     key  amp      pan
i 1    97.98    0.165   55   0.6104   0.902
i 1    97.986   0.0225  68   0.6104   0.81
; ins  strt     dur     key  amp     pan
i 2    98.2005  0.33    71   2.136   0.679
; ins  strt     dur     amp
i 9    98.2005  0.33    0.06104
; ins  strt     dur     key  amp     pan
i 3    98.361   0.303   63   1.068   0.986
; ins  strt     dur     amp
i 8    98.361   0.1005  0.03052
; ins  strt     dur     key  amp      pan
i 1    98.4285  0.222   49   0.06104  0.596
i 1    98.4465  0.0645  64   0.6104   0.972
; ins  strt     dur     key  amp      pan
i 5    98.67    0.339   70   0.9155   0.716
; ins  strt     dur     amp
i 10   98.67    0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 6    98.8485  0.315   65   1.068   0.929
i 6    98.937   0.2535  50   1.068   0.682
; ins  strt     dur     key  amp      pan
i 1    98.967   0.12    61   0.6104   1
i 1    98.973   0.018   72   0.6104   0.626
; ins  strt     dur     key  amp     pan
i 3    99.1935  0.3285  74   1.068   0.489
; ins  strt     dur     amp
i 8    99.1935  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    99.381   0.3135  68   1.221   0.811
i 4    99.4875  0.267   54   1.221   0.859
; ins  strt     dur     key  amp      pan
i 1    99.528   0.159   58   0.6104   0.98
; ins  strt     dur     key  amp      pan
i 5    99.5415  0.048   71   0.9155   0.652
; ins  strt     dur     amp
i 10   99.5415  0.0165  0.02441
; ins  strt     dur     key  amp      pan
i 1    99.546   0.012   77   0.6104   0.266
; ins  strt     dur     key  amp     pan
i 6    99.78    0.327   79   1.068   0.142
; ins  strt     dur     key  amp     pan
i 2    100.008  0.324   78   2.136   0.185
; ins  strt     dur     amp
i 9    100.008  0.324   0.06104
; ins  strt     dur     key  amp     pan
i 3    100.218  0.318   75   1.068   0.436
; ins  strt     dur     amp
i 8    100.218  0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    100.383  0.303   65   1.221   0.932
; ins  strt     dur     key  amp      pan
i 5    100.461  0.234   51   0.9155   0.714
; ins  strt     dur     amp
i 10   100.461  0.078   0.02441
; ins  strt     dur     key  amp      pan
i 1    100.489  0.1095  64   0.6104   0.96
i 1    100.501  0.039   75   0.6104   0.434
i 1    100.512  0.03    80   0.6104   0.064
i 1    100.532  0.414   4    0.06104  0.244
i 1    100.581  0.405   11   0.06104  0.738
; ins  strt     dur     key  amp     pan
i 6    100.706  0.4155  26   0.1068  0.91
; ins  strt     dur     key  amp     pan
i 2    100.897  0.5475  23   0.2136  0.981
; ins  strt     dur     amp
i 9    100.897  0.5475  0.06104
; ins  strt     dur     key  amp     pan
i 3    101.114  0.93    9    0.1068  0.61
; ins  strt     dur     amp
i 8    101.114  0.3105  0.03052
; ins  strt     dur     key  amp     pan
i 4    101.331  2.8005  1    0.1221  0.054
; ins  strt     dur     key  amp     pan
i 6    101.531  0.312   74   1.068   0.472
i 6    101.675  0.2895  62   1.068   0.996
; ins  strt     dur     key  amp     pan
i 2    101.734  0.204   52   2.136   0.777
; ins  strt     dur     amp
i 9    101.734  0.204   0.06104
; ins  strt     dur     key  amp      pan
i 1    101.755  0.072   67   0.6104   0.868
i 1    101.758  0.012   75   0.6104   0.421
; ins  strt     dur     key  amp     pan
i 3    101.986  0.327   77   1.068   0.303
; ins  strt     dur     amp
i 8    101.986  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    102.195  0.318   74   1.221   0.521
; ins  strt     dur     key  amp      pan
i 5    102.351  0.2985  63   0.9155   0.979
; ins  strt     dur     amp
i 10   102.351  0.099   0.02441
; ins  strt     dur     key  amp      pan
i 1    102.417  0.219   50   0.6104   0.681
; ins  strt     dur     key  amp     pan
i 6    102.438  0.078   65   1.068   0.938
; ins  strt     dur     key  amp     pan
i 2    102.674  0.3405  73   2.136   0.549
; ins  strt     dur     amp
i 9    102.674  0.3405  0.06104
; ins  strt     dur     key  amp     pan
i 3    102.885  0.324   73   1.068   0.57
; ins  strt     dur     amp
i 8    102.885  0.108   0.03052
; ins  strt     dur     key  amp     pan
i 4    103.049  0.303   64   1.221   0.967
; ins  strt     dur     key  amp      pan
i 1    103.121  0.2265  50   0.6104   0.652
i 1    103.143  0       73   0.6104   0.573
; ins  strt     dur     key  amp      pan
i 5    103.143  0.0855  64   0.9155   0.964
; ins  strt     dur     amp
i 10   103.143  0.0285  0.02441
; ins  strt     dur     key  amp     pan
i 6    103.356  0.324   73   1.068   0.572
; ins  strt     dur     key  amp     pan
i 2    103.519  0.3045  64   2.136   0.962
; ins  strt     dur     amp
i 9    103.519  0.3045  0.06104
; ins  strt     dur     key  amp      pan
i 1    103.593  0.2295  50   0.6104   0.654
i 1    103.617  0.09    64   0.6104   0.968
i 1    103.618  0.0045  73   0.6104   0.566
; ins  strt     dur     key  amp     pan
i 3    103.835  0.327   73   1.068   0.53
; ins  strt     dur     amp
i 8    103.835  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    104.007  0.3075  66   1.221   0.916
; ins  strt     dur     key  amp      pan
i 5    104.091  0.2445  51   0.9155   0.71
; ins  strt     dur     amp
i 10   104.091  0.081   0.02441
; ins  strt     dur     key  amp      pan
i 1    104.122  0.1215  62   0.6104   0.988
i 1    104.133  0.036   74   0.6104   0.506
i 1    104.139  0.015   78   0.6104   0.172
i 1    104.142  0.012   80   0.6104   0.019
i 1    104.151  0.387   2    0.06104  0.112
i 1    104.174  0.402   5    0.06104  0.366
; ins  strt     dur     key  amp     pan
i 6    104.235  0.399   14   0.1068  0.867
; ins  strt     dur     key  amp      pan
i 1    104.38   0.426   29   0.06104  0.781
; ins  strt     dur     key  amp     pan
i 3    104.58   0.615   19   0.1068  0.99
; ins  strt     dur     amp
i 8    104.58   0.2055  0.03052
; ins  strt     dur     key  amp     pan
i 4    104.796  1.1385  6    0.1221  0.428
; ins  strt     dur     key  amp      pan
i 5    105.007  0.309   79   0.9155   0.155
; ins  strt     dur     amp
i 10   105.007  0.1035  0.02441
; ins  strt     dur     key  amp     pan
i 6    105.183  0.303   69   1.068   0.787
i 6    105.281  0.255   54   1.068   0.86
; ins  strt     dur     key  amp     pan
i 2    105.322  0.156   62   2.136   0.996
; ins  strt     dur     amp
i 9    105.322  0.156   0.06104
; ins  strt     dur     key  amp      pan
i 1    105.348  0.0855  75   0.6104   0.394
i 1    105.389  0.54    5    0.06104  0.366
; ins  strt     dur     key  amp     pan
i 3    105.483  0.423   19   0.1068  0.991
; ins  strt     dur     amp
i 8    105.483  0.141   0.03052
; ins  strt     dur     key  amp      pan
i 1    105.658  0.474   28   0.06104  0.844
; ins  strt     dur     key  amp      pan
i 5    105.867  0.7935  12   0.09155  0.807
; ins  strt     dur     amp
i 10   105.867  0.264   0.02441
; ins  strt     dur     key  amp     pan
i 6    106.083  1.611   3    0.1068  0.173
; ins  strt     dur     key  amp     pan
i 2    106.284  0.3105  75   2.136   0.407
; ins  strt     dur     amp
i 9    106.284  0.3105  0.06104
; ins  strt     dur     key  amp     pan
i 3    106.432  0.291   63   1.068   0.983
; ins  strt     dur     amp
i 8    106.432  0.0975  0.03052
; ins  strt     dur     key  amp     pan
i 3    106.497  0.21    52   1.068   0.77
; ins  strt     dur     amp
i 8    106.497  0.0705  0.03052
; ins  strt     dur     key  amp      pan
i 1    106.519  0.084   67   0.6104   0.878
i 1    106.53   0.03    76   0.6104   0.361
i 1    106.536  0.021   80   0.6104   0.065
i 1    106.55   0.4005  3    0.06104  0.163
; ins  strt     dur     key  amp     pan
i 4    106.586  0.3975  8    0.1221  0.549
; ins  strt     dur     key  amp      pan
i 1    106.678  0.4095  20   0.06104  1
; ins  strt     dur     key  amp      pan
i 5    106.857  0.4635  30   0.09155  0.758
; ins  strt     dur     amp
i 10   106.857  0.1545  0.02441
; ins  strt     dur     key  amp     pan
i 6    107.076  0.7515  14   0.1068  0.883
; ins  strt     dur     key  amp      pan
i 1    107.082  0.1545  8    0.06104  0.545
; ins  strt     dur     key  amp     pan
i 2    107.115  0.3465  10   0.2136  0.678
; ins  strt     dur     amp
i 9    107.115  0.3465  0.06104
; ins  strt     dur     key  amp      pan
i 1    107.211  0.396   22   0.06104  0.995
; ins  strt     dur     key  amp     pan
i 3    107.394  0.4695  30   0.1068  0.724
; ins  strt     dur     amp
i 8    107.394  0.156   0.03052
; ins  strt     dur     key  amp     pan
i 4    107.621  0.738   15   0.1221  0.914
; ins  strt     dur     key  amp      pan
i 5    107.644  0.267   12   0.09155  0.765
; ins  strt     dur     amp
i 10   107.644  0.0885  0.02441
; ins  strt     dur     key  amp      pan
i 1    107.729  0.378   21   0.06104  1
; ins  strt     dur     key  amp     pan
i 6    107.907  0.441   33   0.1068  0.566
; ins  strt     dur     key  amp     pan
i 2    108.135  0.6765  18   0.2136  0.974
; ins  strt     dur     amp
i 9    108.135  0.6765  0.06104
; ins  strt     dur     key  amp      pan
i 1    108.171  0.291   15   0.06104  0.902
; ins  strt     dur     key  amp     pan
i 3    108.285  0.39    27   0.1068  0.865
; ins  strt     dur     amp
i 8    108.285  0.1305  0.03052
; ins  strt     dur     key  amp     pan
i 4    108.481  0.495   29   0.1221  0.797
; ins  strt     dur     key  amp      pan
i 1    108.489  0.0945  16   0.06104  0.929
; ins  strt     dur     key  amp      pan
i 5    108.547  0.342   18   0.09155  0.984
; ins  strt     dur     amp
i 10   108.547  0.114   0.02441
; ins  strt     dur     key  amp      pan
i 1    108.702  0.4065  34   0.06104  0.521
; ins  strt     dur     key  amp     pan
i 2    108.918  0.6075  21   0.2136  1
; ins  strt     dur     amp
i 9    108.918  0.6075  0.06104
; ins  strt     dur     key  amp     pan
i 2    108.931  0.201   13   0.2136  0.81
; ins  strt     dur     amp
i 9    108.931  0.201   0.06104
; ins  strt     dur     key  amp      pan
i 1    108.999  0.366   18   0.06104  0.986
; ins  strt     dur     key  amp     pan
i 3    109.162  0.423   33   0.1068  0.54
; ins  strt     dur     amp
i 8    109.162  0.141   0.03052
; ins  strt     dur     key  amp     pan
i 4    109.38   0.642   19   0.1221  0.992
; ins  strt     dur     key  amp      pan
i 1    109.396  0.2175  12   0.06104  0.78
; ins  strt     dur     key  amp      pan
i 5    109.464  0.3675  18   0.09155  0.982
; ins  strt     dur     amp
i 10   109.464  0.123   0.02441
; ins  strt     dur     key  amp     pan
i 6    109.627  0.4215  33   0.1068  0.557
; ins  strt     dur     key  amp     pan
i 2    109.843  0.6405  19   0.2136  0.99
; ins  strt     dur     amp
i 9    109.843  0.6405  0.06104
; ins  strt     dur     key  amp      pan
i 1    109.857  0.2055  11   0.06104  0.75
i 1    109.915  0.3675  16   0.06104  0.949
; ins  strt     dur     key  amp     pan
i 3    110.068  0.4125  32   0.1068  0.637
; ins  strt     dur     amp
i 8    110.068  0.138   0.03052
; ins  strt     dur     key  amp     pan
i 4    110.275  0.612   20   0.1221  0.998
; ins  strt     dur     key  amp      pan
i 5    110.511  0.9195  10   0.09155  0.651
; ins  strt     dur     amp
i 10   110.511  0.306   0.02441
; ins  strt     dur     key  amp     pan
i 6    110.536  0.315   9    0.1068  0.632
; ins  strt     dur     key  amp      pan
i 1    110.614  0.3855  19   0.06104  0.989
; ins  strt     dur     key  amp     pan
i 2    110.785  0.438   32   0.2136  0.625
; ins  strt     dur     amp
i 9    110.785  0.438   0.06104
; ins  strt     dur     key  amp     pan
i 3    111.003  0.681   17   0.1068  0.959
; ins  strt     dur     amp
i 8    111.003  0.2265  0.03052
; ins  strt     dur     key  amp      pan
i 1    111.015  0.2055  10   0.06104  0.69
; ins  strt     dur     key  amp     pan
i 4    111.069  0.36    15   0.1221  0.905
; ins  strt     dur     key  amp      pan
i 1    111.21   0.411   30   0.06104  0.732
; ins  strt     dur     key  amp      pan
i 5    111.412  0.588   21   0.09155  0.999
; ins  strt     dur     amp
i 10   111.412  0.1965  0.02441
; ins  strt     dur     key  amp     pan
i 2    111.64   0.954   9    0.2136  0.631
; ins  strt     dur     amp
i 9    111.64   0.954   0.06104
; ins  strt     dur     key  amp     pan
i 2    111.648  0.2175  6    0.2136  0.414
; ins  strt     dur     amp
i 9    111.648  0.2175  0.06104
; ins  strt     dur     key  amp      pan
i 1    111.681  0.3645  9    0.06104  0.627
i 1    111.775  0.4005  21   0.06104  0.999
; ins  strt     dur     key  amp     pan
i 3    111.956  0.4665  30   0.1068  0.726
; ins  strt     dur     amp
i 8    111.956  0.156   0.03052
; ins  strt     dur     key  amp      pan
i 5    112.179  0.732   15   0.09155  0.907
; ins  strt     dur     amp
i 10   112.179  0.2445  0.02441
; ins  strt     dur     key  amp      pan
i 5    112.197  0.2445  10   0.09155  0.69
; ins  strt     dur     amp
i 10   112.197  0.081   0.02441
; ins  strt     dur     key  amp      pan
i 1    112.261  0.369   17   0.06104  0.957
; ins  strt     dur     key  amp     pan
i 6    112.418  0.42    32   0.1068  0.628
; ins  strt     dur     key  amp      pan
i 1    112.627  0.006   9    0.06104  0.628
; ins  strt     dur     key  amp     pan
i 2    112.627  0.6315  19   0.2136  0.99
; ins  strt     dur     amp
i 9    112.627  0.6315  0.06104
; ins  strt     dur     key  amp      pan
i 1    112.654  0.3225  9    0.06104  0.633
; ins  strt     dur     key  amp     pan
i 3    112.734  0.39    19   0.1068  0.993
; ins  strt     dur     amp
i 8    112.734  0.1305  0.03052
; ins  strt     dur     key  amp     pan
i 4    112.907  0.441   32   0.1221  0.63
; ins  strt     dur     key  amp      pan
i 5    113.127  0.6825  17   0.09155  0.954
; ins  strt     dur     amp
i 10   113.127  0.228   0.02441
; ins  strt     dur     key  amp      pan
i 1    113.142  0.2145  11   0.06104  0.708
i 1    113.2    0.3675  16   0.06104  0.941
; ins  strt     dur     key  amp     pan
i 6    113.352  0.4185  31   0.1068  0.658
; ins  strt     dur     key  amp     pan
i 2    113.559  0.6105  20   0.2136  0.997
; ins  strt     dur     amp
i 9    113.559  0.6105  0.06104
; ins  strt     dur     key  amp     pan
i 4    113.791  0.963   9    0.1221  0.621
i 4    113.808  0.2805  8    0.1221  0.53
; ins  strt     dur     key  amp      pan
i 1    113.867  0.3885  14   0.06104  0.89
; ins  strt     dur     key  amp      pan
i 5    114.012  0.417   30   0.09155  0.748
; ins  strt     dur     amp
i 10   114.012  0.1395  0.02441
; ins  strt     dur     key  amp     pan
i 6    114.213  0.6015  20   0.1068  0.998
; ins  strt     dur     key  amp     pan
i 2    114.435  0.999   8    0.2136  0.528
; ins  strt     dur     amp
i 9    114.435  0.999   0.06104
; ins  strt     dur     key  amp     pan
i 4    114.663  2.022   2    0.1221  0.132
; ins  strt     dur     key  amp      pan
i 5    114.883  0.318   79   0.9155   0.138
; ins  strt     dur     amp
i 10   114.883  0.1065  0.02441
; ins  strt     dur     key  amp     pan
i 6    115.085  0.315   73   1.068   0.539
; ins  strt     dur     key  amp     pan
i 2    115.227  0.291   61   2.136   0.999
; ins  strt     dur     amp
i 9    115.227  0.291   0.06104
; ins  strt     dur     key  amp     pan
i 2    115.285  0.201   51   2.136   0.758
; ins  strt     dur     amp
i 9    115.285  0.201   0.06104
; ins  strt     dur     key  amp      pan
i 1    115.302  0.06    67   0.6104   0.883
; ins  strt     dur     key  amp     pan
i 3    115.533  0.3375  73   1.068   0.532
; ins  strt     dur     amp
i 8    115.533  0.1125  0.03052
; ins  strt     dur     key  amp     pan
i 4    115.739  0.321   72   1.221   0.639
; ins  strt     dur     key  amp      pan
i 5    115.886  0.294   61   0.9155   1
; ins  strt     dur     amp
i 10   115.886  0.0975  0.02441
; ins  strt     dur     key  amp     pan
i 6    115.942  0.2025  50   1.068   0.675
; ins  strt     dur     key  amp      pan
i 1    115.954  0.0435  65   0.6104   0.933
; ins  strt     dur     key  amp     pan
i 2    116.171  0.333   70   2.136   0.737
; ins  strt     dur     amp
i 9    116.171  0.333   0.06104
; ins  strt     dur     key  amp     pan
i 3    116.334  0.3075  62   1.068   0.988
; ins  strt     dur     amp
i 8    116.334  0.102   0.03052
; ins  strt     dur     key  amp      pan
i 1    116.403  0.2265  48   0.06104  0.565
i 1    116.419  0.063   63   0.6104   0.981
; ins  strt     dur     key  amp     pan
i 4    116.638  0.339   69   1.221   0.763
; ins  strt     dur     key  amp      pan
i 5    116.806  0.3105  63   0.9155   0.98
; ins  strt     dur     amp
i 10   116.806  0.1035  0.02441
; ins  strt     dur     key  amp     pan
i 6    116.88   0.234   48   0.1068  0.568
; ins  strt     dur     key  amp      pan
i 1    116.9    0.0765  62   0.6104   0.989
; ins  strt     dur     key  amp     pan
i 2    117.123  0.3405  70   2.136   0.731
; ins  strt     dur     amp
i 9    117.123  0.3405  0.06104
; ins  strt     dur     key  amp     pan
i 3    117.304  0.3135  66   1.068   0.92
; ins  strt     dur     amp
i 8    117.304  0.105   0.03052
; ins  strt     dur     key  amp     pan
i 4    117.397  0.258   50   1.221   0.705
; ins  strt     dur     key  amp      pan
i 1    117.429  0.129   60   0.6104   0.999
i 1    117.435  0.0195  72   0.6104   0.644
; ins  strt     dur     key  amp      pan
i 5    117.657  0.3285  74   0.9155   0.49
; ins  strt     dur     amp
i 10   117.657  0.1095  0.02441
; ins  strt     dur     key  amp     pan
i 6    117.844  0.3135  69   1.068   0.801
; ins  strt     dur     key  amp     pan
i 2    117.954  0.27    54   2.136   0.873
; ins  strt     dur     amp
i 9    117.954  0.27    0.06104
; ins  strt     dur     key  amp      pan
i 1    117.996  0.162   57   0.6104   0.97
i 1    118.01   0.045   71   0.6104   0.678
i 1    118.011  0.0045  76   0.6104   0.316
; ins  strt     dur     key  amp     pan
i 3    118.237  0.3255  77   1.068   0.273
; ins  strt     dur     amp
i 8    118.237  0.108   0.03052
; ins  strt     dur     key  amp      pan
i 5    118.443  0.318   73   0.9155   0.531
; ins  strt     dur     amp
i 10   118.443  0.1065  0.02441
; ins  strt     dur     key  amp      pan
i 5    118.596  0.297   62   0.9155   0.988
; ins  strt     dur     amp
i 10   118.596  0.099   0.02441
; ins  strt     dur     key  amp     pan
i 6    118.659  0.213   50   1.068   0.692
; ins  strt     dur     key  amp      pan
i 1    118.678  0.0705  65   0.6104   0.927
; ins  strt     dur     key  amp     pan
i 2    118.909  0.3375  73   2.136   0.569
; ins  strt     dur     amp
i 9    118.909  0.3375  0.06104
; ins  strt     dur     key  amp     pan
i 3    119.115  0.3225  71   1.068   0.664
; ins  strt     dur     amp
i 8    119.115  0.108   0.03052
; ins  strt     dur     key  amp     pan
i 4    119.259  0.294   60   1.221   0.999
; ins  strt     dur     key  amp      pan
i 1    119.313  0.198   50   0.6104   0.684
i 1    119.323  0.0375  65   0.6104   0.93
; ins  strt     dur     key  amp     pan
i 6    119.536  0.333   69   1.068   0.77
i 6    119.689  0.3015  61   1.068   1
; ins  strt     dur     key  amp     pan
i 2    119.748  0.2085  48   0.2136  0.556
; ins  strt     dur     amp
i 9    119.748  0.2085  0.06104
; ins  strt     dur     key  amp      pan
i 1    119.755  0.0285  63   0.6104   0.976
; ins  strt     dur     key  amp     pan
i 3    119.957  0.3315  66   1.068   0.9
; ins  strt     dur     amp
i 8    119.957  0.111   0.03052
; ins  strt     dur     key  amp     pan
i 4    120.079  0.2865  54   1.221   0.875
; ins  strt     dur     key  amp      pan
i 1    120.118  0.1635  52   0.6104   0.781
; ins  strt     dur     key  amp      pan
i 5    120.346  0.3555  65   0.9155   0.936
; ins  strt     dur     amp
i 10   120.346  0.1185  0.02441
; ins  strt     dur     key  amp     pan
i 6    120.523  0.3195  62   1.068   0.989
; ins  strt     dur     key  amp     pan
i 2    120.6    0.243   47   0.2136  0.498
; ins  strt     dur     amp
i 9    120.6    0.243   0.06104
; ins  strt     dur     key  amp      pan
i 1    120.619  0.0735  61   0.6104   1
; ins  strt     dur     key  amp     pan
i 3    120.837  0.339   68   1.068   0.835
; ins  strt     dur     amp
i 8    120.837  0.1125  0.03052
; ins  strt     dur     key  amp     pan
i 4    120.996  0.306   61   1.221   1
; ins  strt     dur     key  amp      pan
i 1    121.057  0.216   47   0.06104  0.497
i 1    121.065  0.03    62   0.6104   0.989
; ins  strt     dur     key  amp      pan
i 5    121.263  0.3315  65   0.9155   0.926
; ins  strt     dur     amp
i 10   121.263  0.111   0.02441
; ins  strt     dur     key  amp     pan
i 6    121.38   0.282   53   1.068   0.821
; ins  strt     dur     key  amp      pan
i 1    121.416  0.1575  53   0.6104   0.833
; ins  strt     dur     key  amp     pan
i 2    121.644  0.3525  66   2.136   0.921
; ins  strt     dur     amp
i 9    121.644  0.3525  0.06104
; ins  strt     dur     key  amp     pan
i 3    121.819  0.318   62   1.068   0.988
; ins  strt     dur     amp
i 8    121.819  0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    121.896  0.243   47   0.1221  0.504
; ins  strt     dur     key  amp      pan
i 1    121.915  0.0735  61   0.6104   1
; ins  strt     dur     key  amp      pan
i 5    122.133  0.339   68   0.9155   0.826
; ins  strt     dur     amp
i 10   122.133  0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 6    122.295  0.309   61   1.068   0.998
; ins  strt     dur     key  amp      pan
i 1    122.358  0.2205  47   0.06104  0.504
i 1    122.367  0.0375  62   0.6104   0.989
; ins  strt     dur     key  amp     pan
i 2    122.571  0.333   66   2.136   0.896
; ins  strt     dur     amp
i 9    122.571  0.333   0.06104
; ins  strt     dur     key  amp     pan
i 3    122.7    0.2895  55   1.068   0.904
; ins  strt     dur     amp
i 8    122.7    0.096   0.03052
; ins  strt     dur     key  amp      pan
i 1    122.739  0.1695  51   0.6104   0.716
; ins  strt     dur     key  amp      pan
i 5    122.967  0.3585  64   0.9155   0.96
; ins  strt     dur     amp
i 10   122.967  0.12    0.02441
; ins  strt     dur     key  amp     pan
i 6    123.138  0.3165  61   1.068   0.999
i 6    123.206  0.231   46   0.1068  0.412
; ins  strt     dur     key  amp      pan
i 1    123.216  0.039   61   0.6104   1
; ins  strt     dur     key  amp     pan
i 2    123.415  0.3315  65   2.136   0.945
; ins  strt     dur     amp
i 9    123.415  0.3315  0.06104
; ins  strt     dur     key  amp     pan
i 3    123.531  0.2835  52   1.068   0.79
; ins  strt     dur     amp
i 8    123.531  0.0945  0.03052
; ins  strt     dur     key  amp      pan
i 1    123.565  0.153   53   0.6104   0.833
; ins  strt     dur     key  amp     pan
i 4    123.79   0.3525  65   1.221   0.932
; ins  strt     dur     key  amp      pan
i 5    123.958  0.315   61   0.9155   0.999
; ins  strt     dur     amp
i 10   123.958  0.105   0.02441
; ins  strt     dur     key  amp     pan
i 6    124.026  0.2295  46   0.1068  0.432
; ins  strt     dur     key  amp      pan
i 1    124.035  0.039   61   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 2    124.236  0.333   65   2.136   0.936
; ins  strt     dur     amp
i 9    124.236  0.333   0.06104
; ins  strt     dur     key  amp      pan
i 1    124.353  0.2835  53   0.6104   0.815
; ins  strt     dur     key  amp     pan
i 3    124.389  0.156   53   1.068   0.813
; ins  strt     dur     amp
i 8    124.389  0.0525  0.03052
; ins  strt     dur     key  amp     pan
i 4    124.615  0.354   65   1.221   0.937
; ins  strt     dur     key  amp      pan
i 5    124.783  0.315   61   0.9155   0.999
; ins  strt     dur     amp
i 10   124.783  0.105   0.02441
; ins  strt     dur     key  amp      pan
i 1    124.851  0.2295  46   0.06104  0.431
i 1    124.861  0.0405  61   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 6    125.062  0.333   65   1.068   0.934
; ins  strt     dur     key  amp     pan
i 2    125.181  0.285   53   2.136   0.828
; ins  strt     dur     amp
i 9    125.181  0.285   0.06104
; ins  strt     dur     key  amp      pan
i 1    125.217  0.159   52   0.6104   0.797
; ins  strt     dur     key  amp     pan
i 3    125.443  0.354   65   1.068   0.943
; ins  strt     dur     amp
i 8    125.443  0.1185  0.03052
; ins  strt     dur     key  amp     pan
i 4    125.611  0.315   61   1.221   1
; ins  strt     dur     key  amp      pan
i 5    125.677  0.2265  46   0.09155  0.416
; ins  strt     dur     amp
i 10   125.677  0.075   0.02441
; ins  strt     dur     key  amp      pan
i 1    125.685  0.033   61   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 6    125.882  0.333   64   1.068   0.955
; ins  strt     dur     key  amp      pan
i 1    125.991  0.279   51   0.6104   0.74
; ins  strt     dur     key  amp     pan
i 2    126.024  0.1455  54   2.136   0.886
; ins  strt     dur     amp
i 9    126.024  0.1455  0.06104
; ins  strt     dur     key  amp     pan
i 3    126.25   0.351   66   1.068   0.906
; ins  strt     dur     amp
i 8    126.25   0.117   0.03052
; ins  strt     dur     key  amp     pan
i 4    126.421  0.3165  62   1.221   0.992
; ins  strt     dur     key  amp      pan
i 1    126.495  0.237   47   0.06104  0.489
i 1    126.511  0.0645  61   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 6    126.726  0.336   68   1.068   0.847
i 6    126.877  0.3045  59   1.068   0.996
; ins  strt     dur     key  amp      pan
i 1    126.931  0.003   62   0.6104   0.988
; ins  strt     dur     key  amp     pan
i 2    126.931  0.2025  47   0.2136  0.511
; ins  strt     dur     amp
i 9    126.931  0.2025  0.06104
; ins  strt     dur     key  amp     pan
i 3    127.116  0.324   63   1.068   0.984
; ins  strt     dur     amp
i 8    127.116  0.108   0.03052
; ins  strt     dur     key  amp      pan
i 1    127.204  0.2565  48   0.06104  0.545
i 1    127.228  0.0975  59   0.6104   0.99
; ins  strt     dur     key  amp      pan
i 5    127.45   0.3435  68   0.9155   0.84
; ins  strt     dur     amp
i 10   127.45   0.114   0.02441
; ins  strt     dur     key  amp      pan
i 5    127.618  0.3135  62   0.9155   0.988
; ins  strt     dur     amp
i 10   127.618  0.105   0.02441
; ins  strt     dur     key  amp     pan
i 6    127.69   0.234   47   0.1068  0.522
; ins  strt     dur     key  amp      pan
i 1    127.708  0.066   62   0.6104   0.994
; ins  strt     dur     key  amp     pan
i 2    127.926  0.3375  69   2.136   0.806
; ins  strt     dur     amp
i 9    127.926  0.3375  0.06104
; ins  strt     dur     key  amp     pan
i 3    128.087  0.309   61   1.068   0.997
; ins  strt     dur     amp
i 8    128.087  0.1035  0.03052
; ins  strt     dur     key  amp      pan
i 1    128.151  0.2205  47   0.06104  0.518
; ins  strt     dur     key  amp     pan
i 4    128.161  0.042   63   1.221   0.987
; ins  strt     dur     key  amp      pan
i 5    128.368  0.333   67   0.9155   0.872
; ins  strt     dur     amp
i 10   128.368  0.111   0.02441
; ins  strt     dur     key  amp      pan
i 1    128.505  0.2955  56   0.6104   0.949
; ins  strt     dur     key  amp     pan
i 6    128.548  0.18    49   0.1068  0.637
; ins  strt     dur     key  amp     pan
i 2    128.778  0.3615  63   2.136   0.974
; ins  strt     dur     amp
i 9    128.778  0.3615  0.06104
; ins  strt     dur     key  amp     pan
i 3    128.949  0.318   61   1.068   1
; ins  strt     dur     amp
i 8    128.949  0.1065  0.03052
; ins  strt     dur     key  amp      pan
i 1    129.018  0.2325  46   0.06104  0.399
i 1    129.029  0.0405  60   0.6104   1
; ins  strt     dur     key  amp     pan
i 4    129.226  0.3345  64   1.221   0.951
; ins  strt     dur     key  amp      pan
i 5    129.34   0.2805  52   0.9155   0.772
; ins  strt     dur     amp
i 10   129.34   0.093   0.02441
; ins  strt     dur     key  amp      pan
i 1    129.375  0.1515  53   0.6104   0.847
; ins  strt     dur     key  amp     pan
i 6    129.6    0.3525  65   1.068   0.928
; ins  strt     dur     key  amp     pan
i 2    129.767  0.315   61   2.136   0.999
; ins  strt     dur     amp
i 9    129.767  0.315   0.06104
; ins  strt     dur     key  amp     pan
i 3    129.834  0.228   46   0.1068  0.434
; ins  strt     dur     amp
i 8    129.834  0.0765  0.03052
; ins  strt     dur     key  amp      pan
i 1    129.843  0.0375  61   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 4    130.044  0.333   65   1.221   0.936
; ins  strt     dur     key  amp      pan
i 5    130.161  0.2835  53   0.9155   0.814
; ins  strt     dur     amp
i 10   130.161  0.0945  0.02441
; ins  strt     dur     key  amp      pan
i 1    130.197  0.156   53   0.6104   0.816
; ins  strt     dur     key  amp     pan
i 6    130.422  0.354   65   1.068   0.936
; ins  strt     dur     key  amp     pan
i 2    130.591  0.3165  61   2.136   0.999
; ins  strt     dur     amp
i 9    130.591  0.3165  0.06104
; ins  strt     dur     key  amp      pan
i 1    130.661  0.231   46   0.06104  0.435
i 1    130.671  0.042   61   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 4    130.872  0.3345  65   1.221   0.927
i 4    130.995  0.288   53   1.221   0.851
; ins  strt     dur     key  amp      pan
i 1    131.032  0.1605  52   0.6104   0.767
; ins  strt     dur     key  amp     pan
i 6    131.257  0.3555  64   1.068   0.953
; ins  strt     dur     key  amp     pan
i 2    131.424  0.3165  60   2.136   1
; ins  strt     dur     amp
i 9    131.424  0.3165  0.06104
; ins  strt     dur     key  amp     pan
i 2    131.488  0.2235  46   0.2136  0.396
; ins  strt     dur     amp
i 9    131.488  0.2235  0.06104
; ins  strt     dur     key  amp      pan
i 1    131.493  0.0225  61   0.6104   1
; ins  strt     dur     key  amp     pan
i 3    131.685  0.33    63   1.068   0.977
; ins  strt     dur     amp
i 8    131.685  0.1095  0.03052
; ins  strt     dur     key  amp     pan
i 4    131.782  0.2685  49   0.1221  0.618
; ins  strt     dur     key  amp      pan
i 1    131.809  0.117   57   0.6104   0.957
; ins  strt     dur     key  amp      pan
i 5    132.035  0.3465  67   0.9155   0.869
; ins  strt     dur     amp
i 10   132.035  0.1155  0.02441
; ins  strt     dur     key  amp     pan
i 6    132.204  0.315   62   1.068   0.989
; ins  strt     dur     key  amp      pan
i 1    132.278  0.237   47   0.06104  0.512
i 1    132.296  0.0675  62   0.6104   0.997
; ins  strt     dur     key  amp     pan
i 3    132.511  0.339   68   1.068   0.817
; ins  strt     dur     amp
i 8    132.511  0.1125  0.03052
; ins  strt     dur     key  amp     pan
i 4    132.672  0.3075  61   1.221   0.999
i 4    132.733  0.2175  47   0.1221  0.51
; ins  strt     dur     key  amp      pan
i 1    132.744  0.0345  63   0.6104   0.987
; ins  strt     dur     key  amp      pan
i 5    132.946  0.333   66   0.9155   0.9
; ins  strt     dur     amp
i 10   132.946  0.111   0.02441
; ins  strt     dur     key  amp     pan
i 6    133.072  0.288   55   1.068   0.892
; ins  strt     dur     key  amp      pan
i 1    133.111  0.168   51   0.6104   0.738
; ins  strt     dur     key  amp     pan
i 2    133.339  0.3585  64   2.136   0.954
; ins  strt     dur     amp
i 9    133.339  0.3585  0.06104
; ins  strt     dur     key  amp     pan
i 3    133.512  0.318   61   1.068   0.998
; ins  strt     dur     amp
i 8    133.512  0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    133.581  0.234   46   0.1221  0.43
; ins  strt     dur     key  amp      pan
i 1    133.593  0.0465  61   0.6104   1
; ins  strt     dur     key  amp      pan
i 5    133.797  0.333   66   0.9155   0.923
; ins  strt     dur     amp
i 10   133.797  0.111   0.02441
; ins  strt     dur     key  amp     pan
i 6    133.923  0.2895  54   1.068   0.873
; ins  strt     dur     key  amp      pan
i 1    133.96   0.165   51   0.6104   0.729
; ins  strt     dur     key  amp     pan
i 2    134.185  0.3555  64   2.136   0.964
; ins  strt     dur     amp
i 9    134.185  0.3555  0.06104
; ins  strt     dur     key  amp     pan
i 3    134.349  0.3135  60   1.068   0.998
; ins  strt     dur     amp
i 8    134.349  0.105   0.03052
; ins  strt     dur     key  amp      pan
i 1    134.411  0.219   45   0.06104  0.369
i 1    134.412  0.006   61   0.6104   1
; ins  strt     dur     key  amp     pan
i 4    134.592  0.327   61   1.221   0.998
; ins  strt     dur     key  amp      pan
i 5    134.671  0.249   46   0.09155  0.421
; ins  strt     dur     amp
i 10   134.671  0.0825  0.02441
; ins  strt     dur     key  amp      pan
i 1    134.686  0.066   59   0.6104   0.995
; ins  strt     dur     key  amp     pan
i 6    134.895  0.336   66   1.068   0.922
; ins  strt     dur     key  amp     pan
i 2    135.029  0.2955  55   2.136   0.916
; ins  strt     dur     amp
i 9    135.029  0.2955  0.06104
; ins  strt     dur     key  amp      pan
i 1    135.069  0.1725  49   0.06104  0.624
; ins  strt     dur     key  amp     pan
i 3    135.292  0.357   63   1.068   0.986
; ins  strt     dur     amp
i 8    135.292  0.1185  0.03052
; ins  strt     dur     key  amp     pan
i 4    135.45   0.312   58   1.221   0.978
; ins  strt     dur     key  amp      pan
i 1    135.501  0.2025  45   0.06104  0.319
; ins  strt     dur     key  amp     pan
i 6    135.726  0.3675  60   1.068   0.998
i 6    135.879  0.312   56   1.068   0.924
; ins  strt     dur     key  amp     pan
i 2    135.921  0.189   43   0.2136  0.231
; ins  strt     dur     amp
i 9    135.921  0.189   0.06104
; ins  strt     dur     key  amp     pan
i 3    136.131  0.3645  57   1.068   0.97
; ins  strt     dur     amp
i 8    136.131  0.1215  0.03052
; ins  strt     dur     key  amp      pan
i 1    136.245  0.2925  48   0.06104  0.541
; ins  strt     dur     key  amp     pan
i 4    136.268  0.1095  49   0.1221  0.643
; ins  strt     dur     key  amp      pan
i 5    136.459  0.345   58   0.9155   0.98
; ins  strt     dur     amp
i 10   136.459  0.1155  0.02441
; ins  strt     dur     key  amp      pan
i 1    136.542  0.261   44   0.06104  0.256
i 1    136.553  0.0465  56   0.6104   0.937
; ins  strt     dur     key  amp     pan
i 6    136.74   0.336   60   1.068   1
; ins  strt     dur     key  amp     pan
i 2    136.825  0.258   46   0.2136  0.398
; ins  strt     dur     amp
i 9    136.825  0.258   0.06104
; ins  strt     dur     key  amp      pan
i 1    136.842  0.072   57   0.6104   0.972
; ins  strt     dur     key  amp     pan
i 3    137.047  0.339   64   1.068   0.959
; ins  strt     dur     amp
i 8    137.047  0.1125  0.03052
; ins  strt     dur     key  amp     pan
i 4    137.171  0.2895  53   1.221   0.828
; ins  strt     dur     key  amp      pan
i 1    137.207  0.159   51   0.6104   0.717
; ins  strt     dur     key  amp      pan
i 5    137.425  0.354   63   0.9155   0.98
; ins  strt     dur     amp
i 10   137.425  0.1185  0.02441
; ins  strt     dur     key  amp     pan
i 6    137.575  0.3075  57   1.068   0.958
; ins  strt     dur     key  amp      pan
i 1    137.622  0.192   45   0.06104  0.364
; ins  strt     dur     key  amp     pan
i 2    137.843  0.363   60   2.136   0.998
; ins  strt     dur     amp
i 9    137.843  0.363   0.06104
; ins  strt     dur     key  amp     pan
i 3    137.983  0.3075  54   1.068   0.857
; ins  strt     dur     amp
i 8    137.983  0.102   0.03052
; ins  strt     dur     key  amp      pan
i 1    138.019  0.1695  45   0.06104  0.323
; ins  strt     dur     key  amp     pan
i 4    138.222  0.357   57   1.221   0.965
; ins  strt     dur     key  amp      pan
i 5    138.321  0.282   45   0.09155  0.372
; ins  strt     dur     amp
i 10   138.321  0.0945  0.02441
; ins  strt     dur     key  amp      pan
i 1    138.338  0.078   53   0.6104   0.818
; ins  strt     dur     key  amp     pan
i 6    138.528  0.3405  59   1.068   0.996
; ins  strt     dur     key  amp     pan
i 2    138.615  0.2625  45   0.2136  0.359
; ins  strt     dur     amp
i 9    138.615  0.2625  0.06104
; ins  strt     dur     key  amp      pan
i 1    138.631  0.0675  56   0.6104   0.95
; ins  strt     dur     key  amp     pan
i 3    138.829  0.3375  63   1.068   0.985
; ins  strt     dur     amp
i 8    138.829  0.1125  0.03052
; ins  strt     dur     key  amp      pan
i 1    138.939  0.2805  50   0.6104   0.686
; ins  strt     dur     key  amp     pan
i 4    138.969  0.135   53   1.221   0.849
; ins  strt     dur     key  amp      pan
i 5    139.188  0.3495  64   0.9155   0.955
; ins  strt     dur     amp
i 10   139.188  0.117   0.02441
; ins  strt     dur     key  amp     pan
i 6    139.338  0.3075  57   1.068   0.97
; ins  strt     dur     key  amp      pan
i 1    139.385  0.1935  46   0.06104  0.41
; ins  strt     dur     key  amp     pan
i 2    139.609  0.3675  60   2.136   1
; ins  strt     dur     amp
i 9    139.609  0.3675  0.06104
; ins  strt     dur     key  amp     pan
i 3    139.761  0.3135  56   1.068   0.938
; ins  strt     dur     amp
i 8    139.761  0.105   0.03052
; ins  strt     dur     key  amp      pan
i 1    139.806  0.1905  44   0.06104  0.26
; ins  strt     dur     key  amp     pan
i 4    140.019  0.3645  58   1.221   0.981
; ins  strt     dur     key  amp      pan
i 5    140.142  0.297   50   0.9155   0.651
; ins  strt     dur     amp
i 10   140.142  0.099   0.02441
; ins  strt     dur     key  amp      pan
i 1    140.167  0.129   48   0.06104  0.534
; ins  strt     dur     key  amp     pan
i 6    140.361  0.3495  57   1.068   0.969
; ins  strt     dur     key  amp     pan
i 2    140.445  0.2655  43   0.2136  0.232
; ins  strt     dur     amp
i 9    140.445  0.2655  0.06104
; ins  strt     dur     key  amp      pan
i 1    140.456  0.045   55   0.6104   0.923
; ins  strt     dur     key  amp     pan
i 3    140.64   0.333   60   1.068   0.997
; ins  strt     dur     amp
i 8    140.64   0.111   0.03052
; ins  strt     dur     key  amp      pan
i 1    140.718  0.2505  45   0.06104  0.319
i 1    140.73   0.0495  58   0.6104   0.978
; ins  strt     dur     key  amp     pan
i 4    140.925  0.333   63   1.221   0.986
; ins  strt     dur     key  amp      pan
i 5    141.027  0.2745  49   0.09155  0.624
; ins  strt     dur     amp
i 10   141.027  0.0915  0.02441
; ins  strt     dur     key  amp      pan
i 1    141.055  0.1215  55   0.6104   0.915
; ins  strt     dur     key  amp     pan
i 6    141.274  0.3465  66   1.068   0.922
; ins  strt     dur     key  amp     pan
i 2    141.43   0.309   59   2.136   0.994
; ins  strt     dur     amp
i 9    141.43   0.309   0.06104
; ins  strt     dur     key  amp     pan
i 3    141.486  0.207   46   0.1068  0.421
; ins  strt     dur     amp
i 8    141.486  0.069   0.03052
; ins  strt     dur     key  amp     pan
i 4    141.72   0.372   61   1.221   0.998
; ins  strt     dur     key  amp      pan
i 5    141.895  0.321   61   0.9155   1
; ins  strt     dur     amp
i 10   141.895  0.1065  0.02441
; ins  strt     dur     key  amp      pan
i 1    141.966  0.2385  45   0.06104  0.366
i 1    141.976  0.0405  60   0.6104   0.998
; ins  strt     dur     key  amp     pan
i 6    142.173  0.333   64   1.068   0.967
; ins  strt     dur     key  amp     pan
i 2    142.281  0.2775  51   2.136   0.713
; ins  strt     dur     amp
i 9    142.281  0.2775  0.06104
; ins  strt     dur     key  amp      pan
i 1    142.312  0.1395  54   0.6104   0.886
; ins  strt     dur     key  amp     pan
i 3    142.536  0.3495  66   1.068   0.917
; ins  strt     dur     amp
i 8    142.536  0.117   0.03052
; ins  strt     dur     key  amp     pan
i 4    142.702  0.3135  61   1.221   0.999
; ins  strt     dur     key  amp      pan
i 5    142.768  0.2265  46   0.09155  0.438
; ins  strt     dur     amp
i 10   142.768  0.075   0.02441
; ins  strt     dur     key  amp      pan
i 1    142.776  0.0345  61   0.6104   0.998
; ins  strt     dur     key  amp     pan
i 6    142.975  0.3315  65   1.068   0.941
; ins  strt     dur     key  amp      pan
i 1    143.089  0.282   52   0.6104   0.79
; ins  strt     dur     key  amp     pan
i 2    143.124  0.153   53   2.136   0.846
; ins  strt     dur     amp
i 9    143.124  0.153   0.06104
; ins  strt     dur     key  amp     pan
i 3    143.35   0.351   66   1.068   0.922
; ins  strt     dur     amp
i 8    143.35   0.117   0.03052
; ins  strt     dur     key  amp     pan
i 4    143.523  0.315   62   1.221   0.995
; ins  strt     dur     key  amp      pan
i 1    143.593  0.234   47   0.06104  0.468
i 1    143.608  0.057   61   0.6104   0.999
; ins  strt     dur     key  amp      pan
i 5    143.819  0.336   67   0.9155   0.877
; ins  strt     dur     amp
i 10   143.819  0.1125  0.02441
; ins  strt     dur     key  amp     pan
i 6    143.961  0.2985  57   1.068   0.968
; ins  strt     dur     key  amp     pan
i 2    144.007  0.186   48   0.2136  0.568
; ins  strt     dur     amp
i 9    144.007  0.186   0.06104
; ins  strt     dur     key  amp     pan
i 3    144.237  0.3615  63   1.068   0.986
; ins  strt     dur     amp
i 8    144.237  0.12    0.03052
; ins  strt     dur     key  amp     pan
i 4    144.406  0.3195  60   1.221   1
; ins  strt     dur     key  amp      pan
i 1    144.471  0.2295  45   0.06104  0.357
i 1    144.477  0.0225  60   0.6104   1
; ins  strt     dur     key  amp      pan
i 5    144.666  0.33    62   0.9155   0.988
; ins  strt     dur     amp
i 10   144.666  0.1095  0.02441
; ins  strt     dur     key  amp     pan
i 6    144.757  0.2625  48   0.1068  0.551
; ins  strt     dur     key  amp      pan
i 1    144.783  0.102   58   0.6104   0.973
; ins  strt     dur     key  amp     pan
i 2    145.002  0.3435  67   2.136   0.877
; ins  strt     dur     amp
i 9    145.002  0.3435  0.06104
; ins  strt     dur     key  amp     pan
i 3    145.164  0.309   61   1.068   1
; ins  strt     dur     amp
i 8    145.164  0.1035  0.03052
; ins  strt     dur     key  amp      pan
i 1    145.227  0.219   47   0.06104  0.464
i 1    145.234  0.0285  62   0.6104   0.994
; ins  strt     dur     key  amp     pan
i 4    145.431  0.33    65   1.221   0.942
; ins  strt     dur     key  amp      pan
i 5    145.543  0.279   52   0.9155   0.775
; ins  strt     dur     amp
i 10   145.543  0.093   0.02441
; ins  strt     dur     key  amp      pan
i 1    145.578  0.1515  54   0.6104   0.871
; ins  strt     dur     key  amp     pan
i 2    145.806  0.3525  66   2.136   0.906
; ins  strt     dur     amp
i 9    145.806  0.3525  0.06104
; ins  strt     dur     key  amp     pan
i 3    145.98   0.3165  63   1.068   0.985
; ins  strt     dur     amp
i 8    145.98   0.105   0.03052
; ins  strt     dur     key  amp     pan
i 3    146.058  0.2445  47   0.1068  0.519
; ins  strt     dur     amp
i 8    146.058  0.081   0.03052
; ins  strt     dur     key  amp      pan
i 1    146.077  0.078   61   0.6104   1
; ins  strt     dur     key  amp     pan
i 4    146.298  0.339   69   1.221   0.806
; ins  strt     dur     key  amp      pan
i 5    146.466  0.312   62   0.9155   0.988
; ins  strt     dur     amp
i 10   146.466  0.1035  0.02441
; ins  strt     dur     key  amp     pan
i 6    146.536  0.2295  48   0.1068  0.535
; ins  strt     dur     key  amp      pan
i 1    146.553  0.0645  62   0.6104   0.991
; ins  strt     dur     key  amp     pan
i 2    146.77   0.3375  69   2.136   0.792
; ins  strt     dur     amp
i 9    146.77   0.3375  0.06104
; ins  strt     dur     key  amp     pan
i 3    146.934  0.3075  62   1.068   0.993
; ins  strt     dur     amp
i 8    146.934  0.102   0.03052
; ins  strt     dur     key  amp      pan
i 1    147.001  0.2235  48   0.06104  0.531
i 1    147.015  0.0525  63   0.6104   0.987
; ins  strt     dur     key  amp     pan
i 4    147.228  0.336   68   1.221   0.826
; ins  strt     dur     key  amp      pan
i 5    147.379  0.303   59   0.9155   0.997
; ins  strt     dur     amp
i 10   147.379  0.1005  0.02441
; ins  strt     dur     key  amp     pan
i 6    147.433  0.2025  48   0.1068  0.53
; ins  strt     dur     key  amp      pan
i 1    147.435  0.0075  63   0.6104   0.984
; ins  strt     dur     key  amp     pan
i 2    147.624  0.3255  64   2.136   0.97
; ins  strt     dur     amp
i 9    147.624  0.3255  0.06104
; ins  strt     dur     key  amp      pan
i 1    147.718  0.264   49   0.06104  0.622
i 1    147.747  0.1155  58   0.6104   0.975
; ins  strt     dur     key  amp     pan
i 4    147.975  0.3465  68   1.221   0.83
; ins  strt     dur     key  amp      pan
i 5    148.155  0.3165  65   0.9155   0.95
; ins  strt     dur     amp
i 10   148.155  0.105   0.02441
; ins  strt     dur     key  amp      pan
i 5    148.242  0.255   49   0.09155  0.64
; ins  strt     dur     amp
i 10   148.242  0.0855  0.02441
; ins  strt     dur     key  amp      pan
i 1    148.27   0.114   60   0.6104   1
; ins  strt     dur     key  amp     pan
i 2    148.506  0.345   71   2.136   0.698
; ins  strt     dur     amp
i 9    148.506  0.345   0.06104
; ins  strt     dur     key  amp     pan
i 3    148.712  0.3255  70   1.068   0.711
; ins  strt     dur     amp
i 8    148.712  0.108   0.03052
; ins  strt     dur     key  amp     pan
i 3    148.854  0.2955  59   1.068   0.996
; ins  strt     dur     amp
i 8    148.854  0.099   0.03052
; ins  strt     dur     key  amp     pan
i 4    148.908  0.195   50   1.221   0.668
; ins  strt     dur     key  amp      pan
i 1    148.914  0.0255  65   0.6104   0.941
; ins  strt     dur     key  amp      pan
i 5    149.119  0.33    68   0.9155   0.844
; ins  strt     dur     amp
i 10   149.119  0.1095  0.02441
; ins  strt     dur     key  amp     pan
i 6    149.253  0.291   57   1.068   0.952
; ins  strt     dur     key  amp      pan
i 1    149.298  0.1785  50   0.6104   0.682
; ins  strt     dur     key  amp     pan
i 2    149.53   0.3615  64   2.136   0.958
; ins  strt     dur     amp
i 9    149.53   0.3615  0.06104
; ins  strt     dur     key  amp     pan
i 3    149.71   0.321   63   1.068   0.983
; ins  strt     dur     amp
i 8    149.71   0.1065  0.03052
; ins  strt     dur     key  amp     pan
i 4    149.793  0.2505  48   0.1221  0.529
; ins  strt     dur     key  amp      pan
i 1    149.815  0.0885  60   0.6104   0.998
; ins  strt     dur     key  amp      pan
i 5    150.037  0.3435  68   0.9155   0.818
; ins  strt     dur     amp
i 10   150.037  0.114   0.02441
; ins  strt     dur     key  amp     pan
i 6    150.207  0.312   63   1.068   0.983
; ins  strt     dur     key  amp      pan
i 1    150.282  0.2355  48   0.06104  0.544
; ins  strt     dur     key  amp     pan
i 2    150.3    0.0735  62   2.136   0.994
; ins  strt     dur     amp
i 9    150.3    0.0735  0.06104
; ins  strt     dur     key  amp     pan
i 3    150.522  0.3405  69   1.068   0.769
; ins  strt     dur     amp
i 8    150.522  0.114   0.03052
; ins  strt     dur     key  amp     pan
i 4    150.695  0.312   64   1.221   0.967
; ins  strt     dur     key  amp      pan
i 1    150.772  0.24    49   0.06104  0.594
i 1    150.796  0.0915  62   0.6104   0.994
; ins  strt     dur     key  amp     pan
i 6    151.028  0.342   71   1.068   0.689
; ins  strt     dur     key  amp     pan
i 2    151.222  0.3195  69   2.136   0.796
; ins  strt     dur     amp
i 9    151.222  0.3195  0.06104
; ins  strt     dur     key  amp     pan
i 2    151.345  0.2805  56   2.136   0.924
; ins  strt     dur     amp
i 9    151.345  0.2805  0.06104
; ins  strt     dur     key  amp     pan
i 3    151.389  0.1695  54   1.068   0.857
; ins  strt     dur     amp
i 8    151.389  0.057   0.03052
; ins  strt     dur     key  amp      pan
i 1    151.393  0.018   68   0.6104   0.85
; ins  strt     dur     key  amp     pan
i 4    151.603  0.3285  70   1.221   0.751
; ins  strt     dur     key  amp      pan
i 5    151.75   0.297   60   0.9155   0.998
; ins  strt     dur     amp
i 10   151.75   0.099   0.02441
; ins  strt     dur     key  amp      pan
i 1    151.804  0.1995  49   0.06104  0.605
i 1    151.81   0.021   64   0.6104   0.964
; ins  strt     dur     key  amp     pan
i 6    152.008  0.33    66   1.068   0.903
; ins  strt     dur     key  amp     pan
i 2    152.129  0.285   53   2.136   0.851
; ins  strt     dur     amp
i 9    152.129  0.285   0.06104
; ins  strt     dur     key  amp      pan
i 1    152.166  0.1605  53   0.6104   0.826
; ins  strt     dur     key  amp     pan
i 3    152.397  0.354   66   1.068   0.914
; ins  strt     dur     amp
i 8    152.397  0.1185  0.03052
; ins  strt     dur     key  amp     pan
i 4    152.577  0.3195  64   1.221   0.969
; ins  strt     dur     key  amp      pan
i 5    152.664  0.255   48   0.09155  0.587
; ins  strt     dur     amp
i 10   152.664  0.0855  0.02441
; ins  strt     dur     key  amp      pan
i 1    152.689  0.102   60   0.6104   0.999
; ins  strt     dur     key  amp     pan
i 6    152.919  0.345   69   1.068   0.763
; ins  strt     dur     key  amp     pan
i 2    153.107  0.318   67   2.136   0.886
; ins  strt     dur     amp
i 9    153.107  0.318   0.06104
; ins  strt     dur     key  amp     pan
i 3    153.21   0.2685  52   1.068   0.786
; ins  strt     dur     amp
i 8    153.21   0.09    0.03052
; ins  strt     dur     key  amp      pan
i 1    153.246  0.15    58   0.6104   0.973
i 1    153.252  0.0195  70   0.6104   0.727
; ins  strt     dur     key  amp     pan
i 4    153.469  0.33    72   1.221   0.589
; ins  strt     dur     key  amp      pan
i 5    153.643  0.3075  66   0.9155   0.924
; ins  strt     dur     amp
i 10   153.643  0.102   0.02441
; ins  strt     dur     key  amp     pan
i 6    153.727  0.2475  50   1.068   0.695
; ins  strt     dur     key  amp      pan
i 1    153.759  0.1185  62   0.6104   0.992
i 1    153.768  0.0285  73   0.6104   0.544
; ins  strt     dur     key  amp     pan
i 2    154.001  0.33    77   2.136   0.289
; ins  strt     dur     amp
i 9    154.001  0.33    0.06104
; ins  strt     dur     key  amp     pan
i 3    154.221  0.3225  76   1.068   0.354
; ins  strt     dur     amp
i 8    154.221  0.108   0.03052
; ins  strt     dur     key  amp     pan
i 4    154.409  0.3105  70   1.221   0.751
; ins  strt     dur     key  amp      pan
i 5    154.523  0.273   55   0.9155   0.911
; ins  strt     dur     amp
i 10   154.523  0.0915  0.02441
; ins  strt     dur     key  amp      pan
i 1    154.566  0.1665  57   0.6104   0.961
i 1    154.582  0.054   71   0.6104   0.677
i 1    154.588  0.021   77   0.6104   0.246
i 1    154.595  0.0165  80   0.6104   0.035
i 1    154.605  0.4335  2    0.06104  0.135
; ins  strt     dur     key  amp     pan
i 6    154.632  0.4095  6    0.1068  0.449
; ins  strt     dur     key  amp      pan
i 1    154.709  0.4005  17   0.06104  0.957
; ins  strt     dur     key  amp     pan
i 2    154.872  0.4365  31   0.2136  0.706
; ins  strt     dur     amp
i 9    154.872  0.4365  0.06104
; ins  strt     dur     key  amp     pan
i 3    155.082  0.687   16   0.1068  0.94
; ins  strt     dur     amp
i 8    155.082  0.2295  0.03052
; ins  strt     dur     key  amp      pan
i 1    155.31   0.0285  3    0.06104  0.218
; ins  strt     dur     key  amp     pan
i 4    155.31   1.1685  6    0.1221  0.452
; ins  strt     dur     key  amp      pan
i 1    155.321  0.3285  3    0.06104  0.229
; ins  strt     dur     key  amp      pan
i 5    155.347  0.3825  7    0.09155  0.494
; ins  strt     dur     amp
i 10   155.347  0.1275  0.02441
; ins  strt     dur     key  amp      pan
i 1    155.427  0.396   18   0.06104  0.974
; ins  strt     dur     key  amp     pan
i 6    155.595  0.441   31   0.1068  0.692
; ins  strt     dur     key  amp     pan
i 2    155.808  0.693   16   0.2136  0.936
; ins  strt     dur     amp
i 9    155.808  0.693   0.06104
; ins  strt     dur     key  amp     pan
i 3    156.04   1.095   7    0.1068  0.512
; ins  strt     dur     amp
i 8    156.04   0.3645  0.03052
; ins  strt     dur     key  amp      pan
i 1    156.057  0.303   6    0.06104  0.449
; ins  strt     dur     key  amp     pan
i 4    156.107  0.39    12   0.1221  0.808
; ins  strt     dur     key  amp      pan
i 1    156.237  0.4155  27   0.06104  0.858
; ins  strt     dur     key  amp     pan
i 6    156.432  0.552   23   0.1068  0.986
; ins  strt     dur     key  amp     pan
i 2    156.651  0.939   9    0.2136  0.625
; ins  strt     dur     amp
i 9    156.651  0.939   0.06104
; ins  strt     dur     key  amp     pan
i 3    156.879  1.6515  3    0.1068  0.192
; ins  strt     dur     amp
i 8    156.879  0.5505  0.03052
; ins  strt     dur     key  amp     pan
i 4    157.104  0.318   80   1.221   0.069
; ins  strt     dur     key  amp      pan
i 5    157.312  0.3165  75   0.9155   0.401
; ins  strt     dur     amp
i 10   157.312  0.105   0.02441
; ins  strt     dur     key  amp     pan
i 6    157.477  0.3015  65   1.068   0.927
; ins  strt     dur     key  amp     pan
i 2    157.555  0.234   51   2.136   0.727
; ins  strt     dur     amp
i 9    157.555  0.234   0.06104
; ins  strt     dur     key  amp     pan
i 2    157.585  0.1125  64   2.136   0.955
; ins  strt     dur     amp
i 9    157.585  0.1125  0.06104
; ins  strt     dur     key  amp      pan
i 1    157.599  0.045   75   0.6104   0.403
i 1    157.614  0.744   1    0.06104  0.03
i 1    157.648  0.4215  7    0.06104  0.488
; ins  strt     dur     key  amp     pan
i 3    157.738  0.411   19   0.1068  0.994
; ins  strt     dur     amp
i 8    157.738  0.1365  0.03052
; ins  strt     dur     key  amp     pan
i 4    157.914  0.459   30   0.1221  0.753
; ins  strt     dur     key  amp      pan
i 5    158.13   0.7455  14   0.09155  0.886
; ins  strt     dur     amp
i 10   158.13   0.249   0.02441
; ins  strt     dur     key  amp     pan
i 6    158.364  1.098   7    0.1068  0.473
; ins  strt     dur     key  amp      pan
i 1    158.38   0.3105  6    0.06104  0.443
; ins  strt     dur     key  amp     pan
i 2    158.433  0.3795  13   0.2136  0.819
; ins  strt     dur     amp
i 9    158.433  0.3795  0.06104
; ins  strt     dur     key  amp      pan
i 1    158.565  0.4125  28   0.06104  0.843
; ins  strt     dur     key  amp     pan
i 4    158.76   0.5655  22   0.1221  0.993
; ins  strt     dur     key  amp      pan
i 5    158.98   0.936   9    0.09155  0.593
; ins  strt     dur     amp
i 10   158.98   0.312   0.02441
; ins  strt     dur     key  amp     pan
i 6    159.204  2.01    2    0.1068  0.131
; ins  strt     dur     key  amp     pan
i 2    159.42   0.315   78   2.136   0.224
; ins  strt     dur     amp
i 9    159.42   0.315   0.06104
; ins  strt     dur     key  amp     pan
i 3    159.605  0.3075  70   1.068   0.738
; ins  strt     dur     amp
i 8    159.605  0.102   0.03052
; ins  strt     dur     key  amp     pan
i 4    159.714  0.2685  55   1.221   0.908
i 4    159.759  0.165   58   1.221   0.985
; ins  strt     dur     key  amp      pan
i 1    159.779  0.069   72   0.6104   0.591
i 1    159.799  0.0615  80   0.6104   0.007
; ins  strt     dur     key  amp      pan
i 5    159.843  0.441   8    0.09155  0.574
; ins  strt     dur     amp
i 10   159.843  0.147   0.02441
; ins  strt     dur     key  amp      pan
i 1    159.949  0.4185  22   0.06104  0.991
; ins  strt     dur     key  amp     pan
i 6    160.134  0.504   26   0.1068  0.891
; ins  strt     dur     key  amp     pan
i 2    160.35   0.8415  11   0.2136  0.759
; ins  strt     dur     amp
i 9    160.35   0.8415  0.06104
; ins  strt     dur     key  amp     pan
i 4    160.576  1.4265  4    0.1221  0.263
; ins  strt     dur     key  amp      pan
i 5    160.802  0.318   80   0.9155   0.034
; ins  strt     dur     amp
i 10   160.802  0.1065  0.02441
; ins  strt     dur     key  amp     pan
i 6    161.012  0.3165  76   1.068   0.366
; ins  strt     dur     key  amp     pan
i 2    161.181  0.303   66   2.136   0.897
; ins  strt     dur     amp
i 9    161.181  0.303   0.06104
; ins  strt     dur     key  amp     pan
i 2    161.263  0.243   51   2.136   0.754
; ins  strt     dur     amp
i 9    161.263  0.243   0.06104
; ins  strt     dur     key  amp     pan
i 3    161.296  0.1245  64   1.068   0.972
; ins  strt     dur     amp
i 8    161.296  0.042   0.03052
; ins  strt     dur     key  amp      pan
i 1    161.316  0.0585  75   0.6104   0.39
i 1    161.34   0.54    3    0.06104  0.16
i 1    161.397  0.4155  12   0.06104  0.774
; ins  strt     dur     key  amp     pan
i 4    161.534  0.426   27   0.1221  0.871
; ins  strt     dur     key  amp      pan
i 5    161.726  0.5895  20   0.09155  0.999
; ins  strt     dur     amp
i 10   161.726  0.1965  0.02441
; ins  strt     dur     key  amp     pan
i 6    161.935  1.122   6    0.1068  0.434
; ins  strt     dur     key  amp     pan
i 2    162.135  0.3045  77   2.136   0.303
; ins  strt     dur     amp
i 9    162.135  0.3045  0.06104
; ins  strt     dur     key  amp     pan
i 3    162.284  0.2895  64   1.068   0.967
; ins  strt     dur     amp
i 8    162.284  0.096   0.03052
; ins  strt     dur     key  amp      pan
i 1    162.351  0.2145  52   0.6104   0.806
; ins  strt     dur     key  amp     pan
i 4    162.378  0.1005  67   1.221   0.857
; ins  strt     dur     key  amp      pan
i 1    162.399  0.0615  78   0.6104   0.214
i 1    162.434  0.4995  5    0.06104  0.382
i 1    162.519  0.4125  18   0.06104  0.976
; ins  strt     dur     key  amp      pan
i 5    162.688  0.459   29   0.09155  0.768
; ins  strt     dur     amp
i 10   162.688  0.153   0.02441
; ins  strt     dur     key  amp     pan
i 6    162.9    0.7365  14   0.1068  0.884
; ins  strt     dur     key  amp     pan
i 3    163.124  1.269   5    0.1068  0.34
; ins  strt     dur     amp
i 8    163.124  0.423   0.03052
; ins  strt     dur     key  amp     pan
i 4    163.345  0.3165  80   1.221   0.023
; ins  strt     dur     key  amp      pan
i 5    163.554  0.315   75   0.9155   0.407
; ins  strt     dur     amp
i 10   163.554  0.105   0.02441
; ins  strt     dur     key  amp     pan
i 6    163.715  0.2985  65   1.068   0.946
i 6    163.788  0.228   51   1.068   0.723
; ins  strt     dur     key  amp     pan
i 2    163.815  0.102   65   2.136   0.939
; ins  strt     dur     amp
i 9    163.815  0.102   0.06104
; ins  strt     dur     key  amp      pan
i 1    163.827  0.0375  75   0.6104   0.406
i 1    163.836  0.03    80   0.6104   0.048
i 1    163.857  0.4245  4    0.06104  0.264
i 1    163.91   0.399   12   0.06104  0.77
; ins  strt     dur     key  amp     pan
i 3    164.04   0.417   27   0.1068  0.881
; ins  strt     dur     amp
i 8    164.04   0.1395  0.03052
; ins  strt     dur     key  amp     pan
i 4    164.234  0.5625  22   0.1221  0.995
; ins  strt     dur     key  amp      pan
i 5    164.448  0.9825  8    0.09155  0.549
; ins  strt     dur     amp
i 10   164.448  0.327   0.02441
; ins  strt     dur     key  amp     pan
i 6    164.661  0.309   80   1.068   0.053
; ins  strt     dur     key  amp     pan
i 2    164.845  0.306   71   2.136   0.674
; ins  strt     dur     amp
i 9    164.845  0.306   0.06104
; ins  strt     dur     key  amp     pan
i 3    164.959  0.27    56   1.068   0.943
; ins  strt     dur     amp
i 8    164.959  0.09    0.03052
; ins  strt     dur     key  amp      pan
i 1    165.006  0.171   58   0.6104   0.981
i 1    165.03   0.0765  73   0.6104   0.587
i 1    165.055  0.9735  1    0.06104  0.076
; ins  strt     dur     key  amp     pan
i 4    165.114  0.4365  11   0.1221  0.752
; ins  strt     dur     key  amp      pan
i 5    165.249  0.4245  27   0.09155  0.887
; ins  strt     dur     amp
i 10   165.249  0.141   0.02441
; ins  strt     dur     key  amp     pan
i 6    165.441  0.588   20   0.1068  0.998
; ins  strt     dur     key  amp     pan
i 2    165.648  1.116   6    0.2136  0.402
; ins  strt     dur     amp
i 9    165.648  1.116   0.06104
; ins  strt     dur     key  amp     pan
i 3    165.841  0.3045  75   1.068   0.393
; ins  strt     dur     amp
i 8    165.841  0.102   0.03052
; ins  strt     dur     key  amp     pan
i 4    165.976  0.2835  61   1.221   0.998
; ins  strt     dur     key  amp      pan
i 1    166.035  0.198   54   0.6104   0.882
i 1    166.062  0.09    70   0.6104   0.759
i 1    166.084  0.0705  79   0.6104   0.085
i 1    166.131  0.456   8    0.06104  0.574
; ins  strt     dur     key  amp      pan
i 5    166.242  0.417   23   0.09155  0.985
; ins  strt     dur     amp
i 10   166.242  0.1395  0.02441
; ins  strt     dur     key  amp     pan
i 6    166.427  0.5145  25   0.1068  0.931
; ins  strt     dur     key  amp     pan
i 2    166.639  0.876   10   0.2136  0.696
; ins  strt     dur     amp
i 9    166.639  0.876   0.06104
; ins  strt     dur     key  amp     pan
i 3    166.857  1.9755  2    0.1068  0.096
; ins  strt     dur     amp
i 8    166.857  0.6585  0.03052
; ins  strt     dur     key  amp      pan
i 5    167.056  0.3105  74   0.9155   0.462
; ins  strt     dur     amp
i 10   167.056  0.1035  0.02441
; ins  strt     dur     key  amp      pan
i 5    167.199  0.288   62   0.9155   0.996
; ins  strt     dur     amp
i 10   167.199  0.096   0.02441
; ins  strt     dur     key  amp     pan
i 6    167.259  0.2025  52   1.068   0.788
; ins  strt     dur     key  amp      pan
i 1    167.28   0.075   67   0.6104   0.86
i 1    167.286  0.018   75   0.6104   0.392
; ins  strt     dur     key  amp     pan
i 2    167.518  0.3285  78   2.136   0.22
; ins  strt     dur     amp
i 9    167.518  0.3285  0.06104
; ins  strt     dur     key  amp     pan
i 3    167.74   0.3225  77   1.068   0.302
; ins  strt     dur     amp
i 8    167.74   0.108   0.03052
; ins  strt     dur     key  amp     pan
i 4    167.932  0.3135  71   1.221   0.682
; ins  strt     dur     key  amp      pan
i 5    168.057  0.2805  57   0.9155   0.966
; ins  strt     dur     amp
i 10   168.057  0.093   0.02441
; ins  strt     dur     key  amp      pan
i 1    168.105  0.1785  54   0.6104   0.888
i 1    168.12   0.048   69   0.6104   0.784
; ins  strt     dur     key  amp     pan
i 2    168.351  0.3345  75   2.136   0.449
; ins  strt     dur     amp
i 9    168.351  0.3345  0.06104
; ins  strt     dur     key  amp     pan
i 3    168.561  0.3225  73   1.068   0.547
; ins  strt     dur     amp
i 8    168.561  0.108   0.03052
; ins  strt     dur     key  amp     pan
i 4    168.721  0.3     64   1.221   0.971
i 4    168.792  0.225   50   1.221   0.662
; ins  strt     dur     key  amp      pan
i 1    168.815  0.084   64   0.6104   0.955
; ins  strt     dur     key  amp     pan
i 6    169.05   0.3405  73   1.068   0.563
; ins  strt     dur     key  amp     pan
i 2    169.263  0.324   73   2.136   0.567
; ins  strt     dur     amp
i 9    169.263  0.324   0.06104
; ins  strt     dur     key  amp     pan
i 3    169.427  0.3045  64   1.068   0.96
; ins  strt     dur     amp
i 8    169.427  0.102   0.03052
; ins  strt     dur     key  amp     pan
i 3    169.5    0.2295  50   1.068   0.657
; ins  strt     dur     amp
i 8    169.5    0.0765  0.03052
; ins  strt     dur     key  amp      pan
i 1    169.525  0.0915  64   0.6104   0.968
i 1    169.527  0.006   73   0.6104   0.559
; ins  strt     dur     key  amp      pan
i 5    169.745  0.3255  74   0.9155   0.506
; ins  strt     dur     amp
i 10   169.745  0.108   0.02441
; ins  strt     dur     key  amp     pan
i 6    169.921  0.309   67   1.068   0.883
i 6    170.013  0.2535  51   1.068   0.758
; ins  strt     dur     key  amp      pan
i 1    170.049  0.138   61   0.6104   0.998
i 1    170.062  0.0465  74   0.6104   0.518
i 1    170.074  0.0345  79   0.6104   0.091
i 1    170.095  0.4335  4    0.06104  0.256
; ins  strt     dur     key  amp     pan
i 2    170.149  0.4035  12   0.2136  0.779
; ins  strt     dur     amp
i 9    170.149  0.4035  0.06104
; ins  strt     dur     key  amp     pan
i 3    170.281  0.42    27   0.1068  0.871
; ins  strt     dur     amp
i 8    170.281  0.1395  0.03052
; ins  strt     dur     key  amp     pan
i 4    170.475  0.576   21   0.1221  0.998
; ins  strt     dur     key  amp      pan
i 5    170.69   1.0485  7    0.09155  0.518
; ins  strt     dur     amp
i 10   170.69   0.3495  0.02441
; ins  strt     dur     key  amp     pan
i 6    170.898  0.309   79   1.068   0.113
; ins  strt     dur     key  amp     pan
i 2    171.075  0.303   69   2.136   0.77
; ins  strt     dur     amp
i 9    171.075  0.303   0.06104
; ins  strt     dur     key  amp      pan
i 1    171.174  0.2565  54   0.6104   0.874
; ins  strt     dur     key  amp     pan
i 3    171.216  0.159   61   1.068   0.997
; ins  strt     dur     amp
i 8    171.216  0.0525  0.03052
; ins  strt     dur     key  amp      pan
i 1    171.245  0.0885  75   0.6104   0.394
i 1    171.287  0.5055  6    0.06104  0.388
; ins  strt     dur     key  amp     pan
i 4    171.385  0.432   19   0.1221  0.996
; ins  strt     dur     key  amp      pan
i 5    171.561  0.4845  27   0.09155  0.87
; ins  strt     dur     amp
i 10   171.561  0.162   0.02441
; ins  strt     dur     key  amp     pan
i 6    171.771  0.7935  12   0.1068  0.774
; ins  strt     dur     key  amp     pan
i 2    171.985  1.962   2    0.2136  0.118
; ins  strt     dur     amp
i 9    171.985  1.962   0.06104
; ins  strt     dur     key  amp     pan
i 3    172.179  0.3075  74   1.068   0.511
; ins  strt     dur     amp
i 8    172.179  0.102   0.03052
; ins  strt     dur     key  amp     pan
i 4    172.312  0.2835  60   1.221   0.999
; ins  strt     dur     key  amp      pan
i 1    172.366  0.1905  54   0.6104   0.864
i 1    172.387  0.072   69   0.6104   0.787
i 1    172.398  0.033   77   0.6104   0.27
i 1    172.412  0.678   1    0.06104  0.059
; ins  strt     dur     key  amp      pan
i 5    172.441  0.4245  6    0.09155  0.444
; ins  strt     dur     amp
i 10   172.441  0.141   0.02441
; ins  strt     dur     key  amp      pan
i 1    172.521  0.411   17   0.06104  0.969
; ins  strt     dur     key  amp     pan
i 6    172.688  0.4485  30   0.1068  0.716
; ins  strt     dur     key  amp     pan
i 2    172.9    0.69    16   0.2136  0.925
; ins  strt     dur     amp
i 9    172.9    0.69    0.06104
; ins  strt     dur     key  amp     pan
i 3    173.129  1.173   6    0.1068  0.449
; ins  strt     dur     amp
i 8    173.129  0.3915  0.03052
; ins  strt     dur     key  amp      pan
i 1    173.133  0.1755  4    0.06104  0.259
i 1    173.149  0.3525  5    0.06104  0.362
; ins  strt     dur     key  amp     pan
i 4    173.201  0.3915  12   0.1221  0.787
; ins  strt     dur     key  amp      pan
i 1    173.331  0.4155  27   0.06104  0.873
; ins  strt     dur     key  amp     pan
i 6    173.524  0.5625  22   0.1068  0.989
; ins  strt     dur     key  amp     pan
i 2    173.742  0.933   9    0.2136  0.598
; ins  strt     dur     amp
i 9    173.742  0.933   0.06104
; ins  strt     dur     key  amp     pan
i 3    173.963  1.995   2    0.1068  0.091
; ins  strt     dur     amp
i 8    173.963  0.6645  0.03052
; ins  strt     dur     key  amp     pan
i 4    174.171  0.3135  76   1.221   0.351
; ins  strt     dur     key  amp      pan
i 5    174.334  0.2985  66   0.9155   0.921
; ins  strt     dur     amp
i 10   174.334  0.099   0.02441
; ins  strt     dur     key  amp      pan
i 5    174.412  0.234   51   0.9155   0.745
; ins  strt     dur     amp
i 10   174.412  0.078   0.02441
; ins  strt     dur     key  amp     pan
i 6    174.442  0.114   65   1.068   0.948
; ins  strt     dur     key  amp      pan
i 1    174.46   0.054   76   0.6104   0.359
i 1    174.483  0.5265  3    0.06104  0.16
i 1    174.538  0.4245  11   0.06104  0.754
; ins  strt     dur     key  amp     pan
i 2    174.671  0.42    27   0.2136  0.888
; ins  strt     dur     amp
i 9    174.671  0.42    0.06104
; ins  strt     dur     key  amp     pan
i 3    174.862  0.5745  21   0.1068  0.999
; ins  strt     dur     amp
i 8    174.862  0.192   0.03052
; ins  strt     dur     key  amp     pan
i 4    175.074  1.0425  7    0.1221  0.486
; ins  strt     dur     key  amp      pan
i 5    175.276  0.306   78   0.9155   0.218
; ins  strt     dur     amp
i 10   175.276  0.102   0.02441
; ins  strt     dur     key  amp     pan
i 6    175.437  0.2955  66   1.068   0.908
; ins  strt     dur     key  amp     pan
i 2    175.513  0.231   52   2.136   0.794
; ins  strt     dur     amp
i 9    175.513  0.231   0.06104
; ins  strt     dur     key  amp      pan
i 1    175.548  0.1215  66   0.6104   0.917
i 1    175.572  0.0765  78   0.6104   0.225
i 1    175.615  0.4755  7    0.06104  0.489
; ins  strt     dur     key  amp     pan
i 3    175.72   0.423   21   0.1068  0.999
; ins  strt     dur     amp
i 8    175.72   0.141   0.03052
; ins  strt     dur     key  amp     pan
i 4    175.902  0.501   26   0.1221  0.897
; ins  strt     dur     key  amp      pan
i 5    176.113  0.8325  11   0.09155  0.742
; ins  strt     dur     amp
i 10   176.113  0.2775  0.02441
; ins  strt     dur     key  amp     pan
i 6    176.331  1.977   2    0.1068  0.132
; ins  strt     dur     key  amp     pan
i 2    176.532  0.3105  75   2.136   0.423
; ins  strt     dur     amp
i 9    176.532  0.3105  0.06104
; ins  strt     dur     key  amp     pan
i 3    176.68   0.291   63   1.068   0.985
; ins  strt     dur     amp
i 8    176.68   0.0975  0.03052
; ins  strt     dur     key  amp      pan
i 1    176.743  0.2085  52   0.6104   0.765
; ins  strt     dur     key  amp     pan
i 4    176.766  0.081   67   1.221   0.881
; ins  strt     dur     key  amp      pan
i 1    176.773  0.0255  75   0.6104   0.384
i 1    176.776  0.009   79   0.6104   0.139
i 1    176.778  0.003   80   0.6104   0.052
; ins  strt     dur     key  amp      pan
i 5    177.013  0.3255  80   0.9155   0.026
; ins  strt     dur     amp
i 10   177.013  0.108   0.02441
; ins  strt     dur     key  amp     pan
i 6    177.248  0.324   80   1.068   0.031
; ins  strt     dur     key  amp     pan
i 2    177.478  0.3225  80   2.136   0.072
; ins  strt     dur  key
i 7    177.478  1.2  40
; ins  strt     dur     amp
i 8    177.478  0.6     0.001282
; ins  strt     dur     amp
i 9    177.478  0.3225  0.06104
i 9    178.603  0.15    0.3052
</CsScore>
</CsoundSynthesizer>
