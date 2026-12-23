<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 406.csd: Scaling the Envelope Afterward
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     406                      ; INEFFICIENT AMPLITUDE SCALING
k1        line      0, p3, 1                 ; GENERATE ENVELOPE SCALED BETWEEN 0 AND 1
a1        oscil     .45*k1, 440, 1           ; SCALE IT AND APPLY IT ON AN OSCILLATOR
          outall    a1                       ; AND PLAY THE RESULT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 406  0     10
</CsScore>
</CsoundSynthesizer>
