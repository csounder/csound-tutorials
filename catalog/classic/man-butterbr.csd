<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-butterbr.csd: Butterworth Band-Reject
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; White noise

asig      rand      0.5
          outs      asig*.84, asig*.84

          endin

          instr     2                 ; filtered noise

asig      rand      0.7
abr       butterbr  asig, 3000, 2000  ; center frequency = 3000, bandwidth = +/- (2000)/2, so 2000-4000
          outs      abr*.84, abr*.84

          endin
</CsInstruments>
<CsScore>
i 1 0   2
i 2 2.5 2

e
</CsScore>
</CsoundSynthesizer>
