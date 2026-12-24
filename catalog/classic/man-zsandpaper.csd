<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zsandpaper.csd: Sandpaper Blocks
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idmp      =         p4
a1        line      2, p3, 2            ; preset amplitude increase
a2        sandpaper 1, 0.01, 128, idmp  ; sandpaper needs a little amp help at these settings
asig      product   a1, a2              ; increase amplitude
          outs      asig*.74, asig*.74

          endin
</CsInstruments>
<CsScore>
i 1 0 1 0.5
i 1 + 1 0.95

e
</CsScore>
</CsoundSynthesizer>
