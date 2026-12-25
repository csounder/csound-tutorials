<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-phrase-7.csd: Phrase Loops 2: an Instrument that Plays a Phrase
; Jim Aikin. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4096, 10, 1

; a phrase player:
          instr     1
ktrig     init      1
          scoreline {{
i11       0         1 0.25 9.00
i11       1         1 0.25 9.00
i11       2         1 0.25 9.04
i11       3         1 0.25 9.04
i11       4         1 0.25 9.07
i11       5         1 0.25 9.07
i11       6         2 0.25 9.04
          }},       ktrig
ktrig     =         0
          endin

; a sine wave with a plucked envelope:
          instr     11
idur      =         p3
iamp      =         p4
ifrq      cps2pch   p5, 12
kamp      linsegr   iamp, idur, 0.1, 0.5, 0
asig      oscili    kamp, ifrq, giSine
          outs      asig*2.4, asig*2.4
          endin
</CsInstruments>
<CsScore>
i 1 0  1
i 1 8  1
i 1 16 1
i 1 24 1
</CsScore>
</CsoundSynthesizer>
