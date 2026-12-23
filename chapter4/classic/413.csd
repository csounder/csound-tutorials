<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 413.csd: A Glide with Multiplication
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     413                      ; USING MULTIPLICATION
k1        line      2, p3, 1                 ; GENERATE THE INVERSE OF THE ENVELOPE
a1        oscil     .6, 440*k1, 1            ; APPLY IT WITH MULTIPLICATION ...
          outall    a1                       ; ... INSTEAD OF DIVISION
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 413  0     5
</CsScore>
</CsoundSynthesizer>
