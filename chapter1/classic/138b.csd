<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 138b.csd - Polyphonic FM Study
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbl    init      0
garvbr    init      0

          instr     138                  ; POLYPHONIC FM VOICE
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         p5                   ; in Hz
ifc       =         p6
ifm       =         p7
iatk      =         p8
irel      =         p9
indx1     =         p10
indx2     =         p11
indxtim   =         p12
ivibdep   =         p13
ivibfrq   =         p14
ipan      =         p15                  ; 0 = left, 1 = right
irvbsnd   =         p16
kenv      transeg   0, iatk, -3, iamp, idur-(iatk+irel), 0, iamp*.7, irel, -3, 0
kswell    linseg    0, iatk*1.5, 1, idur-(iatk*1.5), 1
kvib      oscil     ivibdep*kswell, ivibfrq, 1
kindex    linseg    indx1, indxtim, indx2
asig      foscil    kenv, ifrq+kvib, ifc, ifm, kindex, 1
aleft     =         asig*sqrt(1-ipan)
aright    =         asig*sqrt(ipan)
          out       aleft, aright
garvbl    =         garvbl+aleft*irvbsnd
garvbr    =         garvbr+aright*irvbsnd
          endin

          instr     199                  ; STEREO REVERB
aleft, aright reverbsc garvbl, garvbr, p4, p5
          out       aleft, aright
garvbl    =         0
garvbr    =         0
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  fdback  hicut
i 199  0     75   0.85    7500

; ins  strt   dur   dBFS  frq    fc  fm  atk   rel  indx1  indx2  indxt  vibdep  vibfrq  pan   rvbsnd
i 138  0      16    -30   110    1   1   3     4    1.5    4      10     0.5     3       0.15  0.5
i 138  0      16    -32   137.5  1   2   3.5   4    2      3      12     0.8     3.5     0.85  0.5
i 138  0.5    15.5  -31   165    2   1   4     4    1      5      10     1       4       0.35  0.5
i 138  1      15    -33   192.5  1   3   4.5   4    3      2      8      0.5     2.5     0.65  0.5
i 138  2      3.5   -24   440    1   2   0.8   1.2  4      1.5    2      2       5       0.45  0.05
i 138  5      3     -23   550    1   1   0.6   1    5      2      2      3       6       0.5   0.05
i 138  7.5    4.5   -22   660    2   1   1.2   1.8  6      1      3.5    4       5.5     0.55  0.1
i 138  11.5   5     -24   330    1   2   1.5   2    4      1      4      2       4       0.4   0.1
i 138  21     8     -20   55     1   2   0.8   2    6      2      6      0.5     2       0.5   0.15
i 138  29     8     -20   82.4   1   1   0.8   2    8      1.5    6      0.5     2       0.5   0.15
i 138  21     1.2   -26   220    1   2   0.05  0.3  8      2      0.2    3       8       0.1   0.05
i 138  21.25  1.2   -25   275    1   1   0.05  0.3  7      2      0.2    3       8       0.25  0.05
i 138  21.5   1.2   -24   330    2   1   0.05  0.3  6      3      0.2    4       8       0.4   0.05
i 138  21.75  1.2   -23   440    1   3   0.05  0.3  6      2      0.2    4       8       0.55  0.05
i 138  22     1.2   -22   550    1   2   0.05  0.3  5      1      0.2    5       9       0.7   0.05
i 138  22.25  1.2   -21   660    3   1   0.05  0.3  4      1      0.2    6       9       0.85  0.05
i 138  24     1.2   -25   220    1   2   0.05  0.3  8      3      0.2    3       8       0.85  0.05
i 138  24.25  1.2   -24   275    1   1   0.05  0.3  7      2      0.2    3       8       0.7   0.05
i 138  24.5   1.2   -23   330    2   1   0.05  0.3  6      2      0.2    4       8       0.55  0.05
i 138  24.75  1.2   -22   440    1   3   0.05  0.3  6      1      0.2    4       8       0.4   0.05
i 138  25     1.2   -21   550    1   2   0.05  0.3  5      1      0.2    5       9       0.25  0.05
i 138  25.25  1.2   -20   880    4   1   0.05  0.3  4      1      0.2    8       10      0.1   0.05
i 138  22.5   3     -28   880    2   3   0.2   1    4      8      2      5       4       0.9   0.5
i 138  23.5   3     -26   660    1   2   0.2   1    3      6      2      4       4       0.1   0.5
i 138  25.5   3     -25   990    3   1   0.2   1    4      8      2      6       5       0.8   0.5
i 138  45     18    -22   65.4   1   1   2.5   4    4      2      10     0.5     2       0.5   0.25
i 138  55     12    -20   55     1   2   2     3.5  6      1      8      0.5     2       0.5   0.25
i 138  46     16    -26   130.8  1   2   2     3    4      3      8      1.5     3.5     0.3   0.2
i 138  54     12    -24   164.8  2   1   1.8   3    5      2      6      1.8     4       0.35  0.2
i 138  47.5   14    -24   196    2   1   1.5   3    6      2      7      2       4.5     0.7   0.2
i 138  53     12    -23   246.9  1   3   1.5   2.5  6      1      6      2.5     5       0.65  0.2
i 138  49     12    -23   261.6  1   2   1.2   2.5  6      3      6      3       5       0.2   0.2
i 138  52     12    -22   329.6  2   1   1     2.5  8      2      5      4       6       0.8   0.2
i 138  56     11    -20   392    1   1   0.8   3    10     1      4      6       7       0.5   0.25
i 138  67     12    -28   110    1   1   3     5    2      1      8      0.5     2       0.5   0.4

</CsScore>
</CsoundSynthesizer>
