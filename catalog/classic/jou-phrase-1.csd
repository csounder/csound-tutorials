<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-phrase-1.csd: Phrase Loops 1: a Phrase in the Score
; Jim Aikin. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4096, 10, 1

; a sine wave with a plucked envelope:
          instr     1

idur      =         p3
iamp      =         p4
ifrq      cps2pch   p5, 12

kamp      line      iamp, idur, 0
asig      oscili    kamp, ifrq, giSine

          outs      asig*3.4, asig*3.4
          endin
</CsInstruments>
<CsScore>
t 0 120

i 1 0 1 0.25 9.00
i 1 +
i 1 + . .    9.04
i 1 +
i 1 + . .    9.07
i 1 +
i 1 + 2 .    9.04
s
</CsScore>
</CsoundSynthesizer>
