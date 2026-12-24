<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-noisy-repluck.csd: Android String
; Brian Redfern. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iplk      =         0.75
kamp      =         .8
icps      =         p6 + rnd(100)
krefl     =         p4 + rnd(0.5)
kpick     =         p5 + rnd(0.9)

axcite    oscil     1, 1, 1
asig      repluck   iplk, kamp, icps, kpick, krefl, axcite
asig      dcblock2  asig  ; get rid of DC offset
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; sine wave.

t 0 110
i 1 0 1    0.95 0.75 441  ; sounds heavier (=p5)
i 1 + 1    <    821
i 1 + 1    <    661
i 1 + 1    <    567
i 1 + 0.25 0.6  991
s
e
</CsScore>
</CsoundSynthesizer>
