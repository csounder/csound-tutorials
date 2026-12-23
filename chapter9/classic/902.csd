<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 902.csd: A Whole FM Synthesizer in One Line
; Brian Evans. From The Csound Book, chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     902
kenv      linen     1, .01, p3, .1
;         opcode    amp,   freq, c, m, index, waveshape
aFMinst   foscili   .6,    100,  2, 3, 5,     1
          outall    aFMinst*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 902  0     3
</CsScore>
</CsoundSynthesizer>
