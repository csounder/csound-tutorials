<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 405.csd: Vibrato at the Control Rate
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     405                      ; K-RATE VIBRATO
k1        oscil     5, 1, 1                  ; GENERATE THE VIBRATO IN K-RATE!
a1        oscil     .45, 440+k1, 1           ; USE IT ON AN OSCILLATOR
          outall    a1                       ; AND PLAY THE RESULT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 405  0     10
</CsScore>
</CsoundSynthesizer>
