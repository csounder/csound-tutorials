<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1501.csd: A Simple FOF Synthesizer
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1501
a1        fof       .45, 440, 800, 0, 80, .003, .02, .007, 50, 1, 2, p3, 0, 0
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1            ; sine
f2   0  1024  19 .5 .5 270 .5 ; the rise and decay of a grain

; ins   strt  dur
i 1501  0     10
</CsScore>
</CsoundSynthesizer>
