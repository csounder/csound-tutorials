<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zdf-2pole.csd: Two Poles without Delay
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig      =         random:a(-1.0, 1.0)
asig      =         zdf_2pole(asig, line(20, p3, 10000), 4, p4)

          outs      asig*.24, asig*.24
          endin

          instr     2
asig      =         vco2(0.5, 220)
asig      =         zdf_2pole(asig, line(20, p3, 10000), 4, p4)
          outs      asig*.24, asig*.24
          endin
</CsInstruments>
<CsScore>
i 1 0  4 0
i 1 5  4 1
i 1 10 4 2
i 1 15 4 3
i 1 20 4 4
i 1 25 4 5
</CsScore>
</CsoundSynthesizer>
