<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zdf-1pole-mode.csd: Low and High from One Pole
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig      =         random:a(-1.0, 1.0)
alp, ahp  zdf_1pole_mode asig, line(220, p3, 10000)
asig      =         (p4 == 0) ? alp : ahp
          outs      asig*.6, asig*.6
          endin

          instr     2
asig      =         vco2(0.5, 220)
alp, ahp  zdf_1pole_mode asig, line(220, p3, 10000)
asig      =         (p4 == 0) ? alp : ahp
          outs      asig*.6, asig*.6
          endin
</CsInstruments>
<CsScore>
i 1 0  4 0
i 1 5  4 1
i 2 10 4 0
i 2 15 4 1
</CsScore>
</CsoundSynthesizer>
