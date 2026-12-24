<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zcabasa.csd: Cabasa
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

inum      =         p4
idamp     =         p5
asig      cabasa    0.9, 0.01, inum, idamp
          outs      asig*.83, asig*.83

          endin
</CsInstruments>
<CsScore>
i 1 1 1 48   .95
i 1 + 1 1000 .5

e
</CsScore>
</CsoundSynthesizer>
