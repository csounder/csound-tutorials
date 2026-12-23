<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; etude4.csd - Mixing, Chorusing, Tremolo and Vibrato
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     120                  ; SIMPLE CHORUSING
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
asig3     oscil     kenv, ifrq*.99, ifun
asig2     oscil     kenv, ifrq*1.01, ifun
asig1     oscil     kenv, ifrq, ifun
amix      =         asig1+asig2+asig3
          outall    amix
;         display   kenv, idur
          endin

          instr     121                  ; TWO SAMPLES THROUGH AN ENVELOPE
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
ienvfun   =         p6
iwav1     =         p7
iwav1gn   =         p8
iwav2     =         p9
iwav2gn   =         p10
kenv      oscil     iamp, 1/idur, ienvfun
awav2     loscil    iwav2gn, ifrq*1.02, iwav2, cpspch(8.00)
awav1     loscil    iwav1gn, ifrq, iwav1, cpspch(8.00)
          outall    (awav1+awav2)*kenv
          endin

          instr     122                  ; SIMPLE SPECTRAL FUSION
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
index1    =         p10
index2    =         p11
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kmodswp   expon     index1, idur, index2
kbuzswp   expon     20, idur, 1
asig3     foscil    kenv, ifrq, 1, 1, kmodswp, ifun
asig2     buzz      kenv, ifrq*.99, kbuzswp+1, ifun
asig1     pluck     iamp, ifrq*.5, ifrq, 0, 1
amix      =         asig1+asig2+asig3
          outall    amix
;         dispfft   amix, .25, 1024
          endin

          instr     123                  ; AMPLITUDE MODULATION
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodpth   =         p10
imodfrq   =         p11
imodfun   =         p12
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
klfo      oscil     imodpth, imodfrq, imodfun
asig      oscil     klfo, ifrq, ifun
          outall    asig*kenv
          endin

          instr     124                  ; SWEEPING AMPLITUDE MODULATION
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodp1    =         p10
imodp2    =         p11
imodfr1   =         p12
imodfr2   =         p13
imodfun   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kmodpth   expon     imodp1, idur, imodp2
kmodfrq   line      cpspch(imodfr1), idur, cpspch(imodfr2)
alfo      oscil     kmodpth, kmodfrq, imodfun
asig      oscil     alfo, ifrq, ifun
          outall    asig*kenv
          endin

          instr     125                  ; AMPLITUDE MODULATED SAMPLE
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodp1    =         p10
imodp2    =         p11
imodfr1   =         p12
imodfr2   =         p13
imodfun   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kmodpth   expon     imodp1, idur, imodp2
kmodfrq   line      cpspch(imodfr1), idur, cpspch(imodfr2)
alfo      oscil     kmodpth, kmodfrq, imodfun
asig      loscil    alfo, ifrq, ifun, 440
          outall    asig*kenv
          endin

          instr     126                  ; SIMPLE DELAYED VIBRATO
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
iatk      =         p6
irel      =         p7
ivibdel   =         p8
imoddpt   =         p9
imodfrq   =         p10
iharm     =         p11
kenv      linen     iamp, iatk, idur, irel
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3
klfo      oscil     kvibenv*imoddpt, imodfrq, 1
asig      buzz      kenv, ifrq+klfo, iharm, 1
          outall    asig
          endin

          instr     127                  ; FM AND PLUCK WITH DELAYED VIBRATO
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
iatk      =         p6
irel      =         p7
ivibdel   =         p8
ivibdpt   =         p9
ivibfrq   =         p10
imdfrq1   =         cpspch(p11)
imdfrq2   =         cpspch(p12)
imdndx1   =         p13
imdndx2   =         p14
kenv      linen     iamp, iatk, idur, irel
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3
klfo      oscil     kvibenv*ivibdpt, ivibfrq, 1
kmodfrq   line      imdfrq1, p3, imdfrq2
kmodndx   linseg    imdndx1, p3/2, imdndx2, p3/2, imdndx1
amod      oscil     kmodndx*ifrq, kmodfrq, 1
aplk      pluck     iamp, ifrq+klfo, ifrq, 0, 1
asig      oscil     kenv, ifrq+klfo+amod, 1
amix      =         asig+aplk
          outall    amix
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics
f5   0  0     1 "hellorcb.aif" 0 0 0                                           ; speaking voice
f9   0  513   5 .001 128 .8 128 .6 256 1                                       ; attack for envlpx
f10  0  513   5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1     ; fluttering attack for envlpx
f11  0  0     1 "piano.aif" 0 0 0                                              ; piano, middle C
f12  0  0     1 "marimba.aif" 0 0 0                                            ; marimba, middle C
f13  0  0     1 "brass.aif" 0 0 0                                              ; brass, middle C
f14  0  0     1 "violin.aif" 0 0 0                                             ; violin, middle C
f15  0  512   5 1 64 .7 136 .65 312 .001                                       ; exponential decay
f16  0  513   7 0 256 1 256 0                                                  ; triangle, for AM
f17  0  513   7 0 10 1 246 1 10 0 246 0                                        ; square, for AM
f18  0  513   7 0 10 1 502 0                                                   ; single ramp, for AM

; instr 120: Simple Chorusing
; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn
i 120  0     2    -17   6.09  2     .5   1    9
i 120  2     2    -14   6.08  2     .5   1    10
i 120  4     2    -13   6.06  2     .5   1    9
i 120  6     2    -8    6.04  2     .5   1    10
i 120  8     5    -15   5.09  2     .5   1    9
i 120  8.2   5    -16   6.04  2     .5   1    10
i 120  8.4   5    -20   7.01  2     .5   1    9
i 120  8.6   5    -22   8.09  2     .5   1    10

; instr 121: Two Samples through an Envelope
; ins  strt  dur  amp  frq   envfn  wav1  gain1  wav2  gain2
i 121  14    .4   .1   8.09  15     11    1      12    1
i 121  14.3  .4   .2   8.07  15     11    1      12    .9
i 121  14.6  .4   .3   8.05  15     11    1      12    .8
i 121  14.9  .4   .4   8.04  15     11    1      12    .7
i 121  15.2  .4   .1   8.02  15     14    1      12    .6
i 121  15.5  .4   .2   8.04  15     14    1      12    1
i 121  15.8  .4   .3   8.05  15     14    1      12    .9
i 121  16.1  .4   .4   8.08  15     14    1      12    .8
i 121  16.4  .4   .1   8.09  15     13    1      12    .7
i 121  16.7  .4   .2   8.04  15     13    1      12    .6
i 121  17    .4   .3   8.00  15     13    1      12    1
i 121  17.3  .4   .4   7.09  15     13    1      12    .9
i 121  18    .7   .2   6.09  15     11    1      12    .8
i 121  18.1  .6   .2   7.04  15     13    1      12    .7
i 121  18.2  .5   .2   8.00  15     14    1      12    .6
i 121  18.3  .4   .2   8.09  15     14    1      12    1

; instr 122: Simple Spectral Fusion
; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  indx1  indx2
i 122  20    4    -20   7.09  1     .01  .2   10     1      30
i 122  24.5  5    -20   7.00  1     1    .1   9      10     60
i 122  30    10   -20   5.09  1     3    2    10     60     3
i 122  33    7    -24   7.04  1     .5   1    9      3      100

; instr 123: Amplitude Modulation
; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn
i 123  40    2    -10   8.09  2     .01  .01  9      1       4       16
i 123  43    2    -10   8.07  2     .01  .01  9      1       4       17
i 123  46    10   -10   8.05  2     .01  .01  9      1       3       16
i 123  48    8    -10   8.00  2     .01  .01  9      1       4       18
i 123  50    6    -10   7.09  2     .01  .01  9      1       5       17
i 123  52    4    -10   6.05  2     .01  .01  9      1       2       18

; instr 124: Sweeping Amplitude Modulation
; ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 124  57    .6   -20   8.09  1     .01  .01  10     10     1      9.00    8.09    1
i 124  58    .5   -20   8.07  1     .01  .01  10     10     5      5.00    7.07    1
i 124  59    .4   -20   7.05  1     .02  .02  10     10     8      12.05   6.04    1
i 124  60    .7   -20   6.00  1     .03  .03  10     5      10     4.00    14.00   1

; instr 125: Amplitude Modulated Sample
; ins  strt  dur  dBFS  frq   sample  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 125  61    9.7  -20   8.09  5       .01  .01  10     10     1      1.09    10.09   1
i 125  71    9.7  -20   8.09  5       .01  .01  10     1      10     10.09   1.09    1

; instr 126: Simple Delayed Vibrato
; ins  strt  dur  dBFS  frq   atk   rel  vibdel  vibdep  vibfrq  #harm
i 126  82    2.2  -20   6.09  .1    .3   1       6       5       10
i 126  84    2.2  -17   6.11  .2    .4   .5      5       6       9
i 126  86    2.2  -13   7.01  .01   .5   .8      4       5       12
i 126  88    2.2  -10   7.02  .3    .3   1.6     7       7       6
i 126  90    6.2  -20   6.04  1.5   .3   2       6       4.7     8
i 126  90    6.2  -17   6.08  .9    .4   1.5     5       6       11
i 126  90    6.2  -13   6.11  3.01  .5   .18     4       5       5
i 126  90    6.2  -10   7.04  2.4   .3   3.6     5.3     5.6     7

; instr 127: FM and Pluck with Delayed Vibrato
; ins  strt    dur    dBFS  frq   atk  rel  vibdel  vibdep  vibfrq  modfr1  modfr2  indx1  indx2
i 127  97      3.1    -14   7.09  .01  .3   1.2     6       5       7.10    7.09    10     4
i 127  100     3.1    -14   6.04  .1   .4   2.2     4       7       6.04    8.03    2      12
i 127  103     3.1    -14   5.09  .31  .5   3       5       7       10.09   5.09    7      3
i 127  106     14     -20   5.09  2    5    7       10      36      4.02    12.03   40     20
i 127  106.06  13.94  -20   6.09  1    5    9       14      56      4.03    12.02   30     10
i 127  106.1   13.9   -20   7.09  .5   5    11      18      86      4.04    12.01   15     30

</CsScore>
</CsoundSynthesizer>
