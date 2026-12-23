<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2808.csd: I dannati della terra, Section 6
; Riccardo Bianchini. From The Csound Book, CD-ROM chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

          instr     5                 ; BASS-DRUM LIKE NOISE
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-90)
a1        rand      iamp
kenv      linseg    1,.2,.3,p3-.2,0
a1        =         a1*kenv
kfilt     linseg    ifrq*2,p3,ifrq/2
a2        reson     a1,kfilt,kfilt/2,2
ga1       =         ga1 + a2*p8
          outch     1, a2*(1-p6), 2, a2*p6
          endin

          instr     15                ; TRUMPET FROM AN ANALYSIS
ifrq      =         cpspch(p5)
ifrq0     =         cpspch(8.00)
iamp      =         ampdb(p4-90)
kenv      linseg    iamp,p3*.8,iamp,p3*.2,0
kspeed    linseg    1,.04,1,.001,1/p3,p3-.04,1/p3
a1        adsyn     kenv,ifrq/ifrq0,kspeed,"brass.het"
a2        butterlp  a1,4000
a3        butterlp  a2,4000
a4        butterlp  a3,4000
ga1       =         ga1+a4*p8
          outch     1, a4*(1-p6), 2, a4*p6
          endin

          instr     99                ; REVERB
imix      =         p4
krvtim    =         p5
a1        alpass    ga1*p4,krvtim,.04996
a2        alpass    a1*.72, krvtim, .05465
a3        alpass    a2*.961, krvtim, .02418
al        alpass    a3*.649, krvtim, .01785
ar        alpass    a3*.646, krvtim, .01795
          outch     1, al, 2, ar
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; SINE

; ins  strt    dur    dB      pch    pan   x  send
i 5    27      4.474  78      6.07   0     0  0.2
i 5    31.117  3.767  78.889  6.088  .713  0  0.2
i 5    32.1    4.958  79.778  6.031  .326  0  0.2
i 5    33.739  4.733  80.667  6.005  .633  0  0.2
i 5    34.369  2.681  83      6.033  .208  0  .2
i 5    35.906  4.085  85      6.042  .186  0  .2
i 5    38.042  2.732  85      6.104  .081  0  .2
i 5    38.824  4.94   86      6.033  .583  0  .2
i 5    41.782  3.602  85      6.108  .458  0  .2
i 5    43.443  2.319  86      6.044  .906  0  .2
i 5    44.136  4.029  83      6.018  .785  0  .2
i 5    44.627  4.998  84      6.031  .261  0  .2
i 5    46.742  2.047  82      6.018  .379  0  .2
i 5    49.588  3.726  80      6.071  .29   0  .2
i 5    50.871  2.3    79      6.045  .919  0  .2
i 5    51.121  2.309  78      6.045  .632  0  .2
; ins  strt   dur   dB  pch    pan  x  send
i 15   5      0.2   82  6.07   0    0  1
i 15   5      0.2   82  7.00   0.5  0  1
i 15   5      0.2   82  7.04   1    0  1
i 15   5.2    0.2   82  6.06   0    0  1
i 15   5.2    0.2   82  7.03   0.5  0  1
i 15   5.2    0.2   82  7.05   1    0  1
i 15   5.4    3     82  6.10   0    0  1
i 15   5.4    3     82  7.05   0.5  0  1
i 15   5.4    3     82  7.11   1    0  1
i 15   13     0.1   80  7.00   0    0  1
i 15   14     0.1   80  7.06   0.2  0  1
i 15   14.4   0.1   80  7.03   0.5  0  1
i 15   14.7   1     80  7.07   0.8  0  1
i 15   16     0.2   80  6.03   1    0  1
i 15   17     0.2   80  6.03   0    0  1
i 15   17.1   0.2   80  6.03   0.5  0  1
i 15   19     0.15  70  8.04   0.5  0  1
i 15   19.15  0.15  70  8.04   0.5  0  1
i 15   19.3   0.15  70  8.04   0.5  0  1
i 15   19.45  2     70  8.04   0.5  0  1
i 15   20     0.15  70  7.11   0    0  1
i 15   20.15  0.15  70  7.12   0    0  1
i 15   20.3   0.15  70  7.09   0    0  1
i 15   20.45  2     70  7.11   0    0  1
i 15   21     0.15  70  8.01   1    0  1
i 15   21.15  0.15  70  8.03   1    0  1
i 15   21.3   0.15  70  8.05   1    0  1
i 15   21.45  2     70  8.01   1    0  1
i 15   22     0.15  80  8.04   0.5  0  1
i 15   22.15  0.15  83  8.07   0.5  0  1
i 15   22.3   0.15  86  8.11   0.5  0  1
i 15   22.45  2.25  90  9.04   0.5  0  1
i 15   23.45  2.25  80  9.05   0.3  0  1
i 15   24.45  2.25  75  9.035  0.9  0  1
i 15   25.45  8.25  80  9.045  1    0  1
i 15   33     0.15  70  8.11   0.5  0  1
i 15   33.15  0.15  70  8.11   0.5  0  1
i 15   33.3   0.15  70  8.11   0.5  0  1
i 15   33.45  2     70  8.10   0.5  0  1
i 15   36     0.15  65  8.05   0.5  0  1
i 15   36.15  0.15  65  8.05   0.5  0  1
i 15   36.3   4     65  8.03   0.5  0  1
i 15   41     0.15  60  7.07   0.5  0  1
i 15   41.15  4     57  7.08   0.5  0  1
i 15   43     4     54  7.04   0.5  0  1
i 15   44.5   6     52  7.03   0.5  0  1
; ins  strt  dur  mix  revtime
i 99   0     55   1    5
</CsScore>
</CsoundSynthesizer>
