<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 412.csd: A Glide with Division
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     412                      ; USING DIVISION
k1        line      .5, p3, 1                ; GENERATE AN ENVELOPE
a1        oscil     .6, 440/k1, 1            ; APPLY IT ON AN OSCILLATOR
          outall    a1                       ; AND PLAY THE RESULT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 412  0     5
</CsScore>
</CsoundSynthesizer>
