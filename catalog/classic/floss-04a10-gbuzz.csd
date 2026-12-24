<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04a10-gbuzz.csd: gbuzz: More and More Partials
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; a cosine wave
gicos     ftgen     0, 0, 2^10, 11, 1

          instr     1
knh       line      1, p3, 20  ; number of harmonics
klh       =         1          ; lowest harmonic
kmul      =         1          ; amplitude coefficient multiplier
asig      gbuzz     1, 100, knh, klh, kmul, gicos
          outs      asig*.85, asig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
