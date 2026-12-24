<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-tambourine.csd: Tambourine
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idamp     =         p4
asig      tambourine .8, 0.01, 30, idamp, 0.4
          outs      asig*.33, asig*.33

          endin
</CsInstruments>
<CsScore>
i 1 0 .2 0
i 1 + .2 >
i 1 + 1  .7
e
</CsScore>
</CsoundSynthesizer>
