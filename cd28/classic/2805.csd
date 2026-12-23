<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2805.csd: Howl, Part 4
; Riccardo Bianchini. From The Csound Book, CD-ROM chapter 28. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga10      init      0
ga11      init      0

          instr     2                 ; FLOU
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-90)/10
; AMPLITUDE ENVELOPE
kenv      linseg    0,p3/6,iamp*.3,p3/6,iamp,p3/3,iamp,p3/6,iamp*.3,p3/6,0
; RANDOM VARIATION FOR AMPLITUDES OF OSCILLATORS
kosc1     randi     .5,2.00,-1
kosc1     =         kosc1+.5
kosc2     randi     .5,2.78,-1
kosc2     =         kosc2+.5
kosc3     randi     .5,2.54,-1
kosc3     =         kosc3+.5
kosc4     randi     .5,2.43,-1
kosc4     =         kosc4+.5
kosc5     randi     .5,2.38,-1
kosc5     =         kosc5+.5
kosc6     randi     .5,2.27,-1
kosc6     =         kosc6+.5
kosc7     randi     .5,2.16,-1
kosc7     =         kosc7+.5
kosc8     randi     .5,1.91,-1
kosc8     =         kosc8+.5
kosc9     randi     .5,1.87,-1
kosc9     =         kosc9+.5
kosc10    randi     .5,1.78,-1
kosc10    =         kosc10+.5
; SOUND GENERATION
a1        oscili    kenv*kosc1, ifrq*1,1
a2        oscili    kenv*kosc2*.9, ifrq*2,1
a3        oscili    kenv*kosc3*.8, ifrq*3,1
a4        oscili    kenv*kosc4*.75, ifrq*4,1
a5        oscili    kenv*kosc5*.7, ifrq*5,1
a6        oscili    kenv*kosc6*.65, ifrq*6,1
a7        oscili    kenv*kosc7*.6, ifrq*7,1
a8        oscili    kenv*kosc8*.55, ifrq*8,1
a9        oscili    kenv*kosc9*.5, ifrq*9,1
a10       oscili    kenv*kosc10*.45, ifrq*10,1
; SUM OF GENERATED SOUNDS
atot      =         a1+a2+a3+a4+a5+a6+a7+a8+a9+a10
          outch     1, atot*(1-p6), 2, atot*p6
          endin

          instr     5                 ; CYMBALS
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-90)
kenv      linseg    0,.001,iamp,p3*.1,iamp*.5,p3*.9-.001,0
; FOUR CONTROL SIGNALS, FOR OSCIL AMPS
krnd1     randi     .001,5,-1
krnd2     randi     .001,5,-1
krnd3     randi     .001,5,-1
krnd4     randi     .001,5,-1
; FOUR OSCILS, SLIGHTLY DETUNED
a1        oscili    kenv,ifrq*(1+krnd1),1
a2        oscili    kenv,ifrq*1.005*(1+krnd2),1
a3        oscili    kenv,ifrq*1.01*(1+krnd3),1
a4        oscili    kenv,ifrq*1.015*(1+krnd4),1
; SUM OF THE GENERATED SIGNALS
atot      =         (a1+a2+a3+a4)/4
          outch     1, atot*(1-p6), 2, atot*p6
          endin

          instr     9                 ; WHISTLES
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-100)
kenv      linseg    0,p3/4,iamp,p3/2,iamp,p3/4,0
a1        oscili    kenv,ifrq,1
a2        oscili    kenv,ifrq*.98,1
a3        oscili    kenv,ifrq*1.03,1
a4        oscili    kenv,ifrq*1.074,1
aout      =         (a1+a2+a3+a4)/4
          outch     1, aout*(1-p6), 2, aout*p6
          endin

          instr     10                ; KLANG: ONE CARRIER, THREE MODULATORS
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-100)
kenv      linseg    0,.005,1,p3/2-.006,.3,p3/2,0,.001,0
; THREE MODULATORS
a01       oscili    1,ifrq*.56,1
a02       oscili    1,ifrq*1.47,1
a03       oscili    1,ifrq*2.17,1
k01       linseg    20,.01,10,p3-.01,2
; CONTROL FREQUENCY OF THIS OSCILLATOR
a1        oscili    iamp,ifrq*(a01*a02*a03)*k01,1
ga10      =         ga10 + a1*kenv
          outch     1, a1*kenv*(1-p6), 2, a1*kenv*p6
          endin

          instr     11                ; PERCUSSION
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-90)
itab      =         p7
kenv      linseg    iamp,p3-.1,iamp,.1,0
a1        loscil3   kenv,ifrq,itab,cpspch(8)
          if        itab!=21 goto avanti ; SPECIAL CASE: APPLY
; REVERB ONLY TO BASSDRUM SOUNDFILE
; A SIMPLE REVERB (BUILT INTO INSTRUMENT; NORMALLY DONT DO THAT!)
arev      reson     a1,300,400,1
arv1      alpass    arev,6,.112
arv2      alpass    arev,6,.087
arv3      alpass    arev,6,.131
atot      =         arv1+arv2+arv3
a1        =         a1+atot
avanti:
ga11      =         ga11 + a1*p8
          outch     1, a1*(1-p6), 2, a1*p6
          endin

          instr     12                ; TUNED VOICE
iamp      =         ampdb(p5-90)
itab      =         p6+10
          print     itab
kenv      linseg    0,.01,0,p10,iamp,p3-p10-p11-.01,iamp,p11,0
ifrq      =         p4/.01
kfrq      linseg    ifrq, .01, ifrq, .001, p8, p3-.011, p9
a1        loscil3   1,kfrq,itab,1
aosc      oscili    1,100+p6*2,1
a1        =         a1*aosc*kenv
ga1       =         ga1+a1
          endin

          instr     13                ; TUNED PERCUSSION
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4-90)
itab      =         p7
kenv      linseg    0,p10,iamp,p3-p10-p11,iamp,p11,0
kfrq      linseg    cpspch(p8),p3,cpspch(p9)
a1        loscil3   kenv,kfrq,itab,cpspch(8)
          outch     1, a1*(1-p6), 2, a1*p6
          endin

          instr     81                ; REVERB FOR THE VOICE
imix      =         p4
krvtim    =         p5
ga1       tone      ga1,1000
a1        alpass    ga1*imix,krvtim,.04996
a2        alpass    a1*.72,krvtim,.05465
a3        alpass    a2*.961,krvtim,.02418
al        alpass    a3*.649,krvtim,.01785
ar        alpass    a3*.646,krvtim,.01795
          outch     1, al, 2, ar
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                    ; SINE
f11  0  0     1 "howl10.flac" 0 0 0   ; HOWL10
f12  0  0     1 "howl11.flac" 0 0 0   ; HOWL11
f13  0  0     1 "howl14.flac" 0 0 0   ; HOWL14
f14  0  0     1 "howl15.flac" 0 0 0   ; HOWL15
f31  0  0     1 "tgcassrv.flac" 0 0 0 ; TGCASSRV
f32  0  0     1 "tom.flac" 0 0 0      ; TOM
f33  0  0     1 "piatto.flac" 0 0 0   ; PIATTO

; ins  strt  dur   dB  pch   pan
i 2    0     8     70  6.00  .5
i 2    3     8     70  6.04  .5
i 2    6     8     70  6.03  .5
i 2    9     8     70  6.06  .5
i 2    13    8     70  6.02  .5
i 2    17    8     70  6.08  .5
i 2    20    8     70  6.05  .5
i 2    22    8     72  6.09  .5
i 2    24    16    74  6.10  .5
i 2    25.3  14.7  76  6.01  .5
i 2    27    12    77  6.11  .5
i 2    29    10    78  6.00  .5
i 2    35    10    74  6.00  .5
i 2    40    10    70  6.00  .5
i 2    43    10    74  6.06  .5
i 2    45    10    70  6.03  .5
i 2    49    10    74  6.04  .5
i 2    53    10    70  6.02  .5
i 2    55    10    70  6.01  .5
i 2    57    10    74  6.05  .5
i 2    60    10    70  6.00  .5
i 2    62    9     70  6.00  .5
i 2    63    9     70  6.00  .5
i 2    64    8     70  6.00  .5
; ins  strt    dur  dB  pch     pan
i 5    57      1.5  70  11.00   0.1
i 5    57.1    1.5  71  11.04   0.2
i 5    57.2    1.5  72  11.03   0.3
i 5    57.3    1.5  73  11.02   0.4
i 5    57.4    1.5  74  11.05   0.5
i 5    57.5    1.5  76  11.01   0.6
i 5    60      1.5  70  11.049  1
i 5    60.1    1.5  71  11.03   0.92
i 5    60.2    1.5  72  11.041  0.84
i 5    60.3    1.5  73  11.02   0.76
i 5    60.4    1.5  74  11.06   0.68
i 5    60.5    1.5  76  11.054  0.6
i 5    62      1.5  70  11.00   0.5
i 5    62.091  1.5  70  11.034  0.571
i 5    62.182  1.5  71  11.047  0.643
i 5    62.273  1.6  72  11.055  0.714
i 5    62.364  1.8  73  11.04   0.786
i 5    62.455  2    74  11.069  0.857
i 5    62.545  2.5  75  11.095  0.929
i 5    62.636  4    76  11.104  1
; ins  strt    dur  dB  pch    pan
i 9    45      7    70  10.00  0.814
i 9    48      6    70  10.02  0.374
i 9    48.911  8    70  10.09  0.709
i 9    50.604  7.3  70  10.08  0.962
i 9    51.067  7.3  70  10.01  0.045
i 9    53.549  6.3  70  10.06  0.871
i 9    53.659  7.5  70  10.05  0.414
i 9    54.028  7.1  70  10.03  0.056
i 9    55.579  9    70  10.04  0.863
i 9    57.521  8    70  10.01  0.95
; ins  strt   dur   dB  pch    pan
i 10   30     5.55  80  6.092  0.388
i 10   31.11  5.3   78  6.008  0.35
i 10   32.17  8.05  76  5.116  0.511
i 10   33.78  6.3   74  6.009  0.547
i 10   35.04  5.3   78  5.10   0.513
i 10   36     8.85  75  6.108  0.152
i 10   36     5.95  77  6.11   0.948
i 10   36.1   5.95  77  5.113  0.598
i 10   37.19  8.8   78  6.008  0.689
i 10   37.29  5.55  77  6.003  0.375
i 10   37.77  8.85  77  6.041  0.063
i 10   38.4   6.55  76  6.077  0.408
i 10   38.95  4.75  79  5.107  0.659
i 10   39.55  4.95  75  6.03   0.195
i 10   39.7   6.2   76  6.057  0.554
i 10   39.9   8.3   79  6.066  0.754
i 10   40.53  8.35  80  6.034  0.112
i 10   40.94  3.5   79  5.094  0.486
i 10   41.56  5.65  74  6.048  0.814
i 10   41.64  4     75  6.012  0.457
i 10   42.2   6.8   78  6.007  0.309
i 10   42.44  4.45  80  6.019  0.395
i 10   42.69  3.95  78  5.092  0.927
i 10   43.33  4.25  80  6.017  0.561
i 10   43.48  6.4   80  6.052  0.811
i 10   43.57  5.6   75  6.04   0.227
i 10   44.18  3.8   80  6.014  0.629
i 10   44.68  6     78  6.009  0.276
i 10   44.76  3.6   77  6.077  0.772
i 10   44.94  3.95  76  5.089  0.509
i 10   45.48  4.65  79  6.045  0.904
i 10   45.73  4     78  6.026  0.377
i 10   45.89  5.55  75  5.113  0.328
i 10   46.41  5.9   78  5.082  0.898
i 10   46.53  2.95  81  5.057  0.577
i 10   47     4.75  76  6.00   0.149
i 10   47.13  2.85  81  5.077  0.471
i 10   47.6   3.05  78  6.058  0.852
i 10   47.69  2     79  5.091  0.489
i 10   47.95  3.85  80  5.081  0.213
i 10   48.09  3.45  83  5.084  0.498
i 10   48.21  3     78  5.063  0.867
i 10   48.72  4     77  5.112  0.074
i 10   48.78  2.65  82  5.049  0.412
i 10   48.8   3.1   78  6.058  0.949
i 10   49.31  3.05  78  5.043  0.449
i 10   49.42  3     78  5.061  0.752
i 10   49.52  3.35  76  5.089  0.24
i 10   49.92  1.95  83  6.02   0.379
i 10   50.03  3.8   78  5.106  0.799
i 10   50.19  2.65  78  5.097  0.173
i 10   50.31  2.25  80  5.084  0.527
i 10   50.72  2.4   78  5.059  0.338
i 10   50.76  2     81  6.016  0.401
i 10   50.79  3.2   77  6.004  0.774
i 10   51.16  1.6   83  5.057  0.628
i 10   51.2   4.05  78  6.00   0.084
i 10   51.43  4.1   78  5.077  0.859
i 10   51.49  1.9   79  5.034  0.379
i 10   51.87  1.95  82  5.07   0.483
i 10   52.01  2.2   82  5.107  0.327
i 10   52.25  3.95  83  6.023  0.704
i 10   52.26  1.05  82  6.005  0.432
i 10   52.45  2.8   83  5.089  0.236
i 10   52.47  1.05  81  5.063  0.612
i 10   52.69  1.25  83  5.081  0.575
i 10   52.93  1.45  83  5.115  0.432
i 10   53     2.8   79  6.01   0.154
i 10   53.05  2.1   77  5.072  0.777
i 10   53.22  0.85  81  5.10   0.552
i 10   53.39  0.85  81  5.023  0.427
i 10   53.46  3     79  6.027  0.813
i 10   53.56  1.45  85  5.013  0.377
i 10   53.56  2.55  79  5.081  0.095
i 10   53.85  1.05  85  5.082  0.359
i 10   54.07  1.15  84  5.049  0.447
i 10   54.07  3.5   80  6.003  0.894
i 10   54.08  2.5   78  5.101  0.194
i 10   54.3   0.75  87  5.059  0.587
i 10   54.45  0.8   86  5.074  0.439
i 10   54.58  2.95  78  5.039  0.116
i 10   54.61  0.6   82  5.104  0.421
i 10   54.73  0.85  85  5.115  0.494
i 10   54.9   3     87  5.079  0.426
; ins  strt  dur  dB  pch   pan  fn  send
i 11   66    3    90  8.00  .5   31  1
i 11   66    3    80  8.00  .5   32  1
i 11   66    3    80  8.00  .5   33  1
i 11   66    6    80  7.00  .5   33  1
i 11   66    12   80  6.00  .5   33  1
i 11   66.1  4    80  7.07  .5   32  1
i 11   66.2  6    80  7.01  .5   32  1
; ins  strt  dur  skip  dB  fn  pan   freq1  freq2  att  rel
i 12   0     5    0     80  1   0     1      1      1    1
i 12   0     5    0     80  1   0.33  1.03   1.03   1    1
i 12   0     5    0     80  1   0.66  1.06   1.06   1    1
i 12   0     5    0     80  1   1     1.09   1.09   1    1
i 12   10    5    0     80  2   0     1      1      1    1
i 12   10    5    0     80  2   0.33  1.03   1.03   1    1
i 12   10    5    0     80  2   0.66  1.06   1.06   1    1
i 12   10    5    0     80  2   1     1.09   1.09   1    1
i 12   18    5    0     80  3   0     1      1      1    1
i 12   18    5    0     80  3   0.33  1.03   1.03   1    1
i 12   18    5    0     80  3   0.66  1.06   1.06   1    1
i 12   18    5    0     80  3   1     1.09   1.09   1    1
i 12   24    5    0     80  4   0     1      1      1    1
i 12   24    5    0     80  4   0.33  1.03   1.03   1    1
i 12   24    5    0     80  4   0.66  1.06   1.06   1    1
i 12   24    5    0     80  4   1     1.09   1.09   1    1
i 12   26    5    0     80  3   0     1      1      1    1
i 12   26    5    0     80  3   0.33  1.03   1.03   1    1
i 12   26    5    0     80  3   0.66  1.06   1.06   1    1
i 12   26    5    0     80  3   1     1.09   1.09   1    1
i 12   27    5    0     80  2   0     1      1      1    1
i 12   27    5    0     80  2   0.33  1.03   1.03   1    1
i 12   27    5    0     80  2   0.66  1.06   1.06   1    1
i 12   27    5    0     80  2   1     1.09   1.09   1    1
i 12   28    5    0     80  1   0     1      1      1    1
i 12   28    5    0     80  1   0.33  1.03   1.03   1    1
i 12   28    5    0     80  1   0.66  1.06   1.06   1    1
i 12   28    5    0     80  1   1     1.09   1.09   1    1
i 12   29    5    0     80  4   0     1      1      1    1
i 12   29    5    0     80  4   0.33  1.03   1.03   1    1
i 12   29    5    0     80  4   0.66  1.06   1.06   1    1
i 12   29    5    0     80  4   1     1.09   1.09   1    1
; ins  strt  dur  dB  pch  pan  fn  pch1  pch2  att  rel
i 13   69    6    80  0    .1   33  7.00  7.07  2    2
i 13   71    7    80  0    .9   33  7.11  7.01  2    2
i 13   73    9    80  0    .5   33  6.08  6.00  2    4
i 13   76    9    80  0    .5   33  6.03  5.06  2    5
i 13   78    9    80  0    .5   33  5.10  5.00  2    6
; ins  strt  dur  mix  revtime
i 81   0     40   1    5
</CsScore>
</CsoundSynthesizer>
