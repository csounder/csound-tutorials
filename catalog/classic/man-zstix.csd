<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zstix.csd: Stix: a Handful of Sticks
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idamp     =         p4  ; vary damping amount
asig      stix      .5, 0.01, 30, idamp
          outs      asig*.42, asig*.42

          endin
</CsInstruments>
<CsScore>
i 1 0 1 .3
i 1 + 1 >
i 1 + 1 >
i 1 + 1 .95

e
</CsScore>
</CsoundSynthesizer>
