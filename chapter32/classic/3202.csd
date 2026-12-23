<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3202.csd: DAM: The Dynamic Amplitude Modifier
; New in this edition, for chapter 32 of The Csound Book. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3202              ; FIVE USES OF dam
kthresh   =         p4
icomp1    =         p5                ; ABOVE THE THRESHOLD
icomp2    =         p6                ; BELOW THE THRESHOLD
irtime    =         p7
iftime    =         p8
ain       soundin   "guitar.aif"
anoise    rand      .003
aout      dam       ain+anoise, kthresh, icomp1, icomp2, irtime, iftime
          outall    aout*p9
          endin
</CsInstruments>
<CsScore>
; THE GUITAR, WITH A LITTLE NOISE
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3202  0     4    .1      1      1      .01    .1     1

; COMPRESSOR
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3202  4.3   4    .008    .3     1      .01    .1     2

; EXPANDER
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3202  8.6   4    .05     1      2      .1     .1     0.8

; LIMITER
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3202  12.9  4    .008    .01    1      .1     .005   2.5

; NOISE GATE
; ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3202  17.2  4    .012    1      .05    .01    .1     1
</CsScore>
</CsoundSynthesizer>
