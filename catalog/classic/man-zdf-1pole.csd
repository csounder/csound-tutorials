<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zdf-1pole.csd: One Pole without Delay
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig      =         random:a(-1.0, 1.0)
asig      =         zdf_1pole(asig, line(220, p3, 10000), p4)
          outs      asig*.46, asig*.46
          endin

          instr     2
asig      =         vco2(0.5, 220)
asig      =         zdf_1pole(asig, line(220, p3, 10000), p4)
          outs      asig*.46, asig*.46
          endin
</CsInstruments>
<CsScore>
i 1 0  4 0
i 1 5  4 1
i 1 10 4 2
i 2 15 4 0
i 2 20 4 1
i 2 25 4 2
</CsScore>
</CsoundSynthesizer>
