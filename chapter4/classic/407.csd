<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 407.csd: Scaling the Envelope as It Is Made
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     407                      ; EFFICIENT AMPLITUDE SCALING
k1        line      0, p3, .45               ; GENERATE THE ENVELOPE SCALED THIS TIME
a1        oscil     k1, 440, 1               ; NOW APPLY IT ON THE OSCILLATOR
          outall    a1                       ; AND PLAY THE RESULT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 407  0     10
</CsScore>
</CsoundSynthesizer>
