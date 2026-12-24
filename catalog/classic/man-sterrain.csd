<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-sterrain.csd: Wave Terrain on a Superformula
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 2^12, 10, 1

          instr     1

kdclk     linseg    0, 0.1, 1, p3-0.02, 1, 0.1, 0
kn1       transeg   2, p3/2, -5, 0.15, p3/2, 5, 2

asig      sterrain  0.5, 220, 0.5, 0.5, 0.5, 0.5, 0, gisine, gisine, 4, 4, kn1, 1, 1.5, 1.5, 1, 4
asig      dcblock   asig
          outall    asig*kdclk

          endin
</CsInstruments>
<CsScore>
i 1 0 20

e
</CsScore>
</CsoundSynthesizer>
