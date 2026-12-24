<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zsekere.csd: Sekere
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idamp     =         p4  ; vary damping amount
asig      sekere    1, 0.01, 64, idamp
          outs      asig*.55, asig*.55

          endin
</CsInstruments>
<CsScore>
i 1 0 1 .1
i 1 + 1 .9
e
</CsScore>
</CsoundSynthesizer>
