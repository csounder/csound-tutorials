<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 411.csd: A Sine from a Table
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     411                      ; USING TABLE-LOOKUP
a1        oscil     p5, 440, 1               ; GENERATE THE SIGNAL
a2        table     a1, 2, 0, 0, 1           ; USE TABLE LOOKUP TO COMPUTE THE SINE
          outall    a2*p4                    ; AND PLAY THE OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  512   10 1 ; sine
f2   0  4096  10 1 ; sine

; ins  strt  dur  amp  index
i 411  0     2    .3   651.9
s
; ins  strt  dur  amp  index
i 411  0     2    .3   6519
s
; ins  strt  dur  amp  index
i 411  0     2    .3   65189.9
</CsScore>
</CsoundSynthesizer>
