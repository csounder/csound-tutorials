<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1502.csd: A Tambura Sample in a FOF Grain
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1502
a1        fof       .15, p4, 1, 0, 0, .003, .02, .005, 20, 1, 19, p3, 0, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  32768 1 "tambura.aif" 0 0 0 ; a short tambura loop
f19  0  1024  19 .5 .5 270 .5       ; the rise and decay of a grain

; ins   strt  dur  freq
i 1502  0     8    155
</CsScore>
</CsoundSynthesizer>
