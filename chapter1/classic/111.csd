<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 111.csd - P-Field Granular
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     111                  ; P-FIELD GRANULAR
a1        grain     p4, p5, p6, p7, p8, p9, p10, p11, p12
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f3   0  4097  20 2 1                                                           ; Hanning window

; ins  strt  dur  amp   pitch  dens  ampoff  pchoff  gdur  wave  env  maxdur
i 111  0     3    0.12  440    55    0.12    10      .05   1     3    1
i 111  4     3    0.12  220    20    0.06    110     .08   1     3    1
i 111  7     4    0.03  110    1760  0       7040    .03   1     3    1

</CsScore>
</CsoundSynthesizer>
