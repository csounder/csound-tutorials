<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3208.csd: The Same, Filtered
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; CHANGE THE FREQUENCY OF THE SAMPLE OVER P3
k1        expseg    100, p3*.1, 90, p3*.2, 100, p3*.1, 95, p3*.1, 100, p3*.2, 90, p3*.1, 100, p3*.1, 95, p3*.1, 100
; CHANGE THE CENTER FREQUENCY OVER TIME
k2        expseg    100, p3*.2, 450, p3*.2, 50, p3*.1, 250, p3*.3, 500, p3*.2, 275
; CHANGE THE BANDWIDTH OVER TIME
k3        expseg    50, p3*.1, 30, p3*.2, 50, p3*.1, 75, p3*.3, 25, p3*.2, 15
; LOOP SET TO FORWARD AND BACKWARDS
a1        loscil    p4, k1, 1, 120, 2, 15000, 50000, 2, 10000, 50000
a2        reson     a1, k2, k3, 1     ; FILTER THE RESULT OF A1
a3        balance   a2, a1            ; SCALE THE RESULT FOR AMPLITUDE
          outall    a3
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "cym.flac" 0 0 1 ; ONE OF THE TWO CYMBALS

; ins  strt  dur  amp
i 1    0     20   .6
</CsScore>
</CsoundSynthesizer>
