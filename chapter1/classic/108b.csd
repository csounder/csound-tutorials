<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 108b.csd - P-Field FM with a Sweeping Index
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     108                  ; P-FIELD FM, SWEEPING INDEX
          k1        linseg 1, p3/3, 30, p3/2, 1
a1        foscil    p4, p5, p6, p7, k1, p9
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  amp  frq  c  m  index  wave
i 108  0     10   0.3  110  1  1  1      1

</CsScore>
</CsoundSynthesizer>
