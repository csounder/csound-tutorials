<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 404.csd: Vibrato at the Audio Rate
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     404                      ; A-RATE VIBRATO
a1        oscil     5, 1, 1                  ; GENERATE THE VIBRATO
a2        oscil     .45, 440+a1, 1           ; USE IT ON AN OSCILLATOR
          outall    a2                       ; AND PLAY THE RESULT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 404  0     10
</CsScore>
</CsoundSynthesizer>
