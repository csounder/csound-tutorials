<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04a11-gbuzz-partials-rise.csd: gbuzz: The Lowest Partial Climbs
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; a cosine wave
gicos     ftgen     0, 0, 2^10, 11, 1

          instr     1
knh       =         20
klh       line      1, p3, 20
kmul      =         1
asig      gbuzz     1, 100, knh, klh, kmul, gicos
          outs      asig*.85, asig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
