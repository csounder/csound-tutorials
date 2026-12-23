<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; variable.csd: A Misspelled Variable
; John ffitch. From The Csound Book, chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kenv      linen     p4, .01, p3, .3
asig      oscili    kenv, cpspch(p5), 1
          outall    asgi
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

; ins  strt  dur  amp  pch
i 1    0     1    .3   8.00
i 1    1     1    .3   8.04
i 1    2     1    .3   8.07
</CsScore>
</CsoundSynthesizer>
