<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 410.csd: A Sine from a Function Call
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     410                      ; USING FUNCTION CALLS
a1        oscil     p5, 440, 1               ; GENERATE A SIGNAL
a2        =         sin(a1)                  ; USE A VALUE CONVERTER
          outall    a2*p4                    ; AND PLAY THE OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  512   10 1 ; sine

; ins  strt  dur  amp  index
i 410  0     2    .3   1
s
; ins  strt  dur  amp  index
i 410  0     2    .3   10
s
; ins  strt  dur  amp  index
i 410  0     2    .3   100
</CsScore>
</CsoundSynthesizer>
