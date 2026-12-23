<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 204.csd: Phasing Partials: Dividing the Pitch by 21
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     204                      ; CPSPCH PITCH CONVERTER
ifrq      =         cpspch(p5)
kenv      linseg    0, .05, p4, p3-.1, p4*.8, .05, 0
asig      oscili    kenv, ifrq/21, p6
          outall    asig
          endin
</CsInstruments>
<CsScore>
f13  0  8192  9 21 1 0 22 1 0 25 1 0 27 1 0 31 1 0 33 1 0 34 1 0 35 1 0 ; partials 21, 22, 25, 27, 31, 33, 34, 35

; ins  strt  dur  amp  pch   fun
i 204  0     3    0.6  8.09  13
i 204  4     .    .    8.07  13
i 204  8     .    .    8.05  13
i 204  12    .    .    8.03  13
</CsScore>
</CsoundSynthesizer>
