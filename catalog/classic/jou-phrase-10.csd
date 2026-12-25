<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-phrase-10.csd: Phrase Loops 3: Transpose the Phrase
; Jim Aikin. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4096, 10, 1

; a phrase player:
          instr     1
ktrig     init      1

ip1       =         9.00 + (p4 * 0.01)
ip2       =         9.04 + (p4 * 0.01)
ip3       =         9.07 + (p4 * 0.01)
ip4       =         9.04 + (p4 * 0.01)

; create some text and assign it to the Sscoreblock variable:

Sscoreblock sprintf   {{i11 0 0.5 0.25 %f
i11       0         .5 0.5 0.25 %f
i11       1         0.5 0.25 %f
i11       1         .5 0.5 0.25 %f
i11       2         0.5 0.25 %f
i11       2         .5 0.5 0.25 %f
i11       3         1 0.25 %f}}, ip1, ip1, ip2, ip2, ip3, ip3, ip4

          scoreline Sscoreblock, ktrig
ktrig     =         0
          endin

; a sine wave with a plucked envelope:

          instr     11
idur      =         p3
iamp      =         p4
ifrq      cps2pch   p5, 12
kamp      linsegr   iamp, idur, 0.1, 0.5, 0
asig      oscili    kamp, ifrq, giSine
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
t 0 120
i 1 0  1 0
i 1 8  1 2
i 1 16 1 4
i 1 24 1 3
</CsScore>
</CsoundSynthesizer>
