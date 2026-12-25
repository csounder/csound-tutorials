<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-buzz-harmonics.csd: Random Number of Harmonics
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.1_Additive synthesis(buzz)

          instr     1
kamp      =         p4
kfreq     =         p5
knh       randomh   1, 20, 5  ; 20 armoniche controllate in modo random
ifn       =         1
a1        buzz      kamp, kfreq, knh, ifn
aenv      linseg    0, 0.02, 1, p3-0.05, 1, 0.02, 0, 0.01, 0
          outall    a1*aenv
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i 1 0 10 .6 220
</CsScore>
</CsoundSynthesizer>
