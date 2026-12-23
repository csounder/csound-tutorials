<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 301.csd: FOF without Control
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     301
asig      fof       .5, p4, p5, 0, 40, .003, .02, .007, 200, 1, 2, p3
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  4097  10 1           ; sine wave
f2   0  1025  5 .0001 1024 1 ; attack of a formant

; ins  strt  dur  freq  form
i 301  0     10   300   650
</CsScore>
</CsoundSynthesizer>
