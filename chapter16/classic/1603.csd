<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1603.csd: A Basic FM Bell
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1603
ifenv     =         2                       ; BELL SETTINGS: AMP AND INDEX...
ifdyn     =         3                       ; ...ENVELOPES ARE EXPONENTIAL
ifq1      =         cpspch(p5)*5            ; DECREASING, N1:N2 IS 5:7,
if1       =         1                       ; DURATION = 15 sec
ifq2      =         cpspch(p5)*7
if2       =         1
imax      =         10
aenv      oscili    p4, 1/p3, ifenv         ; ENVELOPE
adyn      oscili    ifq2*imax, 1/p3, ifdyn  ; DYNAMIC
amod      oscili    adyn, ifq2, if2         ; MODULATOR
acar      oscili    aenv, ifq1+amod, if1    ; CARRIER
          outall    acar
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1          ; sine
f2   0  1024  5 1 1024 .01  ; amplitude envelope
f3   0  1024  5 1 1024 .001 ; index envelope

; ins   strt  dur  amp  pch
i 1603  0     15   0.9  5.09
</CsScore>
</CsoundSynthesizer>
