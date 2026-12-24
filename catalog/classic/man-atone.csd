<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-atone.csd: Atone
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; white noise

asig      rand      1
          outs      asig*.79, asig*.79

          endin

          instr     2  ; filtered noise

asig      rand      1
khp       init      4000
asig      atone     asig, khp
          outs      asig*.79, asig*.79

          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2
e
</CsScore>
</CsoundSynthesizer>
