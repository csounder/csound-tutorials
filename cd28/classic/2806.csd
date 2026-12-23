<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2806.csd: I dannati della terra, Section 1
; Riccardo Bianchini. From The Csound Book, CD-ROM chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

          instr     1                 ; RANDOM NOISE, 1/2 HZ WIDE
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-90)
kfrq      randi     ifrq*.1,1,p7      ; RANDOM VARYING CENTER FREQUENCY...
kfrq      =         ifrq+kfrq         ; SUMMED TO DESIRED FREQUENCY
kenv      linseg    0,p3/8,1,p3*3/4,1,p3/8,0 ; AMPLITUDE ENVELOPE
a1        rand      iamp              ; GENERATE NOISE...
a2        butterbp  a1,ifrq+kfrq,.5   ; AND FILTER IT
a2        =         a2 * kenv*20      ; MULTIPLY AMPLITUDE BY 20, TO
; COMPENSATE FILTER ENERGY LOSSES
ga1       =         ga1 + a2 * p8
          outch     1, a2 *(1-p6), 2, a2*p6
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

; ins  strt    dur     dB  pch    pan    seed   send
i 1    0       10.582  80  7.016  0.706  0.706  0.75
i 1    4.592   13.977  83  7.021  0.533  0.533  0.75
i 1    8.785   14.426  86  7.07   0.58   0.58   0.75
i 1    13.677  7.537   88  7.068  0.29   0.29   0.75
i 1    14.027  5.092   62  10.07  0.302  0.302  0.75
i 1    17.77   11.481  90  7.026  0.775  0.775  0.75
i 1    19.917  3.644   68  10.05  0.014  0.014  0.75
i 1    20.316  8.186   92  7.031  0.761  0.761  0.75
i 1    21.065  8.935   94  7.058  0.814  0.814  0.75
i 1    23.96   4.892   67  10.09  0.709  0.709  0.75
i 1    24.204  9.201   90  7.029  0.264  0.98   0.75
i 1    25.907  4.093   70  10.08  0.045  0.045  0.75
i 1    27.09   10.233  92  7.076  0.648  0.695  0.75
i 1    31.64   9.477   90  7.042  0.279  0.244  0.75
i 1    39.876  7.737   88  7.061  0.83   0.534  0.75
i 1    42.485  10.648  86  7.047  0.589  0.999  0.75
i 1    42.905  7.812   88  7.004  0.825  0.106  0.75
i 1    50.562  10.887  80  7.05   0.227  0.575  0.75
i 1    52.12   6.084   84  7.037  0.986  0.676  0.75
i 1    54      4       70  10.06  0.045  0.045  0.75
i 1    54.964  10.564  82  7.024  0.911  0.016  0.75
i 1    57      5       70  10.07  0.045  0.045  0.75
i 1    60      4       67  10.04  0.045  0.045  0.75
; ins  strt  dur  mix  revtime
i 99   0     70   1    6
</CsScore>
</CsoundSynthesizer>
