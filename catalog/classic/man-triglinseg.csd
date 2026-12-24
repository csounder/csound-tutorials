<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-triglinseg.csd: An Envelope with a Trigger
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
aEnv      linseg    0, .2, 1, .2, .5, .2, .7, .2, 0
a1        oscili    aEnv, 400
          outs      a1*.85, a1*.85
          endin

          instr     2
kTrig     metro     1
aEnv      trigLinseg kTrig, 0, .2, 1, .2, .5, .2, .7, .2, 0
a1        oscili    aEnv, 400
          outs      a1*.85, a1*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 1 10
</CsScore>
</CsoundSynthesizer>
