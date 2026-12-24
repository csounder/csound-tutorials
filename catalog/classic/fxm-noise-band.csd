<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-noise-band.csd: Noise Gets Narrower
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

icps      =         p4

; envelopes
aenv      linseg    0, 0.1, 4, p3 - 0.3, 4, 0.1, 0
kenv      expseg    0.0001, 5, 0.01, 5, 0.75, 5, 0.75, 10, 0.01, 5, 0.0001

; noise
anoiz     pinker

; filters
kband     =         icps * kenv
irips     =         20
ipols     =         24
ahp01     clfilt    anoiz, icps - kband, 1, ipols, 1, irips, -irips
alp01     clfilt    ahp01, icps + kband, 0, ipols, 1, irips, -irips
ablank    init      0.0001
acomp     compress  alp01, alp01, 0, 48, 60, 2000, 0, 0.05, 0
          outall    (acomp * aenv)*14

          endin
</CsInstruments>
<CsScore>
i 1 0 30 500
</CsScore>
</CsoundSynthesizer>
