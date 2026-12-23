<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 121.csd - Two Samples through an Envelope
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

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

</CsInstruments>
<CsScore>
f11  0  0     1 "piano.aif" 0 0 0                                              ; piano, middle C
f12  0  0     1 "marimba.aif" 0 0 0                                            ; marimba, middle C
f13  0  0     1 "brass.aif" 0 0 0                                              ; brass, middle C
f14  0  0     1 "violin.aif" 0 0 0                                             ; violin, middle C
f15  0  512   5 1 64 .7 136 .65 312 .001                                       ; exponential decay

; ins  strt  dur  amp  frq   envfn  wav1  gain1  wav2  gain2
i 121  0     .4   .1   8.09  15     11    1      12    1
i 121  0.3   .4   .2   8.07  15     11    1      12    .9
i 121  0.6   .4   .3   8.05  15     11    1      12    .8
i 121  0.9   .4   .4   8.04  15     11    1      12    .7
i 121  1.2   .4   .1   8.02  15     14    1      12    .6
i 121  1.5   .4   .2   8.04  15     14    1      12    1
i 121  1.8   .4   .3   8.05  15     14    1      12    .9
i 121  2.1   .4   .4   8.08  15     14    1      12    .8
i 121  2.4   .4   .1   8.09  15     13    1      12    .7
i 121  2.7   .4   .2   8.04  15     13    1      12    .6
i 121  3     .4   .3   8.00  15     13    1      12    1
i 121  3.3   .4   .4   7.09  15     13    1      12    .9
i 121  4     .7   .2   6.09  15     11    1      12    .8
i 121  4.1   .6   .2   7.04  15     13    1      12    .7
i 121  4.2   .5   .2   8.00  15     14    1      12    .6
i 121  4.3   .4   .2   8.09  15     14    1      12    1

</CsScore>
</CsoundSynthesizer>
