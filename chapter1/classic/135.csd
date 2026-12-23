<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 135.csd - Diskin Echo-Resonator
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     135                  ; DISKIN ECHO-RESONATOR
idur      =         p3
iamp      =         p4
irvt     =         p5
iloopt    =         p6
kenv      linen     iamp, .01, idur, .01
ain       diskin    "hellorcb.aif", 1
acomb     comb      ain*kenv, irvt, iloopt, 0
          outall    ain*.75 + acomb
          endin

</CsInstruments>
<CsScore>
; ins  strt  dur  amp    ring  loop     frequency
i 135  0     5    0.3    10    .5       ; 1/.5 = 2 Hz
i 135  5     5    0.225  5     .25      ; 1/.25 = 4 Hz
i 135  10    5    0.225  5     .125     ; 1/.125 = 8 Hz
i 135  15    5    0.15   2     .0625    ; 1/.0625 = 16 Hz
i 135  20    5    0.15   2     .03125   ; 1/.03125 = 32 Hz
i 135  25    5    0.15   2     .015625  ; 1/.015625 = 64 Hz
i 135  30    5    0.03   2     .001     ; 1/.001 = 1000 Hz

</CsScore>
</CsoundSynthesizer>
