<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-areson.csd: Areson
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1           ; unfiltered noise

asig      rand      0.5         ; white noise signal.
          outs      asig*.77, asig*.77
          endin

          instr     2           ; filtered noise

kcf       init      1000
kbw       init      100
asig      rand      0.5
afil      areson    asig, kcf, kbw
afil      balance   afil, asig  ; afil = very loud
          outs      afil*.77, afil*.77
          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2
e
</CsScore>
</CsoundSynthesizer>
