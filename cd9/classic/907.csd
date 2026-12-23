<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 907.csd: Tutorial 7: Rates
; Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     907
; i-RATE: ONCE, WHEN THE NOTE STARTS
icps      =         300
; k-RATE: ONCE IN EVERY CONTROL PERIOD. HALF A SINE, TWICE A SECOND, FOR PANNING
kleft     oscili    .5, 2, 2
kright    oscili    .5, 2, 2, .5      ; STARTS IN THE MIDDLE OF THE TABLE
; a-RATE: ONCE FOR EVERY SAMPLE
aleft     oscili    kleft, icps, 1
aright    oscili    kright, icps, 1
kenv      linseg    0, .02, 1, p3-.04, 1, .02, 0
          outch     1, aleft*kenv, 2, aright*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 1 1 1 1 1 ; buzz wave
f2   0  512   9 .5 1 0       ; half a sine wave for panning

; ins  strt  dur
i 907  0     8
</CsScore>
</CsoundSynthesizer>
